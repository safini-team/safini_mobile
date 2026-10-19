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
```

These cover identity changes, late responses, placement races, failed offer
loading, duplicate purchase prevention during webhook lag, second-parent access,
trial copy, native store identity serialization and the `safini_pro` entitlement.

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
