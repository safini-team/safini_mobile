import 'package:flutter/material.dart';
import 'package:safini/core/app_icons/app_icon_grid.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_radius.dart';
import 'package:safini/core/theme/app_spacing.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/features/closed_mode/closed_mode.dart';
import 'package:safini/features/closed_mode/closed_mode_cubit.dart';
import 'package:safini/features/parent/data/app_data.dart';

/// Opens the steps that switch closed mode on. True once it is on.
///
/// Nothing is saved before the last step: backing out at any point leaves
/// the child exactly as before.
Future<bool> openClosedModeSetup(
  BuildContext context, {
  required String childId,
  required String childName,
  bool editing = false,
  ClosedModeApi? api,
}) async {
  final done = await Navigator.of(context).push<bool>(
    MaterialPageRoute(
      fullscreenDialog: true,
      builder: (_) => ClosedModeSetupScreen(
        childId: childId,
        childName: childName,
        editing: editing,
        api: api ?? getIt<ClosedModeApi>(),
      ),
    ),
  );
  return done ?? false;
}

enum _Step { choice, essentials, done }

class ClosedModeSetupScreen extends StatefulWidget {
  const ClosedModeSetupScreen({
    super.key,
    required this.childId,
    required this.childName,
    required this.api,
    this.editing = false,
  });

  final String childId;
  final String childName;
  final ClosedModeApi api;

  /// The mode is already on: start at the apps and close after saving.
  final bool editing;

  @override
  State<ClosedModeSetupScreen> createState() => _ClosedModeSetupScreenState();
}

class _ClosedModeSetupScreenState extends State<ClosedModeSetupScreen> {
  late final _Step _first = widget.editing ? _Step.essentials : _Step.choice;
  late _Step _step = _first;
  bool _closedChosen = true;

  List<ClosedModeWeekApp>? _apps;
  bool _loadFailed = false;

  final Set<String> _essentials = {};

  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadWeek();
  }

  Future<void> _loadWeek() async {
    setState(() => _loadFailed = false);
    try {
      final apps = await widget.api.week(widget.childId);
      if (!mounted) return;
      setState(() {
        _apps = apps;
        // Switching on, the suggestions start ticked. Once it is on, the list
        // is what the parent saved: an unticked suggestion stays unticked.
        _essentials
          ..clear()
          ..addAll(
            apps
                .where(
                  (a) =>
                      a.essential || (!widget.editing && a.suggestedEssential),
                )
                .map((a) => a.packageName),
          );
      });
    } catch (_) {
      if (mounted) setState(() => _loadFailed = true);
    }
  }

  void _next() {
    setState(() {
      _error = null;
      switch (_step) {
        case _Step.choice:
          if (!_closedChosen) {
            Navigator.of(context).pop(false);
            return;
          }
          _step = _Step.essentials;
        case _Step.essentials:
          _save();
        case _Step.done:
          Navigator.of(context).pop(true);
      }
    });
  }

  void _back() {
    if (_saving) return;
    setState(() {
      _error = null;
      switch (_step) {
        case _Step.choice:
          Navigator.of(context).pop(false);
        case _Step.essentials:
          if (widget.editing) {
            Navigator.of(context).pop(false);
            return;
          }
          _step = _Step.choice;
        case _Step.done:
          Navigator.of(context).pop(true);
      }
    });
  }

  /// Everything the parent picked, then the mode itself last: if a step fails
  /// the child is still in the old mode and Try again repeats it safely.
  Future<void> _save() async {
    if (_saving) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    final s = S.of(context);
    try {
      await widget.api.setEssentials(widget.childId, _essentials.toList());
      // Already on: the server keeps the start day as it is.
      await widget.api.setMode(widget.childId, closed: true);
      if (!mounted) return;
      if (widget.editing) {
        Navigator.of(context).pop(true);
        return;
      }
      setState(() {
        _saving = false;
        _step = _Step.done;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error = closedModeErrorOf(error) == ClosedModeError.updateChild
            ? s.closedModeUpdateChild(widget.childName)
            : s.closedModeSaveFailed;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return PopScope(
      canPop:
          !_saving &&
          (_step == _Step.choice || (widget.editing && _step == _first)),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: Scaffold(
        backgroundColor: AppColors.bgParent,
        body: SafeArea(
          child: Column(
            children: [
              _TopBar(
                step: _step,
                // Editing opens one step on its own: no "step 3 of 4" there.
                showSteps: !widget.editing,
                onBack: _step == _Step.done ? null : _back,
              ),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: KeyedSubtree(
                    key: ValueKey(_step),
                    child: switch (_step) {
                      _Step.choice => _buildChoice(s),
                      _Step.essentials => _buildEssentials(s),
                      _Step.done => _buildDone(s),
                    },
                  ),
                ),
              ),
              _buildFooter(s),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFooter(S s) {
    final waitingForApps =
        _step == _Step.essentials &&
        _apps == null &&
        !_loadFailed;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.gutter,
        AppSpacing.sm,
        AppSpacing.gutter,
        AppSpacing.lg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_error != null) ...[
            Text(
              _error!,
              key: const ValueKey('closed-mode-error'),
              textAlign: TextAlign.center,
              style: AppText.metaSm.copyWith(color: AppColors.dangerDeep),
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
          DsPrimaryButton(
            key: const ValueKey('closed-mode-next'),
            label: switch (_step) {
              _Step.choice => s.closedModeNext,
              _Step.essentials =>
                widget.editing ? s.closedModeSave : s.closedModeDone,
              _Step.done => s.closedModeGotIt,
            },
            busy: _saving,
            enabled: !_saving && !waitingForApps,
            onTap: _step == _Step.essentials && _loadFailed ? _loadWeek : _next,
          ),
        ],
      ),
    );
  }

  Widget _buildChoice(S s) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.gutter),
      children: [
        Text(s.closedModeChoiceTitle(widget.childName), style: AppText.title2),
        const SizedBox(height: AppSpacing.xs),
        Text(s.closedModeChangeLater, style: AppText.subtitle),
        const SizedBox(height: AppSpacing.xl),
        _ChoiceCard(
          key: const ValueKey('closed-mode-choice-closed'),
          selected: _closedChosen,
          icon: Icons.lock_rounded,
          badge: s.closedModeRecommended,
          title: s.closedModeClosedTitle,
          body: s.closedModeClosedBody(widget.childName),
          onTap: () => setState(() => _closedChosen = true),
        ),
        const SizedBox(height: AppSpacing.md),
        _ChoiceCard(
          key: const ValueKey('closed-mode-choice-open'),
          selected: !_closedChosen,
          icon: Icons.lock_open_rounded,
          title: s.closedModeOpenTitle,
          body: s.closedModeOpenBody,
          onTap: () => setState(() => _closedChosen = false),
        ),
      ],
    );
  }

  Widget _buildEssentials(S s) {
    final apps = _apps;
    if (apps == null) {
      return Center(
        child: _loadFailed
            ? Padding(
                padding: const EdgeInsets.all(AppSpacing.gutter),
                child: Text(
                  s.closedModeSaveFailed,
                  textAlign: TextAlign.center,
                  style: AppText.subtitle,
                ),
              )
            : const CircularProgressIndicator(color: AppColors.primary),
      );
    }
    final suggested = apps
        .where((a) => a.essential || a.suggestedEssential)
        .toList();
    final others = apps
        .where((a) => !(a.essential || a.suggestedEssential))
        .toList();
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.gutter),
      children: [
        Text(s.closedModeEssentialsTitle, style: AppText.title2),
        const SizedBox(height: AppSpacing.xs),
        Text(s.closedModeEssentialsNote, style: AppText.subtitle),
        const SizedBox(height: AppSpacing.lg),
        if (apps.isEmpty) Text(s.closedModeWeekEmpty, style: AppText.subtitle),
        if (suggested.isNotEmpty) ...[
          _SectionLabel(s.closedModeUsuallyNeeded),
          AppIconGrid(items: [for (final app in suggested) _essentialItem(app)]),
          const SizedBox(height: AppSpacing.lg),
        ],
        if (others.isNotEmpty) ...[
          _SectionLabel(s.closedModeOtherApps),
          AppIconGrid(items: [for (final app in others) _essentialItem(app)]),
        ],
        const SizedBox(height: AppSpacing.lg),
      ],
    );
  }

  /// In colour with a tick when it stays open; grey when it closes.
  AppGridItem _essentialItem(ClosedModeWeekApp app) {
    final on = _essentials.contains(app.packageName);
    return AppGridItem(
      key: ValueKey('closed-mode-essential-${app.packageName}'),
      name: app.appName,
      emoji: AppData.getEmojiForApp(app.appName),
      iconUrl: app.iconUrl,
      dimmed: !on,
      badge: on ? AppGridBadge.chosen : null,
      onTap: () => setState(() {
        if (on) {
          _essentials.remove(app.packageName);
        } else {
          _essentials.add(app.packageName);
        }
      }),
    );
  }

  Widget _buildDone(S s) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.gutter),
      children: [
        const SizedBox(height: AppSpacing.lg),
        Center(child: Image.asset('assets/mascot/fini-cheer.png', height: 120)),
        const SizedBox(height: AppSpacing.lg),
        Text(
          s.closedModeStartsTitle,
          textAlign: TextAlign.center,
          style: AppText.title2,
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          s.closedModeStartsBody(widget.childName),
          textAlign: TextAlign.center,
          style: AppText.subtitle,
        ),
        const SizedBox(height: AppSpacing.lg),
        Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: AppColors.primaryTint,
            borderRadius: BorderRadius.circular(AppRadius.card),
          ),
          child: Text(s.closedModeChildMessage, style: AppText.body),
        ),
      ],
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.step, required this.showSteps, this.onBack});

  final _Step step;
  final bool showSteps;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: Row(
        children: [
          SizedBox(
            width: 52,
            child: onBack == null
                ? null
                : IconButton(
                    key: const ValueKey('closed-mode-back'),
                    tooltip: MaterialLocalizations.of(
                      context,
                    ).backButtonTooltip,
                    onPressed: onBack,
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      color: AppColors.ink,
                    ),
                  ),
          ),
          Expanded(
            child: !showSteps
                ? const SizedBox.shrink()
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        S
                            .of(context)
                            .closedModeStepOf(
                              step.index + 1,
                              _Step.values.length,
                            ),
                        key: const ValueKey('closed-mode-step'),
                        style: AppText.metaSm.copyWith(
                          color: AppColors.textTertiary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      SizedBox(
                        width: 120,
                        child: DsProgressBar(
                          progress: (step.index + 1) / _Step.values.length,
                          height: 6,
                        ),
                      ),
                    ],
                  ),
          ),
          const SizedBox(width: 52),
        ],
      ),
    );
  }
}

class _ChoiceCard extends StatelessWidget {
  const _ChoiceCard({
    super.key,
    required this.selected,
    required this.icon,
    required this.title,
    required this.body,
    required this.onTap,
    this.badge,
  });

  final bool selected;
  final IconData icon;
  final String title;
  final String body;
  final String? badge;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.hairline,
              width: selected ? 2 : 1,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: selected ? AppColors.primaryTint : AppColors.fill,
                  borderRadius: BorderRadius.circular(AppRadius.icon),
                ),
                child: Icon(
                  icon,
                  size: 20,
                  color: selected ? AppColors.primary : AppColors.textSecondary,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (badge != null) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.successBg,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          badge!,
                          style: AppText.micro.copyWith(
                            color: AppColors.successDeep,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                    ],
                    Text(title, style: AppText.rowTitleStrong),
                    const SizedBox(height: 4),
                    Text(body, style: AppText.metaSm),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Icon(
                selected
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_unchecked_rounded,
                color: selected ? AppColors.primary : AppColors.chevron,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(left: 4, bottom: 6),
    child: Text(text.toUpperCase(), style: AppText.overline),
  );
}
