# Empty iPhone picker investigation

October 20, 2026. Child: the designated 14 PM, iOS 26.5 (23F77).
[Sanitized diagnostic receipt](picker-root-cause.json).

## Findings

Safini has actual individual authorization and effective Family Controls grants.
App & Website Activity is enabled. Apple Settings' own Add App Limit picker is
also empty. Fresh Safari use, cold launch and child-only reboot did not populate
it. This is not evidence that an Apple child account or Family Sharing is needed.

The Apple **UsageTrackingAgent** crashes with EXC_BREAKPOINT/SIGTRAP in CloudKit.
Its log names the missing `com.apple.developer.icloud-services` entitlement.
Read-only inspection of that executable's effective simulator entitlements
confirms the entitlement is absent in both installed runtimes, 26.5 and 27.0.
ScreenTimeAgent repeatedly cannot connect to `com.apple.coreduetd.knowledge` and
fails to sync usage. ActivityPickerExtension reports that its usage store's
`Store.plist` is missing. These are separate Apple processes; Safini's app or
extension entitlements do not change their grants. No runtime was modified.

A supported presentation experiment replaced the nested sheet with Apple's
inline `FamilyActivityPicker` and refreshed the existing `.individual` grant.
The picker loaded categories, but Entertainment expanded with no app rows and
Safari/Safini searches stayed empty. The experiment was removed from the final
source because it did not fix enumeration. No fabricated tokens or usage-store
fixtures were used.

The investigation exposed a separate **Safini startup freeze**. A process sample
shows `configurePolicy` calling `DeviceActivityCenter.stopMonitoring` on the main
thread even before any app has been selected, then waiting synchronously for the
failing OS service. The fix skips that unnecessary stop/clear on an unlinked
device during policy sync, initial authorization cleanup and empty monitoring
installation. Retained selections still receive cleanup when their rules are disabled.
The actual setup screen became responsive with the guard in place. The live QA
test now reapplies the same server policy with a ten-second bound and records its
completion time. This fix does not claim the Apple inventory is repaired.

## Separate target app and test-runner correction

A small native app built from local source (`com.safini.qa.Playground`) requests
no permissions and has no networking. Its Play button and counter work. It spent
about 122 seconds in the foreground, including three Play taps. After restored
Safini authorization, searching Playground still produced no results; Games
expanded without any individual application rows. After another child-only
reboot, Playground search was still empty. At 12:04 (UTC+06), Apple's own
Settings → Screen Time → App Limits → Add Limit also returned no Playground
results and kept Next disabled. The comparison ended without saving a system
limit. [Comparison receipt](apple-settings-playground.json). No substitute token
was saved.

The first live regression completed in 6 ms. Flutter drive then uninstalled its
test app as its default cleanup, removing the demo login and Screen Time grant.
A subsequent run correctly refused to proceed with a missing QA account. The
approved demo login and access are now restored. The **final shared-guard live
regression passes**, with approved authorization, the intended child, loaded
policy, no sync failure and **3 ms** policy reapplication. It reports zero mapped
apps and inactive monitoring/shields; it does not claim enforcement.
[Final live receipt](restored-access-live-regression.json).

Use `flutter drive --keep-app-running` for every further live run, then replace
the harness with the normal preview using `simctl install` without uninstalling.
That replacement was completed and its five-bundle simulator grants pass. After
a child-only shutdown/boot, the normal app retained the login, pairing and picker
access. The user's Apple Account remains intact. Parent Limits shows a fresh
11:55 AM (UTC+06) **Setup needs attention** observation, the 45-minute YouTube rule,
no overall cap and 100 coins. This proves state/status persistence only.

The final shared guard also passes 35 focused Flutter tests, clean analysis,
12 Swift policy tests, four native XTests and simulator/unsigned release packaging.
[CI at 94f4a02](https://github.com/safini-team/safini_mobile/actions/runs/39369180902)
passes all selected jobs; Android build was intentionally skipped.

## Other implementations and published reports

- [Apple's picker documentation](https://developer.apple.com/documentation/familycontrols/familyactivitypicker): both direct embedding and sheet presentation are supported. On an individually authorized device, the inventory comes from that same device. Applications remain opaque tokens chosen by the user.
- [Apple developer forum: picker bugs](https://developer.apple.com/forums/thread/724165): a shipping app developer describes category expansion and stale rendering issues, including scroll/reopen workarounds. Apple's reply requests feedback; it does not provide an alternate inventory API. Our picker search remains empty and the underlying usage store is missing.
- [one sec's own known-issues guide](https://feedback.one-sec.app/help/articles/0915512-screen-time-api-issues-and-known-bugs-ios): its picker crash suggestions include pasting/dictation and updating iOS. These address search crashes; Safini's searches complete with no results.
- [HonorFit's implementation report](https://honorfitapp.com/blog/ios-screen-time-api-guide/): its iOS 26 simulator also had no selectable apps or monitor execution. Its authorization observation differs from ours: actual authorization did complete on 14 PM. Its React Native saved-selection prop workaround does not apply to Safini's native Swift picker.
- [expo-app-blocker's source and usage guide](https://github.com/eylonshm/expo-app-blocker): uses the same native inline/modal picker and describes physical-device requirements. It provides no simulator inventory bypass.
- [OpenAppLock's implementation notes](https://github.com/brendan-ch/OpenAppLock/blob/main/AGENTS.md): reports limited simulator picker inventory and no DeviceActivity callbacks. These are that author's observations, not a guarantee about all runtimes.

No reviewed implementation supplies a supported repair for the failing Apple
simulator agents. Apple also documents two different public APIs worth separating
from the picker-based shield and timed-limit path:

- [FamilyActivityData](https://developer.apple.com/documentation/familycontrols/familyactivitydata)
  exists from iOS 26.4. It requires `approvedWithDataAccess` and the separate
  app-and-website-usage entitlement. Apple permits development/testing in any
  region, but customer installations require both EU location and an EU Apple
  Account region. It is not a general inventory replacement for this campaign
  or Safini's iOS 17.4 deployment baseline. No broader usage-data access was added.
- [ApplicationSettings.blockedApplications](https://developer.apple.com/documentation/managedsettings/applicationsettings/blockedapplications-swift.property)
  accepts application objects, including the public
  [bundle-identifier initializer](https://developer.apple.com/documentation/managedsettings/application/init(bundleidentifier:)).
  Apple describes this setting as hiding apps and preventing launches. Replacing
  the configured shield flow with app hiding would not validate the existing
  token-based monitoring, branded shield or earned-time behavior. No such
  replacement was introduced, and no application token was invented.

The remaining release proof must use a signed physical iPhone with ordinary
individual authorization and installed matching target apps. Keep the release
gate. The inventory failure is observed on this simulator; it is not a claim
that every simulator/runtime has the same behavior.

## Signed physical QA preparation

A development-signed Debug preview was built from the final native revision and
verified with deep/strict signature checks. All five effective signatures have
Family Controls; only Runner and monitor have the App Group. Their profiles
permit the effective grants, with four registered devices common to all five.
[Signed capability receipt](signed-device-qa-summary.json) and
[package hash](signed-qa-package-summary.json). The IPA remains local and is not
included in this repository. No physical installation was performed.

The cached report profile permits an unused App Group although the report's
actual signed entitlements do not request it. Refresh that profile before strict
distribution validation. No usable distribution identity or distribution profiles
for the two new shield targets were found locally. This cache inspection does
not query Apple's portal or prove whether distribution approval exists there.
[Cached signing summary](cached-signing-summary.json).

## Reproduction without reading user data

Use the designated UUID explicitly; do not use `booted` or reset a simulator.

```sh
xcrun simctl spawn 4E941E3B-D8DA-40EB-A30C-E032EDD62FFD launchctl list
xcrun simctl spawn 4E941E3B-D8DA-40EB-A30C-E032EDD62FFD log show --last 10m --style compact --predicate 'process == "UsageTrackingAgent" AND eventMessage CONTAINS "icloud-services"'
xcrun simctl spawn 4E941E3B-D8DA-40EB-A30C-E032EDD62FFD log show --last 10m --style compact --predicate 'process CONTAINS "ActivityPicker" AND eventMessage CONTAINS "Failed to open usage store"'
```

The private process sample and raw diagnostics remain in the task's temporary
validation directory. The committed receipt includes only error summaries,
runtime versions and test outcomes: no credentials, Apple Account identifiers,
auth sessions, app-selection tokens or activity history.
