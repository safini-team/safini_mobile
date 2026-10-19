# iPhone child campaign launch checklist

Last audited: **2026-10-19**. Base: `50c90f2` (latest fetched `origin/main`).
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
| [SAF-155](https://linear.app/safini-team/issue/SAF-155) | Todo. Monitor, App Group and system shields already exist. Branded configuration/action extensions are the remaining implementation scope. | Branded shield implementation and signed-device appearance/action validation. |

## Fixes prepared in this workspace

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
- Threshold callbacks persist independent event keys, preventing an overlapping
  base/bonus callback from replacing another threshold. Old-format reached
  thresholds remain effective during an upgrade. Family-day scoping preserves
  state across process recreation and resets the next day's budget.

## Automated and simulator evidence

| Check | Result | Evidence / limitation |
| --- | --- | --- |
| Swift policy baseline and regression suite | PASS: 11 tests | `swift test --scratch-path /private/tmp/safini-ios-child-validation/swift-build`; expiry at Bishkek midnight, zero cap, manual/global precedence, earned extension, independent callbacks, restart persistence, legacy data, removing rules and overflow. This tests native policy logic, not Apple callback delivery. |
| Focused Flutter suite | PASS: 44 tests at first run | Setup EN/RU/UZ with large text, authorization rejection, pairing watch, token allowlist, offline sync, account changes, parent status, redemption guards. More regression cases added for the full run. |
| Full Flutter suite | PASS: 939 passed, 1 skipped; subsequent status-freshness suite 14 passed | Log: `/private/tmp/safini-ios-child-validation/flutter-full.log`. |
| Flutter analysis | PASS at first run | Local Flutter 3.47.0 / Dart 3.13.0; CI pins Flutter 3.47.1. Rerun after final edits. |
| Public API route/schema check | PASS | Live OpenAPI 0.1.3 exposes policy GET and status GET/PUT. Status rejects additional properties and accepts authorization/counts/shield/monitoring fields. This does not establish runtime authorization or a successful authenticated request. |
| Unsigned native/app compilation | PASS: simulator app + monitor/report | Xcode 27.0; dedicated DerivedData and `build/ios-child-validation`. Hardware release build pending. |
| UI on iPhone 14 Pro Max simulator | PARTIAL: preview child entry reaches login; Apple sign-in returns authorization error 1000 on unsigned build | User supplied simulator `4E941E3B-D8DA-40EB-A30C-E032EDD62FFD`, iOS 26.5, Apple Account signed in. Preserve its data and account. |
| Dedicated blank child simulator | Created | Device set `/private/tmp/safini-ios-child-validation/simulators`, device `CBC23245-D6B1-4535-A5A9-8B607B59AA7D`. No existing simulator reset. |
| Android parent device | Unavailable | `adb devices -l` returned no devices. Shared parent widget tests run on the Flutter host; this is not an Android end-to-end pass. |
| Physical child iPhone | Unavailable for this run | A personal iPhone is connected, but is not designated for child-account QA. User requested simulators first. No install, account change or reset on that phone. |

Local logs live under `/private/tmp/safini-ios-child-validation`; preserve
selected evidence before temporary storage is cleaned. Existing `pubspec.yaml`
version bump and untracked SwiftPM resolution files are excluded from the PR.

## Signed physical child iPhone matrix (all unchecked)

The current release gate prevents the stock release child journey. First run
this matrix on a signed physical-device debug preview with
`--dart-define=IOS_CHILD_MODE_PREVIEW=true`. Physical results may justify a
separate gate-removal candidate; repeat the journey on that signed release
candidate before release approval. No simulator-only gate-removal is acceptable.

Use an approved **non-production QA family** and a child Apple Account in the
supervising guardian's Apple Family Sharing group. Record app commit, version,
build number, iOS version, device model, family timezone, parent platform and
test start/end times. Run the complete journey once with an iPhone parent and
once with an Android parent. Apple approval still happens on the child device;
an Android Safini login does not replace Apple Family Sharing setup.

| Required check | Exact missing evidence / expected result |
| --- | --- |
| Pairing | New invite claimed by intended child; parent connection appears; expired/used invite rejected; cold restart keeps correct child. Screenshots on both devices, redacting codes/account details. |
| Authorization | Guardian-approved `.child` authorization; deny, cancel and revoke paths; adult/out-of-family account shows actionable failure; no individual fallback. Recording of actual Apple authorization and subsequent parent status. |
| App selection | One installed matching app per rule; reject empty, category, website and duplicate app; all links complete; cannot edit saved links while authorized. Recording of picker plus mapped rule rows. |
| Parent rules | Block and unblock with minutes remaining; change/lower/remove per-app cap; remove all rules; add a new unmapped rule shows setup attention. Record parent save, child foreground sync, target app shield/release and parent observation. |
| Daily and aggregate limits | Low per-app cap, zero-minute cap and global cap; global/manual blocks override a bonus; unselected apps are outside coverage. Record measured target-app use and extension-delivered shield with Safini force-quit. |
| Earn and redeem | Complete task, guardian approval, coin balance, one ledger redemption, native extended threshold and re-shield. Force post-purchase sync failure, retry syncing and prove only one debit/grant. Redact raw API/auth data. |
| Status on both parent platforms | Approved/denied/revoked, partial/full mapping and monitoring failures reach the correct child; last-observation timestamp advances; stale/offline reports never imply current protection. No fake iOS app-usage zeros. |
| Offline | Download rules, disconnect child network, force-quit/reopen; cached shields and limits continue; purchase cannot proceed; parent change waits until child reconnects and opens Safini. Record reconnect and recovery. |
| Termination and reboot | Cross a threshold with Safini killed, reboot the dedicated child phone, then verify shield and daily usage accounting without first opening Safini. No duplicate daily allowance. Record before/after and reboot time. |
| Midnight and timezone | Stay offline across actual midnight in the configured family timezone, with Safini closed. Yesterday's bonus expires; normal base cap resets; zero-base app blocks again; manual blocks remain. Repeat when phone timezone differs; include a DST family timezone. No simulator clock change counts as proof. |
| Sign-out / account swap | Sign-out preserves existing restrictions. Another child cannot inherit mappings while authorized. Guardian revocation permits a clean reauthorization/relink. Record state before and after. |
| Privacy | Inspect authenticated QA request bodies for policy/status/redemption. Status contains only six allowed fields; no Apple tokens, selections or usage-report data in API, logs or analytics. Do not upload raw tokens as evidence. |
| Reports / shields | Today and seven-day reports render locally. Verify shield appearance and every button on an actual blocked app in EN/RU/UZ; buttons must never clear restrictions. |

## Human actions before a gate-removal PR

- [ ] Provide the dedicated child phone, QA family accounts and both parent
  platforms. Set up the Apple child/guardian relationship; do not use a personal
  adult Apple Account as child-authorization evidence.
- [ ] Verify Family Controls **distribution** approval and matching signed
  provisioning for Runner, ScreenTimeMonitor and ScreenTimeReport. Verify App
  Group `group.com.safini.app` only on Runner and monitor; report has no App Group.
  Inspect the final signed app and every embedded extension, not just source
  entitlements. Additional shield targets require their own approval/profiles.
- [ ] Backend owner verifies policy, status, redemption and per-family access
  control on the QA environment; child A cannot write child B or another family's
  status. No backend/production deployment performed by this task.
- [ ] Attach dated recordings/results for every physical row to SAF-259 and link
  the exact signed build. Obtain release-owner approval of remaining limitations.
- [ ] Only after those results pass, prepare a separate reviewed gate-removal
  change and rerun signed-release validation. The present work keeps the gate.
- [ ] Campaign owner scopes messaging to verified combinations. iPhone parent
  with Android child is already a distinct path; a campaign promising iPhone child
  enforcement must wait. New rules require the child to open Safini; detailed
  iOS usage stays on the child; quotas apply per device to linked applications.

Apple references: [child authorization](https://developer.apple.com/documentation/familycontrols/authorizationcenter/requestauthorization(for:)),
[past-activity accounting](https://developer.apple.com/documentation/deviceactivity/deviceactivityevent),
[Family Sharing setup](https://support.apple.com/en-us/108380).
