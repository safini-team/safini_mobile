# iPhone child campaign launch checklist

Audited **2026-10-19** against `50c90f2`; final code candidate `7698e02`.
Drafts: [standalone authorization and sync](https://github.com/safini-team/safini_mobile/pull/197),
[branded shields](https://github.com/safini-team/safini_mobile/pull/198), and
[iPhone parent catalog and campaign evidence](https://github.com/safini-team/safini_mobile/pull/202), stacked in that order.

**Launch decision: BLOCKED.** Keep `lib/core/config/platform_support.dart` gated.
The preview flag only works in debug. Simulator results cannot authorize gate
removal. No merge, deployment, store submission or production configuration
change is included in these drafts.

## Linear reconciliation

| Issue | Current implementation / issue status | Remaining release evidence |
| --- | --- | --- |
| [SAF-259](https://linear.app/safini-team/issue/SAF-259) | Todo. Release child entry remains gated in role selection, intro and child routing. | Signed physical child-iPhone matrix below; no qualifying recording was attached at audit. |
| [SAF-154](https://linear.app/safini-team/issue/SAF-154) | Done. Old “nothing sent” description is stale: native status upload and parent display already exist (PR #83). This work hardens freshness and failed-refresh feedback. | Both parent platforms with a signed child; endpoint access controls and failure/revocation observations. |
| [SAF-156](https://linear.app/safini-team/issue/SAF-156) | Done. Old iOS no-op description is stale: policy mapping, monitor and Managed Settings store already exist (PR #83). This work hardens persistence and fixes the unreachable iPhone parent rule picker. | Actual shields, thresholds, offline/reboot/midnight behavior and earned extensions. |
| [SAF-155](https://linear.app/safini-team/issue/SAF-155) | Todo. Monitor/App Group/system shields already exist. New ShieldConfiguration and ShieldAction targets complete the remaining implementation scope. | Signed-device appearance/actions and distribution grants for both new targets. |

## Fixes prepared

- Request standalone `.individual` authorization. EN/RU/UZ/KY/KK setup/error copy
  no longer requires Apple Family Sharing or a child Apple Account. The device
  user can revoke access or remove Safini; uninstall resistance is not promised.
- Require current successful policy/native preflight before redemption. A
  successful purchase followed by failed sync retries syncing without another
  debit. Installed safe rule metadata restores setup after offline reopening.
- Bind cached profiles and native state to the authenticated child. Profile
  failures expose retry. Failed native observation cannot refresh an old parent
  report's timestamp; status upload uses an explicit six-field allowlist.
- Always show the last iOS observation/timestamp on the parent and mark a failed
  refresh unverified. Partial app linking does not report complete monitoring.
- Persist native callbacks in independent date/event keys, retaining legacy
  reached thresholds. Native policy tests cover expiry, precedence and overflow.
- Embed branded configuration/action extensions with all five locales. Close
  closes the restricted app without granting time or clearing restrictions.
  Neither new extension has an App Group or networking.
- Give iPhone parents the existing app catalog instead of an installed-app list
  Apple does not expose. Catalog defaults and existing settings are preserved;
  changing the selected child cannot redirect a save. Device report times choose
  the picker when an old Android inventory remains. Android enforcement is unchanged.

## Verified automated results

| Check | Result | Evidence and limits |
| --- | --- | --- |
| Full Flutter suite | **955 passed, 1 skipped** | `flutter-catalog-full.log`; final catalog candidate, all five locales. |
| Flutter analysis | **PASS, no issues** | `catalog-analysis.log`. Local Flutter 3.47.0 / Dart 3.13; CI pins 3.47.1. |
| Catalog/platform regressions | **16 passed** | `catalog-tests.log`: real rule-write path with fake API, catalog defaults, preservation, search, retry, child-switch isolation, timestamp routing, Android picker and large text at 320×568 in five locales. |
| Swift policy tests | **11 passed** | `swift-tests.log`; base/bonus thresholds, Bishkek midnight expiry, zero cap, manual/global precedence, independent callbacks, restart persistence, legacy data, rule removal, overflow. Does not prove Apple delivers callbacks. |
| Native iOS XCTest | **3 passed on designated 14 PM simulator** | `native-ios-tests.xcresult`, `xcode-native-tests.log`: event decoding, invalid policy preserves installed state, embedded extension versions. Native implementation unchanged by catalog follow-up. |
| Native compilation | **PASS** | Debug preview app plus all four extensions: `xcode-final-preview.log`. Final unsigned arm64 release including catalog: `xcode-catalog-release.log`. Version 1.1.2 (38); release has no preview define. |
| Packaging and resources | **PASS** | All five bundle IDs, versions, extension points and shield locales checked on built products. Five native strings/plists lint; both shield sources SDK type-check; Ruby target generator is idempotent. |
| Signing validator negative check | **PASS, rejects unsigned release** | XML entitlement parser checked on a local ad-hoc copy. Actual signed distribution grants/profiles remain unverified. |
| CI | **#197 and #198 PASS** | [#197 at 4ed6fc7](https://github.com/safini-team/safini_mobile/actions/runs/39273105941), [#198 at 18c43de](https://github.com/safini-team/safini_mobile/actions/runs/39273118528). Check #202 for its current revision. |

Local logs/results are under `/private/tmp/safini-ios-child-validation`.
Preserve needed native result bundles before temporary storage is cleaned.

## Verified simulator/API journey

- [x] Real demo parent login on the dedicated Android API 36 emulator
  (`SafiniCampaignParentQA_01a1546c`, `emulator-5588`). Secure storage initialized;
  no PIN overlay; Limits and Family opened. Initial family had zero children.
- [x] Parent onboarding board A created **iOS Campaign QA 1019**, child ID
  `a13cc2db-e4f1-4154-90c1-bce92a61034b`. No existing connection was moved and no
  goal/trial/billing step was run. Initial app-usage GET contained zero rules.
- [x] Demo child email login and invite claim on **Safini Campaign Child Pairing
  QA**, `4B3B552D-7290-43BC-A544-A550855D0F97`, iPhone 14 Pro Max / iOS 26.5.
  The #197/#198 debug preview reached standalone Screen Time setup. Closing and
  relaunching Safini kept pairing and returned to setup without another code.
- [x] Allow Screen Time returned **“Screen Time access could not be granted.
  Try again.”** No Apple approval or token linking occurred. This fresh simulator
  is unsigned and has no Apple Account; the rejection is not a real-device result.
- [x] Android parent received the correct child's iOS status:
  `authorization=notDetermined`, selected counts 0, shields/monitoring false,
  with a fresh server timestamp. The parent warns that limits are not working
  and directs detailed usage viewing to the child's device.
- [x] Live catalog YouTube rule saved at its **45-minute** default. Manual block
  and unblock persisted through the actual parent UI/API. Child foreground sync
  was exercised; native linking/installed enforcement remains unverified.

[Captured parent status/rule screen](ios-child-validation/android-parent-ios-status.png)
and [safe result fields](ios-child-validation/android-parent-results.json).
The QA profile and unblocked YouTube rule remain for continuation; private invite
codes and temporary credential inputs are excluded from evidence and PRs.

The normal Android `lib/main.dart` app was restored after a second passing
parent smoke run using `--keep-app-running`. Parent login and the QA child
survived the package replacement and app relaunch. The earlier return to intro
was test-runner cleanup: Flutter drive normally uninstalls the tested app.
No session-storage change was needed. The dedicated emulator is left in parent
Today, with Android's notification permission choice pending.
[Normal parent app handoff](ios-child-validation/android-parent-normal-ready.png);
`android-parent-handoff.log` records the passing repeat. The restored APK contains
no integration harness or embedded QA credential defines.

Fresh parent iPhone login also accepted the README credentials. The unsigned
preview hit Keychain `-34018` at the parent PIN gate; a separate ad-hoc signing
copy was rejected at launch, then the working preview was restored. No PIN
bypass or source/release entitlement change was added. A physical parent can use
the App Store app for pairing/rules/rewards; record its version. The new parent
catalog/status UI needs a preview build.

## Signed physical child-iPhone matrix — all still unchecked

First use a signed debug preview with `IOS_CHILD_MODE_PREVIEW=true`. Physical
results may justify a separate gate-removal candidate; repeat on that signed
release candidate before release approval. Use the device user's standalone
Apple Account and designated Safini QA accounts. No iCloud Family Sharing group
or guardian/child Apple-account relationship is required.

For every row, record commit, app version/build, signing identity/profile grants,
iPhone model/iOS, Safini family timezone, parent platform/version, exact times,
and dated recordings. Repeat parent operations with iPhone and Android where
available; the existing Android emulator can be the parent. Only move this
task's QA binding when transferring to the designated physical child phone.

| Check | Exact missing evidence / expected result |
| --- | --- |
| Pairing | Physical child claims intended invite; parent connected; expired/used code rejected; cold restart retains correct child. Both screens, codes/account details redacted. Simulator pairing above is partial evidence only. |
| Authorization | Successful `.individual` device-user approval, deny/cancel/revoke/retry on a signed phone, correct parent status. Record that the user can revoke/remove the app; never claim removal protection. |
| App selection | Link one matching installed app per rule. Reject empty/category/website/duplicate selection; all links complete; saved links cannot change while authorized. Picker recording and mapped rows. |
| Parent rules | Add/block/unblock/change/lower/remove per-app caps, remove all rules, add an unmapped rule. Record parent save, child foreground sync, actual shield/release and parent observation on both platforms. |
| Daily/global caps | Low per-app cap, zero cap and aggregate cap; global/manual block overrides bonus; unselected apps stay outside coverage. Timed target-app use and extension shield with Safini force-quit. |
| Earn/redeem | Task completion/parent approval, balance, one ledger redemption, extended threshold and re-shield. Force post-purchase sync failure, retry, prove one debit/grant. No raw auth/Apple token evidence. |
| Parent status | Approved/denied/revoked, partial/full linking and monitor failure reach the right child; timestamps advance; stale/offline observations never imply current protection. No fabricated iOS usage zeros. |
| Offline | Download rules, disconnect child, kill/reopen. Cached shields/limits persist; redemption cannot proceed; parent change waits until reconnect/foreground sync. Record recovery. |
| Termination/reboot | Cross threshold with Safini killed; reboot dedicated phone; verify shield/accounting before opening Safini, without duplicate allowance. Simulator route persistence is not this check. |
| Midnight/timezone | Stay offline across actual family midnight with Safini closed: bonus expires, base resets, zero-base blocks again, manual blocks remain. Repeat with differing phone timezone and a DST family timezone. No simulator clock change counts. |
| Sign-out/account change | Sign-out preserves restrictions; another child cannot inherit authorized mappings. Device-user revocation permits clean relinking. Record before/after. |
| Privacy/access | Verify authenticated policy/status/redemption access restrictions and QA payloads. Only six operational status fields; no Apple tokens, selections or usage-report data in API/logs/analytics. |
| Reports/shields | Today and seven-day local reports; branded shield appearance and every button in EN/RU/UZ/KY/KK on a real blocked app. Buttons must never remove restrictions. |

## Required human actions

- [ ] Designate a physical child iPhone with a standalone Apple Account. The
  connected personal iPhone has not been installed, reset or reconfigured.
- [ ] Provide/verify signing for Runner, ScreenTimeMonitor, ScreenTimeReport,
  ShieldConfiguration and ShieldAction. Confirm Family Controls **distribution**
  approval and matching profiles for all five bundle IDs, including the new
  targets. App Group `group.com.safini.app` belongs only to Runner and monitor;
  report/configuration/action have none. Runner retains Sign in with Apple.
- [ ] Run `python3 scripts/ios/check_screen_time_bundle.py /path/to/Runner.app
  --distribution` on the exact exported candidate. Inspect every embedded target;
  source entitlement files and unsigned builds are insufficient.
- [ ] Complete and attach the dated physical matrix to SAF-259, linking the exact
  signed build. Obtain release-owner approval of the verified limitations.
- [ ] Only then prepare a separate reviewed gate-removal change and rerun signed
  release validation. This task does not merge, deploy or submit a store build.
- [ ] Campaign messaging must match verified combinations: limits apply per
  device to linked apps; new rules need foreground sync; detailed iOS usage stays
  on the child; standalone authorization is revocable/removable. A campaign
  promising iPhone child enforcement must wait for physical sign-off.

## Workspace and reproducibility

No existing simulator was reset. The user's Apple-signed-in 14 PM
`4E941E3B-D8DA-40EB-A30C-E032EDD62FFD` was preserved; its unsigned Apple sign-in
returned error 1000, so fresh QA used approved demo email credentials instead.
Earlier task-only parent simulators `D4D0CCD0-120A-48A8-A71B-4C7AFD2D82C3` and
`B1D082AB-3ECF-4F18-BB25-FE72B01D380E`, plus the task-only custom-set child
`CBC23245-D6B1-4535-A5A9-8B607B59AA7D`, are shut down.

The primary checkout was externally changed to `main` (`204b75e`, iOS locale
metadata follow-up) after code tests/builds. It was left untouched. Final parent
build inputs are exported from exact task commit `7698e02` under the dedicated
build directory. Evidence commits update only the task branch through a private
Git index. Existing `pubspec.yaml` version changes, SwiftPM resolution files and
regenerated unrelated screenshots remain unstaged/excluded; automatic approval
review rejected discarding those screenshots. No raw sign-in session was read.

Read-only parent smoke source is `integration_test/ios_parent_status_smoke_test.dart`;
explicitly authorized credentials must be supplied privately through Dart defines.
Screenshots are in ignored `artifacts/screenshots/ios-child-parent`. Native checks:

```sh
swift test --scratch-path /private/tmp/safini-ios-child-validation/swift-build
python3 scripts/ios/check_screen_time_bundle.py /path/to/Runner.app --distribution
```

Simulator/Xcode/Gradle runs must use dedicated devices and output directories.
Never use `simctl erase all`, `shutdown all`, or reset another developer's device.

Apple references: [standalone authorization](https://developer.apple.com/documentation/familycontrols/authorizationcenter/requestauthorization(for:)),
[Device Activity events](https://developer.apple.com/documentation/deviceactivity/deviceactivityevent),
[individual authorization limitations](https://developer.apple.com/videos/play/wwdc2022/110336/).
