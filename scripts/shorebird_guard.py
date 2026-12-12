#!/usr/bin/env python3
"""Safety checks around Shorebird releases and patches. Read docs/shorebird.md.

The Makefile calls this; you normally don't run it by hand.

  release-preflight  before `shorebird release`: CLI + shorebird.yaml present,
                     committed source, Flutter version equals CI's pin
  release-tag-free   after the bump: the new version was never released
  release-tag        after a successful release: commit pubspec.yaml and tag
                     v<version> -- the exact source every future patch builds on
  hotfix-start       branch hotfix/<version> from the release tag
  patch-preflight    before `shorebird patch`: right tag, right branch, and no
                     native / asset / dependency changes since the release
"""

from __future__ import annotations

import argparse
import os
import re
import shutil
import subprocess
import sys
from pathlib import Path
from typing import NoReturn

ROOT = Path(__file__).resolve().parents[1]
PUBSPEC = ROOT / "pubspec.yaml"
SHOREBIRD_YAML = ROOT / "shorebird.yaml"
# ci.yml pins Flutter as flutter-version. From 2026-10-26 to 2026-12-12 CI ran on
# a self-hosted Mac with a local action that pinned it as VERSION; that file is
# still read first in case it comes back.
CI_FLUTTER_ACTION = ROOT / ".github" / "actions" / "flutter" / "action.yml"
CI_YML = ROOT / ".github" / "workflows" / "ci.yml"

VERSION_RE = re.compile(r"^version:\s*(\S+)\s*$", re.M)
CI_FLUTTER_PINS = (
    (CI_FLUTTER_ACTION, re.compile(r"^\s*VERSION:\s*['\"]?([0-9][0-9A-Za-z.\-+]*)", re.M)),
    (CI_YML, re.compile(r"flutter-version:\s*['\"]?([0-9][0-9A-Za-z.\-+]*)")),
)

# Anything here ships inside the native binary or the asset bundle, which a
# patch cannot replace. Shorebird blocks these too, but only after a full build;
# failing here is faster and names the files.
NATIVE_PREFIXES = ("android/", "ios/")
ASSET_PREFIXES = ("assets/",)
DEPENDENCY_FILES = ("pubspec.yaml", "pubspec.lock")


def git(*args: str, check: bool = True) -> subprocess.CompletedProcess[str]:
    return subprocess.run(["git", *args], cwd=ROOT, text=True, capture_output=True, check=check)


def fail(message: str) -> NoReturn:
    sys.stderr.write(f"\n[shorebird] STOP: {message}\n\n")
    raise SystemExit(1)


def info(message: str) -> None:
    print(f"[shorebird] {message}")


def app_version() -> str:
    match = VERSION_RE.search(PUBSPEC.read_text(encoding="utf-8"))
    if not match:
        fail("No `version:` line in pubspec.yaml")
    return match.group(1)


def tag_for(version: str) -> str:
    return f"v{version}"


def tag_exists(tag: str) -> bool:
    return git("rev-parse", "-q", "--verify", f"refs/tags/{tag}", check=False).returncode == 0


def dirty_files() -> list[str]:
    out = git("status", "--porcelain", "--untracked-files=no").stdout
    return [line[3:].strip() for line in out.splitlines() if line.strip()]


def current_branch() -> str:
    return git("rev-parse", "--abbrev-ref", "HEAD").stdout.strip()


def require_cli() -> None:
    if shutil.which("shorebird") is None:
        fail(
            "shorebird CLI not found.\n"
            "  Install: curl --proto '=https' --tlsv1.2 "
            "https://raw.githubusercontent.com/shorebirdtech/install/main/install.sh -sSf | bash\n"
            "  Then: shorebird login && make sb-doctor"
        )


def require_init() -> None:
    if not SHOREBIRD_YAML.exists():
        fail("shorebird.yaml is missing. One-time setup: `shorebird init`, then commit shorebird.yaml.")


def ci_flutter_version() -> tuple[Path, str]:
    """The Flutter version CI tests with. Fails when no pin is found: a check that
    silently finds nothing is how this one stopped working once already."""
    for path, pattern in CI_FLUTTER_PINS:
        if not path.exists():
            continue
        match = pattern.search(path.read_text(encoding="utf-8"))
        if match:
            return path, match.group(1)
    fail(
        "Cannot find the Flutter version CI pins. Looked in:\n    "
        + "\n    ".join(str(path.relative_to(ROOT)) for path, _ in CI_FLUTTER_PINS)
        + "\n  Update CI_FLUTTER_PINS in scripts/shorebird_guard.py to where CI pins it now."
    )


def cmd_release_preflight(args: argparse.Namespace) -> None:
    require_cli()
    require_init()

    pin_file, ci_flutter = ci_flutter_version()
    if ci_flutter != args.flutter_version:
        fail(
            f"SB_FLUTTER_VERSION={args.flutter_version} but CI tests with Flutter {ci_flutter}.\n"
            "  The store build must use the Flutter version CI tested. Change both together\n"
            f"  (Makefile SB_FLUTTER_VERSION and {pin_file.relative_to(ROOT)})."
        )

    dirty = [d for d in dirty_files() if not (args.retry and d == "pubspec.yaml")]
    if dirty:
        fail(
            "Uncommitted changes: " + ", ".join(dirty[:10]) + "\n"
            "  A release is tagged as the source for all its future patches, so it must be\n"
            "  built from committed code only. Commit or stash first."
        )
    info(f"Release preflight OK (Flutter {args.flutter_version}, branch {current_branch()}).")


def tag_is_head(tag: str) -> bool:
    head = git("rev-parse", "HEAD").stdout.strip()
    return git("rev-parse", f"{tag}^{{commit}}").stdout.strip() == head


def cmd_release_tag_free(args: argparse.Namespace) -> None:
    version = app_version()
    tag = tag_for(version)
    if args.retry and tag_exists(tag) and tag_is_head(tag):
        info(f"NO_BUMP=1: {tag} is HEAD, adding the other platform to the same release.")
        return
    if tag_exists(tag):
        fail(
            f"{version} is already released (tag {tag_for(version)} exists).\n"
            "  Never re-release a version: bump the build number."
        )
    info(f"{version} is new.")


def cmd_release_tag(_: argparse.Namespace) -> None:
    version = app_version()
    tag = tag_for(version)
    if tag_exists(tag):
        if tag_is_head(tag) and not dirty_files():
            info(f"{tag} already marks this commit. Nothing to tag.")
            return
        fail(f"Tag {tag} already exists on a different commit.")

    dirty = dirty_files()
    unexpected = [path for path in dirty if path != "pubspec.yaml"]
    if unexpected:
        fail("Unexpected uncommitted changes after release: " + ", ".join(unexpected[:10]))
    if "pubspec.yaml" in dirty:
        git("add", "pubspec.yaml")
        git("commit", "-m", f"Release {version}", "--", "pubspec.yaml")
        info(f"Committed pubspec.yaml as `Release {version}`.")

    git("tag", "-a", tag, "-m", f"Store release {version} (Shorebird patch baseline)")
    info(f"Tagged {tag} -> {git('rev-parse', '--short', 'HEAD').stdout.strip()}")
    print(
        "\nNext:\n"
        f"  git push origin {tag}            # the tag is what patches are built from\n"
        "  git push origin HEAD             # or open the version-bump PR as usual\n"
        "  Upload the artifact(s) under build/ to Play / App Store Connect.\n"
    )


def cmd_hotfix_start(args: argparse.Namespace) -> None:
    tag = tag_for(args.release)
    git("fetch", "--tags", "origin", check=False)
    if not tag_exists(tag):
        released = ", ".join(git("tag", "-l", "v*").stdout.split()) or "none yet"
        fail(f"No tag {tag}. Released versions: {released}")
    if dirty_files():
        fail("Uncommitted changes. Commit or stash before switching to a hotfix branch.")
    branch = f"hotfix/{args.release}"
    exists = git("rev-parse", "-q", "--verify", f"refs/heads/{branch}", check=False).returncode == 0
    if exists:
        git("switch", branch)
        info(f"Switched to existing {branch} (it already holds earlier patches for {args.release}).")
    else:
        git("switch", "-c", branch, tag)
        info(f"Created {branch} from {tag}.")
    print(
        "\nNext:\n"
        "  git cherry-pick <fix-commit-from-main>   # fix lands on main first\n"
        f"  make patch-android RELEASE={args.release}   # -> staging track\n"
    )


def cmd_patch_preflight(args: argparse.Namespace) -> None:
    require_cli()
    require_init()

    release = args.release
    tag = tag_for(release)
    if not tag_exists(tag):
        fail(
            f"No tag {tag}, so there is no known source for release {release}.\n"
            f"  git fetch --tags, then: make hotfix-start RELEASE=<released version>"
        )

    branch = current_branch()
    if branch == "main" or branch == "dev":
        fail(
            f"Do not patch from `{branch}`: it carries everything merged since the release.\n"
            f"  make hotfix-start RELEASE={release}, cherry-pick the fix, patch from there."
        )

    if git("merge-base", "--is-ancestor", tag, "HEAD", check=False).returncode != 0:
        fail(f"HEAD is not built on {tag}. Patches must start from the released source.")

    if app_version() != release:
        fail(
            f"pubspec.yaml says {app_version()} but you are patching {release}.\n"
            "  Patches never change the version. Revert the version line."
        )

    dirty = dirty_files()
    if dirty:
        fail("Uncommitted changes: " + ", ".join(dirty[:10]) + ". A patch must be built from a commit.")

    changed = git("diff", "--name-only", tag, "HEAD").stdout.split()
    native = [p for p in changed if p.startswith(NATIVE_PREFIXES)]
    assets = [p for p in changed if p.startswith(ASSET_PREFIXES)]
    deps = [p for p in changed if p in DEPENDENCY_FILES]

    if native:
        fail(
            "Native files changed since the release (cannot be patched):\n    "
            + "\n    ".join(native)
            + "\n  Ship this as a store release instead."
        )
    if assets:
        fail(
            "Assets changed since the release (asset patching is not supported):\n    "
            + "\n    ".join(assets)
            + "\n  This includes assets/env/app.env. Ship as a store release."
        )
    if deps and not args.allow_deps:
        fail(
            "Dependencies changed since the release: " + ", ".join(deps) + "\n"
            "  A package with native code (plugin) cannot be patched. If you verified the\n"
            "  change is Dart-only, rerun with SB_ALLOW_DEPS=1."
        )

    commits = git("log", "--oneline", f"{tag}..HEAD").stdout.strip()
    if not commits:
        fail(f"No commits since {tag}: nothing to patch.")

    info(f"Patch preflight OK for {release} on {branch}. Commits going into this patch:")
    print("    " + commits.replace("\n", "\n    "))
    print(
        f"\n  Dart files changed: {len([p for p in changed if p.endswith('.dart')])}"
        f"   track: {args.track}\n"
    )
    if args.track == "stable":
        info("WARNING: publishing straight to stable. Every user gets this on next launch.")


def cmd_maps_key(_: argparse.Namespace) -> None:
    """The parent's map (SAF-362) needs a Google Maps key in the Android build.
    Without one the release still builds and every parent gets "map not
    available", so a store build must not go out without it."""
    if os.environ.get("MAPS_API_KEY", "").strip():
        info("Google Maps key: from the MAPS_API_KEY environment variable.")
        return
    local = ROOT / "android" / "local.properties"
    if local.exists():
        for line in local.read_text(encoding="utf-8").splitlines():
            name, _, value = line.partition("=")
            if name.strip() == "MAPS_API_KEY" and value.strip():
                info("Google Maps key: from android/local.properties.")
                return
    fail(
        "No Google Maps key for the Android build: the parent's map would not load.\n"
        "  Add a line MAPS_API_KEY=... to android/local.properties (not in git),\n"
        "  or set the MAPS_API_KEY environment variable. Ask the team for the key."
    )


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = parser.add_subparsers(dest="cmd", required=True)

    pre = sub.add_parser("release-preflight")
    pre.add_argument("--flutter-version", required=True)
    pre.add_argument("--retry", action="store_true", help="NO_BUMP=1: allow the pending pubspec bump")
    free = sub.add_parser("release-tag-free")
    free.add_argument("--retry", action="store_true")
    sub.add_parser("release-tag")
    sub.add_parser("maps-key")

    hot = sub.add_parser("hotfix-start")
    hot.add_argument("--release", required=True)

    patch = sub.add_parser("patch-preflight")
    patch.add_argument("--release", required=True)
    patch.add_argument("--track", default="staging")
    patch.add_argument("--allow-deps", action="store_true")

    args = parser.parse_args()
    {
        "release-preflight": cmd_release_preflight,
        "release-tag-free": cmd_release_tag_free,
        "release-tag": cmd_release_tag,
        "maps-key": cmd_maps_key,
        "hotfix-start": cmd_hotfix_start,
        "patch-preflight": cmd_patch_preflight,
    }[args.cmd](args)


if __name__ == "__main__":
    main()
