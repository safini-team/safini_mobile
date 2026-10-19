# Co-parent access QA

SAF-134 requires the API removal endpoint before the app action ships. The
family owner can remove another current parent; the server rejects owner/last
parent removal and rechecks membership for subsequent child, task and plan
requests. A removed adult keeps their account and purchase. If they were the
payer providing Pro, the remaining family can become Free.

## Local regression

```sh
flutter test test/remove_parent_test.dart test/revoked_family_cache_test.dart test/family_json_test.dart
flutter analyze
```

For repeatable presentation checks, use a fresh simulator/emulator:

```sh
ACCOUNT_TRUST_SHOTS=/tmp/account-trust-shots flutter drive --debug \
  --driver=test_driver/account_trust.dart \
  --target=integration_test/account_trust_preview_test.dart \
  -d DISPOSABLE_DEVICE_ID
```

The fixture renders EN/RU owner and co-parent views with fictional data. The
action must appear only to the owner. The driver writes four screenshots. It
does not sign in, remove a production membership, or establish backend/device
payment behavior. Backend authorization, invite invalidation, notifications,
purchase ownership and concurrent deletion are covered in the API PR.

## After the reviewed API is deployed

Run `make openapi` against production after the API deploys, commit the spec
refresh on this PR, and require the vendored-contract CI check to pass before
merging the mobile change. The deployment and spec refresh remain pending.

Use disposable parent
accounts and a sandbox purchase with the existing payment QA helper, never
personal accounts. Verify owner A removes B, the list updates, the subscription
refreshes, and B's still-valid session can no longer read or change the old
family's children/tasks/plan or use its old invite codes. On B's next open,
verify the current-family 404 clears the old cached family and offers Create
or Join; close and reopen again to confirm the old dashboard stays gone.
This deployed API/device check remains unverified. The local cache regression
covers confirmed 404 and preserves cache on network/server failures. Verify that a new
owner-issued invite works subject to the current plan's parent limit.

If B paid, their purchase remains theirs and the old family loses that shared
entitlement unless another valid source provides Pro. Removal is not a store
cancellation or account deletion. Clean up the exact disposable accounts using
the existing helper, including after an interrupted run.
