# iPhone child mode: implementation and release handoff

Updated 2026-10-21 (Asia/Bishkek). Start here when continuing this work.
This document supersedes older conclusions in the chronological audit files.
**Campaign release acceptance is incomplete. Simulator success is not proof of
iPhone enforcement, and no App Store release has been submitted.**

## 2026-10-21: Android parity, iPhone beta onboarding, analytics

**Parent usage outside the EU is not possible with export.** Apple's docs for
both `DeviceActivityData.activityData(filteredBy:using:)` and
`FamilyActivityData` say customer installs can only use them on devices located
in the EU and signed in with an EU-region Apple Account; elsewhere the export
throws. Development builds work in any region, which is why the QA iPhone shows
an installed-app list and could export usage. On App Store builds in KG, UZ, KZ
and RU, the parent gets **no iPhone usage and no installed-app inventory**, and
the child maps apps with the picker. `DeviceActivityReport` works everywhere but
only renders on the child's phone. The only worldwide path to parent-side usage
is an estimate from monitor threshold callbacks (for example every 5 min per
limited app); this is not built.

**Study the closest competitors before building it.** The owner found that
Kids360 gets iPhone app limits and usage working for its parents. Before
designing the usage estimate, Fini on iPhone or the richer block screen, work
out how Kids360 and other parental-control apps do it on iPhone (Screen Time
APIs, MDM/supervision profiles, VPN or DNS filtering, or their own launcher),
and which of those App Review allows.

Until then the parent app says so plainly for an iPhone kid:
- Today shows "iPhone usage reports are coming soon" with a Set app limits
  button, and the ring reads "Usage reports for iPhone are coming soon"
- Fini shows "Fini is coming to iPhone kid mode soon" with the same button,
  instead of the Pro trial and goals

Merged the same day:

- [Mobile #219](https://github.com/safini-team/safini_mobile/pull/219), parity with
  the Android child:
  - the child app opens on the cached profile and the policy already on the
    phone, then syncs in the background instead of showing setup on every
    launch
  - on a phone that already has a policy, the status call waits up to 2s for
    FamilyControls to load the saved grant (it can read `notDetermined` right
    after launch)
  - the child sees a blank page, not setup, until the phone has answered once
  - the parent Limits banner shows only when Screen Time is off, not set up,
    or the check failed (Android shows none when working)
  - Store app-time tiles get App Store names and artwork
  - Store logos and the banner were confirmed on the phone by the owner. The
    launch fix is unit-tested, but its device log check is still owed: the
    phone was locked, then disconnected
- [Mobile #220](https://github.com/safini-team/safini_mobile/pull/220) with
  [API #132](https://github.com/safini-team/safini-api/pull/132) and
  [API #133](https://github.com/safini-team/safini-api/pull/133):
  - after onboarding setup the parent picks which phone the kid uses (Android
    first, iPhone second)
  - an iPhone answer shows a beta step after Continue: tasks and app limits
    work, some features may be missing, Safini Pro for iPhone is coming soon.
    Then home, with no paywall
  - **there is no free Pro**: one iPhone kid must not unlock Pro for Android
    kids, so iPhone families stay on the free plan. #132 briefly shipped a
    grant, it granted nothing (0 `ios_beta` rows), and #133 removed it
  - the answer lives in `families.kid_phone`
  - SAF-143 funnel analytics run in prod (migration 0061, collection on):
    `analytics_events` (first open, onboarding steps including `kid_phone` /
    `iphone_beta`, sign-in view, role, paywall view/dismiss),
    `family_milestones` (24 rows backfilled), and `analytics_family_funnel`
    with `kid_phone_answer`
  - Sentry, the Play referrer and the creator-code box from #201 are not
    shipped
  - the iOS build now shows the word "Android" on this page (App Review
    2.3.10 risk; Fini onboarding already ships the same choice)

**Cloud CI:** the iOS build and policy tests job passed on #219 and #220, both
built on the merged #212 code, so the cancelled #212 iOS job is no longer the
only cloud evidence.

**Distribution signing:** SAF-135 (Ramil) filed Family Controls distribution
only for `com.safini.app`. An Apple DTS reply (forum 821964, April 2026) says
approval is team-scoped, and the existing App Store profiles for
ScreenTimeMonitor/ScreenTimeReport carry `family-controls` without separate
requests. The App Store profiles for ShieldAction/ShieldConfiguration have not
been generated yet, because no store export happened after those targets were
added. This Mac's keychain has only an Apple Development identity, but Xcode is
signed in to Ramil's team with automatic signing, so Archive -> Distribute can
use cloud-managed signing. The first export proves it, or shows that those 2
bundle IDs need their own request.

QA used for this, all throwaway and deleted after the run:
- simulator `Safini KidPhone QA`
- AVD `Safini_KidPhone_QA`
- a local API on the throwaway Postgres, with forged sessions for
  `kidphone-*@safini.test` users. Nothing was created in prod

## Build-number correction: iOS 1.1.3 (1)

The owner requested iOS build **1**, rather than the shared Flutter build 51.
All five app/extension targets now use Xcode `CURRENT_PROJECT_VERSION=1` for
`CFBundleVersion` in Debug, Profile and Release. Marketing version remains
1.1.3. `pubspec.yaml` keeps +51 for Android's independent, increasing versionCode;
resetting the iOS sequence does not downgrade Android's release code. Future
iOS builds must advance CURRENT_PROJECT_VERSION consistently across these
five targets; each new marketing version can start its iOS sequence at 1.

The corrected signed normal Release was installed over Wi-Fi and the phone
reports **1.1.3 (1)**. All five packaged bundles and their signatures/profile
grants pass. Product commit `e931f2bfc82366e1cf174474a5af616f6e08e467`,
[PR #218](https://github.com/safini-team/safini_mobile/pull/218).
Package `Safini-Release-1.1.3-1-e931f2b.ipa`, SHA-256
`d7e3765e30f0f7dcc7ca99a7314ecb3e5a5b1f90d73e40622f0a6501ae5e5008`.
The automatic launch was denied because the physical phone was locked;
no app-crash or successful first-paint claim is inferred. No uninstall/reset
or privacy grant change. [Installation receipt](ios-child-validation/release-1.1.3-build1-phone-install.json).
Apple permits a new version to start a new build sequence; see
[Apple's version/build guidance](https://developer.apple.com/documentation/xcode/setting-the-next-build-number-for-xcode-cloud-builds/).

## Previous phone install: 1.1.3 (51)

[Version PR #216](https://github.com/safini-team/safini_mobile/pull/216) is merged.
A normal production-configured Release was built from latest main
`5e3124c12db64103333b17611996cd75e3f8f781` and installed in place on the
designated iPhone over Wi-Fi. On-device version 1.1.3/build 51, successful launch
and the surviving process were verified. No uninstall, reset, new privacy grant,
QA target or test override was used. The API is `https://api.safini.fun`.
Mirroring reported iPhone in Use, so this install does not add visual
login/authorization or enforcement acceptance.

Package: `Safini-Release-1.1.3-51-5e3124c.ipa`, 22,526,304 bytes, SHA-256
`fd31a5e6dc0ca6ab9460f3905a3241815efb8781f920c37e40e2cef76ef35fe1`.
All five signatures/profile grants and the package round trip pass. The existing
Apple Development signing identity permits direct device installation; Dart is
Release AOT and connects to production. APNs remains the development signing
environment. This is not a distribution-signed store export or store submission.
[Sanitized installation receipt](ios-child-validation/release-1.1.3-phone-install.json).
The two unfinished feature drafts remain excluded from main.

The earlier #212 cloud iOS job was later cancelled while still without a runner;
the aggregate CI result is therefore failure, while Flutter and Android passed.
Local native tests and signed Release passed. The cloud iOS job has since
passed on #219 and #220, both built on top of the #212 code.

## Merge and cleanup record

The owner explicitly authorized merging **without waiting for unfinished CI**.
The validated foundation was merged by #212 at
`c2aa47965efb590f9c1267053f091f19244681a6`, 2026-10-20T20:07:58Z.
At merge, PR checks and Flutter analysis/tests had passed; Android CI was running
and iOS CI was queued for a macOS runner. No failed check was observed. Local
Flutter/native tests and signed Release/package verification had all passed.
The [full CI run](https://github.com/safini-team/safini_mobile/actions/runs/39488192825)
remains the authoritative eventual result; review any later failure before
campaign/store acceptance. Repository protection settings were not changed.

Twelve older iOS PRs were resolved: #197 and #208 are marked merged through the
consolidated history; #198, #202–#207 and #209–#211 were closed as superseded
(including obsolete build-48 #204). No branch was deleted. Only two task drafts
remain: #213 and #214. The other open mobile PRs (#201 analytics, #125 signing)
and API #127 analytics are outside this work and were preserved.

## Code and PR map

| Work | Review target / state |
| --- | --- |
| Validated foundation, backend gate, inventory, rules, parent status, native shield, names/logos | [Mobile #212](https://github.com/safini-team/safini_mobile/pull/212), merged into `main` at `c2aa479`; includes #197, #198, #202, #203, #205–#211 and the child Today logo fix |
| Rich blocked-app screen: balance, time, redemption and tasks | [Mobile #213](https://github.com/safini-team/safini_mobile/pull/213), draft; native presentation transport fails on the physical phone |
| Explicit authorized iPhone usage export and parent Today display | [Mobile #214](https://github.com/safini-team/safini_mobile/pull/214), draft; signed build/tests pass, real export/parent acceptance pending |
| Backend mobile flags and operator URL fix | [API #128](https://github.com/safini-team/safini-api/pull/128), [#129](https://github.com/safini-team/safini-api/pull/129), merged and deployed |
| Authorized installed-app inventory | [API #130](https://github.com/safini-team/safini-api/pull/130), merged and deployed; migration 0059 |
| Opt-in authorized activity read model | [API #131](https://github.com/safini-team/safini-api/pull/131), merged and deployed; migration 0060 |
| Child opens instantly, warning-only parent banner, Store App Store logos | [Mobile #219](https://github.com/safini-team/safini_mobile/pull/219), merged |
| Kid phone question, iPhone beta step, funnel events | [Mobile #220](https://github.com/safini-team/safini_mobile/pull/220), merged |
| Kid phone answer, SAF-143 analytics on (migration 0061), no free Pro | [API #132](https://github.com/safini-team/safini-api/pull/132), [#133](https://github.com/safini-team/safini-api/pull/133), merged and deployed |

The stale build-48-only mobile PR #204 is unnecessary: current main is already
`1.1.2+50`. Analytics PRs mobile #201/API #127 and older signing PR #125 are
separate work and were not selected for this consolidation.

## Repository, folders and reproducibility

- Mobile repository: `safini-team/safini_mobile`. Build the
  validated foundation from an up-to-date `main` containing #212. Rich presentation and
  usage export remain on their draft branches until accepted.
- Isolated consolidation checkout:
  `/private/tmp/safini-ios-child-validation/remote-flag-20261020/validated-mobile`
  on `main` at the 1.1.3 build source above.
- Isolated continuation checkout:
  `/private/tmp/safini-ios-child-validation/remote-flag-20261020/mobile`.
  Draft usage branch: `codex/ios-authorized-usage`; rich screen branch:
  `codex/ios-blocked-app-details` (current head `07c36a0215c0d2d79986b24e9e739dd383e97309`).
  Current usage head: `c5b24020983b67ecc07139f996973b829aaf1447`.
  Both drafts were rebased onto merged main; comparison with their original
  tested heads showed **no non-documentation product differences**.
- API repository: `safini-team/safini-api`; isolated checkout:
  `/private/tmp/safini-ios-child-validation/remote-flag-20261020/api`.
- Logs/private QA scripts/build products:
  `/private/tmp/safini-ios-child-validation/remote-flag-20261020/`.
  These temporary files are not durable source; retain this committed handoff
  and redacted validation receipts. Never commit credentials, Apple tokens,
  personal activity or device app inventories.
- The shared checkout `/Users/cretto/safini-code/safini_mobile` was preserved at
  `3c028c61a64da57f979224ac57d5a754212a247d`. Its index hash was
  `6669cce4ac88a037ef2d8992d93cd671c7145836ddeafdb9f449e644744d1fa5`.
  User version edits, screenshots and SwiftPM files were not staged or reset.

Use Flutter 3.47.1, the installed Xcode toolchain, and JDK 17 for Android parent
builds. Xcode 27.1 is installed locally; the physical phone runs iOS 26.5.
Use dedicated build directories and the destinations below. Never use a global
simulator reset, uninstall Safini to run a test, or replace another developer's
install. Flutter drive must use `--no-uninstall-first --keep-app-running`.
Restore normal builds with `FLUTTER_TARGET=lib/main.dart` and empty
`DART_DEFINES`; do not ship a QA integration target or demo credentials.

## What changed and how it works

### Entry, pairing and authorization

`lib/core/config/platform_support.dart` now reads the backend feature service
in every build mode. The old debug preview/release-only gate was replaced by
`GET /v1/system/feature-flags`. The default is false, failures close access, and
an already-open route observes changes. Setting the flag false closes child-mode
access **without clearing saved native restrictions**, as explicitly requested.
The production flag is currently **true**, explicitly authorized for physical QA;
it is global for compatible builds, not a per-device rollout.

Pairing and returning sessions use the claimed child policy. A mismatching child
response never overwrites another child's native state. Standalone individual
Screen Time authorization is supported; a managed iCloud child account/family
group is not required for this chosen flow. Authorization remains revocable and
standalone users can remove the app; do not promise tamper-proof supervision.

### Policy, limits, offline operation and status

`IosScreenTimeCubit` fetches `/screen-time-policy`, configures
`ScreenTimeManager`, binds real app tokens, starts the native daily monitoring
schedule, and uploads an allowlisted `/screen-time-status` observation.
`ScreenTimePolicy` and `ScreenTimePolicyModel` share cached policy with the
monitor, preserving restrictions across app termination and unsuccessful sync.
Invalid policy does not clear working restrictions. New remote parent rules
need Safini to run/foreground-sync; a force-quit child does not receive immediate
server changes. Status timestamps are observations, not proof a shield blocked
every possible input.

Manual blocks take priority over purchased time. Redemption uses the existing
server wallet/ledger, then refreshes native policy. Sign-out/account changes must
not unlock saved restrictions or transfer another child's mapping. Reward/friend
async disposal and duplicate-purchase guards were hardened. Native policy tests
cover budget arithmetic, expiry, family-local reset and invalid policy retention;
real timed usage and reboot acceptance remain below.

### Installed apps and logos

`FamilyActivityData` provides an independently authorized installed-app inventory
on supported systems. It is not a fabricated fixed catalog. The child uploads
app names/bundle identifiers to `/ios-installed-apps`; opaque Family Controls
tokens remain on the device. The updated parent UI searches all reported apps,
configures per-app rules, and shows source freshness. Disabled rules no longer
show an active limit badge. Always-allowed system/Safini apps are excluded from
enforceable choices.

`IosAppMetadataCache` decorates known bundles with public App Store names/artwork
in parent lists and child Today. Unknown/private apps keep an honest fallback;
the local QA Playground has no public App Store listing. Metadata failures do
not block the enforcement policy pull. The user confirmed the actual YouTube
logo on the physical child after the Today fix.

Customer availability of Apple's data APIs is restricted to eligible EU devices
and EU-region Apple Accounts, approved App & Website Usage access, supported OS,
and the distribution entitlement. Development builds can exercise these APIs
outside that customer eligibility. Therefore this is **not worldwide complete
installed-app visibility**. Install freshness worked; removal freshness remains
unproven on the phone and failed in the simulator.

### Native shield and Android parity

The native shield uses Android's existing Safini mascot and Pine & Sand colors,
readable Dark Mode text, the actual application's localized name, and localized
copy in EN/RU/UZ/KY/KK. On iOS 26.5+, Apple's public
`ShieldActionResponse.openParentalControlsApp` opens Safini. Older systems show
Close app and manual-opening guidance. Navigation never grants time or debits a
wallet. Apple's native shield layout cannot contain Android's arbitrary custom
sheet, balance controls and task rows.

Draft #213 adds a compact native summary and a full Flutter details screen with
balance, allowance, midnight countdown, redemption offer and tasks. Returning
login and token-equality bugs were fixed, but the physical extension cannot
read its shared Keychain presentation cache: **OSStatus -25291
(`errSecNotAvailable`)**. Its generic fallback remains visible and rich context
is unreliable. Do not merge this as validated. Next: implement supported
presentation transport, likely a limited App Group cache for configuration and
action extensions, with exact provisioning capability approval/validation.
Never scrape report-extension data or bypass Apple's sandbox. Current cached
configuration/action profiles lack the App Group permission.

### Why parent usage was empty; the separate new export path

The existing backend intentionally returned `usage_available=false` for every
iPhone `/device-usage` day. That is **unknown**, not evidence of zero usage.
An earlier blanket claim that all iOS usage export is impossible is superseded:
iOS 26.4 added public `DeviceActivityData.activityData(filteredBy:using:)`, which
explicitly supports authorized export to another app/platform. This is separate
from the private DeviceActivityReport extension, which stays unchanged.

Draft #214 adds an explicit Me → Screen Time sharing switch and disclosure.
App-list access does not opt in to activity sharing. After opt-in, the main app
reads only the current user/device and family-local day, exporting app identities
and cumulative seconds. It validates authorization/child/date again after read,
cancels stale reads, and never sends tokens, website visits, Apple IDs or device
identities. Missing data stays unknown. Both parent platforms show reported app
use and source freshness separately from configured enforcement budgets; missing
history is not charted as a complete zero-use week.

API #131 defaults sharing off, binds consent to claimant/family/owner, rotates a
nonce after stop/re-enable, rejects old uploads, and removes shared history on
stop. Snapshots are retained/read for up to 30 family-local days. It is a read
model: no Android enforcement, grants, billing or Fini capability changes.
Production acceptance confirmed sharing still off for the QA child, no snapshot,
unchanged canonical enforcement response, healthy DB, unchanged version policy
and unchanged true child-mode flag. **No personal iPhone activity has been read
or uploaded by this feature.** Before physical use, obtain explicit consent to
share detailed usage with the linked shared QA parent account.

## Validation evidence and exact limits

| Check | Result |
| --- | --- |
| Consolidated #212 product candidate `794590d` | Clean analysis; 1,023 Flutter tests pass, one existing skip; 13 Swift policy tests and five native simulator XTests pass; full CI and build receipts are linked in #212 |
| Draft #214 product head `beb36a136d580f622f6015d6dbd82061e88abe87` | Clean analysis; 1,053 Flutter tests pass, one existing skip; nine simulator native XTests; signed normal iPhone Release and normal Android debug build pass; not installed/accepted on the physical phone |
| Native policy model | 13 Swift tests passed on the exact consolidated product candidate; includes threshold/budget/reset cases, not real iOS enforcement |
| API #131 head `4c418b254bbc7f70b7a224c5804d4012eb9a5ad0` | 906 tests with disposable PostgreSQL; Ruff/pre-commit CI green; migration 0060 upgrade/downgrade/upgrade; consent/upload/parent-read/stop/old-nonce/owner-change isolation |
| Backend production | `6d89d157d233cdcbb7febb3df4dbf268f252c1a5`; [deployment 39486542415](https://github.com/safini-team/safini-api/actions/runs/39486542415) succeeded; read-only live checks passed at 2026-10-20T19:54Z |
| iOS + Android parent installed apps | All 178 reported entries searchable; all 127 independently verified non-Apple installed apps present; 159 public names/artwork; Android parent smoke made no rule writes |
| Physical touchscreen shield | User confirms QA Playground blocked; branded shield observed; user confirms Open Safini opens the app |
| Child Today logos | User confirms YouTube visible and logo correct on normal Release `5adf79d` |
| App termination | Existing shield remained after verified main-process SIGKILL; remote changes waited for foreground sync |
| Actual family midnight | Native snapshot showed shield cleared about two seconds after midnight and app later accessible; continuous main-app termination not established, so this is partial evidence |
| Simulator enforcement | Actual visible blocking failed despite successful native configuration/status; no claim of Android-equivalent 100% simulator E2E |

Previous installed physical candidate (superseded by 1.1.3 above) was normal development-signed Release AOT
`1.1.2 (50)`, product source `5adf79daa8f13d36f70f5daab77933c1b57b25da`.
IPA: `docs/ios-child-validation/device-qa/Safini-Child-QA-Release-1.1.2-50-5adf79d.ipa`
in the preserved shared workspace (not committed); SHA-256
`64182dc7259a71b681f568f676d12c3304ae39ab0b82fc4ba5ab6d7517891a7b`.
All five bundled signatures/profile grants and packaging round trip passed.

The consolidated foundation was also rebuilt and packaged at
`3a14737d4f3d191c9a0fa20650e99471d0f7a1f7` (same tree as merge `c2aa479`):
`Safini-Child-QA-Release-1.1.2-50-3a14737.ipa`, 22,526,275 bytes, SHA-256
`7a3ca7f257247038fe326ea95d6b4c4f43294fb3b7ddd22af21f2239d0f6b565`.
It is saved beside the installed candidate in the shared workspace's
`docs/ios-child-validation/device-qa/`, with a package receipt; that exact older package was not
installed over the user's phone. It has now been superseded by the 1.1.3 install above. It excludes the two incomplete drafts.
Development signing is not distribution/store acceptance.

## Devices, QA data and cleanup state

- Physical child: explicitly designated **iPhone - cretto**, iPhone 15 Pro Max,
  iOS 26.5; CoreDevice `6AA922FE-7D49-52B4-8353-B0D9BC1D44E4`.
  Only Safini and the approved local, account-free/no-network
  `com.safini.qa.Playground` should be opened. Do not open personal apps.
- Child simulator **14 PM**, `4E941E3B-D8DA-40EB-A30C-E032EDD62FFD`.
  User's Apple ID/grants must be preserved; do not repurpose as a parent.
  Keep its Safini stopped while the physical child uses the same QA account.
- Parent-only iOS simulator `4B3B552D-7290-43BC-A544-A550855D0F97`.
- Android parent AVD `SafiniCampaignParentQA_01a1546c`, port 5588, separate ADB
  server port 5038 and task-owned AVD/user directories under the task root.
  Check actual AVD identity before commands; never use global ADB/reset-all.
- QA child `a13cc2db-e4f1-4154-90c1-bce92a61034b`, name iOS Campaign QA1019;
  README demo child `safini.coder@gmail.com`, shared parent
  `safini.team@gmail.com`. README demo login is explicitly authorized; passwords
  stay out of logs, source and chat. Last observed wallet: 100 coins.
- Family timezone `UTC+06:00`, global cap unset. QA Playground's temporary
  zero-base/one-coin/one-minute rule **was restored** to original disabled rule:
  blocked=false, limited=false, can_redeem=false, daily_limit=60,
  cost=100, reward=30. YouTube original 45-minute rule was preserved.
- iPhone Mirroring can inspect the phone, but taps/scrolls often fail
  `noWindowsAvailable`. Never substitute Return for shield buttons: mirrored
  keyboard events reached the underlying QA tap counter despite the shield.
  Direct touchscreen is separately confirmed blocked; keyboard bypass remains
  a material unresolved finding. Apple authentication must be completed locally
  by the user; never ask for a passcode.

## Launch checklist and next work

- [x] Recheck Linear SAF-259/155/154/156 against source. SAF-259 marked Done is
  not full acceptance; SAF-155 Todo has implemented monitor/shields; SAF-154's
  no-status-upload description and SAF-156's no-op claims are stale. No issue
  states were changed. See the dated audit receipts.
- [x] Backend flags, inventory and default-off usage read model deployed with
  CI/migrations and read-only health/version/config acceptance.
- [x] Real physical inventory and names/logos visible in both parent platforms;
  physical touchscreen blocking and basic Open Safini confirmed.
- [x] iPhone beta onboarding with no paywall and no free Pro; funnel analytics
  stored in prod (#220, API #132/#133).
- [ ] Confirm the #219 launch fix on the phone: cold launch a set-up child
  with `devicectl ... --console` and check for no setup flash.
- [ ] Research how Kids360 and other close competitors do iPhone app limits and
  usage outside the EU, then decide on a worldwide usage estimate (monitor
  thresholds or their method). Export and inventory are EU-only for customers.
- [ ] Fix #213 extension presentation transport; verify actual balance/offer,
  task navigation and both shield actions on the phone.
- [ ] Install the exact #214 signed normal Release without uninstalling; obtain
  separate explicit detailed-usage sharing consent. Exercise allow/deny, current
  family-day read, both parent Today views, actual QA app minutes, source age,
  missing-data, stop/purge/re-enable, revocation and account changes. No fake
  personal usage uploads. Then decide whether #214 is ready to merge.
- [ ] Time a fresh short per-app cap on the phone with no earlier same-day
  threshold ambiguity. Test zero/global/manual overrides and threshold firing
  with Safini terminated. Investigate base-zero + already-hit threshold when
  redeeming: purchased allowance might immediately re-shield.
- [ ] Earn coins, debit exactly once, verify a real usable redeemed allowance
  and re-shield on expiry. Include network failure/retry and insufficient coins.
- [ ] Test offline, force-quit and reboot enforcement before opening Safini;
  verify recovery and truthful parent status on both parent platforms.
- [ ] Observe actual family midnight with the main app continuously terminated,
  including bonus expiry, zero base/manual blocks, differing device timezone
  and DST. Clock manipulation is not acceptance.
- [ ] Test fresh invite pairing, used/expired invites, permission denial/revoke,
  clean relinking, sign-out and cross-child mapping isolation on physical builds.
- [ ] Verify install AND removal freshness and supported customer eligibility.
  Do not market complete worldwide installed-app visibility.
- [ ] Resolve/qualify the Mirroring keyboard bypass and physically verify Close
  app. Restrict tests to the local QA app.
- [ ] Obtain distribution Family Controls/App & Website Usage entitlement
  approval and matching profiles for the exact five app/extension IDs. Approval
  looks team-scoped (see 2026-10-21 above); the shield store profiles just were
  never generated. A first Archive -> Distribute on Ramil's team settles it.
  If it fails with "Profile doesn't include the com.apple.developer.family-controls
  entitlement", file the form for ShieldAction and ShieldConfiguration. Validate the exported signed
  distribution bundle and supported customer region/account behavior.
- [ ] Release owner signs off the evidence for the exact distribution candidate
  before an influencer campaign/store release. No store submission is authorized
  by the code-merge request.

## Commands and source entry points

From the isolated target branch, routine checks are:

```sh
flutter pub get
flutter analyze --no-pub
flutter test --no-pub --reporter expanded
swift test --scratch-path /private/tmp/safini-ios-child-validation/swift-policy
python3 scripts/ios/check_screen_time_bundle.py /path/to/Runner.app --distribution
```

For native tests use scheme Runner, dedicated parent destination above,
`-parallel-testing-enabled NO`, explicit `FLUTTER_TARGET=lib/main.dart`, empty
`DART_DEFINES`, dedicated DerivedData and the task's existing SwiftPM cache.
Simulator signing must retain effective entitlements: normal ad-hoc simulator
signing, not `CODE_SIGNING_ALLOWED=NO` followed by post-signing.

Read `ScreenTimeManager.swift`, `ios/ScreenTimeShared/ScreenTimePolicy*.swift`,
`IosScreenTimeCubit`, `IosAppMetadataCache`, and the parent app-rule/inventory
views for the merged foundation. Draft #213 adds the presentation cache,
`IosBlockedAppScreen` and its details view. Draft #214 adds `IosUsageSharingCubit`,
the authorized native reader and parent usage states. Backend controllers
`ios_usage.py`, `ios_app_inventory.py`, `apps.py` and migrations 0059/0060 own
the corresponding APIs. Android enforcement, analytics infrastructure and
billing remain outside this task.

Supporting historical evidence: [launch audit](ios-child-launch-checklist.md),
[inventory design](ios-installed-app-inventory.md), [flag operation](ios-child-feature-flag.md),
and [dated validation receipts](ios-child-validation/). Historical failed checks
are retained; only the results above describe the latest confirmed state.

Apple primary references: [individual authorization](https://developer.apple.com/documentation/familycontrols/authorizationcenter/requestauthorization(for:)),
[installed-app data](https://developer.apple.com/documentation/familycontrols/familyactivitydata),
[authorized activity export](https://developer.apple.com/documentation/deviceactivity/deviceactivitydata/activitydata(filteredby:using:)),
[Open Safini response](https://developer.apple.com/documentation/managedsettings/shieldactionresponse/openparentalcontrolsapp).
