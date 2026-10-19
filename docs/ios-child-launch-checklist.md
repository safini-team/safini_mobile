# iPhone child campaign launch checklist

Last audited: **2026-10-19**. Base: `50c90f2` (latest fetched `origin/main`).
Drafts: [standalone authorization, sync and offline hardening](https://github.com/safini-team/safini_mobile/pull/197);
[branded shields and bundle validation](https://github.com/safini-team/safini_mobile/pull/198), stacked on the first draft.

Decision: **iPhone child launch is blocked**. Keep the release gate in
`lib/core/config/platform_support.dart`. The debug preview flag cannot enable
child mode in profile/release. No merge, deployment, store submission or
production configuration change is part of this work.

## Current Linear scope

| Issue | Current status and code evidence | Remaining evidence |
| --- | --- | --- |
| [SAF-259](https://linear.app/safini-team/issue/SAF-259) | Todo. Release gate is present in role selection, intro and child route. | Signed child iPhone validation below; no qualifying recording attached to the issue. |
| [SAF-154](https://linear.app/safini-team/issue/SAF-154) | Done. Old “nothing sent” description is stale. Child cubit uploads an explicit six-field operational allowlist; parent Limits reads status. | Authenticated endpoint access control, both parent platforms and actual-device status delivery. |
| [SAF-156](https://linear.app/safini-team/issue/SAF-156) | Done. Old iOS no-op description is stale. Policy fetch, local per-rule token linking, daily monitor and named Managed Settings store exist. | Real shields, threshold timing, relaunch/reboot and overnight proof. |
| [SAF-155](https://linear.app/safini-team/issue/SAF-155) | Todo. Monitor, App Group and system shields already exist. Branded configuration/action extensions are now prepared in the stacked draft. | Signed-device appearance/action validation and distribution grants for the new targets. |

## Fixes prepared in this workspace

- Authorization requests Apple’s standalone `.individual` role. Setup/error copy
  in EN/RU/UZ/KY/KK no longer requires Apple Family Sharing. The device user can
  revoke authorization or remove Safini; this is not tamper-resistant supervision.
- Redemption requires a complete, current successful sync. Cached protection
  remains usable offline, but a failed preflight cannot spend coins against stale
  rules. Successful redemption followed by failed sync retries policy retrieval
  without repeating the purchase.
- Native installed-rule metadata restores the child setup state after a cold
  offline start. Apple selections and detailed usage never enter that metadata.
- The child can report its actual native state even if policy retrieval or
  installation fails. A native observation failure never uploads an old snapshot
  with a new server timestamp. Partial app linking reports monitoring as incomplete.
- The child gate rejects an offline profile cached for another authenticated
  user and exposes retry if profile retrieval throws.
- The parent always sees the last iOS monitoring observation and timestamp.
  Refresh failures label the report as unverified. It is not a live attestation.
- ShieldConfiguration and ShieldAction are embedded as separate native targets.
  EN/RU/UZ/KY/KK copy uses the Pine & Sand palette; Close closes the restricted app
  without granting time or changing shields. No App Group or network bridge is
  added to either extension.
- Threshold callbacks persist independent event keys, preventing an overlapping
  base/bonus callback from replacing another threshold. Old-format reached
  thresholds remain effective during an upgrade. Family-day scoping preserves
  state across process recreation and resets the next day's budget.

## Automated and simulator evidence

| Check | Result | Evidence / limitation |
| --- | --- | --- |
| Swift policy baseline and regression suite | PASS: 11 tests | `swift test --scratch-path /private/tmp/safini-ios-child-validation/swift-build`; expiry at Bishkek midnight, zero cap, manual/global precedence, earned extension, independent callbacks, restart persistence, legacy data, removing rules and overflow. This tests native policy logic, not Apple callback delivery. |
| Focused Flutter suite | PASS: 44 tests at first run | Setup EN/RU/UZ/KY/KK with large text, standalone authorization rejection, pairing watch, token allowlist, offline sync, account changes, parent status, redemption guards. More regression cases added for the full run. |
| Full Flutter suite | PASS: 942 passed, 1 skipped after standalone authorization and all-five-locale updates | Log: `/private/tmp/safini-ios-child-validation/flutter-standalone-full.log`. |
| Flutter analysis | PASS after standalone and five-locale changes | `flutter-analyze-standalone.log`: no issues. Local Flutter 3.47.0 / Dart 3.13.0; CI pins Flutter 3.47.1. |
| Public API route/schema check | PASS | Live OpenAPI 0.1.3 exposes policy GET and status GET/PUT. Status rejects additional properties and accepts authorization/counts/shield/monitoring fields. This does not establish runtime authorization or a successful authenticated request. |
| Unsigned native/app compilation | PASS: simulator debug preview and arm64 hardware release, app + all four extensions | Xcode 27.0; dedicated DerivedData and `build/ios-child-validation`. Final logs: `xcode-final-preview.log` and `xcode-standalone-release.log`. Release has no preview define and retains the gate. |
| Native iOS XCTest | PASS: 3 tests on the 14 Pro Max simulator | Event encoding/invalid events, invalid policy leaves installed policy unchanged, embedded extensions have matching versions. Result bundle: `/private/tmp/safini-ios-child-validation/native-ios-tests.xcresult`. |
| Built bundle validator | PASS on simulator and hardware-release products | All five bundle IDs, extension points, versions and all five shield locales match in the final products. Signature XML parser checked on a local ad-hoc copy; `--distribution` correctly rejects the unsigned hardware build. Actual distribution profiles remain unverified. |
| UI on iPhone 14 Pro Max simulator | PARTIAL: preview child entry and invite/role entry observed; no completed pairing or authorized Screen Time result | User supplied `4E941E3B-D8DA-40EB-A30C-E032EDD62FFD`, iOS 26.5, Apple Account signed in. Apple sign-in returns error 1000 on the unsigned build. A local ad-hoc copy was rejected at launch; the working preview was reinstalled without resetting data. No authenticated child identity is claimed from the entry screens. |
| Dedicated blank child simulator | Created | Device set `/private/tmp/safini-ios-child-validation/simulators`, device `CBC23245-D6B1-4535-A5A9-8B607B59AA7D`. No existing simulator reset. |
| Parent simulator sign-in | BLOCKED: README parent demo login rejected | New dedicated `Safini Campaign Parent QA`, `D4D0CCD0-120A-48A8-A71B-4C7AFD2D82C3`, iPhone 17e / iOS 26.5. Preview installed/launched, existing-account email sign-in exercised. Two submissions returned “Invalid login credentials”; both fields were visibly verified before the second. User explicitly authorized README credentials. Parent mode, authenticated status and pairing remain unverified; user sign-in or updated QA instructions are required. No password reset or account/pairing change performed. |
| Android parent build / emulator | Build PASS; parent journey unverified | Java 17, isolated Gradle output: `android-parent-build.log`, `android-build/app/outputs/apk/debug/app-debug.apk`. Task AVD `SafiniCampaignParentQA_01a1546c` booted as `emulator-5588`; stopped only that emulator after latency/memory pressure. User approved switching parent QA to another iPhone simulator. No Android enforcement changes. |
| Draft CI | PASS on #197 at `bfa61bf` | PR checks, Flutter analysis/tests, Android build/policy tests and iOS build/policy tests all green. #198 requires its final pushed revision to be checked separately. |
| Physical child iPhone | Unavailable for this run | A personal iPhone is connected, but is not designated for child-account QA. User requested simulators first. No install, account change or reset on that phone. |

Local logs live under `/private/tmp/safini-ios-child-validation`; preserve
selected evidence before temporary storage is cleaned. Existing `pubspec.yaml`
version bump and untracked SwiftPM resolution files are excluded from the PR.
The full Flutter suite regenerated tracked/untracked screenshots in `artifacts/`
and `docs/pr-screenshots/`; they are left unstaged and excluded after automatic
approval review rejected discarding their changes.

## Signed physical iPhone matrix (standalone authorization; all unchecked)

The current release gate prevents the stock release child journey. First run
this matrix on a signed physical-device debug preview with
`--dart-define=IOS_CHILD_MODE_PREVIEW=true`. Physical results may justify a
separate gate-removal candidate; repeat the journey on that signed release
candidate before release approval. No simulator-only gate-removal is acceptable.

Use the designated Safini demo accounts and the device user’s Apple Account.
Safini now requests `.individual` authorization; Apple Family Sharing and a
child Apple Account are not prerequisites. Record app commit, version, build,
iOS version, model, Safini family timezone, parent platform and test times.
Run the journey with iPhone and Android Safini parents where available. The
device user can revoke access, remove Safini or sign out of iCloud: this mode
does not provide Apple’s child-authorization removal protection.

| Required check | Exact missing evidence / expected result |
| --- | --- |
| Pairing | New invite claimed by intended child; parent connection appears; expired/used invite rejected; cold restart keeps correct child. Screenshots on both devices, redacting codes/account details. |
| Authorization | Device-user `.individual` authorization with a standalone Apple Account; deny, cancel and revoke paths; rejection shows an actionable error with no automatic role change. Record Apple approval and subsequent parent status. Verify revocation/removal is possible and never advertise removal protection. |
| App selection | One installed matching app per rule; reject empty, category, website and duplicate app; all links complete; cannot edit saved links while authorized. Recording of picker plus mapped rule rows. |
| Parent rules | Block and unblock with minutes remaining; change/lower/remove per-app cap; remove all rules; add a new unmapped rule shows setup attention. Record parent save, child foreground sync, target app shield/release and parent observation. |
| Daily and aggregate limits | Low per-app cap, zero-minute cap and global cap; global/manual blocks override a bonus; unselected apps are outside coverage. Record measured target-app use and extension-delivered shield with Safini force-quit. |
| Earn and redeem | Complete task, Safini parent approval, coin balance, one ledger redemption, native extended threshold and re-shield. Force post-purchase sync failure, retry syncing and prove only one debit/grant. Redact raw API/auth data. |
| Status on both parent platforms | Approved/denied/revoked, partial/full mapping and monitoring failures reach the correct child; last-observation timestamp advances; stale/offline reports never imply current protection. No fake iOS app-usage zeros. |
| Offline | Download rules, disconnect child network, force-quit/reopen; cached shields and limits continue; purchase cannot proceed; parent change waits until child reconnects and opens Safini. Record reconnect and recovery. |
| Termination and reboot | Cross a threshold with Safini killed, reboot the dedicated child phone, then verify shield and daily usage accounting without first opening Safini. No duplicate daily allowance. Record before/after and reboot time. |
| Midnight and timezone | Stay offline across actual midnight in the configured family timezone, with Safini closed. Yesterday's bonus expires; normal base cap resets; zero-base app blocks again; manual blocks remain. Repeat when phone timezone differs; include a DST family timezone. No simulator clock change counts as proof. |
| Sign-out / account swap | Sign-out preserves existing restrictions. Another child cannot inherit mappings while authorized. Device-user revocation permits a clean reauthorization/relink. Record state before and after. |
| Privacy | Inspect authenticated QA request bodies for policy/status/redemption. Status contains only six allowed fields; no Apple tokens, selections or usage-report data in API, logs or analytics. Do not upload raw tokens as evidence. |
| Reports / shields | Today and seven-day reports render locally. Verify shield appearance and every button on an actual blocked app in EN/RU/UZ/KY/KK; buttons must never clear restrictions. |

## Human actions before a gate-removal PR

- [ ] Sign the dedicated parent simulator into the designated QA parent account,
  or provide updated QA login instructions privately. The README login is rejected.
  Then validate Safini pairing without moving an existing child’s device binding.
- [ ] Provide a dedicated physical iPhone with a standalone Apple Account and both
  Safini parent platforms. Use the designated demo accounts without re-claiming
  another device’s pairing; no iCloud family relationship is required.
- [ ] Verify Family Controls **distribution** approval and matching signed
  provisioning for Runner, ScreenTimeMonitor, ScreenTimeReport, ShieldConfiguration and ShieldAction. Verify App
  Group `group.com.safini.app` only on Runner and monitor; report has no App Group.
  Inspect the final signed app and every embedded extension, not just source
  entitlements. The two new shield targets require their own approval/profiles.
- [ ] Verify policy, status and redemption with the designated Safini test accounts.
  Apple family-to-family and child/guardian authorization are outside this
  standalone validation plan. No backend deployment is performed by this task.
- [ ] Attach dated recordings/results for every physical row to SAF-259 and link
  the exact signed build. Obtain release-owner approval of remaining limitations.
- [ ] Only after those results pass, prepare a separate reviewed gate-removal
  change and rerun signed-release validation. The present work keeps the gate.
- [ ] Campaign owner scopes messaging to verified combinations. iPhone parent
  with Android child is already a distinct path; a campaign promising iPhone child
  enforcement must wait. New rules require the child to open Safini; detailed
  iOS usage stays on the child; quotas apply per device to linked applications.

Apple references: [standalone authorization](https://developer.apple.com/documentation/familycontrols/authorizationcenter/requestauthorization(for:)),
[past-activity accounting](https://developer.apple.com/documentation/deviceactivity/deviceactivityevent),
[Individual authorization limitations](https://developer.apple.com/videos/play/wwdc2022/110336/).

## Reproduce the native checks

```sh
swift test --scratch-path /private/tmp/safini-ios-child-validation/swift-build
xcodebuild -workspace ios/Runner.xcworkspace -scheme Runner -configuration Debug \
  -sdk iphonesimulator -destination "platform=iOS Simulator,id=YOUR_DEDICATED_SIMULATOR" \
  -derivedDataPath /private/tmp/safini-ios-child-validation/derived-preview \
  -parallel-testing-enabled NO FLUTTER_BUILD_DIR=build/ios-child-validation \
  CODE_SIGNING_ALLOWED=NO test
python3 scripts/ios/check_screen_time_bundle.py /path/to/exported/Runner.app --distribution
```

The bundle checker only reads the artifact. A passing result does not substitute
for the physical-device matrix above. Simulator testing must use a dedicated
device; never use `simctl erase all`, `shutdown all` or reset an existing device.
