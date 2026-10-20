# Authorized iPhone installed-app visibility

> Current implementation, release status and continuation checklist: [iPhone child handoff](ios-child-handoff.md).
> Earlier dated audit conclusions below are historical evidence.

This candidate adds Apple's `FamilyActivityData.installedApplications` path.
It requires iOS 26.4+, the Runner App and Website Usage entitlement, and Apple's
additional `approvedWithDataAccess` grant. Customer use is restricted by Apple
to devices in the EU with an EU-region Apple Account. Development testing can
be available elsewhere. Ordinary Screen Time approval alone does not expose
installed names or identifiers. This is not worldwide Android parity.

Sources: [eligibility](https://developer.apple.com/documentation/familycontrols/familyactivitydata),
[installed applications](https://developer.apple.com/documentation/familycontrols/familyactivitydata/installedapplications),
[entitlement](https://developer.apple.com/documentation/bundleresources/entitlements/com.apple.developer.family-controls.app-and-website-usage).

## Data and rule flow

1. The person approves Apple's separate app-data access on the child iPhone.
2. Native code reads the complete available list, rejects partial/malformed
   results, and returns only names and bundle identifiers to Flutter.
3. The claimed child uploads to `/v1/children/{id}/ios-installed-apps`.
   Backend [#130](https://github.com/safini-team/safini-api/pull/130) is deployed.
4. The server returns stable rule slugs. Native code checks the complete response
   against that actual enumeration and binds the slugs to private Apple tokens.
5. Updated iOS or Android parent clients show the reported list, its last complete
   sync time, search, and the existing rule editor. A failed enumeration preserves
   the last list with an explicit stale notice and disallows new rules from it.
6. New parent rules map automatically on the next child sync. Tokens remain in
   native storage; usage reports, websites and tokens are never uploaded.

Phone, Messages, Settings and Safini remain always allowed. Unsupported or
unapproved devices show setup/eligibility guidance and the existing catalog
fallback, labeled as such. Old Android snapshots never stand in for iPhone apps.
Apple documents `Application.localizedDisplayName` as nil outside the shield
configuration extension. This candidate therefore falls back to the bundle
identifier when Apple supplies no name; the observed simulator rows use those
identifiers. It does not promise friendly names or icons for arbitrary apps.
See [Apple name availability](https://developer.apple.com/documentation/managedsettings/application/localizeddisplayname).

A compatible parent update is required; the current App Store parent cannot
acquire this new list UI from a backend flag alone.

The complete list is independent of rule capacity: the existing native policy
accepts at most 50 saved rules. The aggregate cap still covers apps in the saved
policy, not every installed app or newly installed apps while Safini is closed.
The backend rejects new inventory rules above capacity. This is a remaining
product limitation and must not be described as whole-device Android parity.

## Validation and physical acceptance

Local automated checks: 1005 Flutter tests pass, one existing skip; analysis is
clean; 13 Swift policy tests pass. Tests cover a 25-app child upload and parent
list/search/edit outside the catalog, stale inventory, logout races, privacy,
metadata outages, and failed native bindings preventing redemption.

The guarded `integration_test/ios_app_inventory_smoke_test.dart` is restricted
by its host driver to dedicated 14 PM. It observes actual native data and never
grants OS permissions. Supply authorized QA credentials through a local
`--dart-define-from-file` file, never source or committed build settings. Always
use `--keep-app-running`; restore normal `lib/main.dart` afterwards.

A successful harness run that reports `permission_required` proves observation,
not complete inventory or enforcement. After the person completed Apple authentication, 14 PM returned 27 real apps.
The updated parent UI successfully searched every reported identifier, including
both installed user apps checked independently against the simulator registry.
The real parent UI also saved a block for QA Playground outside the catalog.
After child foreground sync, native status reported one selected application,
monitoring active and a shield active, and the child UI displayed the block.
The app nevertheless opened and its Play counter advanced from 31 to 32.
A second control, Safari, also opened after its own block reached the child.
**Visible simulator enforcement failed; status is only a device observation.**
Temporary rules were disabled through the normal API; the original YouTube
rule and 100-coin wallet were retained. Two new inactive QA rules remain.

New-install propagation passed: the parent's API inventory changed 27 to 28
when a separate disposable probe was installed. After that probe was uninstalled,
Apple's successful enumeration still returned its identifier, including after
app restart and the dedicated child reboot. Removal freshness therefore did not
pass. Login and the expanded grant survived restart/reboot. Physical customer
freshness and enforcement remain required acceptance evidence.

Current published main `3c028c6` was integrated in this isolated branch without
conflicts. The final main-compatible suite has 1005 passes and one existing skip,
with clean analysis. This incorporates the current family-access fixes and keeps
main's release version; no shared checkout or GitHub mobile PR was merged.

Before campaign rollout, use a signed physical child iPhone to verify actual
installed-list completeness including an app outside the catalog; new install
and uninstall refresh; parent visibility from both platforms; block/unblock;
daily and aggregate limits; earn/redeem once and re-shield; permission revocation;
offline use; termination; reboot; family midnight/DST reset; and account isolation.
Check EU customer eligibility and the App Store distribution entitlement/profile
separately from development signing. Do not infer physical success from tests,
simulator grants or accepted Managed Settings setters. The backend feature flag
remains an access switch; turning it false preserves saved native restrictions.

The consolidated review target is [mobile #208](https://github.com/safini-team/safini_mobile/pull/208)
against current main, including the earlier iPhone draft stack (#197, #198,
#202, #203, #205, #206, #207). It remains a draft; none of those mobile PRs
was merged. Build the isolated branch, with normal `lib/main.dart`, rather
than the shared checkout or an older preview package.
