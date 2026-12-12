# PR checks

CI selects work from the complete PR diff, including earlier commits and deleted
files. The final **CI** result succeeds only after every selected job succeeds.
Unrelated jobs are skipped. A missing diff base runs everything.

| Change | Checks |
| --- | --- |
| Dart, Flutter tests, integration-test code or assets | Analysis and the full Flutter test suite |
| Android sources/configuration | Android ARM64 debug build, native unit tests and device-test APK compilation |
| iOS sources/configuration | Unsigned release build of the app and Screen Time extensions |
| Swift policy sources, `Package.swift` or `test/native/` | Swift policy tests |
| Dependencies, startup or native bridges | Flutter checks and both platform builds |
| Translations | Flutter checks, delegate regeneration and en/ru/uz key parity |
| Vendored API spec | Flutter checks and live API route drift |
| Store-version-only bump | Version rules |
| Docs, PR template or screenshots | Routing checks and final CI result; no app builds |
| Workflow/check-selection changes or manual run | All checks |

The bridge paths are listed in `scripts/ci/plan.py`. Add a path and a regression
case there when adding a native integration outside those locations. Dependency
changes include `pubspec.lock` or any `pubspec.yaml` change beyond its version
line. Version changes still follow `make version` and `make version-check`.

Android and iOS builds run independently of Flutter tests, so they do not delay
Dart feedback. The Android smoke build uses one ABI; store builds keep their
normal multi-ABI configuration. Device-test compilation checks the fixture APK;
physical-device and sandbox purchase tests remain explicit QA steps.

Localisation and live API checks run when their inputs change. The API check
compares route inventories against `api.safini.fun`; a backend deployment no
longer fails an unrelated PR. Run full preflight when validating API integration
or preparing a release:

```sh
gh workflow run ci.yml --ref main
```

The workflow remains pinned to Flutter 3.47.1. Jobs run on GitHub-hosted runners:
Ubuntu for the checks, Flutter and Android, `macos-latest` for the iOS build. The
repo is public, so these minutes are free. CI runs on pull requests and manual
runs only, not again on a merge to `main`. Superseded runs cancel all jobs,
including macOS builds.

## Local checks

```sh
python3 -m unittest discover -s scripts/ci -p 'test_*.py'
flutter analyze
flutter test
```

The routing tests include real Git histories, native-file moves, complete
multi-commit PR diffs and failed/cancelled/skipped selected jobs. Check the
workflow summary to see which jobs were selected for a particular diff.

## Before and after

The last PR before this change spent 121 seconds running Flutter tests and
19 seconds analyzing, followed by 493 seconds building/testing Android. The
separate iOS job spent 376 seconds compiling. Normal Dart changes now finish
after the Flutter job; native builds run when their inputs change. GitHub runner
queueing and cold dependency caches can still affect the wall time.

The separated Flutter job completed in **2m50s** in the
[full workflow validation](https://github.com/safini-team/safini_mobile/actions/runs/39253150440).
That run also exercised both native jobs because workflow changes select all checks.
