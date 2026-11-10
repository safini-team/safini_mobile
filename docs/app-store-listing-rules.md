# App Store listing rules

Everything a customer can read on the App Store page follows these rules. Apple rejected 1.0.3 and 1.1.3 under
guideline 2.3.10 for mentioning Android, so check this list before every submission.

## Never write

- **Android**, in any language or form: "Android", "Андроид", "Android-устройство", "supported Android device".
- Any other platform or store: Google, Google Play, Play Store, APK, Samsung, Xiaomi, Pixel, Huawei, Windows.
- Anything the build does not do, or no longer true: e.g. "iPhone child mode is not available" after 1.1.3 shipped it.

Write **"your child's phone"** or **"your child's device"** instead (RU: "телефон ребёнка", "устройство ребёнка").

## Where the rule applies

Every customer-facing field in App Store Connect, in every localization (today: English (U.S.) and Russian):

- app name, subtitle, keywords
- promotional text, description, What's New
- screenshots and app previews, including text inside the images: no Android phones, status bars or nav bars
- in-app events, custom product pages, product page optimization variants

**App Review notes and replies to App Review are the only exception.** If a reviewer questions how the app works, say
plainly that the iPhone parent app can pair with and manage a child's Android phone. That is real functionality, not
marketing. Don't add it to the notes unprompted.

The app itself can keep the kid phone question in onboarding (Android / iPhone). It is functionality, and 1.1.3
passed review with it. Do not add new Android wording to iOS screens beyond that.

## Before you press Submit

1. Read every field above in **both** EN and RU, and search for "Android", "Андроид" and "Google".
2. Check that the description and What's New match what this build actually does.
3. To answer App Review, send the reply **before** Resubmit. The reply box disappears after you resubmit.
4. After a metadata rejection, edit, Save, then press **Update Review** on the version page. Resubmit stays disabled
   until you do. A rejection over metadata needs no new build.
