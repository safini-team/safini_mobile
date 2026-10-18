# Device QA recipes

Everything here runs against a local API (see the `safini-api` skill for Postgres + uvicorn + fake Storage).
No production data, no passwords. Tear down the API, Postgres and patched builds when done.

## Forged session (sign a device in with no password)

1. Seed profiles / family / family_parents / child with fixed uuids in the throwaway DB.
2. Run the API with `SUPABASE_JWT_SECRET=<local secret>` and the real issuer.
3. Mint HS256 (`sub`, `aud=authenticated`, `iss`, `exp` +1 day) and build a gotrue session JSON:
   `access_token, expires_in, expires_at (far future), refresh_token, token_type, user{id,aud,role,email,app_metadata,user_metadata,created_at}`.
   A far `expires_at` stops the client from refreshing.
4. Put it on the device. What works today is the build patch (never commit it): in `supabase_bootstrap.dart`, after
   `Supabase.initialize(... autoRefreshToken: false)`, call
   `auth.recoverSession(utf8.decode(base64.decode(String.fromEnvironment('QA_SESSION_B64'))))`, then
   `flutter build ... --dart-define=QA_SESSION_B64=<base64 session json> --dart-define=API_BASE_URL=<local>`.
   Revert the file right after the build.
   - Older route, Android: write `flutter.sb-ehxcgommwwamuglcquxg-auth-token` into
     `shared_prefs/FlutterSharedPreferences.xml` (`&quot;` quotes) via `adb push` to /data/local/tmp then
     `run-as com.safini.app cp`. Since 2026-10-04 the app rewrites that file on launch, so prefer the patch.
   - Older route, iOS: PlistBuddy `Merge` into the container's `Library/Preferences/com.safini.app.plist` while the
     simulator is SHUT DOWN (cfprefsd ignores writes while booted). Keys contain dots, so use PlistBuddy, not plutil.
5. Delete `flutter.parent_family_cache` and `flutter.profile_cached` or the app shows the previous shell.

API base: Android `http://10.0.2.2:<port>`, iOS `http://127.0.0.1:<port>` (needs `NSAllowsLocalNetworking` in
Info.plist for the run). Fake Storage must use the Mac's LAN IP so both platforms reach it.

## Dual-device loop (parent iOS, child Android)

- Parent: iOS sim (fresh `simctl create`, or the 37EB72D5 one). Child: `Safini_QA` AVD.
- Parent-only screens need no Android: seed `families` + `family_parents` and add the child from the app.
- Kid pairing: the child calls `POST /v1/children/{id}/enforcement/session`, that token feeds the native fixture.
- To see a parent push on the emulator, move its `push_devices` row to the parent user in the throwaway DB.
- `flutter build ios --simulator --debug --dart-define=API_BASE_URL=http://127.0.0.1:<port>` then
  `simctl install` + `simctl launch` (~65s) works without the flutter tool attached.
- Recording: `xcrun simctl io <udid> recordVideo`, `adb shell screenrecord` (3 min cap, loop), ffmpeg `hstack`.

## Kid shell gates

- Android setup gate wants usage access + overlay + device admin:
  `adb shell appops set com.safini.app android:get_usage_stats allow` and `... SYSTEM_ALERT_WINDOW allow`.
  Device admin is a system security setting: for UI QA build with `!admin` dropped from `refreshPermissions` in
  `app_block_cubit.dart` (restore after build).
- `QA_SKIP_GATE` dart-define skips both the Android gate and the iOS Screen Time gate in `child_app_block_gate.dart`,
  so the kid shell can be shot on an iOS sim too.
- Kid sign-out needs parent approval (4-digit code push). Signing out a paired kid removes device admin.

## Block screen on Safini_QA with a fake enforcement API

1. ~100 line Python fake on :8765 for `/v1/children/<id>/enforcement/{sync,redeem}`, mapping one app to
   `com.safini.app.test`, plus `/control` for balance / paused / cap / price / dropped socket.
2. Build + install the test APK: `JAVA_HOME=<jdk17> ./gradlew :app:assembleDebugAndroidTest`, `adb install -r -t`.
3. Pair: `adb shell am instrument -w -e class 'com.safini.app.EnforcementDeviceTest#testConfigureLocalFixture'
   -e deviceToken x -e childId <uuid> [-e language ru|uz] com.safini.app.test/com.safini.app.FixtureRunner`.
   The fixture hardcodes `10.0.2.2:8765`; edit locally if the port differs, never commit.
4. `am instrument` kills the app: `adb install -r` it again so `MY_PACKAGE_REPLACED` restarts the service.
5. Press HOME before `am start` on `FixtureActivity` or no foreground event arrives.
6. `adb shell settings put global animator_duration_scale 8` slows motion for screencaps.

Nav bar modes: `adb shell cmd overlay enable-exclusive --category com.android.internal.systemui.navbar.threebutton`
(or `.gestural`), wait ~15s after relaunch or the screencap is blank.

## Maestro

- `JAVA_HOME` = JDK 17. `maestro hierarchy` (~12s) gives bounds in points.
- `Pressable` rows merge semantics: `tapOn: "YouTube"` fails, use a regex like `".*YouTube.*1 h 14.*"` or `tapOn: point`.
- A row peeking above the tab bar counts as visible and the tap hits the tab; scroll it to center first.
- Screenshots land in `~/.maestro/tests/<ts>/<flow>/takeScreenshot/`, not the cwd.
- Maestro can tap iOS system alerts the simulator panel cannot.
- Semantics ids for flows live in `lib/core/utils/qa_ids.dart`; flows in `tool/screenshots/maestro/`.

## Proving a perf or skeleton fix

Put a per-request delay proxy (Starlette + httpx, 1.2s) in front of the local API and run the same Maestro flow on
main and on the branch.

## Restoring Pixel_10a if you touched it

- Back up `shared_prefs/safini_device_credentials.xml` and `/data/user_de/0/com.safini.app/shared_prefs/safini_enforcement_v2.xml` first.
- Never put an old prefs backup back: the refresh token rotates, a stale one signs the child out.
- Reinstall a production build from a detached worktree of main (no dart-define); it re-pairs with prod on launch.
- Prove it without reading tokens: `grep -o 'name="url">[^<]*'` on the credentials file must say `https://api.safini.fun`.
  Compare prefs by hash, never cat or diff them.
- The installed build is debug-signed with `android/app/debug.keystore`; use `adb install -r -d` (local pubspec
  version can be lower than the installed code).
- `adb shell run-as pkg sh -c '...'` loses quotes; pass the remote command as one string.
