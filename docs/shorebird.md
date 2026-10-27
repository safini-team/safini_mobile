# Shorebird code push

Tracking issue: [SAF-325](https://linear.app/safini-team/issue/SAF-325).
Console: <https://console.shorebird.dev> (org `safini.coder@gmail.com`, Free plan).

Shorebird lets us push a **Dart-only fix** to an app that is already installed
from Play or the App Store, without a store review. It does **not** replace store
releases. It shortens the gap between "prod is broken" and "users have the fix"
from days to under an hour.

---

## 1. How it works

```
          store build                                  over the air
 ┌──────────────────────────────┐            ┌──────────────────────────────┐
 │ make release-android/ios     │            │ make patch-android/ios       │
 │  = shorebird release         │            │  = shorebird patch           │
 │  → .aab/.ipa  → Play / ASC   │            │  → Dart diff vs the release  │
 │  → baseline uploaded to SB   │            │  → uploaded to a TRACK       │
 │  → git tag v1.0.9+34         │            │    (staging → stable)        │
 └──────────────┬───────────────┘            └──────────────┬───────────────┘
                │ users install from store                  │
                ▼                                           ▼
        device runs 1.0.9+34  ── app launch: check for patch ─► download in background
                                                             ── NEXT launch: runs patch N
```

* **Release** = one store build (`version+build`, e.g. `1.0.9+34`). Shorebird
  keeps its compiled Dart as the baseline. Plain `flutter build` output has no
  baseline, so **only builds made with `shorebird release` can ever be patched.**
* **Patch** = the difference between the release's Dart code and your current
  Dart code, built with the **same Flutter version as the release**. Patches are
  numbered per release (`1.0.9+34` patch 1, 2, 3 …).
* **Patches replace each other, they don't stack.** Patch 3 is the whole Dart app
  as of patch 3. If patch 3 is built from code that lacks patch 2's fix, the
  fix disappears for everyone.
* **Delivery:** by default the app checks on launch, downloads in the background
  and runs the patch on the **next cold start**. Users who rarely kill the app
  pick it up later.
* **Tracks:** a patch goes to a track. Devices listen to `stable` by default. We
  publish to `staging` first, verify with `shorebird preview`, then promote.
* **Rollback:** a rolled-back patch is deleted on the device's next update check,
  and the app goes back to the previous patch (or the base release) on the next launch.
* **iOS:** changed functions run in Shorebird's interpreter (App Store rules),
  unchanged code stays AOT. Fine for fixes, but a patch is not the place for a
  hot loop rewrite.

## 2. What we can and cannot patch in Safini

| Change | Patch? | Why / what to do |
| --- | --- | --- |
| Dart under `lib/` (blocs, UI, API models, routing, Time Coins logic) | ✅ | the main use case |
| Strings: `.arb` → regenerated `lib/core/translation/generated` | ✅ | it's Dart after `make generate` |
| `lib/core/version_gate/*` logic | ✅ | Dart |
| Dart-only package bump (no native code) | ⚠️ | `SB_ALLOW_DEPS=1`, only after checking the package has no `android/`/`ios/` |
| New/updated **plugin** (anything with native code: firebase, google_sign_in, record, in_app_update…) | ❌ | store release |
| `ios/` — Runner, **ScreenTimeMonitor / ScreenTimeReport / ScreenTimeShared** extensions, Info.plist, entitlements, Podfile | ❌ | store release |
| `android/` — Kotlin, manifest, Gradle, permissions | ❌ | store release |
| `assets/` — images, icons, mascot, **`assets/env/app.env`** | ❌ | asset patching isn't supported. Config that must change OTA should come from the backend, not `app.env` |
| Flutter SDK upgrade | ❌ | a patch always uses the release's Flutter |

`make patch-*` runs `scripts/shorebird_guard.py`, which refuses native, asset and
dependency changes before building. Shorebird blocks them as well, but only after a
full build. **Never pass `--allow-native-diffs` / `--allow-asset-diffs`**: the
patch would install and then crash or misbehave against the old binary.

## 3. Versioning rules (read before your first release)

Our store version rules (`make version`, android/DEPLOY.md) stay the same.
Shorebird adds these:

1. **Every store upload is a `shorebird release`.** Use `make release-android` /
   `release-ios` / `release` (`make build-*` now run the same targets). A build
   made with plain Flutter can never receive a patch: 1.1.5 shipped that way.
2. **Release version = `pubspec.yaml` `version:`** (`1.0.9+34`). Shorebird reads it
   from the build, so there's nothing extra to keep in sync.
3. **A patch never changes the version.** No `bump-*` for a patch. Users on
   `1.0.9+34` stay on `1.0.9+34`, with patch N on top. If you bump, the
   patch targets a release that doesn't exist.
4. **Never re-release a version.** If a store upload is rejected or rebuilt, bump the
   build number. The guard refuses a version that already has a `v<version>` tag.
5. **Every release is tagged `v<version>`** (e.g. `v1.0.9+34`) on the exact commit
   that was built. `make release-*` creates the tag. **Push it.** The tag is the only
   reliable way to rebuild that release's source for a patch.
6. **Patches are built from `hotfix/<version>`, never from `main`/`dev`.** `main`
   moves on (features, native changes, new assets). Patching from it ships
   unreviewed features OTA, or fails on native diffs.
7. **Fix on `main` first, then cherry-pick** into `hotfix/<version>`. Otherwise the
   next store release brings the bug back.
8. **Patches replace each other.** Keep using the same `hotfix/<version>` branch
   for patch 2, 3 …, so each new patch contains all earlier fixes.
9. **One patch targets one release.** If users are split across `+33` and `+34`,
   each needs its own hotfix branch and patch. Check the console for which releases
   still have real installs, and patch only those.
10. **Both platforms share a version but get separate patches.** Patch numbers can
    differ between Android and iOS. Always read the number the CLI prints or the
    console shows before promoting or rolling back.
11. **Flutter version is pinned:** `SB_FLUTTER_VERSION` in the Makefile must equal
    `VERSION` in `.github/actions/flutter/action.yml` (the guard checks). Upgrade
    Flutter only through a store release, and change both values in the same PR.
12. **Build flags must stay identical between release and patch.** We use none
    today (no `--dart-define`, no `--obfuscate`). If you add one, add it to both the
    release and patch targets.

## 4. Workflows

### 4.1 Store release (`make build-*` is the same thing)

```bash
git switch main && git pull
make release              # or release-android / release-ios
# guard → bump-build → shorebird release → commit "Release X" + tag vX
git push origin v1.0.9+34 # REQUIRED: the patch source
# then push / PR the bump commit as usual, upload build/ artifacts to the stores
```

If one platform failed after the other succeeded, fix the problem and finish
the same version: `NO_BUMP=1 make release-ios`.

### 4.2 Hotfix patch (production incident)

```bash
# 0. fix merged on main (PR + CI as usual): commit abc123
make hotfix-start RELEASE=1.0.9+34      # hotfix/1.0.9+34 from tag v1.0.9+34
git cherry-pick abc123
make patch RELEASE=1.0.9+34             # guard + patch both platforms → staging
                                        # (or patch-android / patch-ios)
make patch-preview-android RELEASE=1.0.9+34   # real device, staging patch
make patch-preview-ios RELEASE=1.0.9+34
# verify the fix: cold start twice, smoke test the key flows (§5)
make patch-promote RELEASE=1.0.9+34 PATCH=1   # staging → stable = all users
git push origin hotfix/1.0.9+34
```

### 4.3 Something went wrong after promoting

```bash
make patch-rollback RELEASE=1.0.9+34 PATCH=1
```

Devices drop the patch on their next check and run the previous patch (or base
release) on the next launch. Then fix forward with a new patch from the same branch.

### 4.4 Must every user get the fix (security, data loss)?

A patch can't guarantee that. A device that's offline or never restarts stays
unpatched, and the backend sees the same `1.0.9+34` either way. In that case
ship a store release and raise the server-side minimum in our **version gate**
(`lib/core/version_gate`, hard tier → `in_app_update` immediate on Android, store
link on iOS). Shorebird and the version gate work together: Shorebird is fast,
the version gate is guaranteed.

## 5. Checklist before publishing a patch

- [ ] The fix is merged on `main`, and the patch is built from `hotfix/<version>` (guard enforces this)
- [ ] `RELEASE=` is the exact store version users run (check the console's release list)
- [ ] The guard reports no native / asset / dependency changes
- [ ] The commit list the guard prints contains **only** the fix (plus earlier patches)
- [ ] The patch works with the **current production backend** (`api.safini.fun`): no API contract the old binary can't handle
- [ ] Published to `staging` (default `TRACK`), not `stable`
- [ ] Previewed on a real Android **and** iOS device, with two cold starts
- [ ] Smoke test: parent login (Google / Apple), kid profile, Time Coins balance, screen-time blocking still enforced, push notification arrives
- [ ] Promote, watch the console install numbers and crash reports for an hour, keep the rollback command ready
- [ ] `git push origin hotfix/<version>`, and note the patch number in the Linear issue

## 6. Store policy, quota, cost

* **Policy:** Apple's rules (App Review Guideline 2.5.2 and the developer agreement) and
  Google Play allow interpreted code updates that don't change the app's primary purpose. **Use patches for
  fixes, not to ship new features or screens past review.** New features go through a store release.
* **Quota:** the Free plan includes **5,000 patch installs / month**. One device
  downloading one patch is one install, and staging previews and rollback downgrades count too.
  Before the school rollout, compare MAU × expected patches per month and move to
  **Pro ($20/mo, 50,000 installs, $1 per extra 2,500)** if needed. Pricing changes,
  so check <https://shorebird.dev/pricing>.

## 7. One-time setup (SAF-325)

1. Install the CLI and log in: `shorebird login` → `make sb-doctor`.
2. **Confirm Flutter 3.47.1 appears in `shorebird flutter versions list`.** If it
   doesn't (Shorebird recommends the newest patch release, 3.47.7), move CI and
   `SB_FLUTTER_VERSION` to a supported version together, in one PR.
3. `shorebird init` on a branch → it creates `shorebird.yaml` (`app_id`, not a
   secret), adds it to `flutter: assets:` in `pubspec.yaml`, and may touch
   `AndroidManifest.xml` (INTERNET permission). Review the diff and commit it. This is a native/asset
   change, so it ships with the next store release.
4. Keep `auto_update: true` (the default) for now: check on launch, apply on next
   launch, stable track. Staging is tested with `shorebird preview`, so no in-app
   track switching is needed.
5. Optional, recommended: add `shorebird_code_push` (2.x) and log
   `ShorebirdUpdater().readCurrentPatch()` (patch number) with analytics / crash
   reports and on the Settings "Safini 1.0.9 (34)" line, e.g. `1.0.9 (34) · p2`. Don't
   `await` it during startup, because a slow network would hold the splash.
6. CI (later): `shorebird login:ci` → repo secret `SHOREBIRD_TOKEN`, plus a manual
   `workflow_dispatch` patch workflow using `shorebirdtech/setup-shorebird@v1`.
   Android patching in CI needs the release keystore on the runner. Also make the
   `version-guard` job skip `hotfix/*` branches, since their version is intentionally
   behind `main`.
7. First real release with `make release`, then a throwaway string patch to
   `staging` → preview → promote → rollback, so the whole loop has been
   exercised once before we need it in an incident.

## 8. Make commands

| Command | What it does |
| --- | --- |
| `make sb-doctor` | `shorebird doctor` + supported Flutter versions |
| `make release-android` / `release-ios` / `release` | preflight → `bump-build` → `shorebird release` → commit + tag `v<version>` |
| `NO_BUMP=1 make release-ios` | finish a half-done release on the same version |
| `make hotfix-start RELEASE=x` | `hotfix/x` from tag `vx` (or switch to it if it exists) |
| `make patch-android` / `patch-ios` / `patch RELEASE=x [TRACK=staging]` | preflight → `shorebird patch` |
| `make patch-preview-android` / `-ios RELEASE=x [TRACK=staging]` | install release + track's patch on a device |
| `make patch-promote RELEASE=x PATCH=n` | staging → stable |
| `make patch-rollback RELEASE=x PATCH=n` | pull a patch |

`RELEASE` defaults to the version in `pubspec.yaml`, which is right on a hotfix
branch. On `main`, always pass it explicitly. `make build-*` are aliases of
`release-*`. For a local, non-store build use `make build-ios-plain` /
`build-android-plain`: **not patchable**, never upload them.

## Sources

* Shorebird docs: [release](https://docs.shorebird.dev/code-push/release/),
  [patch](https://docs.shorebird.dev/code-push/patch/),
  [tracks](https://docs.shorebird.dev/code-push/tracks/),
  [rollback](https://docs.shorebird.dev/code-push/rollback/),
  [preview](https://docs.shorebird.dev/code-push/preview/),
  [Flutter versions](https://docs.shorebird.dev/getting-started/flutter-version/),
  [development workflow](https://docs.shorebird.dev/code-push/guides/development-workflow/),
  [GitHub Actions](https://docs.shorebird.dev/ci/github/)
* [`shorebird_code_push` on pub.dev](https://pub.dev/packages/shorebird_code_push)
* [Pricing](https://shorebird.dev/pricing)
