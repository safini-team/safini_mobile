# Meta iOS app measurement

Safini uses FacebookCore 18.1.1 through Swift Package Manager in the Runner
target only. Meta App ID: `1856800318808561`; bundle ID: `com.safini.app`;
App Store ID: `6761075183`.

Meta developer app status: **Published**, verified in the app dashboard on
2026-10-24. Ad account `1130293052654751` is authorized. This is the Meta
developer registration, separate from submitting iOS version 1.1.5 to Apple.

## Required configuration before release

`META_FACEBOOK_CLIENT_TOKEN` in `ios/Flutter/Meta.xcconfig` is configured from
the Safini Meta app's **App settings → Advanced → Security** (verified on
2026-10-24). If Meta rotates the Client Token, update this file before building.
This value is distributed in the app. Never put an App Secret or a server
access token here. An empty token disables Meta measurement without breaking
onboarding; do not ship the measurement update with this value empty.

## Events and privacy

The SDK starts only after the parent onboarding choice or a restored account
whose account type is explicitly `parent`. It publishes its install event and
app activation through `AppEvents.activateApp()`, including foreground resumes
while in parent mode. Selecting child mode or signing out disables further
explicit event calls. A session without a parent choice and child sessions do
not initialize Meta.

| Signal | Meta event | Trigger |
| --- | --- | --- |
| Install and app activation | SDK install / `fb_mobile_activate_app` | Parent mode, including foreground resumes |
| Onboarding step / Back | `safini_onboarding_step`, `safini_onboarding_back` | Fixed screen IDs only |
| Onboarding completed | `fb_mobile_tutorial_completion` | Initial family/plan setup finishes |
| Parent registration | `fb_mobile_complete_registration` | An authenticated user without an account type successfully creates or joins as a parent; deduplicated locally by account |
| Sign-in outcomes | `safini_signin_started`, `_completed`, `_cancelled`, `_failed` | Explicit parent flow; provider is `apple`, `google`, or `email`, never the address/error text |
| Paywall view / exposure / close | `fb_mobile_content_view`, `safini_paywall_exposure`, `safini_paywall_closed` | View, resolved offering shown, explicit close |
| Plan selection | `safini_plan_selected` | Parent selects a product on the native paywall |
| Checkout start | `fb_mobile_initiated_checkout` | Purchase requested in either paywall implementation |
| Checkout outcomes | `safini_checkout_cancelled`, `_failed`, `_pending` | Store callbacks; no revenue |
| Free App Store trial | `StartTrial` | Verified production transaction with a zero-price free trial |
| Paid subscription | `Subscribe` | Verified production purchase callback, actual transaction amount and currency |
| Other paid purchase | `fb_mobile_purchase` | Verified production non-subscription purchase callback, actual amount and currency |
| Restore outcomes | `safini_restore_started`, `_completed`, `_empty`, `_failed` | Restore flow; never counted as revenue. RevenueCat-built paywalls expose completion/error callbacks only |

Paywall conversion events carry the resolved offering identifier, placement,
layout, and renderer when available. Purchase events retain the variant present
at checkout, even if the currently displayed offering changes. These dimensions
support comparing existing RevenueCat experiments; this change does not launch
an experiment or change its traffic allocation. Native paywall plan selection
is observed; the RevenueCat-built view does not expose a selection callback.

Native StoreKit verifies the transaction ID supplied by RevenueCat before
recording revenue. Transaction IDs stay on the device for duplicate prevention
and are not sent as Meta event parameters. Sandbox, unverified, revoked,
family-shared, missing-price, and missing-currency purchases are excluded.
Restores and entitlement refreshes do not trigger paid events. A subscription
uses `Subscribe` rather than also emitting `Purchase`, to avoid counting the
same revenue twice.

This client implementation reports purchases made while the app is running.
Trial-to-paid conversions and renewals occurring while the app is closed need
the RevenueCat → Meta server integration, which is not configured by this code.
If that integration is added, remove overlapping client revenue events or
implement shared deduplication first. See the
[RevenueCat integration guide](https://www.revenuecat.com/docs/integrations/attribution/meta-ads).

Automatic event logging and IDFA collection are disabled. Event data usage is
limited to analytics and conversion measurement. No Safini user ID, child ID,
onboarding answers, task content, email addresses, or first-party funnel batches
are forwarded. Selected event hooks are separate from first-party funnel
analytics. Once initialized, the SDK may finish its own configuration/network
work; switching roles does not unload the SDK.

Meta's dashboard settings were saved and reloaded on 2026-10-24 with IDFA
collection **No**, iOS automatic purchase logging **No**, and automatic SDK
event logging **Off**. Keep these settings aligned with manual reporting to
avoid duplicate events or a dashboard override of the app's logging flag.

The existing native SKAdNetwork install registration remains the sole owner
of SKAN conversion values; Meta's SKAN conversion reporter is disabled.
The Meta package includes its vendor privacy manifest. Review the privacy
policy and App Store privacy answers against the actual SDK data collection
before submitting the update; disabling IDFA does not mean no data collection.

## Validate the release

1. Confirm the built app's `FacebookAppID` and nonempty `FacebookClientToken`
   match the same Meta app (do not paste the token into logs).
2. On a real iPhone, open the new version and choose the parent flow. Check
   Meta Events Manager for install/activation events from that app.
3. Background and reopen in parent mode; confirm activation. Repeat from a
   clean install with child mode and confirm no Meta initialization/events.
4. Confirm the app remains connected to ad account `1130293052654751`, and
   recheck AEM eligibility after Meta has processed the events. The SDK does
   not guarantee immediate eligibility or retroactive attribution.

Adding a native SDK requires a new iOS build and App Store release; it cannot
be delivered to version 1.1.4 through a Dart-only patch. This code change does
not publish a campaign or change the running campaign.

SDK source: <https://github.com/facebook/facebook-ios-sdk/tree/v18.1.1>

## Local verification for 1.1.5 (3)

- Full Flutter analysis passed.
- 108 focused Flutter tests passed across Meta privacy/context, onboarding,
  both paywall paths, store identity, sign-in, and family cache behavior.
- Four native purchase classification tests passed: discounted revenue,
  zero-price trials, excluded environments/ownership, and invalid prices/currencies.
- Unsigned iOS release build passed, with App ID and Client Token checked in
  the built plist and Meta frameworks/privacy manifests present.
- No live production purchase or Meta ingestion has been verified yet; that
  requires the new build on a real device and actual events.
