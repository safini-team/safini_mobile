import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/config/supabase_config.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/features/common/auth/presentation/cubit/auth_session_cubit.dart';
import 'package:safini/features/common/auth/presentation/cubit/auth_session_state.dart';
import 'package:safini/features/intro/after_sign_in.dart';

@RoutePage()
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  /// True while the splash is on screen. The parent PIN waits for it, so
  /// the splash plays to the end before the PIN asks.
  static final showing = ValueNotifier<bool>(false);

  /// Night from 21:00 to 7:00 on the phone's clock: Fini sleeps.
  static bool isNight(DateTime now) => now.hour >= 21 || now.hour < 7;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  Timer? _splashTimer;

  bool _animationDone = false;
  bool _hasNavigated = false;

  @override
  void initState() {
    super.initState();
    // After this frame: flipping it mid-build would rebuild the PIN host
    // while it builds. Nothing of the family is on screen meanwhile.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !_hasNavigated) SplashScreen.showing.value = true;
    });
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _scaleAnimation = Tween<double>(
      begin: 0.85,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));

    _controller.forward();

    // Kick off session check only when Supabase is configured; widget tests
    // and local preview modes can render the splash safely without backend init.
    final isConfigured = SupabaseConfig.isSupabaseConfigured;
    if (isConfigured) {
      _splashTimer = Timer(const Duration(milliseconds: 2200), () {
        if (mounted) {
          _animationDone = true;
          _navigateIfReady();
        }
      });
      context.read<AuthSessionCubit>().checkExistingSession();
    }
  }

  @override
  void dispose() {
    if (SplashScreen.showing.value) {
      scheduleMicrotask(() => SplashScreen.showing.value = false);
    }
    _splashTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  /// Navigate only when both the animation delay has elapsed **and** the
  /// session/profile check has resolved.
  void _navigateIfReady() {
    if (!_animationDone || !mounted || _hasNavigated) return;

    final state = context.read<AuthSessionCubit>().state;
    final resolved =
        state.status == AuthSessionStatus.unauthenticated ||
        state.status == AuthSessionStatus.authenticated ||
        state.status == AuthSessionStatus.signInError ||
        state.status == AuthSessionStatus.profileError;

    // Avoid splash deadlock if auth resolved before BlocListener mounted.
    if (!resolved) return;

    _hasNavigated = true;
    SplashScreen.showing.value = false;

    switch (state.status) {
      case AuthSessionStatus.unauthenticated:
      case AuthSessionStatus.signInError:
        // Signed out always opens the onboarding, even on a phone someone
        // signed in on before (SAF-306); its welcome links to sign-in.
        // Except with an invite link in hand: that screen says what the
        // link is for before asking anyone to sign in.
        context.router.replace(
          NamedRoute(hasPendingInvite() ? 'invite' : 'intro'),
        );
        break;

      case AuthSessionStatus.authenticated:
        unawaited(_routeByAccountType(state.accountType));
        break;

      case AuthSessionStatus.profileError:
        if (state.isUnauthorized) {
          context.router.replace(const NamedRoute('login'));
        } else {
          // Network error during profile fetch — go to login so user can retry.
          context.router.replace(const NamedRoute('login'));
        }
        break;

      // Still loading — should not happen, but guard anyway.
      default:
        break;
    }
  }

  Future<void> _routeByAccountType(String? accountType) =>
      routeSignedIn(context, accountType);

  static const _dayGround = Color(0xFFF7F5F0);
  static const _nightGround = Color(0xFF0E3A2E);

  @override
  Widget build(BuildContext context) {
    final night = SplashScreen.isNight(DateTime.now());
    return BlocListener<AuthSessionCubit, AuthSessionState>(
      listener: (context, state) {
        _navigateIfReady();
      },
      child: Scaffold(
        backgroundColor: night ? _nightGround : _dayGround,
        body: LayoutBuilder(
          builder: (context, box) {
            final h = box.maxHeight;
            return Stack(
              fit: StackFit.expand,
              children: [
                // Antarctica, drawn once for day and once for night.
                Image.asset(
                  night
                      ? 'assets/splash/antarctica_night.png'
                      : 'assets/splash/antarctica_day.png',
                  fit: BoxFit.cover,
                  alignment: Alignment.bottomCenter,
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: h * (night ? 0.625 : 0.525),
                  height: h * (night ? 0.17 : 0.27),
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: ScaleTransition(
                      scale: _scaleAnimation,
                      alignment: Alignment.bottomCenter,
                      child: Image.asset(
                        night
                            ? 'assets/mascot/fini-sleep-zzz.png'
                            : 'assets/mascot/fini-wave.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 24,
                  right: 24,
                  top: h * 0.83,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Column(
                      children: [
                        Text(
                          'Safini',
                          style: AppText.title2.copyWith(
                            fontSize: 40,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -1,
                            color: night
                                ? AppColors.primaryTint
                                : AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          night
                              ? S.of(context).splashGoodNight
                              : S.of(context).splashTagline,
                          textAlign: TextAlign.center,
                          style: AppText.meta.copyWith(
                            fontWeight: FontWeight.w700,
                            color: night
                                ? AppColors.primaryPale
                                : AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
