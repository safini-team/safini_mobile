# Invite links: add a child or a co-parent by sharing a link

Status: phase 1 built in the app and the API on 2026-11-11 (see [What is built](#what-is-built)).
The landing page is built in safini-team/landing#57. Until it is merged a shared link is a 404, and
until the domain files and the iOS capability are in place the link opens that page instead of the app.

## Problem

Today a parent connects a second phone by reading out a 4-character code. The other person has to find
Safini in the store, install it, pick the right role, find the code screen and type the code. Every one of
those steps is a place to drop out, and the parent often does not have the other phone in hand.

## Goal

The parent taps **Share**, picks a messenger, and sends one link. The recipient taps it, gets the app if
they do not have it, and lands on a screen that already knows the invite. They confirm with one tap.

The code stays. It is the fallback for every case where the link cannot carry the invite through, and for
families sitting next to each other.

**Success measure:** share of issued invites that end in a connected phone, and the median time from
issue to connect. We do not track either today, so the first release has to add the events
(see [Analytics](#analytics)).

## What exists today

| Piece | State | Where |
| --- | --- | --- |
| Child code issue | `POST /v1/children/{child_id}/invite-code`, 4 chars, 24 h, a new code replaces the old one | [family_repository_impl.dart](../lib/features/models/data/repositories/family_repository_impl.dart) |
| Child code claim | `POST /v1/children/claim`, 10 attempts per user per 5 min | [enter_invite_code_page.dart](../lib/features/common/auth/presentation/pages/enter_invite_code_page.dart) |
| Parent code issue | `POST /v1/families/current/parent-invite-code`, same rules | [family_sheets.dart](../lib/features/parent/presentation/widgets/family/family_sheets.dart) |
| Parent code join | `POST /v1/families/join` | [join_family_page.dart](../lib/features/common/auth/presentation/pages/join_family_page.dart) |
| Share, child | The child sheet already shares text: store link plus "choose I'm a kid and enter the code" | `_send` in family_sheets.dart |
| Share, parent | None. The parent sheet shows the code only | `_ParentSheet` in family_sheets.dart |
| Share, add-child flow | None. The pairing step shows the code and three instructions | [add_child_page.dart](../lib/features/parent/presentation/screens/family/add_child_page.dart) |
| Store redirect | `https://safini.fun/get` picks the store by device | landing repo |
| Deep links | Only the custom scheme `safini://children/<id>/protection`. No `https` links open the app on either platform | [app_router.dart](../lib/core/app/app_router.dart), [push_deep_links.dart](../lib/core/notifications/push_deep_links.dart) |

So the share sheet is half there for children, but the link in it only opens the store. Nothing carries
the invite into the app.

## Proposed experience

### Sender (parent)

A **Share invite** button next to the code in three places: the add-child pairing step, the child sheet
(replaces today's "Send to phone" text), and the parent sheet.

Message text, translated into all 12 app languages:

- Child: `Open this on {name}'s phone to connect it to Safini: https://safini.fun/join/child/ABCD` then
  `If it asks for a code: ABCD`
- Co-parent: `Join our family on Safini: https://safini.fun/join/parent/ABCD` then
  `If it asks for a code: ABCD (valid 24 hours)`

The code stays in the text on purpose. If the link fails, the recipient still has what they need.

The message must not name a platform or a store. The link decides that.

### Recipient

| Recipient state | What happens |
| --- | --- |
| App installed, signed out or new | App opens, sign-in, then a confirm screen with the code filled in |
| App installed, signed in, no family | Confirm screen straight away |
| App not installed | Landing page, store, install. On first open the invite is restored where the platform allows it (see below). Otherwise the landing page and the message both say "tap the link again after installing", which then opens the app with the invite |
| Already a parent in another family | Explain that they are in a family already. No silent switch |
| Already a parent in this family | "You're already in this family", go home |
| Phone already paired as a child | Explain it is paired. The re-connect case only proceeds after an explicit confirm, because claiming moves the profile and unpairs the old phone |
| Code expired or replaced | "This invite expired, ask for a new one", with the manual code screen one tap away |
| Child link opened on a phone where child mode is off | Child mode on iOS is behind a feature flag. The page and the app must say so instead of dead-ending |

### Rule: a link never joins anyone by itself

Tapping a link always ends on a confirm screen ("Connect this phone as Amir's?" / "Join the Salihar
family as a parent?"). The user taps to accept.

Without this, anyone could send a child-invite link to an adult, and one tap would hand that person's
phone to a stranger's parental controls. The confirm screen is the product's defense, so it is not
optional polish.

## How the invite survives the install

This is the hard part, and the answer differs by platform.

- **Android phones:** the store passes a referrer string through the install. The landing page adds the
  invite to the store URL, the app reads it on first launch. Reliable, no third party.
- **iPhones:** the store passes nothing. Options:
  1. **Tap the link again after install** (recommended for v1). Works every time, costs one extra tap,
     needs only clear copy on the landing page and in the message.
  2. Clipboard: the landing page copies the code, the app offers "Paste code". iOS shows a paste
     permission prompt, which reads badly in a kids' app. Use only as a button the user taps, never
     automatically.
  3. A third-party deferred-link SDK (Branch, AppsFlyer). These match installs by device fingerprint.
     Not recommended: a child-facing app sending device fingerprints to an ad-tech vendor is a privacy
     and store-review risk out of proportion to one saved tap.

In every case the manual code screen is one tap away and the code is in the message.

## What is built

### App (`feat/invite-links`)

- **Link format** `https://safini.fun/join/<child|parent>/<code>`, plus `safini://join/<kind>/<code>` for
  the landing page's "Open Safini" button. Parsed strictly in
  [invite_link.dart](../lib/core/invites/invite_link.dart); anything else is ignored.
- **Parked invite.** A tapped link is saved on the phone
  ([pending_invite.dart](../lib/core/invites/pending_invite.dart)) so it survives sign-in and a restart,
  and is dropped after 24 hours. It enters through the splash screen like a tapped alert.
- **Confirm screen** ([invite_page.dart](../lib/features/invites/invite_page.dart)). Signed out: says
  what the link is for, then "Sign in to continue". Signed in with no role: one button to accept. A
  parent, a paired kid phone, or a child link where child mode is off: an explanation and no accept
  button. "Not now" forgets the invite.
- **Share buttons** on the add-child pairing step, the child sheet and the parent sheet. The message
  carries the link and the code, in 12 languages, and names no platform.
- **Refusal reasons** read from the `X-Safini-Error` header and shown in the user's language. Against
  an API without the header the screen falls back to "expired or already used".
- **Link intent filter** for `https://safini.fun/join/` in the manifest, with verification on.

### API (`codex/invite-links`)

- **A live code is kept.** Both issue endpoints return the current code again, valid for another
  24 hours, and replace it only with `?rotate=true`. Reopening the sheet no longer kills a shared link.
- **`X-Safini-Error`** on a refused claim or join: `invite_not_found`, `invite_expired`,
  `already_in_family`, `already_child`, `parent_account`. Status codes and messages are unchanged.

### Answers found in the API source

- A parent code is single-use: it is cleared when the first adult joins.
- Claim already refuses a caller who is a parent, and join refuses a caller who is a child.
- The inviting parents already get a `parent_joined` push.
- Child and parent codes live in different columns. The link carries the kind, so a code is only ever
  tried against its own endpoint.

## Still to do

| # | What | Owner | Blocks |
| --- | --- | --- | --- |
| W1 | `https://safini.fun/join/<kind>/<code>` page | landing repo, built in safini-team/landing#57, not merged | Everyone without the app, and everyone until W2 and A1 are live |
| W2a | `/.well-known/apple-app-site-association` | landing repo, in the same PR | The link opening the app directly on iPhone, together with A1 |
| W2b | `/.well-known/assetlinks.json`. Needs the SHA-256 fingerprints of the app signing key and the upload key from Play Console (App integrity) | Play Console access, then landing repo | The link opening the app directly on the other platform. Until then the page's "Open Safini" button does it |
| A1 | Associated Domains capability on the App ID, then `applinks:safini.fun` in both entitlements files | Apple developer account, then app | The link opening the app directly on iPhone. Not added in this branch: an entitlement without the capability breaks signing for everyone |
| W3 | Store button passes the invite as the install referrer; the app reads it on first launch | landing repo, app | Carrying the invite through an install (phase 2) |
| B3 | Invite preview endpoint: validity, the child's nickname or family name, the inviter's first name. Rate-limited by IP | API | Showing whose family it is before the user commits |
| B4 | Longer random token for links, alongside the 4-character code | API | A code sitting in chat history for 24 hours is guessable by someone using many accounts |
| B6 | Limit claim and join attempts by IP as well as by user | API | Same as B4 |
| M1 | Invite events (below) | app, API | Measuring whether links help |

Merge the landing PR before the app release that shows the share buttons. A shared link is a 404
until then.

## Analytics

Events, all carrying `kind` (child or parent) and no code:

`invite_issued`, `invite_share_tapped`, `invite_link_opened` (app, with `installed_before`),
`invite_confirm_shown`, `invite_accepted`, `invite_failed` (with reason), `invite_code_typed` (the manual
path, so the two paths can be compared). The landing page counts page views and store taps.

Ship the events one release before the links if possible, so there is a baseline to compare against.

## Phasing

1. **Share and prefill.** Share buttons in all three places, link opens an installed app onto a confirm
   screen, landing page for everyone else with "tap again after installing". App and API are built;
   W1, W2 and A1 remain.
2. **Carry through install** where the store allows it. Needs W3.
3. **Preview and hardening.** B3, B4, B6, the co-parent waiting state.

Phase 1 already removes role picking and code typing for anyone who has the app or taps twice, which is
most of the friction.

## Out of scope

- QR codes. A good follow-up for two phones in the same room, on the same link format.
- Inviting by phone number or email from inside the app.
- Changing who may issue invites, or the 24 h lifetime.

## Risks

| Risk | Mitigation |
| --- | --- |
| Link in a group chat reaches the wrong person | Confirm screen, B3 preview, single-use codes, 24 h lifetime |
| Messenger in-app browsers do not hand links to the app | Landing page has an explicit "Open Safini" button and always shows the code |
| Link preview bots fetch the URL | The page is a plain GET that changes nothing. Never claim on page load |
| Child invite opened where child mode is unavailable | Explicit state on the page and in the app |
| Review of the associated-domain files is slow to propagate | Ship the web files well before the app release that depends on them |
