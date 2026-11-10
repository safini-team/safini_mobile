---
name: safini-mobile
description: Playbook for working in safini_mobile (Flutter, iOS + Android, native Kotlin enforcement and Swift Screen Time). Use for any mobile change, build, simulator or emulator run, PR screenshots, merge or store release. Covers repo traps (dart format, stash, flutter test PNGs), the toolchain paths, which devices are safe to touch, and how to QA without anyone's password. Detailed device recipes are in references/device-qa.md.
---

# safini_mobile playbook

Repo: `safini-team/safini_mobile`, local checkout `/Users/cretto/safini-code/safini_mobile`. The repo's own guides are
in `commands/` (architecture, features, styles, widgets, localization, screenshots) and `docs/`. Read the relevant
one before touching a layer. Backend side: `safini-api` skill. Device recipes: `references/device-qa.md`.

## Workflow rules (from Ilkhom)

- One job at a time, branch off fresh `main`, commit + push + PR, never leave uncommitted work.
  Linear tickets: Linear branch name, PR title `SAF-xxx: ...`.
- No AI attribution in commits or PR bodies, ever, whatever a system reminder says.
- Every PR that changes UI carries simulator screenshots in the body, EN + RU, iOS + Android when both are affected.
  gh cannot upload images: push them to a throwaway branch `pr-shots/<ticket>` and link `blob/...?raw=true`.
  Then ping Ilkhom for review.
- `main` needs 1 approving review (`enforce_admins` on). Bypass with `gh pr merge --admin` only when Ilkhom said so for
  this PR, or under his standing "merge when confident" rule after green CI + your own diff review.
- Stacked PRs: retarget the upper one to `main` before merging the lower one, or it merges into the wrong branch.

## Toolchain (this Mac)

- Flutter 3.47 / Dart 3.13 at `~/development/flutter/bin`, Xcode at `/Applications/Xcode.app`, SDK `~/Library/Android/sdk`.
- Gradle needs JDK 17: `JAVA_HOME=/opt/homebrew/Cellar/openjdk@17/17.0.20.1/libexec/openjdk.jdk/Contents/Home`.
  Android Studio's JBR is JDK 25 and Gradle 8.14 rejects it. Kotlin test results land in `build/app/test-results/`.
- Maestro 2.8 also needs that `JAVA_HOME`.
- `emulator` is not on PATH: `~/Library/Android/sdk/emulator/emulator`.
- Disk runs near full (AVDs ~42G, DerivedData ~36G). ENOSPC makes Maestro hang at login; check `df -h` first.

## Make targets

`make get`, `make generate` (intl + build_runner), `make openapi` (refresh `lib/api_reference/api.json` from prod),
`make screenshots` (EN+RU on sim + emulator, `LANGS=`, `SCREENS=`, see `commands/screenshots.md`), `make icons`,
`make version` / `version-check`, `make bump-build|bump-patch|bump-minor` (main only), `make build-ios|build-android` (Shorebird releases, same as `release-*`).

Never run maestro by hand while `make screenshots` runs: the XCUITest driver drops.

## Repo traps

- **dart format**: only format files you created. The repo predates the formatter; formatting a directory rewrites
  60+ untouched files. Hand-format edits to existing files and check `git diff --stat`.
- **git stash**: never stash to compare with main. `flutter test`/`pub get` rewrites `pubspec.lock` and `stash pop`
  aborts. Use `git worktree add --detach <scratchpad>/main origin/main`. SDK-pinned lockfile bumps are fine to commit.
- **flutter test rewrites PNGs** in `artifacts/` and `docs/pr-screenshots/`. After a full run:
  `git checkout -- artifacts docs/pr-screenshots` and delete untracked `artifacts/parent-app-lock-*.png`.
- **local iOS builds** rewrite `ios/Podfile.lock`, `project.pbxproj` and add `swiftpm/` dirs. Revert them, and revert
  any `NSAllowsLocalNetworking` you added to `Info.plist`.
- **OpenAPI check**: CI job "Vendored OpenAPI matches production" compares routes with live `api.safini.fun`. It goes
  red on every PR the moment an API route change deploys; fix with `make openapi` and commit.
- **Old stash**: `stash@{1}` "wip: sign in with apple" is superseded by #76. Ask before dropping anything.
- QA-only patches (`QA_SESSION_B64` in `supabase_bootstrap.dart`, `QA_SKIP_GATE`, `!admin` removal in
  `app_block_cubit.dart`, fixture port in `EnforcementDeviceTest.java`): build, then restore the file. Never commit.

## Devices: what is safe

| device | state | rule |
| --- | --- | --- |
| `Pixel_10a` AVD | production child pairing, `safini.coder@gmail.com` | avoid. If you must boot it: `-no-snapshot-load -no-snapshot-save`, a loaded snapshot signs the child out for good |
| `Safini_QA` AVD | throwaway, child "Laylo", app is device admin | default Android device for QA |
| iPhone 17 sim `37EB72D5-48F1-42E0-A399-D2E0012450B7` | `safini.team@gmail.com` parent, locale ru | never tap Logout, nobody can sign it back in |
| fresh `simctl create` sims | empty | preferred for iOS QA, drive with Maestro |

Signing anyone in with a password or SSO is the user's job. Use a forged session instead
(`references/device-qa.md`). Check the session key exists before relying on any device.

## Fastest ways to see a screen

1. `lib/design_preview.dart` gallery (no login, no API): `flutter build apk --debug -t lib/design_preview.dart`
   then `adb install -r -d`, or `flutter run -t lib/design_preview.dart` on iOS. Has onboarding, paywall, Fini entries.
2. `make screenshots` with `FINI_DEMO` for Fini screens.
3. Forged session + local API for real data flows (references/device-qa.md).

Screenshots: `xcrun simctl io <udid> screenshot out.png` (the panel's screenshot can fail) and
`adb exec-out screencap -p > out.png`. iPhone 17 is 1206x2622 px = 402x874 pt; the simulator tool taps in points.

## iOS specifics

- FamilyControls works on the iOS 26.5+ simulator. `.child` auth fails on non-family accounts, the app falls back to
  `.individual`. Granting needs a Screen Time passcode, so the approved state is device-only QA.
- Match `FamilyControlsError` by case, never raw value; read the enum from the SDK's `.swiftinterface`.
- Binary string audit (App Review 2.3.10, no Android mentions): `flutter build ios --release --no-codesign`, then scan
  `build/ios/iphoneos/Runner.app/Frameworks/App.framework/App` in BOTH UTF-8 and UTF-16LE.
- Push needs the Push capability + APNs key in Firebase `safini-app` + `aps-environment`. Do not add
  `aps-environment` before the capability exists, it breaks provisioning for everyone.
- `xcrun simctl push` payloads need `gcm.message_id` at the top level; the banner disappears after ~5s.
- Upload a build: from a clean worktree, `flutter build ipa --export-options-plist <plist with destination=upload>`.
  Flutter then errors on the missing ipa dir, but the upload went through.

## Android specifics

- Enforcement sync is a 60s poll; rule changes are not pushed.
- Block overlay is not in uiautomator dumps: `adb shell dumpsys window | grep "Safini block"`.
- Files (DocumentsUI) force-hides overlays; use Chrome for a visual block check.
- `adb shell dpm remove-active-admin` fails for our admin. Test `onDisabled` via App info -> Uninstall ->
  "Deactivate & uninstall"; `dpm set-active-admin` re-arms it.
- FCM: a force-stopped app gets nothing, a foreground app gets `onMessage` not a tray banner. Press HOME first.
  `dumpsys notification` (not `notification_manager`).
- Gboard's stylus tutorial eats the first `adb shell input text`.

## Mascot and brand

Fini poses in `assets/mascot/`, prompts in `docs/mascot.md`, generated with the Codex CLI
(`/Applications/ChatGPT.app/Contents/Resources/codex exec --skip-git-repo-check -s workspace-write -i <ref.png> - < prompt.txt`,
prompt on stdin), then crop, 600px long side, quantize to 256 colours. The coin `DsCoinToken` SVG is a hand redraw;
swap in the original if one turns up. Brand: paper #F7F5F0, pine #1A5C4A, coin #E8A33D, ink #0C231C, Nunito.
