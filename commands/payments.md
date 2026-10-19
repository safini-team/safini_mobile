# Payment QA

Requirements come from SAF-213, SAF-297, SAF-301, SAF-302 and SAF-309. SAF-309
supersedes SAF-295's original "keep with original App User ID" decision:
RevenueCat must transfer an Apple receipt restored by a new signed-in parent.
The API remains authoritative for family access.

## Automated regression checks

```sh
flutter test test/pro_paywall_test.dart test/revenuecat_store_test.dart \
  test/revenuecat_paywall_test.dart \
  test/auth_session_cubit_test.dart test/intro_onboarding_test.dart
flutter analyze
flutter test test/network_timeout_test.dart test/auth_token_provider_test.dart
```

These cover identity changes, late responses, placement races, failed offer
loading, duplicate purchase prevention during webhook lag, second-parent access,
trial copy, native store identity serialization and the `safini_pro` entitlement.
The network checks use a real connected-but-stalled HTTP server, and verify
that a timeout releases callers and a later retry succeeds without signing out.

## Real RevenueCat → webhook → API test

Use a fresh iOS simulator. Never erase a developer's simulator or use the README
demo accounts for deletion tests. RevenueCat's Test Store purchases are sandbox
data and do not charge Apple. The test refuses an `appl_` key and non-QA emails.

```sh
# Read the existing public Test Store SDK key from RevenueCat → API keys.
export REVENUECAT_TEST_KEY=test_...
python3 tool/payments/accounts.py prepare --ssh-host ubuntu@HOST \
  --output /tmp/payment-e2e.json
python3 tool/payments/run.py --device FRESH_SIMULATOR_UDID \
  --defines /tmp/payment-e2e.json --output /tmp/payment-e2e-results
# Always run this, including after an interrupted or failed test:
python3 tool/payments/accounts.py cleanup --ssh-host ubuntu@HOST \
  --output /tmp/payment-e2e.json
rm /tmp/payment-e2e.json
```

The provisioning script runs in the existing `safini-api` container over SSH.
Its Supabase administrator credential stays on the server. Each run creates
three new users with random credentials and a unique `payment_e2e_run` marker.
Cleanup checks each exact user ID, email and run marker, then uses `DELETE /v1/me`
to remove that account and its API data. The manifest is a private temporary
file; never commit it or the resulting integration-test app binary.

The integration test mounts the real paywall, presses Continue, and uses Maestro
to respond to RevenueCat's native test sheet. It checks canceled and failed
purchases, successful purchase and trial activation through the deployed webhook,
EN/RU active-plan UI, second-parent access without an upsell, account deletion,
fresh-account isolation and an empty restore. Every successful checkpoint and
native sheet gets a screenshot. `results.json` lists completed assertions;
`flutter.log` contains failure details. An SDK success alone never passes the
purchase test: the API must return `source: test_store` and Pro.

Pass `--wait-renewal` to the runner to also wait for the yearly product's
accelerated one-week trial to renew into a paid subscription (about 5 minutes).
The check requires the API to clear `is_trial`, retain Pro and auto-renewal,
and move the expiration forward. It refreshes RevenueCat's customer status as
well as the family API, and tolerates a temporary Free response while the renewal
webhook is in flight.

## Apple sandbox checks

Test Store cannot reproduce a shared Apple ID receipt. These require an iPhone
or an Apple sandbox setup with the platform SDK key:

`integration_test/apple_payments_test.dart` automates the real paywall, API
activation, same-account restore, account deletion, receipt transfer to a fresh
parent, and cancellation status with access retained until expiry. It requires
a development-signed iPhone build and an Apple sandbox tester. The operator
confirms Apple's purchase sheet and cancels in the in-app Manage sheet.

```sh
export REVENUECAT_IOS_KEY=appl_...
python3 tool/payments/accounts.py prepare --apple-sandbox --ssh-host ubuntu@HOST \
  --output /tmp/apple-payment-e2e.json
FLUTTER_LLDB_DEBUGGING=true flutter test integration_test/apple_payments_test.dart \
  -d IPHONE_UDID --dart-define-from-file=/tmp/apple-payment-e2e.json \
  --reporter expanded
python3 tool/payments/accounts.py cleanup --ssh-host ubuntu@HOST \
  --output /tmp/apple-payment-e2e.json
rm /tmp/apple-payment-e2e.json
```

An SDK restore alone never passes: the deployed API must return Apple Pro for
the new parent. Cancellation must clear `will_renew` while access and a future
expiration remain. All three disposable users are deleted in teardown.

## Full onboarding on iOS and Android

`integration_test/onboarding_test.dart` starts `main.dart`, completes the quiz,
signs in with a fresh QA user and verifies the deployed family API contains
exactly one child and the two selected goals. On iOS it requires store offers
and the Apple paywall without starting Fini's no-card trial. On Android it
requires the Fini trial, the web account button and an authenticated web link.

Prepare another private manifest with the account helper above, then run:

```sh
PAYMENT_E2E_OUTPUT=/tmp/onboarding-results flutter drive --debug \
  --target=integration_test/onboarding_test.dart \
  --driver=test_driver/integration.dart -d DISPOSABLE_DEVICE_ID \
  --dart-define-from-file=/tmp/onboarding-e2e.json \
  --dart-define=E2E_SCREENSHOTS=true \
  --dart-define=E2E_LOST_GOAL_RESPONSE=true
```

The lost-response option discards one successful goal-save response after the
deployed API commits it. The test must show retry, retain the pending plan and
finish with exactly two goals. `E2E_OPEN_WEB=true` on Android also presses the
real web button. Inspect the browser checkout, then return to Safini within
three minutes; the test verifies that returning without payment retains Free.
Opening a page alone is not evidence of a successful Paddle transaction.
The driver writes `results.json` and rejects a run unless the assertions and
account deletion both finished, even if the framework reports an early success.

Paddle's live Checkout configuration must have the approved default payment link
`https://safini.fun/account/`. Without it, the SDK opens a generic error screen
and the browser console reports `transaction_default_checkout_url_not_set`.
Verify the actual monthly and yearly forms, including the regional prices,
without submitting a live payment.

For an iPhone where Xcode's debug launch cannot attach, build the same test with
`flutter build ios --profile --target=integration_test/onboarding_test.dart`,
the private defines, and `--dart-define=E2E_DEVICE_REPORT=true`. Install and launch
with `devicectl`, then copy `tmp/payment-e2e` from the app's data container.
`results.json` must contain `passed: true`, `finished: true` and
`account_deleted: true`. The report contains checkpoint names, not credentials.
Do not build iOS and Android concurrently in the same Flutter checkout.

Always run account cleanup after the test, remove its private manifest, and
replace any physical-device integration build with a normal `lib/main.dart`
build without QA defines.

Additional manual cases:

1. Buy with disposable parent A; verify its family becomes Pro.
2. Restore on another device as A; verify the same family remains Pro.
3. Delete A through the app, create disposable parent B on the same Apple ID,
   and tap Restore. Verify RevenueCat emits TRANSFER, B becomes Pro and the
   subscription no longer belongs to A.
4. Open Manage from the active plan. Verify Apple's in-app sheet shows the
   sandbox subscription. Cancel; access must remain until its expiration.
5. Exercise renewal, expiration, billing retry/grace and refund. Verify both
   RevenueCat and the API, then resume the app and verify the displayed plan.
6. Check hard onboarding for a non-exempt storefront, delayed close in an
   exempt storefront, restart while unpaid, and offline/retry behavior.

Do not count Test Store's empty restore as proof of Apple receipt transfer, or a
canceled purchase sheet as proof of canceling an active subscription.

References: [SAF-309](https://linear.app/safini-team/issue/SAF-309),
[RevenueCat Test Store](https://www.revenuecat.com/docs/test-and-launch/sandbox/test-store),
[restore behavior](https://www.revenuecat.com/docs/getting-started/restoring-purchases).
