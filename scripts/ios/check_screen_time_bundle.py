"""Validate built Screen Time packaging; --distribution also checks signed grants.

Usage: python3 scripts/ios/check_screen_time_bundle.py /path/to/Runner.app
This never installs, signs, modifies profiles, or changes a release gate.
"""
import argparse
import plistlib
import subprocess
from pathlib import Path


def require(condition: bool, message: str) -> None:
    if not condition:
        raise ValueError(message)


def check(app: Path, distribution: bool) -> None:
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
    if distribution:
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
            for locale in ("en", "ru", "uz", "ky", "kk"):
                strings = plistlib.loads((bundle / f"{locale}.lproj/Localizable.strings").read_bytes())
                require(all(strings.get(key) for key in ("shield.title", "shield.body", "shield.close")),
                        f"Incomplete shield locale: {locale}")
        if distribution:
            subprocess.run(["codesign", "--verify", "--strict", str(bundle)], check=True)
            actual = plistlib.loads(subprocess.check_output(
                ["codesign", "-d", "--entitlements", "-", "--xml", str(bundle)], stderr=subprocess.PIPE))
            profile = plistlib.loads(subprocess.check_output(
                ["security", "cms", "-D", "-i", str(bundle / "embedded.mobileprovision")],
                stderr=subprocess.PIPE))["Entitlements"]
            for grants in (actual, profile):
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
    print("Signed distribution grants checked." if distribution else
          "Packaging checked only; signing, Apple approval and device enforcement remain unverified.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("app", type=Path)
    parser.add_argument("--distribution", action="store_true")
    args = parser.parse_args()
    try:
        check(args.app, args.distribution)
    except (AssertionError, OSError, KeyError, ValueError, subprocess.SubprocessError) as error:
        parser.exit(1, f"FAIL: {error}\n")
