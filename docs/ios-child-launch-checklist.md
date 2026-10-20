# iPhone child campaign launch checklist

> Current implementation, release status and continuation checklist: [iPhone child handoff](ios-child-handoff.md).
> Earlier dated audit conclusions below are historical evidence.

Updated **2026-10-20**. Original audit: `50c90f2`; unchanged native code revision: `b95b644a6d7f380b9062066fe032d1c1a5916f9a`
(previous full implementation: `df3043fef2eac260b80911f5c6b9983ce5a6b9f6`).
Drafts are stacked: [#197 authorization/sync/status](https://github.com/safini-team/safini_mobile/pull/197),
[#198 branded shields](https://github.com/safini-team/safini_mobile/pull/198),
[#202 parent rules and simulator fixes](https://github.com/safini-team/safini_mobile/pull/202),
[#203 launch evidence](https://github.com/safini-team/safini_mobile/pull/203),
[#205 startup freeze and picker diagnosis](https://github.com/safini-team/safini_mobile/pull/205),
[#206 manual-block/first-start QA](https://github.com/safini-team/safini_mobile/pull/206),
and [#207 backend-controlled child gate](https://github.com/safini-team/safini_mobile/pull/207).

**Campaign release decision: BLOCKED pending physical acceptance.** The gate
is now prepared as backend `ios_child_mode_enabled`, seeded **false**. Compatible
Debug/Profile/Release builds follow that flag; the old `IOS_CHILD_MODE_PREVIEW`
no longer bypasses it. The operator may intentionally enable it for QA after
backend deployment and compatible installation, then set false to close access.
Individual authorization worked on the designated simulator, but no target app
could be selected there. No actual shield, timed allowance or successful
redemption has been proved.
No merge, deploy, store submission or production configuration change is authorized.

## Backend gate follow-up — October 20

The requested gate is now prepared as a backend-controlled rollout flag,
`ios_child_mode_enabled`, seeded **false**, in [backend draft #128](https://github.com/safini-team/safini-api/pull/128).
[Mobile draft #207](https://github.com/safini-team/safini_mobile/pull/207) replaces the compile-time preview bypass in all build
modes, with launch/resume/foreground refresh and reactive child entry. See the
[flag operation and rollback guide](ios-child-feature-flag.md). Production has not
been deployed or changed; missing/failed config keeps compatible iPhone child
entry closed. Earlier preview packages ignore the new flag and require updating.

Turning false closes entry while preserving login, pairing, Apple access and saved
native restrictions. This is not an immediate native unlock command. Signed
physical enforcement and distribution acceptance below remain required; changing
the gate mechanism does not satisfy that matrix.

- [x] Backend **881 tests**, required lint, real Postgres migration up/down/up and
  both backend CI jobs pass. Public config returns only typed declared flags;
  trusted operators can set true/false without a restart or client write API.
- [x] Mobile **987 tests pass, one existing skip; analysis clean**.
- [x] Actual 14 PM route test passes in **120 seconds**: real local backend and
  Postgres false → true → false changes observed by normal 60-second app polling.
  QA login, approved authorization, child identity and selection count retained;
  no production flag, permission or rule was changed.

[Flag operation guide](ios-child-feature-flag.md) ·
[Sanitized live validation](ios-child-validation/remote-feature-flag-validation.json).

## Earlier child-enforcement simulator recheck — October 20

**The requested complete blocking journey did not pass.** Do not call this
100% working on Simulator. Parent requests can save successfully while the
child has no matching app token and no visible shield. Keep the gate closed.
The user will perform physical QA; no physical installation is pending here.

| Check | Observed result |
| --- | --- |
| Fresh iPhone parent first start | **PASS** on a newly created dedicated simulator: ordinary email login, secure storage, parent mode with notification permission declined, Family and Limits. |
| All server catalog entries | **PASS, 8/8 searchable**, also visible in the restored normal app: Brawl Stars, Instagram, Minecraft, Roblox, Telegram, TikTok, YouTube, YouTube Kids. |
| Parent block / unblock UI → API | **PASS** for the named QA child's YouTube rule. Read back both changes through the normal authenticated API; restored all original rule fields in `finally` and verified the exact result. This does not prove child enforcement. |
| Manual-block service helper | Fixed `setBlocked` to save `is_blocked` rather than toggle `is_limited`. Four request-contract cases preserve the cap and redemption offer. This helper currently has no callers; the live parent UI uses its separate existing save path. |
| Genuine Games-category shield | Native request returned success, but the QA Playground app still opened and its Play counter advanced. That locally built app's category classification is unknown. No individual token was available. |
| Public all-category `.all()` shield diagnostic | Waited for actual approved authorization; native setter/getter assertions passed. The QA app still opened and advanced its counter during the 30-second window. **Visible enforcement was not proved.** Temporary shields automatically cleared. |
| Diagnostic cleanup | **PASS:** legacy picker selection is empty, shields cleared, release per-app mapping unchanged, no QA rule writes. All diagnostic-only Swift/Dart source removed from the app build. |
| Signed physical-QA Debug preview | **PASS:** normal main target, all five effective grants permitted by cached profiles, deep/strict signatures verified before packaging and after extraction; 4 common registered devices. Local ignored IPA, not a distribution export. |
| Unsigned arm64 Release | **PASS, all five bundles:** normal main, no preview define, packaging validator passes. Compilation only; gate remains closed. |
| Final automated regression on current main + draft | **986 Flutter passed, 1 existing skip; analysis clean; 12 Swift policy and 4 native XTests passed.** All 570 product/test/script blobs match the recorded temporary combined tree. |
| Normal preview restoration | **PASS**, no uninstall: designated child and both parent-only simulators retain QA login. Child retains approved access and the app-linking setup route; parent has a fresh **13:34 UTC+06** “Setup needs attention” observation. Wallet remains 100 coins. |

The eight entries are Safini's supported **server catalog**, not a complete
installed-app inventory. This standalone iPhone flow keeps Apple's private
selection tokens on the child device. The parent configures catalog rules;
the child must link the matching installed apps locally. Arbitrary installed
apps are **not** all visible on the remote parent. That product expectation is
not met by the current architecture and must not be advertised as verified.
Apple's [picker documentation](https://developer.apple.com/documentation/familycontrols/familyactivitypicker)
describes device-local individual selection. The documented
[category policy](https://developer.apple.com/documentation/managedsettings/shieldsettings/activitycategorypolicy)
was used for the isolated diagnostic; accepting it is not visible enforcement.

The initial live test attempt failed on a test-driver tap during a route
transition; the helper now waits for a hit-testable target. A second clean
first-start run passed. Only that newly created task-owned parent simulator
was erased between attempts; no pre-existing simulator was reset. Normal
`lib/main.dart` previews replace all test harnesses and demo build defines.
The earlier Limits screenshot retained a scrolled title; normal scroll-origin
layout is clear and required no product change.

[Fresh parent report](ios-child-validation/fresh-parent-simulator-report.json) ·
[Native shield diagnostics and cleanup](ios-child-validation/native-shield-simulator-diagnostics.json) ·
[Final regressions](ios-child-validation/final-regression-recheck.json) ·
[Normal-preview observation](ios-child-validation/normal-preview-recheck.json) ·
[Exact source provenance](ios-child-validation/recheck-source-provenance.json) ·
[Latest signed Debug QA package receipt](ios-child-validation/signed-device-qa-recheck.json).

## October 20 root-cause follow-up

- [x] Compared Apple's documented picker APIs with shipping-app reports and open
  implementations. A direct inline picker plus a refresh of the existing grant
  still has no Safari/Safini results. The presentation experiment was discarded.
- [x] Identified the simulator's failing Apple processes: UsageTrackingAgent
  crashes in CloudKit after reporting a missing iCloud-services entitlement;
  ActivityPickerExtension cannot open its missing usage `Store.plist`;
  ScreenTimeAgent repeatedly fails to sync through CoreDuet. Read-only inspection
  confirms the Apple agent lacks that effective entitlement in both installed
  runtimes (26.5 and 27.0). No runtime or OS access grant was modified.
- [x] Fixed the Safini freeze exposed by that failure: an unlinked device no longer
  synchronously stops a monitor it never installed. The same guard covers initial
  authorization cleanup and empty monitoring installation; retained selections
  still receive cleanup when restrictions are disabled.
- [x] Initial live regression: existing policy reapplication completed in **6 ms**,
  with authorization approved, policy loaded, no sync failure, and zero mapped
  apps. Final shared-guard source passes native/build checks below.
- [x] Follow-up checks: **35 focused Flutter tests**, analysis clean, **12 Swift
  policy tests**, **4 native XTests**, normal simulator grants and unsigned arm64
  release packaging for all five bundles pass.
- [x] Built and exercised a separate permission-free local QA target app,
  `com.safini.qa.Playground`, to test whether a separate third-party app populates
  inventory. Foreground use: approximately 122 seconds, including three Play taps.
- [x] Restored Safini access and ran the **final shared-guard live regression**:
  correct QA child, authorization approved, policy loaded, no sync failure,
  **3 ms** reapplication, zero mappings. The separate Playground search and
  expanded Games category still supply no individual app. No token was substituted.
- [x] Corrected Flutter drive cleanup with `--keep-app-running`. Normal preview
  restored without uninstall; all five simulator grants pass. A child-only reboot
  retained login/pairing/picker access. The parent's fresh **11:55 AM** status is
  **Setup needs attention**, with the 45-minute rule, no overall cap and 100 coins.
  This does not prove shield or counter persistence.
- [x] Produced a **development-signed Debug QA package** for physical testing.
  Deep/strict signature verification passes; all five signed binaries have the
  expected Family Controls/App Group grants, and their profiles permit those
  effective grants. Four registered devices are common to the five profiles.
  No physical installation was performed. This is not a distribution export.
- [x] Found a cached-profile difference: ScreenTimeReport's profile permits an
  App Group that its actual signature does **not** request. Refresh that profile
  before the strict distribution check. New shield distribution profiles and a
  distribution signing identity are also absent from the local cache.
- [x] Final draft [CI at 94f4a02](https://github.com/safini-team/safini_mobile/actions/runs/39369180902) passes: full Flutter analysis/tests, Swift policy tests and unsigned iOS build. Android build intentionally skipped by check selection.
- [ ] Actual target selection and enforcement remain blocked by the simulator's
  missing inventory. Signed physical validation below is still required.

[Investigation and sources](ios-child-validation/picker-investigation.md) ·
[Sanitized OS diagnostics](ios-child-validation/picker-root-cause.json) ·
[Final bounded live regression](ios-child-validation/restored-access-live-regression.json) ·
[Follow-up automated validation](ios-child-validation/picker-fix-validation.json) ·
[Signed QA capability receipt](ios-child-validation/signed-device-qa-summary.json) ·
[Cached signing gaps](ios-child-validation/cached-signing-summary.json).

## Linear reconciliation

Read against current code and issue state on October 20; older descriptions are
not used as proof that implementation is absent.

| Issue | Current state | Work / remaining evidence |
| --- | --- | --- |
| [SAF-259](https://linear.app/safini-team/issue/SAF-259) | In Progress (rechecked October 20, 13:32 UTC+06); release child entry is gated. | Signed physical matrix below remains the release blocker. |
| [SAF-154](https://linear.app/safini-team/issue/SAF-154) | Done; native status upload and parent display already exist in PR #83. The old “nothing sent” description is stale. | #197 hardens child identity, freshness and failure reporting. Observe a signed child from both parent platforms. |
| [SAF-156](https://linear.app/safini-team/issue/SAF-156) | Done; mapping, Device Activity and Managed Settings already exist in PR #83. The old iOS no-op description is stale. | Persistence/preflight fixes and reachable parent catalog are prepared. Real thresholds/shields remain unverified. |
| [SAF-155](https://linear.app/safini-team/issue/SAF-155) | Todo; monitor/App Group/system shields already exist. | #198 adds configuration/action extensions. Their appearance, actions and distribution grants still need physical validation. |

## Fixes prepared

- Standalone `.individual` authorization and EN/RU/UZ/KY/KK setup/error copy.
  No Apple Family Sharing or child Apple Account is required. The device user can
  revoke permission or remove Safini; removal resistance is not promised.
- Current policy/native preflight before iOS redemption, single in-flight purchase,
  and sync retry after a successful debit without asking the child to buy again.
  Cached policy and profiles are bound to the authenticated child.
- Truthful parent observations: partial mapping is incomplete; native failures
  cannot give an old report a new timestamp. Only six operational fields upload;
  Apple tokens and Device Activity report history stay native.
- Date/event-specific native threshold persistence, bonus expiry and precedence.
  Branded shield configuration/action extensions include all five locales; Close
  never grants time. Neither new extension has networking or an App Group.
- iPhone parents can choose from the app catalog. Existing rule settings survive,
  and switching children cannot redirect an in-flight save.
- Simulator-discovered fixes: category-only selection now explains how to choose
  one app without claiming authorization failed; inactive retained rules no longer
  trap the child in setup; reactivating a restriction requires mapping/monitoring
  again; an uncapped offer cannot debit coins.
- Child-shell shutdown guards discard late profile/friends/store results. Closing
  during preflight cannot submit a delayed purchase; an old purchase response
  cannot overwrite a new session's wallet. These fix exceptions observed during
  the real integration run.
- Parent Today/Limits no longer invent a four-hour budget when the API cap is
  null. No-cap states show no daily limit and no remaining allowance. A first
  increase explicitly saves 30 minutes; failed saves keep the no-cap display.
  Android enforcement, analytics infrastructure and billing are unchanged.

## Automated validation

| Check | Verified result | Evidence / boundary |
| --- | --- | --- |
| Full Flutter suite | **986 passed, 1 existing skip** | `recheck-20261020/final-flutter-tests.log`, current main + draft; Flutter 3.47.0 / Dart 3.13. Earlier historical suite: 975 passed. |
| Latest-main compatibility | **51 focused tests PASS; analysis clean** | Current main `28f13ce` combines without conflicts with the draft stack in a temporary tree. Covers newer family-access changes plus child policy/status and parent catalog. No branch merge or checkout change. [Receipt](ios-child-validation/latest-main-compatibility.json). |
| Flutter analysis | **PASS** | `simulator-e2e/launch-analysis.log`, no issues. |
| Focused child lifecycle/setup/purchase tests | **40 passed** | `simulator-e2e/lifecycle-flutter-tests.log`; selection copy in five locales, disposal and purchase races. |
| Parent budget display/layout | **20 passed** | `simulator-e2e/budget-display-tests.log` and final full suite; no saved cap, server remaining, failed save, zero cap, five locales at 320×568 / 1.5 text scale. |
| Parent catalog/platform regressions | **16 passed** | `catalog-tests.log`; save path, preservation, search/retry, child isolation, platform routing, large text. |
| Swift policy tests | **12 passed** | `simulator-e2e/active-rules-swift-tests.log`; base/bonus thresholds, family midnight expiry, zero/manual/global precedence, restart persistence, rule removal, inactive mapping, overflow. Pure tests do not prove Apple callbacks. |
| Native XCTest | **4 passed** | `simulator-e2e/launch-native-tests.xcresult`; App Group and UUID-owned private Keychain item, event decoding, invalid policy preservation, embedded versions. No user credential/session read. |
| Live child integration | **PASS, inactive and restored active rule** | Sanitized reports under `ios-child-validation`; normal authenticated app clients, normal status upload, no policy writes, no fabricated Apple tokens. Full final logs have no post-test disposal exceptions. |
| Debug simulator build | **PASS, all five bundles** | Effective simulator grants checked with `--simulator`. Normal `lib/main.dart` preview restored on both designated devices. |
| Unsigned arm64 release | **PASS, all five bundles** | `simulator-e2e/launch-release-build.log`, no preview define; packaging validator passes. This is compilation evidence only. |
| Validator negative checks | **PASS** | Unsigned simulator rejected for missing effective grants; unsigned release rejected by `--distribution`. No distribution approval is inferred. |
| CI | **#197/#198/#202 PASS** | Final implementation [#202 at 43f4eae](https://github.com/safini-team/safini_mobile/actions/runs/39307563525): Flutter analysis/tests, Swift policy tests and unsigned iOS compilation pass; Android build intentionally skipped. #203 changes documentation only. |

Logs and xcresults are local under `/private/tmp/safini-ios-child-validation`.
Preserve required evidence before temporary files are cleaned. Raw logs, passwords,
invites, auth sessions and Apple tokens are excluded from the drafts.

## Actual simulator/API journey

Fixed roles: **14 PM** (`4E941E3B-D8DA-40EB-A30C-E032EDD62FFD`) is the child;
**Safini Campaign Parent Only QA** (`4B3B552D-7290-43BC-A544-A550855D0F97`)
is parent-only. Both are iPhone 14 Pro Max / iOS 26.5. The user's Apple Account
on 14 PM was preserved. Earlier tests retained the QA app's local state; the
later Flutter drive cleanup removed that app, its local login and its Screen
Time grant. The normal app, demo login and renewed grant are restored; the final bounded
live replay passes as recorded above. Demo email credentials were explicitly
authorized; no password is recorded here.

- [x] Real Android parent login/pairing/rule/status smoke passed on task-owned
  `SafiniCampaignParentQA_01a1546c` (`emulator-5588`, API 36). Created only the QA
  child **iOS Campaign QA 1019** (`a13cc2db-e4f1-4154-90c1-bce92a61034b`).
  The normal Android app was restored after testing; the task emulator is now
  shut down with its data preserved. No Android enforcement was changed.
- [x] Parent iPhone normal email login, secure storage, Today/Family/Limits,
  rule saves and reward approval work. Earlier unsigned-build Keychain `-34018`
  was resolved by correct simulator packaging, without bypassing the PIN gate.
- [x] Child email login restored the intended pairing. The actual Apple
  authorization sheet appeared; the user approved Safini and completed Apple
  authentication directly. Native `.individual` authorization is **approved**.
  No family group was configured.
- [x] Child-only shutdown/boot/relaunch retained pairing and authorization.
  This proves route/grant persistence only, not counters or shield survival.
- [x] Parent YouTube add/block/unblock/cap/offer saves persisted. Foreground
  child policy sync and parent observed timestamps advanced. No app was mapped,
  so the parent reported **Setup needs attention**, never active protection.
- [x] With no active app restriction and API global cap **null**, child setup
  opens tasks after the fix. Live native report: approved, policy loaded,
  all-required-apps mapped vacuously, selected apps 0, monitor/shield false.
- [x] Child held the **simulator** task complete; parent saw one review pending,
  approved it, then showed 1/1 tasks and **100 coins**. Child also showed
  **100 coins** and completion. Photo proof and Fini auto-approval were off.
- [x] Child tried the inactive 100-coin time offer. Preflight rejected it with
  “Screen Time must be configured and the daily cap must allow more time.”
  Balance stayed **100**. This is a negative redemption check, not a time grant.
- [x] Restored and reopened the QA YouTube rule: **45-minute daily cap**, manual
  block off, purchases on, **100 coins → 30 minutes**. Overall cap remains
  **null**. Child foreground sync returns to app-linking setup because the active
  rule has no token. Earned balance remains 100.
- [x] Category-only selection is rejected with actionable selection copy while
  the Apple grant stays approved. Five-locale regressions pass.
- [x] **Approved activity-reporting follow-up, 09:12–09:25 (UTC+06:00):**
  enabled App & Website Activity on 14 PM with the user's specific confirmation.
  Safini access stayed on; **Share Across Devices stayed off**. Both persisted
  after a child-only reboot. No Apple Account credentials were read or changed.
- [x] Generated **119 seconds of fresh local Safari foreground activity**, then
  relaunched Safini from a fresh process. Safari/Safini searches still returned
  no individual apps. Repeated after the child-only reboot: still empty.
- [x] Compared **Apple Settings → Screen Time → App Limits → Add Limit**:
  Safari/Safini searches were also empty and Utilities did not expose app rows.
  Canceled without creating a system limit. The unavailable inventory is also
  observed outside Safini; this does not establish a universal simulator limitation.
- [x] Parent still reports **Setup needs attention**, with a fresh **9:25 AM**
  observation, the restored 45-minute rule, no overall cap, and **100 coins**.
- [x] **Restored-access follow-up, 11:52–12:04 (UTC+06):** final native live
  policy reapply **3 ms**, authorization approved, no sync failure, no mappings.
  Search for the separate QA Playground remains empty; Games expands with no
  app rows. Normal preview restored without uninstall; child-only reboot retained
  login, pairing and picker access. Parent status advanced to **11:55 AM** and
  correctly stayed **Setup needs attention**. Balance stays 100. Apple Settings
  also returns no Playground results with Next disabled; no system limit was saved.
- [ ] **App selection remains blocked in this iOS 26.5 simulator environment:**
  no matching individual app token is available. Actual YouTube is not installed.
  No token was fabricated or substituted. Shields, elapsed thresholds, successful
  redemption/re-shielding, offline enforcement and real midnight remain unproved.
  The next required evidence is the signed physical child-iPhone matrix below.

[Activity-enabled follow-up receipt](ios-child-validation/activity-enabled-follow-up.json) ·
[Apple Settings QA-app comparison](ios-child-validation/apple-settings-playground.json).

[Earlier Android parent status](ios-child-validation/android-parent-ios-status.png)
and [safe Android result fields](ios-child-validation/android-parent-results.json).
Final sanitized follow-up: [simulator results](ios-child-validation/simulator-e2e-results.json),
[inactive-rule report](ios-child-validation/child-setup-inactive-rules.json), and
[restored-rule report](ios-child-validation/child-setup-restored-rule.json).

## Required signed physical child-iPhone validation

Use a designated physical iPhone with the user's standalone Apple Account and
approved Safini QA family. Install the compatible development-signed Release QA
candidate on a registered phone, with the backend flag endpoint deployed. The
operator intentionally enables the flag for testing and rolls it back to false
when finished. Final acceptance must also pass on the exact signed distribution
export before campaign rollout; a development QA package is insufficient.
An App Store parent may exercise existing pairing/rules/rewards; record its
version. New catalog/status UI requires the candidate parent build.

For each row record commit, build/version, every target's signing/profile grants,
iPhone/iOS, family timezone, parent platform/version, exact times and redacted
recording. Repeat parent operations with iPhone and Android where available.

| Check | Exact evidence still missing |
| --- | --- |
| Signing | Distribution Family Controls approval and matching profiles for Runner, ScreenTimeMonitor, ScreenTimeReport, ShieldConfiguration and ShieldAction. Run `--distribution` on the exact export. Source entitlements/unsigned products are insufficient. |
| Pairing | Physical phone claims intended invite; expired/used codes rejected; correct child retained after cold restart. Record both screens with codes redacted. |
| Authorization | Standalone approve, deny/cancel, revoke and retry on signed phone; correct parent reports. Record revocable/removable limitation. |
| App selection | Real matching app token per rule; reject empty/category/website/duplicates; complete linking; revoke/re-authorize for relinking. No surrogate tokens. |
| Parent rules | Add/block/unblock/lower/remove caps; remove all restrictions; add an unmapped rule. Parent save → foreground child sync → actual shield/release → correct parent observation. |
| Daily/global limits | Timed low per-app cap, zero cap and aggregate cap; manual/global block overrides bonus; unselected apps outside coverage. Cross threshold with Safini force-quit. |
| Earn/redeem | Existing simulator earning check repeated on phone; successful debit recorded once in ledger, extended native threshold, re-shield after allowance. Include first linking after earlier same-day usage and lowering a cap below already-used time before redeeming: record the actual usable added allowance. Post-purchase sync failure/retry must not debit twice. |
| Parent status | Approved/denied/revoked, partial/full mapping and monitor failure; right child and truthful timestamps; stale/offline status never claims current protection. Both parent platforms. |
| Offline | Download rules, disconnect child, kill/reopen; cached shields/limits persist; redemption rejected; new parent rules wait for reconnect/foreground sync; verify recovery. |
| Termination/reboot | Cross threshold while Safini is killed; reboot phone, verify shield/accounting before opening Safini; no duplicate allowance. Simulator route persistence is insufficient. |
| Midnight/timezone | Offline across actual family midnight with Safini closed: bonus expires, base resets, zero-base reblocks, manual blocks remain. Repeat differing phone timezone and DST family timezone. Clock manipulation does not count. |
| Sign-out/account change | Sign-out preserves restrictions; another child cannot inherit mappings; device-user revocation permits clean relinking. |
| Privacy/access | Confirm authenticated policy/status/redemption access controls. Only six operational fields upload; no Apple tokens, report history or selections in API/logs/analytics. |
| Reports/shields | Real Today/seven-day local report; branded shield appearance and every button in EN/RU/UZ/KY/KK. Buttons never remove restrictions. |

## Human launch actions

- [ ] **User owns physical QA**, as requested. Install the compatible signed
  Release QA candidate on a designated registered physical iPhone and complete the
  matrix below. No connected personal phone was installed, reset or reconfigured.
- [ ] Verify signing/Family Controls approvals for all five IDs. Cached valid
  development profiles exist for all five; cached distribution profiles exist
  for Runner/monitor/report, with none found for the two shield targets. A usable
  development signing identity is available; no usable distribution identity was
  found locally. Refresh the report profile to remove its unused App Group
  permission; the signed report binary has no App Group access. The developer
  portal was not queried. This cache inspection
  does not establish current distribution capability coverage for the new targets.
  Related SAF-135 is marked Done (September 23); verify existing approval and
  generate the needed profiles rather than assume a new request is unsubmitted.
- [ ] Produce and verify the final signed distribution export. App Group
  `group.com.safini.app` belongs only to Runner and monitor; Runner retains
  Sign in with Apple. Do not add groups/networking to report/configuration/action.
- [ ] Complete the matrix and attach dated evidence to SAF-259 for the exact
  signed build. Obtain release-owner sign-off on supported combinations.
- [ ] Review and deploy the backend flag infrastructure and compatible mobile
  candidate while the default remains false. The operator may set true for
  intentional physical QA, then false to close access. Complete acceptance on
  the exact distribution candidate and obtain release-owner approval before
  campaign rollout. A simulator grant is not release acceptance.
- [ ] Campaign claims must match proven behavior: device-local linked apps,
  foreground sync for new rules, local detailed usage, revocable standalone
  authorization. iPhone child enforcement claims must wait for physical sign-off.

## Workspace / reproduction

Source and builds are isolated in `/private/tmp/safini-ios-child-validation`.
No pre-existing simulator was reset. Only the newly created first-start parent
was erased between its own test attempts; designated/task-owned simulators were
started/stopped. Other developers' devices, the primary `main` checkout/index,
version edits, generated screenshots and SwiftPM files were preserved. Task
commits use a private Git index; no raw sign-in session was read. The separate
QA Screen Time probe was never authorized or used to invent app tokens.

Simulator builds must use normal Xcode simulator signing:
`CODE_SIGN_IDENTITY=- CODE_SIGNING_ALLOWED=YES CODE_SIGNING_REQUIRED=YES`.
`CODE_SIGNING_ALLOWED=NO` omits effective `__TEXT,__entitlements`; post-signing an
unsigned executable does not restore them. Explicitly set
`FLUTTER_TARGET=lib/main.dart` when restoring normal apps after Flutter drive.
Use dedicated destinations, DerivedData/build paths, and
`-parallel-testing-enabled NO`. Never erase/shutdown all simulators.

```sh
flutter analyze --no-pub
flutter test --no-pub
swift test --scratch-path /private/tmp/safini-ios-child-validation/swift-build
python3 scripts/ios/check_screen_time_bundle.py /path/to/simulator/Runner.app --simulator
python3 scripts/ios/check_screen_time_bundle.py /path/to/exported/Runner.app --distribution
```

Live policy/status observation test: `integration_test/ios_child_setup_smoke_test.dart`, driver
`test_driver/ios_child_setup_driver.dart`. It uses the already authenticated QA
install, refuses other accounts/children, saves only allowlisted report fields,
and never changes rules. **Always pass `--keep-app-running`: default Flutter drive
cleanup uninstalls the app and removes its local login/grant.** Normal app status
uploads still run. The Android parent smoke is
`integration_test/ios_parent_status_smoke_test.dart`. The guarded clean-iPhone
parent journey is `integration_test/ios_parent_first_start_test.dart` with
`test_driver/ios_parent_status_driver.dart`. It requires a fresh dedicated
parent install, explicitly authorized demo credentials in a private
`--dart-define-from-file` file, the named QA child, and `--keep-app-running`.
Never use it against a real family or commit that private define file.

Apple references: [standalone authorization](https://developer.apple.com/documentation/familycontrols/authorizationcenter/requestauthorization(for:)),
[Device Activity events](https://developer.apple.com/documentation/deviceactivity/deviceactivityevent),
[individual authorization limitations](https://developer.apple.com/videos/play/wwdc2022/110336/).
