import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/features/child/data/services/screen_time_service.dart';
import 'package:safini/features/child/domain/models/child_today_response.dart';
import 'package:safini/features/child/presentation/cubit/coins_cubit.dart';
import 'package:safini/features/common/auth/presentation/cubit/child_claim_cubit.dart';
import 'ios_blocked_app_screen.dart';

/// Mounted only inside the child setup gate. It publishes a bounded, local
/// summary and consumes the exact app intent written by Apple's shield action.
class IosShieldPresentationBridge extends StatefulWidget {
  const IosShieldPresentationBridge({super.key, required this.child});
  final Widget child;
  @override
  State<IosShieldPresentationBridge> createState() =>
      _IosShieldPresentationBridgeState();
}

class _IosShieldPresentationBridgeState
    extends State<IosShieldPresentationBridge>
    with WidgetsBindingObserver {
  ScreenTimeService get native => getIt<ScreenTimeService>();
  String? get childId => context.read<ChildClaimCubit>().state.child?.id;
  StreamSubscription<int>? _coins;
  Timer? _timer;
  bool _refreshing = false,
      _dirty = false,
      _opening = false,
      _routeOpen = false;
  bool _foreground = true;

  @override
  void initState() {
    super.initState();
    if (!native.isSupported) return;
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      unawaited(_resume());
      _coins = context.read<CoinsCubit>().stream.listen(
        (_) => unawaited(_publish()),
      );
      _timer = Timer.periodic(
        const Duration(minutes: 2),
        (_) => unawaited(_publish()),
      );
    });
  }

  Future<void> _resume() async {
    if (!mounted) return;
    unawaited(_publish());
    if (_opening || _routeOpen) return;
    _opening = true;
    try {
      final child = childId;
      if (child == null) return;
      final intent = await native.takeShieldOpen(child);
      if (!mounted ||
          childId != child ||
          intent['child_id'] != child ||
          intent['app_slug'] is! String) {
        return;
      }
      _routeOpen = true;
      // Use the shell's providers: purchase guards and wallet stay shared.
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => IosBlockedAppScreen(
            shellContext: context,
            childId: child,
            slug: intent['app_slug'],
          ),
        ),
      );
      _routeOpen = false;
      if (mounted) unawaited(_publish());
    } catch (_) {
      // A missing/expired intent opens the normal child dashboard.
    } finally {
      _opening = false;
      _routeOpen = false;
    }
  }

  Future<void> _publish() async {
    if (!mounted || !native.isSupported || !_foreground) return;
    if (_refreshing) {
      _dirty = true;
      return;
    }
    final child = childId;
    if (child == null) return;
    _refreshing = true;
    try {
      final dio = getIt<Dio>();
      final values = await Future.wait([
        dio.get<Map<String, dynamic>>('/v1/children/$child/store'),
        dio.get<Map<String, dynamic>>('/v1/children/$child/today'),
      ]);
      if (!mounted || childId != child) return;
      final store = values[0].data ?? {};
      final balance = store['balance'] ?? store['coins_balance'];
      final today = ChildTodayResponse.fromJson(values[1].data ?? {});
      if (balance is! num || today.childId != child) return;
      final tasks = today.tasks
          .where((task) => !task.isCompleted && !task.isPendingApproval)
          .take(3)
          .map(
            (task) => {
              'id': task.id,
              'title': task.displayTitle,
              'coins': task.rewardCoins ?? 0,
            },
          )
          .toList();
      final offers = [
        for (final offer
            in (store['app_time_offers'] as List? ?? []).whereType<Map>())
          {
            'app_slug': offer['app_slug'],
            'display_name': offer['display_name'],
            'can_redeem':
                offer['is_enabled'] != false && offer['is_blocked'] != true,
            'redeem_coin_cost':
                offer['redeem_coin_cost'] ??
                offer['coin_cost'] ??
                offer['cost'],
            'redeem_reward_minutes':
                offer['redeem_reward_minutes'] ?? offer['minutes'],
          },
      ];
      await native.publishShieldContent({
        'child_id': child,
        'balance': balance.toInt(),
        'tasks': tasks,
        'offers': offers,
      });
    } catch (_) {
      // A failed read retains a clearly marked last-synced balance. No fake zero.
    } finally {
      _refreshing = false;
      if (_dirty && mounted) {
        _dirty = false;
        unawaited(_publish());
      }
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _foreground = state == AppLifecycleState.resumed;
    if (state == AppLifecycleState.resumed && native.isSupported) {
      unawaited(_resume());
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _coins?.cancel();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
