import 'package:safini/features/child/presentation/cubit/ios_screen_time_cubit.dart';
import 'package:safini/features/child/data/services/app_block_service.dart';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/analytics/meta_app_events.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:safini/core/di/injection.dart';
import 'package:safini/core/network/auth_token_provider.dart';
import 'package:safini/core/notifications/push_service.dart';
import 'package:safini/core/utils/constants/app_constants.dart';
import 'package:safini/features/common/auth/data/auth_apple_sign_in_service.dart';
import 'package:safini/features/common/auth/data/auth_email_sign_in_service.dart';
import 'package:safini/features/common/auth/data/auth_google_sign_in_service.dart';
import 'package:safini/features/common/auth/data/me_cache.dart';
import 'package:safini/features/common/auth/data/user_me_service.dart';
import 'package:safini/features/common/auth/presentation/cubit/auth_session_state.dart';
import 'package:safini/features/common/auth/presentation/cubit/child_claim_cubit.dart';
import 'package:safini/features/parent/presentation/cubit/app_lock/parent_app_lock_cubit.dart';
import 'package:safini/features/parent/presentation/cubit/parent_family_cubit.dart';
import 'package:safini/features/subscription/pro_cubit.dart';

/// Manages the entire authentication lifecycle:
///
/// 1. **App start** — [checkExistingSession] reads the persisted Supabase
///    session and, if present, refreshes as needed before fetching the profile.
/// 2. **Login** — Apple (iOS), Google, or [signInWithEmail] for accounts that
///    already have a password. The app never signs anyone up by email.
/// 3. **Profile** — [_fetchProfile] calls `GET /v1/me` and emits
///    [AuthSessionStatus.authenticated] with `userId` / `accountType`.
/// 4. **Sign out** — [signOut] clears Google, Supabase, and local auth state.
class AuthSessionCubit extends Cubit<AuthSessionState> {
  AuthSessionCubit(
    this._googleAuth,
    this._appleAuth,
    this._emailAuth,
    this._meService,
    this._tokens, {
    MeCache? meCache,
    String? Function()? currentUserId,
  }) : _meCache = meCache ?? MeCache(null),
       _currentUserId = currentUserId ?? _supabaseUserId,
       super(const AuthSessionState.initial());

  final AuthGoogleSignInService _googleAuth;
  final AuthAppleSignInService _appleAuth;
  final AuthEmailSignInService _emailAuth;
  final UserMeService _meService;
  final AuthTokenProvider _tokens;
  final MeCache _meCache;
  final String? Function() _currentUserId;

  static String? _supabaseUserId() {
    try {
      return Supabase.instance.client.auth.currentUser?.id;
    } catch (_) {
      return null;
    }
  }

  // ── App-start path ──────────────────────────────────────────────────────

  /// Call once from [SplashScreen.initState].
  Future<void> checkExistingSession() async {
    emit(
      state.copyWith(
        status: AuthSessionStatus.checking,
        errorMessage: null,
        canRetry: false,
        isUnauthorized: false,
      ),
    );

    if (!_tokens.hasSession) {
      emit(state.copyWith(status: AuthSessionStatus.unauthenticated));
      return;
    }

    await _fetchProfile();
  }

  // ── Sign-in path ───────────────────────────────────────────────────────

  Future<void> signInWithGoogle() async {
    _emitSigningIn(AuthMethod.google);

    try {
      final authResponse = await _googleAuth.signInWithGoogle();
      await _finishSignIn(
        authResponse,
        missingSessionMessage:
            'Supabase did not return a session after Google login.',
      );
    } on AuthGoogleSignInFailure catch (e) {
      if (e.cancelled) {
        _emitSignInCancelled();
      } else {
        _emitSignInError(e.message);
      }
    } catch (e) {
      _emitSignInError(e.toString().replaceFirst('Exception: ', ''));
    }
  }

  Future<void> signInWithApple() async {
    _emitSigningIn(AuthMethod.apple);

    try {
      final authResponse = await _appleAuth.signInWithApple();
      await _finishSignIn(
        authResponse,
        missingSessionMessage:
            'Supabase did not return a session after Apple login.',
      );
    } on AuthAppleSignInFailure catch (e) {
      if (e.cancelled) {
        _emitSignInCancelled();
      } else {
        _emitSignInError(e.message);
      }
    } catch (e) {
      _emitSignInError(e.toString().replaceFirst('Exception: ', ''));
    }
  }

  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    _emitSigningIn(AuthMethod.email);

    try {
      final authResponse = await _emailAuth.signIn(
        email: email.trim(),
        password: password,
      );
      await _finishSignIn(
        authResponse,
        missingSessionMessage:
            'Supabase did not return a session after email login.',
      );
    } catch (e) {
      _emitSignInError(e.toString().replaceFirst('Exception: ', ''));
    }
  }

  void _emitSigningIn(AuthMethod method) {
    trackMetaEvent(MetaEvent.authStarted, method: method.name);
    emit(
      state.copyWith(
        status: AuthSessionStatus.signingIn,
        errorMessage: null,
        canRetry: false,
        isUnauthorized: false,
        pendingMethod: method,
      ),
    );
  }

  Future<void> _finishSignIn(
    AuthResponse response, {
    required String missingSessionMessage,
  }) async {
    final method = state.pendingMethod?.name;
    final accessToken = response.session?.accessToken;
    if (accessToken == null || accessToken.isEmpty) {
      _emitSignInError(missingSessionMessage);
      return;
    }
    await _fetchProfile();
    if (state.status == AuthSessionStatus.authenticated &&
        state.accountType != 'child') {
      if (state.accountType == 'parent') setMetaParentMode(true);
      trackMetaEvent(MetaEvent.authCompleted, method: method);
    }
  }

  /// Closing the Google or Apple prompt is a choice, not a failure: back to
  /// the buttons, no toast.
  void _emitSignInCancelled() {
    trackMetaEvent(MetaEvent.authCancelled, method: state.pendingMethod?.name);
    emit(
      state.copyWith(
        status: AuthSessionStatus.unauthenticated,
        errorMessage: null,
        canRetry: false,
        isUnauthorized: false,
      ),
    );
  }

  void _emitSignInError(String message) {
    trackMetaEvent(MetaEvent.authFailed, method: state.pendingMethod?.name);
    emit(
      state.copyWith(
        status: AuthSessionStatus.signInError,
        errorMessage: message,
        canRetry: false,
        isUnauthorized: false,
      ),
    );
  }

  // ── Profile fetch ──────────────────────────────────────────────────────

  Future<void> _fetchProfile() async {
    emit(
      state.copyWith(
        status: AuthSessionStatus.fetchingProfile,
        errorMessage: null,
        canRetry: false,
        isUnauthorized: false,
        pendingMethod: state.pendingMethod,
      ),
    );

    try {
      final me = await _meService.fetchMe();
      await _meCache.save(me);
      emit(
        AuthSessionState(
          status: AuthSessionStatus.authenticated,
          userId: me.userId,
          accountType: me.accountType,
        ),
      );
    } on UnauthorizedException {
      // A failed refresh is not a user sign-out. Keep the persisted Supabase
      // session and allow retry when connectivity/auth availability recovers.
      final sessionStillAvailable = _tokens.hasSession;
      if (!sessionStillAvailable) {
        // Nothing left to retry with: the account itself is gone, which is what
        // a parent removing a child looks like on the child's handset. Sign out
        // rather than sit on the error, because [signOut] is the only thing
        // that stops the native blocking service and drops device admin.
        await signOut();
        return;
      }
      emit(
        state.copyWith(
          status: AuthSessionStatus.profileError,
          errorMessage: 'Could not refresh your session. Please try again.',
          canRetry: true,
          isUnauthorized: true,
        ),
      );
    } on NetworkException catch (e) {
      if (_emitCachedProfile()) return;
      emit(
        state.copyWith(
          status: AuthSessionStatus.profileError,
          errorMessage: e.message,
          canRetry: true,
          isUnauthorized: false,
        ),
      );
    } on UnexpectedResponseException catch (e) {
      debugPrint('Unexpected /v1/me response: $e');
      if (_emitCachedProfile()) return;
      emit(
        AuthSessionState(
          status: AuthSessionStatus.authenticated,
          userId: Supabase.instance.client.auth.currentUser?.id,
          accountType: null,
        ),
      );
    } catch (e) {
      debugPrint('Unknown error fetching /v1/me: $e');
      emit(
        state.copyWith(
          status: AuthSessionStatus.profileError,
          errorMessage: 'An unexpected error occurred.',
          canRetry: true,
          isUnauthorized: false,
        ),
      );
    }
  }

  bool _emitCachedProfile() {
    final cached = _meCache.readFor(_currentUserId());
    if (cached == null) return false;
    emit(
      AuthSessionState(
        status: AuthSessionStatus.authenticated,
        userId: cached.userId,
        accountType: cached.accountType,
      ),
    );
    return true;
  }

  /// Retry fetching the profile with the current session token.
  Future<void> retryFetchProfile() async {
    if (!_tokens.hasSession) {
      emit(
        state.copyWith(
          status: AuthSessionStatus.profileError,
          errorMessage:
              'This session is no longer available. Please sign in again.',
          canRetry: false,
          isUnauthorized: false,
        ),
      );
      return;
    }
    await _fetchProfile();
  }

  // ── Sign out ───────────────────────────────────────────────────────────

  Future<void> signOut() async {
    if (getIt.isRegistered<ProCubit>()) getIt<ProCubit>().reset();
    if (getIt.isRegistered<IosScreenTimeCubit>()) {
      getIt<IosScreenTimeCubit>().endSession();
    }
    if (getIt.isRegistered<AppBlockService>()) {
      await getIt<AppBlockService>().stopService();
    }
    // Before the session is cleared: revoking needs a usable bearer token, and
    // the next parent on this handset must not inherit these alerts.
    if (getIt.isRegistered<PushService>()) {
      await getIt<PushService>().revoke();
    }
    if (getIt.isRegistered<ParentAppLockCubit>()) {
      await getIt<ParentAppLockCubit>().wipeForSignOut();
    }
    await _clearFamilyState();
    await _clearAuthState();
    emit(
      const AuthSessionState(
        status: AuthSessionStatus.unauthenticated,
        isUnauthorized: false,
        canRetry: false,
      ),
    );
  }

  Future<void> _clearFamilyState() async {
    if (getIt.isRegistered<ParentFamilyCubit>()) {
      await getIt<ParentFamilyCubit>().reset();
    }
    if (getIt.isRegistered<ChildClaimCubit>()) {
      getIt<ChildClaimCubit>().reset();
    }
  }

  Future<void> _clearAuthState() async {
    await _meCache.clear();
    if (getIt.isRegistered<SharedPreferences>()) {
      await getIt<SharedPreferences>().remove(AppConstants.accessToken);
    }
    // Clears both the native Google account selection and the Supabase session.
    await _googleAuth.signOut();
  }
}
