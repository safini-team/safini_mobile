import 'dart:async';
import 'package:flutter/material.dart';
import 'package:safini/core/app_icons/app_icon_tile.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds_pill.dart';
import 'package:safini/features/child/domain/models/ios_blocked_app.dart';

enum _Step { base, buying, granted, failed }

/// Android BlockOverlay's Pine & Sand presentation, inside Safini. Apple's
/// native shield owns the other app; this screen never pretends to replace it.
class IosBlockedAppView extends StatefulWidget {
  const IosBlockedAppView({
    super.key,
    required this.app,
    required this.onRedeem,
    required this.onTasks,
    required this.onDashboard,
    required this.onRefresh,
  });
  final IosBlockedApp app;
  final Future<IosBlockPurchaseResult> Function(
    int expectedCost,
    int expectedMinutes,
  )
  onRedeem;
  final ValueChanged<String?> onTasks;
  final VoidCallback onDashboard;
  final Future<void> Function() onRefresh;
  @override
  State<IosBlockedAppView> createState() => _IosBlockedAppViewState();
}

class _IosBlockedAppViewState extends State<IosBlockedAppView> {
  _Step _step = _Step.base;
  IosBlockPurchaseResult? _result;
  Timer? _timer;
  bool _confirming = false;
  int? _purchasedMinutes;
  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 15), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void didUpdateWidget(IosBlockedAppView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_step != _Step.granted) return;
    if (_result?.applied != true && !widget.app.restricted) {
      _result = const IosBlockPurchaseResult(granted: true, applied: true);
    } else if (_result?.applied == true &&
        !oldWidget.app.restricted &&
        widget.app.restricted) {
      // A consumed grant or a new parent rule replaces the old success state.
      _step = _Step.base;
      _result = null;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _countdown(DateTime reset) {
    final minutes = ((reset.difference(DateTime.now()).inSeconds + 59) ~/ 60)
        .clamp(0, 1440);
    return minutes >= 60 ? '${minutes ~/ 60}h ${minutes % 60}m' : '${minutes}m';
  }

  Future<void> _buy() async {
    if (_confirming || _step == _Step.buying || !widget.app.canBuy) return;
    _confirming = true;
    final app = widget.app;
    final s = S.of(context);
    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.bgChild,
      showDragHandle: true,
      builder: (context) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(28, 12, 28, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                s.iosBlockConfirmTitle(app.cost!),
                style: AppText.title3,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                s.iosBlockConfirmBody(app.rewardMinutes!, app.name),
                style: AppText.body,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  DsCoinBalance(coins: app.balance!),
                  const Icon(
                    Icons.arrow_forward_rounded,
                    color: AppColors.textTertiary,
                  ),
                  DsCoinBalance(coins: app.balance! - app.cost!),
                ],
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text(s.iosBlockConfirmYes),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(s.iosBlockConfirmNo),
              ),
            ],
          ),
        ),
      ),
    );
    _confirming = false;
    if (!mounted || confirmed != true || !widget.app.canBuy) return;
    if (app.cost != widget.app.cost ||
        app.rewardMinutes != widget.app.rewardMinutes) {
      setState(() {
        _result = IosBlockPurchaseResult(
          granted: false,
          message: s.iosBlockOfferChanged,
        );
        _step = _Step.failed;
      });
      return;
    }
    _purchasedMinutes = app.rewardMinutes;
    setState(() => _step = _Step.buying);
    IosBlockPurchaseResult result;
    try {
      result = await widget.onRedeem(app.cost!, app.rewardMinutes!);
    } catch (_) {
      result = const IosBlockPurchaseResult(granted: false);
    }
    if (!mounted) return;
    setState(() {
      _result = result;
      _step = result.granted ? _Step.granted : _Step.failed;
    });
  }

  @override
  Widget build(BuildContext context) {
    final app = widget.app;
    final s = S.of(context);
    final success = _step == _Step.granted;
    final failed = _step == _Step.failed;
    final night = app.reason == IosBlockedAppReason.dayCap;
    final mood = success
        ? 'superhero'
        : failed
        ? 'unimpressed'
        : switch (app.reason) {
            IosBlockedAppReason.paused => 'stop',
            IosBlockedAppReason.dayCap => 'relaxed',
            IosBlockedAppReason.needCoins => 'encouraging',
            _ => 'firm',
          };
    final title = success
        ? (_result?.applied == true
              ? s.iosBlockUnlockedTitle(_purchasedMinutes ?? 0)
              : s.iosBlockUnlocking)
        : failed
        ? s.iosBlockFailedTitle(app.name)
        : switch (app.reason) {
            IosBlockedAppReason.paused => s.iosBlockPausedTitle(app.name),
            IosBlockedAppReason.dayCap => s.iosBlockDayTitle,
            IosBlockedAppReason.needCoins => s.iosBlockNeedTitle(
              app.missingCoins ?? 0,
            ),
            IosBlockedAppReason.available => s.iosBlockReturnHint(app.name),
            _ => s.iosBlockRestingTitle(app.name),
          };
    final body = success
        ? (_result?.applied == true
              ? s.iosBlockReturnHint(app.name)
              : s.iosBlockSyncPending)
        : failed
        ? _result?.message ?? s.iosBlockFailedHint
        : switch (app.reason) {
            IosBlockedAppReason.paused => s.iosBlockPausedBody,
            IosBlockedAppReason.dayCap => s.iosBlockDayBody,
            IosBlockedAppReason.needCoins => s.iosBlockNeedBody,
            IosBlockedAppReason.available => '',
            _ =>
              app.allowanceMinutes == 0 && app.hasOffer
                  ? s.iosBlockCoinsOnlyBody
                  : s.iosBlockRestingBody,
          };
    return Scaffold(
      key: const ValueKey('ios-blocked-app-screen'),
      backgroundColor: success
          ? AppColors.primary
          : night
          ? AppColors.ink
          : AppColors.primaryDeep,
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: widget.onRefresh,
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/logo/safini-mascot.png',
                        width: 24,
                        height: 24,
                        excludeFromSemantics: true,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'SAFINI',
                        style: AppText.metaSm.copyWith(
                          color: Colors.white.withValues(alpha: .55),
                          letterSpacing: 1,
                        ),
                      ),
                      const Spacer(),
                      if (app.balance case final balance?)
                        Flexible(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: _coinPill(balance, light: true),
                          ),
                        )
                      else
                        Flexible(
                          child: Text(
                            s.iosBlockBalanceUnknown,
                            textAlign: TextAlign.end,
                            style: AppText.metaSm.copyWith(
                              color: Colors.white70,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(30, 18, 30, 28),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 158,
                        height: 158,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: .1),
                        ),
                        alignment: Alignment.center,
                        child: Image.asset(
                          'assets/mascot/block/$mood.webp',
                          width: 124,
                          height: 124,
                          excludeFromSemantics: true,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.fromLTRB(8, 6, 12, 6),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: .1),
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AppIconTile(
                              emoji: '📱',
                              iconUrl: app.iconUrl,
                              size: 24,
                              placeholder: const CircleAvatar(
                                radius: 12,
                                backgroundColor: AppColors.bgChild,
                                child: Icon(
                                  Icons.apps_rounded,
                                  size: 16,
                                  color: AppColors.primaryDeep,
                                ),
                              ),
                            ),
                            const SizedBox(width: 7),
                            Flexible(
                              child: Text(
                                app.name,
                                style: AppText.metaSm.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                                maxLines: 2,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 26),
                      Text(
                        title,
                        textAlign: TextAlign.center,
                        style: AppText.title2.copyWith(
                          fontSize: 32,
                          height: 1.08,
                          color: Colors.white,
                        ),
                      ),
                      if (body.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Text(
                          body,
                          textAlign: TextAlign.center,
                          style: AppText.body.copyWith(
                            fontSize: 15.5,
                            height: 1.45,
                            color: Colors.white.withValues(alpha: .72),
                          ),
                        ),
                      ],
                      if (!success &&
                          !failed &&
                          !app.paused &&
                          app.nextResetAt != null) ...[
                        const SizedBox(height: 22),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: .12),
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Text(
                            '• ${s.iosBlockBackIn(_countdown(app.nextResetAt!))}',
                            style: AppText.metaSm.copyWith(color: Colors.white),
                          ),
                        ),
                      ],
                      if (!success &&
                          !app.paused &&
                          !app.dayCap &&
                          app.limitReached &&
                          app.allowanceMinutes != null) ...[
                        const SizedBox(height: 32),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                s.iosBlockAllowanceLabel.toUpperCase(),
                                style: AppText.metaSm.copyWith(
                                  color: Colors.white60,
                                ),
                              ),
                            ),
                            Text(
                              s.iosBlockMinutesOf(
                                app.allowanceMinutes!,
                                app.allowanceMinutes!,
                              ),
                              style: AppText.metaSm.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        const LinearProgressIndicator(
                          value: 1,
                          color: AppColors.primaryBar,
                          backgroundColor: AppColors.primaryDeep,
                          minHeight: 6,
                          borderRadius: BorderRadius.all(Radius.circular(4)),
                        ),
                      ],
                      if (!app.currentStoreAvailable) ...[
                        const SizedBox(height: 16),
                        Text(
                          s.iosBlockLastBalance,
                          style: AppText.metaSm.copyWith(color: Colors.white60),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              SliverFillRemaining(
                hasScrollBody: false,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(28, 26, 28, 8),
                  decoration: const BoxDecoration(
                    color: AppColors.bgChild,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(32),
                    ),
                  ),
                  child: Material(
                    type: MaterialType.transparency,
                    child: SafeArea(
                      top: false,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (_step == _Step.buying) ...[
                            const Center(child: CircularProgressIndicator()),
                            const SizedBox(height: 12),
                            Text(
                              s.iosBlockUnlocking,
                              textAlign: TextAlign.center,
                              style: AppText.body,
                            ),
                          ] else if (!success &&
                              app.restricted &&
                              app.hasOffer &&
                              !app.paused &&
                              !app.dayCap) ...[
                            FilledButton(
                              key: const ValueKey('ios-block-unlock'),
                              onPressed: app.canBuy ? _buy : null,
                              style: FilledButton.styleFrom(
                                minimumSize: const Size.fromHeight(64),
                              ),
                              child: Wrap(
                                alignment: WrapAlignment.center,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                spacing: 12,
                                children: [
                                  Text(
                                    s.iosBlockUnlock(app.rewardMinutes!),
                                    style: AppText.body.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: app.canBuy
                                          ? AppColors.textOnPrimary
                                          : AppColors.textTertiary,
                                    ),
                                  ),
                                  _coinPill(app.cost!, light: app.canBuy),
                                ],
                              ),
                            ),
                            const SizedBox(height: 14),
                          ],
                          if (!success && _step != _Step.buying) ...[
                            _earnRow(s),
                            if (app.reason == IosBlockedAppReason.needCoins ||
                                failed) ...[
                              const SizedBox(height: 20),
                              Text(s.iosBlockTasksToday, style: AppText.title4),
                              if (app.tasks.isEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(top: 12),
                                  child: Text(
                                    s.iosBlockNoTasks,
                                    style: AppText.meta,
                                  ),
                                ),
                              for (final task in app.tasks.take(3))
                                InkWell(
                                  onTap: () => widget.onTasks(task.id),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 12,
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            task.title,
                                            style: AppText.body,
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        _coinPill(task.coins),
                                      ],
                                    ),
                                  ),
                                ),
                            ],
                          ],
                          TextButton(
                            onPressed: _step == _Step.buying
                                ? null
                                : widget.onDashboard,
                            child: Text(s.iosBlockOpenSafini),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _earnRow(S s) => Material(
    color: AppColors.fill,
    borderRadius: BorderRadius.circular(20),
    child: InkWell(
      key: const ValueKey('ios-block-earn'),
      borderRadius: BorderRadius.circular(20),
      onTap: () => widget.onTasks(null),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const DsCoinToken(size: 28),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s.iosBlockEarnTitle,
                    style: AppText.body.copyWith(fontWeight: FontWeight.w600),
                  ),
                  Text(s.iosBlockEarnSubtitle, style: AppText.meta),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: AppColors.chevron),
          ],
        ),
      ),
    ),
  );

  Widget _coinPill(int value, {bool light = false}) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
    decoration: BoxDecoration(
      color: light ? Colors.white.withValues(alpha: .14) : AppColors.coinPillBg,
      borderRadius: BorderRadius.circular(100),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const DsCoinToken(size: 22),
        const SizedBox(width: 6),
        Text(
          '$value',
          style: AppText.metaSm.copyWith(
            color: light ? Colors.white : AppColors.coinPillFg,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}
