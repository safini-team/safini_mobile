# iOS blocked-app experience

Apple owns the shield over another app. On iOS 26.5+, its primary action opens Safini using `ShieldActionResponse.openParentalControlsApp`. Safini then presents the Android Pine & Sand experience: wallet balance, app name/artwork, reached allowance, next family reset, confirmed redemption, and task navigation. Earlier versions retain the native Close app action.

The native shield uses the same mascot and colors, with a compact policy and last-synced wallet/task/offer summary. Apple’s supported shield configuration has an icon, text and two buttons; it cannot embed the Flutter progress bar or arbitrary task rows. No private launch URLs or responder-chain workarounds are used.

## Data boundaries

- Runner, monitor, shield configuration and shield action share a dedicated device-only Keychain service. Their original default access group remains first, preserving login/PIN storage. Existing cached profiles permit the group; no developer portal changes are required for QA.
- The report extension receives no new access. DeviceActivityReport usage is never exported. Opaque token-to-rule mappings stay native, on the device.
- Policy snapshots contain only configuration and native reached-threshold observations. The full screen displays a filled allowance bar only after its threshold is observed; it does not invent precise intermediate usage.
- Last-synced balance expires after 24 hours. Cached task and offer hints expire after five minutes. Fresh authenticated store/native checks are required for any redemption; the extension cannot spend coins.
- Navigation intent is child-bound, consumed once and expires after five minutes. Profile changes clear cached content. Sign-out clears wallet/tasks/intent while preserving saved restrictions.

## Purchase behavior

A confirmation shows price, granted minutes and before/after balance. Changed price, parent pause, family cap, unknown balance, offline reads, unavailable native monitoring and duplicate taps cannot authorize a new purchase. The existing store cubit owns the server redemption and native policy refresh. A paid grant that is not yet observed as applied stays in a pending state with no second purchase action.

## Validation

Widget tests cover the requested layout, cancellation, changed price, duplicate actions, pending native application, parent pause/cap, unknown/offline balance, task navigation, midnight becoming available, and 320-point layouts at 200% text size. Native XTests cover Keychain isolation, single-use/expired navigation, stale offer expiration, retained restrictions on sign-out, embedded resources, and existing authorization/storage contracts. Signed QA Release verification must check all five effective grants and preserve normal login on update.

Physical acceptance is still required for shield-to-screen navigation, actual earning/redemption and renewed blocking, exact daily timing, offline/reboot/termination, uninstall freshness, and customer distribution eligibility. Simulator status does not prove OS enforcement. A previously observed iPhone Mirroring keyboard bypass remains a release blocker until independently resolved or qualified.
