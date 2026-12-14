import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/qa_ids.dart';
import 'package:safini/core/utils/widgets/ds/ds_tab_bar.dart';
import 'package:safini/features/onboarding/fini.dart';
import 'package:safini/features/onboarding/onboarding_store.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

enum TourRole { parent, child }

/// Things the parent tour points at besides the tabs.
abstract final class TourTargets {
  static final map = GlobalKey(debugLabel: 'tour-map');
  static final addTask = GlobalKey(debugLabel: 'tour-add-task');
}

/// One stop of the parent tour: the tab it opens and what it lights up.
enum _ParentStop { today, review, map, tasks, add, limits, gifts, fini, family }

/// A short, account-scoped walk through the actual tabs. The parent setup
/// checklist remains on Today; this only explains where things live.
class FirstRunTour extends StatefulWidget {
  const FirstRunTour({
    super.key,
    required this.role,
    required this.userId,
    required this.selectedTab,
    required this.onSelectTab,
    required this.tabBarKey,
    required this.tabCount,
    required this.child,
    this.reviewKey,
    this.onOpenGifts,
  });

  /// How many tabs the bottom bar actually shows (parent 4, child 5). The
  /// spotlight used to divide the bar by a hard-coded 4, so on the child's
  /// 5-tab bar it drifted right and ran off-screen on the last step.
  final int tabCount;

  final TourRole role;
  final String? userId;
  final int selectedTab;
  final ValueChanged<int> onSelectTab;
  final GlobalKey tabBarKey;
  final GlobalKey? reviewKey;
  final VoidCallback? onOpenGifts;
  final Widget child;

  /// "Show tips again" bumps this; the tour starts over from Today.
  static final replay = ValueNotifier<int>(0);

  @override
  State<FirstRunTour> createState() => _FirstRunTourState();
}

class _FirstRunTourState extends State<FirstRunTour> {
  int? _step;
  String? _checkedUserId;

  int get _total =>
      widget.role == TourRole.parent ? _ParentStop.values.length : 5;

  /// The parent tour grew from 6 stops to 9 (map, +, Fini). Its progress has
  /// its own key so an account that finished the old one is left alone.
  String get _progressKey =>
      widget.role == TourRole.parent ? 'parent2' : widget.role.name;


  @override
  void initState() {
    super.initState();
    FirstRunTour.replay.addListener(_replay);
    WidgetsBinding.instance.addPostFrameCallback((_) => _startIfNeeded());
  }

  @override
  void dispose() {
    FirstRunTour.replay.removeListener(_replay);
    super.dispose();
  }

  void _replay() {
    if (!mounted) return;
    widget.onSelectTab(0);
    setState(() => _step = 0);
    _save(0);
    _showStep(0);
  }

  @override
  void didUpdateWidget(FirstRunTour oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.userId != widget.userId || oldWidget.role != widget.role) {
      _step = null;
      _checkedUserId = null;
    }
    if (oldWidget.userId != widget.userId ||
        oldWidget.role != widget.role ||
        (oldWidget.selectedTab != 0 && widget.selectedTab == 0)) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _startIfNeeded());
    }
  }

  void _startIfNeeded() {
    final userId = widget.userId;
    if (!mounted ||
        userId == null ||
        widget.selectedTab != 0 ||
        _step != null ||
        _checkedUserId == userId) {
      return;
    }
    _checkedUserId = userId;
    final store = getIt<OnboardingStore>();
    if (widget.role == TourRole.parent) {
      final old = store.tourStep(TourRole.parent.name, userId);
      if (old != null && old >= 6) return;
    }
    final saved = store.tourStep(_progressKey, userId);
    if (saved != null && saved >= _total) return;
    if (saved == null && !_recentAccount()) return;
    final step = (saved ?? 0).clamp(0, _total - 1);
    setState(() => _step = step);
    _showStep(step);
  }

  /// Existing accounts should not receive a surprise walkthrough on upgrade.
  /// When auth metadata is unavailable, a once-per-account tour is preferable
  /// to silently missing onboarding for a new account.
  bool _recentAccount() {
    try {
      final created = DateTime.tryParse(
        Supabase.instance.client.auth.currentUser?.createdAt ?? '',
      );
      return created == null || DateTime.now().difference(created).inDays <= 30;
    } catch (_) {
      return true;
    }
  }

  void _showStep(int step) {
    if (widget.role == TourRole.parent &&
        _ParentStop.values[step] == _ParentStop.gifts) {
      widget.onOpenGifts?.call();
    } else {
      widget.onSelectTab(_tabFor(step));
    }
    if (widget.role == TourRole.parent &&
        _ParentStop.values[step] == _ParentStop.review &&
        widget.reviewKey != null) {
      _revealReview();
    }
  }

  Future<void> _revealReview() async {
    // The setup checklist can push review below the fold on a new account,
    // and Today may still be loading. Keep looking until the section exists.
    final deadline = DateTime.now().add(const Duration(seconds: 12));
    while (mounted && _step == _ParentStop.review.index && DateTime.now().isBefore(deadline)) {
      await Future<void>.delayed(const Duration(milliseconds: 300));
      if (!mounted || _step != _ParentStop.review.index) return;
      final target = widget.reviewKey?.currentContext;
      if (target == null || !target.mounted) continue;
      await Scrollable.ensureVisible(
        target,
        alignment: 0.25,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
      if (mounted && _step == _ParentStop.review.index) setState(() {});
      return;
    }
  }

  int _tabFor(int step) => widget.role == TourRole.parent
      ? switch (_ParentStop.values[step]) {
          _ParentStop.today || _ParentStop.review || _ParentStop.map => 0,
          _ParentStop.tasks || _ParentStop.add => 1,
          _ParentStop.limits || _ParentStop.gifts => 2,
          _ParentStop.fini => 3,
          _ParentStop.family => 4,
        }
      : step;

  /// What a stop lights up instead of its tab, when it is on screen.
  GlobalKey? _focusKey(int step) => widget.role != TourRole.parent
      ? null
      : switch (_ParentStop.values[step]) {
          _ParentStop.review => widget.reviewKey,
          _ParentStop.map => TourTargets.map,
          _ParentStop.add => TourTargets.addTask,
          _ => null,
        };

  void _advance() {
    final next = _step! + 1;
    if (next >= _total) {
      _finish();
      return;
    }
    setState(() => _step = next);
    _save(next);
    _showStep(next);
  }

  void _finish() {
    _save(_total);
    setState(() => _step = null);
  }

  void _save(int step) {
    final userId = widget.userId;
    if (userId != null) {
      getIt<OnboardingStore>().saveTourStep(_progressKey, userId, step);
    }
  }

  @override
  Widget build(BuildContext context) {
    final step = _step;
    return Stack(
      children: [
        widget.child,
        if (step != null)
          Positioned.fill(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final size = constraints.biggest;
                final bar = _rectFor(widget.tabBarKey, context);
                final review = _rectFor(_focusKey(step), context);
                // The tabs share the bar's width minus its side padding.
                final viewPadding = MediaQuery.viewPaddingOf(context);
                final rowLeft =
                    (bar?.left ?? 0) +
                    DsTabBar.horizontalPadding +
                    viewPadding.left;
                final rowWidth =
                    (bar?.width ?? size.width) -
                    2 * DsTabBar.horizontalPadding -
                    viewPadding.left -
                    viewPadding.right;
                final tabCount = math.max(1, widget.tabCount);
                final tabWidth = rowWidth / tabCount;
                final tab = _tabFor(step).clamp(0, tabCount - 1);
                final focus =
                    review ??
                    Rect.fromLTWH(
                      rowLeft + tabWidth * tab + 4,
                      (bar?.top ?? size.height - 88) + 3,
                      tabWidth - 8,
                      math.min((bar?.height ?? 76) - 6, 78),
                    );
                final barHeight = bar == null ? 88.0 : size.height - bar.top;
                return Stack(
                  children: [
                    const ModalBarrier(
                      dismissible: false,
                      color: Colors.transparent,
                    ),
                    Positioned.fill(
                      child: IgnorePointer(
                        child: CustomPaint(
                          painter: _TourShade(focus.inflate(5)),
                          child: const SizedBox.expand(),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 18,
                      right: 18,
                      bottom: barHeight + 18,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          maxHeight: math.max(
                            160,
                            size.height - barHeight - 45,
                          ),
                        ),
                        child: SingleChildScrollView(
                          child: _TourCard(
                            step: step,
                            total: _total,
                            role: widget.role,
                            onNext: _advance,
                            onSkip: _finish,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
      ],
    );
  }

  Rect? _rectFor(GlobalKey? key, BuildContext overlayContext) {
    final target = key?.currentContext?.findRenderObject();
    final overlay = overlayContext.findRenderObject();
    if (target is! RenderBox || overlay is! RenderBox || !target.hasSize) {
      return null;
    }
    // The target lives in the Scaffold, a sibling of this overlay.
    final origin =
        target.localToGlobal(Offset.zero) - overlay.localToGlobal(Offset.zero);
    return origin & target.size;
  }
}

class _TourShade extends CustomPainter {
  const _TourShade(this.focus);

  final Rect focus;

  @override
  void paint(Canvas canvas, Size size) {
    final outer = Path()..addRect(Offset.zero & size);
    final hole = Path()
      ..addRRect(RRect.fromRectAndRadius(focus, const Radius.circular(20)));
    canvas.drawPath(
      Path.combine(PathOperation.difference, outer, hole),
      Paint()..color = const Color(0xB90D3027),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(focus, const Radius.circular(20)),
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(_TourShade oldDelegate) => oldDelegate.focus != focus;
}

class _TourCard extends StatelessWidget {
  const _TourCard({
    required this.step,
    required this.total,
    required this.role,
    required this.onNext,
    required this.onSkip,
  });

  final int step;
  final int total;
  final TourRole role;
  final VoidCallback onNext;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final (title, body) = role == TourRole.parent
        ? switch (_ParentStop.values[step]) {
            _ParentStop.today => (s.tourParentTodayTitle, s.tourParentTodayBody),
            _ParentStop.review => (
              s.tourParentReviewTitle,
              s.tourParentReviewBody,
            ),
            _ParentStop.map => (s.tourParentMapTitle, s.tourParentMapBody),
            _ParentStop.tasks => (s.tourParentTasksTitle, s.tourParentTasksBody),
            _ParentStop.add => (s.tourParentAddTitle, s.tourParentAddBody),
            _ParentStop.limits => (
              s.tourParentLimitsTitle,
              s.tourParentLimitsBody,
            ),
            _ParentStop.gifts => (s.tourParentGiftsTitle, s.tourParentGiftsBody),
            _ParentStop.fini => (s.tourParentFiniTitle, s.tourParentFiniBody),
            _ParentStop.family => (
              s.tourParentFamilyTitle,
              s.tourParentFamilyBody,
            ),
          }
        : switch (step) {
            0 => (s.tourChildTodayTitle, s.tourChildTodayBody),
            1 => (s.tourChildTasksTitle, s.tourChildTasksBody),
            2 => (s.tourChildStoreTitle, s.tourChildStoreBody),
            3 => (s.tourChildFriendsTitle, s.tourChildFriendsBody),
            _ => (s.tourChildMeTitle, s.tourChildMeBody),
          };
    return Material(
      color: AppColors.surface,
      elevation: 12,
      shadowColor: Colors.black26,
      borderRadius: BorderRadius.circular(22),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Text(s.tourStep(step + 1, total), style: AppText.meta),
                const Spacer(),
                Semantics(
                  identifier: QaIds.tourSkip,
                  container: true,
                  child: TextButton(onPressed: onSkip, child: Text(s.tourSkip)),
                ),
              ],
            ),
            FiniSays(text: body, size: 54),
            const SizedBox(height: 8),
            Text(title, style: AppText.title2),
            const SizedBox(height: 14),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton(
                key: const ValueKey('tour-next'),
                onPressed: onNext,
                child: Text(step == total - 1 ? s.tourDone : s.tourNext),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
