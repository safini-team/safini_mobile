"""Validate built Screen Time packaging and optional runtime grants.

Usage: python3 scripts/ios/check_screen_time_bundle.py /path/to/Runner.app
Use --simulator before simulator QA, or --distribution for an exported release.
Use --signed-development for a development-signed physical QA package.
This never installs, signs, modifies profiles, or changes a release gate.
"""
import argparse
import fnmatch
import plistlib
import struct
import subprocess
from pathlib import Path


def require(condition: bool, message: str) -> None:
    if not condition:
        raise ValueError(message)


def simulator_entitlements(binary: Path) -> dict:
    """Read Xcode's simulated grants from the executable, not codesign's plist.

    Simulator signing places effective grants in __TEXT,__entitlements. Passing
    CODE_SIGNING_ALLOWED=NO omits them; signing that binary afterwards does not
    recreate the section. Check every architecture in a universal build.
    """
    data = binary.read_bytes()
    if data[:4] in (b"\xca\xfe\xba\xbe", b"\xca\xfe\xba\xbf"):
        require(len(data) >= 8, f"Truncated universal executable: {binary}")
        wide = data[:4] == b"\xca\xfe\xba\xbf"
        width = 32 if wide else 20
        count = struct.unpack_from(">I", data, 4)[0]
        require(count > 0 and 8 + count * width <= len(data), f"Invalid architectures: {binary}")
        grants = []
        for index in range(count):
            record = 8 + index * width
            start, length = struct.unpack_from(">QQ" if wide else ">II", data, record + 8)
            require(start + length <= len(data), f"Truncated architecture: {binary}")
            grants.append(_simulator_entitlements(data[start:start + length], binary))
        require(all(value == grants[0] for value in grants), f"Simulator grants differ by architecture: {binary}")
        return grants[0]
    return _simulator_entitlements(data, binary)


def _simulator_entitlements(data: bytes, binary: Path) -> dict:
    require(len(data) >= 32 and data[:4] == b"\xcf\xfa\xed\xfe",
            f"Expected a 64-bit simulator executable: {binary}")
    offset = 32
    platform = None
    entitlements = None
    for _ in range(struct.unpack_from("<I", data, 16)[0]):
        require(offset + 8 <= len(data), f"Truncated Mach-O command: {binary}")
        command, size = struct.unpack_from("<II", data, offset)
        require(size >= 8 and offset + size <= len(data), f"Invalid Mach-O command: {binary}")
        if command == 0x32 and size >= 24:  # LC_BUILD_VERSION
            platform = struct.unpack_from("<I", data, offset + 8)[0]
        if command == 0x19 and size >= 72:  # LC_SEGMENT_64
            count = struct.unpack_from("<I", data, offset + 64)[0]
            require(72 + count * 80 <= size, f"Truncated Mach-O sections: {binary}")
            for index in range(count):
                section = offset + 72 + index * 80
                name = data[section:section + 16].rstrip(b"\0")
                segment = data[section + 16:section + 32].rstrip(b"\0")
                if (segment, name) == (b"__TEXT", b"__entitlements"):
                    length = struct.unpack_from("<Q", data, section + 40)[0]
                    start = struct.unpack_from("<I", data, section + 48)[0]
                    require(start + length <= len(data), f"Truncated simulated grants: {binary}")
                    entitlements = plistlib.loads(data[start:start + length].rstrip(b"\0"))
        offset += size
    require(platform == 7, f"Not an iOS Simulator executable: {binary}")
    require(entitlements is not None,
            f"Simulator grants missing: {binary}. Rebuild with Xcode signing enabled; do not post-sign an unsigned build.")
    return entitlements


def check(app: Path, distribution: bool, simulator: bool = False, signed_development: bool = False) -> None:
    bundles = [
        (app, "com.safini.app", None, True),
        (app / "PlugIns/ScreenTimeMonitor.appex", "com.safini.app.ScreenTimeMonitor",
         "com.apple.deviceactivity.monitor-extension", True),
        (app / "Extensions/ScreenTimeReport.appex", "com.safini.app.ScreenTimeReport",
         "com.apple.deviceactivityui.report-extension", False),
        (app / "PlugIns/ShieldConfiguration.appex", "com.safini.app.ShieldConfiguration",
         "com.apple.ManagedSettingsUI.shield-configuration-service", False),
        (app / "PlugIns/ShieldAction.appex", "com.safini.app.ShieldAction",
         "com.apple.ManagedSettings.shield-action-service", False),
    ]
    root = plistlib.loads((app / "Info.plist").read_bytes())
    team = None
    if distribution or signed_development:
        subprocess.run(["codesign", "--verify", "--deep", "--strict", str(app)], check=True)
    for bundle, identifier, extension_point, app_group in bundles:
        info = plistlib.loads((bundle / "Info.plist").read_bytes())
        require(info["CFBundleIdentifier"] == identifier, f"Wrong bundle ID: {bundle}")
        for key in ("CFBundleVersion", "CFBundleShortVersionString"):
            require(info[key] == root[key], f"Version mismatch: {identifier} {key}")
        if extension_point:
            actual_point = info.get("NSExtension", {}).get("NSExtensionPointIdentifier")
            actual_point = actual_point or info.get("EXAppExtensionAttributes", {}).get("EXExtensionPointIdentifier")
            require(actual_point == extension_point, f"Extension point mismatch: {identifier}")
        if identifier.endswith(".ShieldConfiguration"):
            require((bundle / "shield-mascot.png").is_file(), "Shield mascot missing")
            for locale in ("en", "ru", "uz", "ky", "kk"):
                strings = plistlib.loads((bundle / f"{locale}.lproj/Localizable.strings").read_bytes())
                require(all(strings.get(key) for key in ("shield.title", "shield.body", "shield.close", "shield.open", "shield.app", "shield.website")),
                        f"Incomplete shield locale: {locale}")
        if simulator:
            actual = simulator_entitlements(bundle / info["CFBundleExecutable"])
            require(actual.get("com.apple.developer.family-controls") is True,
                    f"Simulated Family Controls missing: {identifier}")
            groups = actual.get("com.apple.security.application-groups", [])
            require(groups == (["group.com.safini.app"] if app_group else []),
                    f"Simulated App Group mismatch: {identifier}")
            require(actual.get("application-identifier", "").endswith(f".{identifier}"),
                    f"Simulated App ID missing: {identifier}; secure storage cannot be trusted")
            if extension_point is None:
                require(actual.get("com.apple.developer.family-controls.app-and-website-usage") is True,
                        "Simulated App and Website Usage missing")
                require(actual.get("com.apple.developer.applesignin") == ["Default"],
                        "Simulated Sign in with Apple missing")
        if signed_development:
            actual = plistlib.loads(subprocess.check_output(
                ["codesign", "-d", "--entitlements", "-", "--xml", str(bundle)], stderr=subprocess.PIPE))
            profile = plistlib.loads(subprocess.check_output(
                ["security", "cms", "-D", "-i", str(bundle / "embedded.mobileprovision")],
                stderr=subprocess.PIPE))["Entitlements"]
            require(actual.get("com.apple.developer.family-controls") is True,
                    f"Family Controls missing: {identifier}")
            require(actual.get("com.apple.security.application-groups", []) ==
                    (["group.com.safini.app"] if app_group else []), f"App Group mismatch: {identifier}")
            if extension_point is None:
                require(actual.get("com.apple.developer.family-controls.app-and-website-usage") is True,
                        "App and Website Usage missing from signed QA app")
            for key, value in actual.items():
                allowed = profile.get(key)
                if isinstance(value, list):
                    permitted = isinstance(allowed, list) and all(
                        any(fnmatch.fnmatchcase(item, pattern) for pattern in allowed) for item in value)
                elif isinstance(value, str):
                    permitted = isinstance(allowed, str) and fnmatch.fnmatchcase(value, allowed)
                else:
                    permitted = key in profile and value == allowed
                require(permitted, f"Profile does not permit {key}: {identifier}")
        if distribution:
            subprocess.run(["codesign", "--verify", "--strict", str(bundle)], check=True)
            actual = plistlib.loads(subprocess.check_output(
                ["codesign", "-d", "--entitlements", "-", "--xml", str(bundle)], stderr=subprocess.PIPE))
            profile = plistlib.loads(subprocess.check_output(
                ["security", "cms", "-D", "-i", str(bundle / "embedded.mobileprovision")],
                stderr=subprocess.PIPE))["Entitlements"]
            for grants in (actual, profile):
                if extension_point is None:
                    require(grants.get("com.apple.developer.family-controls.app-and-website-usage") is True,
                            "App and Website Usage missing from app signature or profile")
                require(grants.get("com.apple.developer.family-controls") is True, f"Family Controls missing: {identifier}")
                groups = grants.get("com.apple.security.application-groups", [])
                require(groups == (["group.com.safini.app"] if app_group else []), f"App Group mismatch: {identifier}")
                require(not grants.get("get-task-allow", False), f"Development grant: {identifier}")
                grant_team = grants.get("com.apple.developer.team-identifier")
                require(bool(grant_team) and (team is None or grant_team == team), f"Team mismatch: {identifier}")
                team = grant_team
                # Older developer accounts can have an App ID prefix that
                # differs from Team ID. Match the profile, not an invented prefix.
                app_id = grants.get("application-identifier", "")
                require(app_id.endswith(f".{identifier}") and app_id == actual.get("application-identifier"), f"App ID mismatch: {identifier}")
            if extension_point is None:
                require(actual.get("com.apple.developer.applesignin") == ["Default"] and
                        profile.get("com.apple.developer.applesignin") == ["Default"], "Sign in with Apple missing")
        print(f"PASS {identifier}: {root['CFBundleShortVersionString']} ({root['CFBundleVersion']})")
    if distribution:
        print("Signed distribution grants checked.")
    elif signed_development:
        print("Signed QA grants checked. Distribution approval and device enforcement remain unverified.")
    elif simulator:
        print("Simulator grants checked. This does not prove distribution approval or device enforcement.")
    else:
        print("Packaging checked only; signing, Apple approval and device enforcement remain unverified.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("app", type=Path)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--distribution", action="store_true")
    mode.add_argument("--simulator", action="store_true")
    mode.add_argument("--signed-development", action="store_true")
    args = parser.parse_args()
    try:
        check(args.app, args.distribution, args.simulator, args.signed_development)
    except (AssertionError, OSError, KeyError, ValueError, struct.error, subprocess.SubprocessError) as error:
        parser.exit(1, f"FAIL: {error}\n")
