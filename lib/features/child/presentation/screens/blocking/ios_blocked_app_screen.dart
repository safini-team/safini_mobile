import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/app_icons/ios_app_metadata_cache.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/notifications/push_deep_links.dart';
import 'package:safini/core/notifications/push_event.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/features/child/data/services/screen_time_service.dart';
import 'package:safini/features/child/domain/models/ios_blocked_app.dart';
import 'package:safini/features/child/domain/repositories/i_child_repository.dart';
import 'package:safini/features/child/presentation/cubit/coins_cubit.dart';
import 'package:safini/features/child/presentation/cubit/home/home_cubit.dart';
import 'package:safini/features/child/presentation/cubit/ios_screen_time_cubit.dart';
import 'package:safini/features/child/presentation/cubit/reward_store_cubit.dart';
import 'package:safini/features/common/auth/presentation/cubit/child_claim_cubit.dart';
import 'package:safini/features/models/domain/models/installed_app.dart';
import 'package:safini/features/models/domain/models/ios_app_inventory.dart';
import 'ios_blocked_app_view.dart';

class IosBlockedAppScreen extends StatefulWidget {
  const IosBlockedAppScreen({
    super.key,
    required this.shellContext,
    required this.childId,
    required this.slug,
  });
  final BuildContext shellContext;
  final String childId, slug;
  @override
  State<IosBlockedAppScreen> createState() => _IosBlockedAppScreenState();
}

class _IosBlockedAppScreenState extends State<IosBlockedAppScreen>
    with WidgetsBindingObserver {
  IosBlockedApp? _app;
  bool _loading = false;
  bool _foreground = true;
  Timer? _timer;
  StreamSubscription<int>? _coins;
  ScreenTimeService get native => getIt<ScreenTimeService>();
  RewardStoreCubit get store => widget.shellContext.read<RewardStoreCubit>();
  bool get valid =>
      mounted &&
      widget.shellContext.mounted &&
      widget.shellContext.read<ChildClaimCubit>().state.child?.id ==
          widget.childId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!valid) return;
      unawaited(_load());
      _timer = Timer.periodic(
        const Duration(seconds: 5),
        (_) => unawaited(_readNative()),
      );
      _coins = widget.shellContext.read<CoinsCubit>().stream.listen((_) {
        if (valid) unawaited(_load());
      });
    });
  }

  Future<IosBlockedApp?> _nativeApp() async {
    final raw = await native.shieldAppDetails(widget.childId, widget.slug);
    if (!valid ||
        raw['child_id'] != widget.childId ||
        raw['app_slug'] != widget.slug) {
      return null;
    }
    return IosBlockedApp.fromNative(raw);
  }

  Future<void> _readNative() async {
    if (!valid || _loading || !_foreground) return;
    try {
      final current = await _nativeApp();
      if (!valid || current == null) return;
      // A new pause/cap or midnight callback must replace the old view promptly.
      final old = _app;
      final item = store.state.appTimeItems
          .where((item) => item.id == widget.slug)
          .firstOrNull;
      final recent =
          old?.balanceUpdatedAt?.isAfter(
            DateTime.now().subtract(const Duration(minutes: 2)),
          ) ==
          true;
      final data =
          old != null &&
              old.balance != null &&
              old.currentStoreAvailable &&
              recent &&
              !store.state.hasLoadError
          ? current.withContent(
              balance: old.balance!,
              tasks: old.tasks,
              observedAt: old.balanceUpdatedAt!,
              nativeReady: getIt<IosScreenTimeCubit>().canPurchase(
                widget.childId,
                widget.slug,
              ),
              canRedeem: item?.isEnabled == true,
              cost: item?.cost,
              rewardMinutes: item?.minutes,
              name: old.name,
              iconUrl: old.iconUrl,
            )
          : current;
      setState(() => _app = data);
    } catch (_) {
      /* Keep the last truthful observation on a transient IPC failure. */
    }
  }

  Future<void> _load() async {
    if (!valid || _loading) return;
    _loading = true;
    try {
      final current = await _nativeApp();
      if (!valid || current == null) return;
      setState(() => _app = current);
      final tasksFuture = getIt<IChildRepository>().fetchChildToday(
        widget.childId,
      );
      await store.loadStore();
      final today = (await tasksFuture).fold((_) => null, (value) => value);
      if (!valid || store.state.hasLoadError) return;
      final item = store.state.appTimeItems
          .where((item) => item.id == widget.slug)
          .firstOrNull;
      final tasks = today?.childId == widget.childId
          ? [
              for (final task
                  in today!.tasks
                      .where(
                        (task) => !task.isCompleted && !task.isPendingApproval,
                      )
                      .take(3))
                IosBlockTask(
                  id: task.id,
                  title: task.displayTitle,
                  coins: task.rewardCoins ?? 0,
                ),
            ]
          : current.tasks;
      var name = current.name;
      String? icon = item?.iconUrl;
      final bundle = IosAppMetadataCache.shared.bundleForRule(widget.slug);
      if (bundle != null) {
        final metadata = await IosAppMetadataCache.shared.enrich(
          IosAppInventory(
            apps: [
              InstalledApp(
                packageName: bundle,
                appName: bundle,
                appSlug: widget.slug,
              ),
            ],
          ),
        );
        final known = metadata.apps.single;
        if (name == widget.slug || name == bundle) name = known.appName;
        icon ??= known.iconUrl;
      }
      if (!valid || !widget.shellContext.mounted) return;
      final balance = widget.shellContext.read<CoinsCubit>().state;
      final fresh = await _nativeApp() ?? current;
      if (!valid) return;
      setState(
        () => _app = fresh.withContent(
          balance: balance,
          tasks: tasks,
          observedAt: DateTime.now(),
          nativeReady: getIt<IosScreenTimeCubit>().canPurchase(
            widget.childId,
            widget.slug,
          ),
          canRedeem: item?.isEnabled == true,
          cost: item?.cost,
          rewardMinutes: item?.minutes,
          name: name,
          iconUrl: icon,
        ),
      );
      if (today?.childId == widget.childId) {
        await native.publishShieldContent({
          'child_id': widget.childId,
          'balance': balance,
          'tasks': tasks.map((task) => task.toNative()).toList(),
          'offers': [
            for (final offer in store.state.appTimeItems)
              {
                'app_slug': offer.id,
                'display_name': offer.title,
                'can_redeem': offer.isEnabled,
                'redeem_coin_cost': offer.cost,
                'redeem_reward_minutes': offer.minutes,
              },
          ],
        });
      }
    } catch (_) {
      /* Cached policy remains visible; no guessed balance or usage. */
    } finally {
      _loading = false;
    }
  }

  Future<IosBlockPurchaseResult> _redeem(
    int expectedCost,
    int expectedMinutes,
  ) async {
    if (!valid || _app?.canBuy != true) {
      return const IosBlockPurchaseResult(granted: false);
    }
    await _load();
    if (!mounted || !valid) return const IosBlockPurchaseResult(granted: false);
    final s = S.of(context);
    if (_app?.cost != expectedCost ||
        _app?.rewardMinutes != expectedMinutes ||
        _app?.canBuy != true) {
      return IosBlockPurchaseResult(
        granted: false,
        message: s.iosBlockOfferChanged,
      );
    }
    // Existing cubit owns duplicate-tap, balance, parent-rule and native checks.
    final granted = await store.purchaseAppTimeItem(widget.slug);
    if (!valid) return IosBlockPurchaseResult(granted: granted);
    await _load();
    return IosBlockPurchaseResult(
      granted: granted,
      applied:
          granted &&
          getIt<IosScreenTimeCubit>().state.syncFailed == false &&
          _app?.restricted == false,
    );
  }

  void _dashboard() {
    if (!valid) return;
    widget.shellContext.read<ChildHomeCubit>().selectTab(0);
    Navigator.pop(context);
  }

  void _tasks(String? taskId) {
    if (!valid) return;
    widget.shellContext.read<ChildHomeCubit>().selectTab(1);
    getIt<PushDeepLinks>().open(
      PushTarget(
        PushDestination.childTasks,
        childId: widget.childId,
        taskId: taskId,
      ),
    );
    Navigator.pop(context);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _foreground = state == AppLifecycleState.resumed;
    if (state == AppLifecycleState.resumed) unawaited(_load());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    _coins?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final app = _app;
    if (app == null) {
      return Scaffold(
        backgroundColor: AppColors.bgChild,
        appBar: AppBar(),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 20),
              TextButton(onPressed: _load, child: Text(S.of(context).tryAgain)),
            ],
          ),
        ),
      );
    }
    return IosBlockedAppView(
      app: app,
      onRedeem: _redeem,
      onTasks: _tasks,
      onDashboard: _dashboard,
      onRefresh: _load,
    );
  }
}
