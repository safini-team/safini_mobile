import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_motion.dart';
import 'package:safini/core/theme/app_spacing.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/core/utils/widgets/fini_alive.dart';
import 'package:safini/core/utils/widgets/on_app_resume.dart';
import 'package:safini/features/closed_mode/closed_mode_today.dart';
import 'package:safini/features/onboarding/fini.dart';
import 'package:safini/features/pause/child_pause.dart';

/// "Pause now" on Today, for the selected child. Nothing at all until the
/// server says the child's phone can be paused.
class PauseTodayHost extends StatefulWidget {
  const PauseTodayHost({
    super.key,
    required this.childId,
    required this.childName,
    this.cubit,
  });

  final String? childId;
  final String childName;

  /// For tests; the app builds its own.
  final ChildPauseCubit? cubit;

  @override
  State<PauseTodayHost> createState() => _PauseTodayHostState();
}

class _PauseTodayHostState extends State<PauseTodayHost> {
  late final ChildPauseCubit _cubit =
      widget.cubit ?? ChildPauseCubit(getIt<ChildPauseApi>());

  @override
  void initState() {
    super.initState();
    _cubit.load(widget.childId);
    // Pull-to-refresh on Today.
    closedModeTodayRefresh.addListener(_reload);
  }

  void _reload() => _cubit.reload();

  @override
  void didUpdateWidget(PauseTodayHost old) {
    super.didUpdateWidget(old);
    if (old.childId != widget.childId) _cubit.load(widget.childId);
  }

  @override
  void dispose() {
    closedModeTodayRefresh.removeListener(_reload);
    if (widget.cubit == null) _cubit.close();
    super.dispose();
  }

  Future<void> _pause() async {
    final childId = widget.childId;
    final minutes = await showPauseSheet(context, childName: widget.childName);
    // Another child may have been picked while the sheet was open.
    if (minutes == null || !mounted || childId != widget.childId) return;
    _report(await _cubit.start(minutes));
  }

  Future<void> _resume() async => _report(await _cubit.stop());

  void _report(bool saved) {
    if (saved || !mounted) return;
    DsToast.show(context, S.of(context).closedModeSaveFailed, success: false);
  }

  @override
  Widget build(BuildContext context) {
    return OnAppResume(
      onResume: _cubit.reload,
      child: BlocBuilder<ChildPauseCubit, ChildPauseState>(
        bloc: _cubit,
        builder: (context, state) {
          final pause = state.pause;
          final on = pause != null && pause.isOn(DateTime.now());
          final shown = pause != null && (pause.available || on);
          return AnimatedSize(
            duration: const Duration(milliseconds: 320),
            curve: AppMotion.spring,
            alignment: Alignment.topCenter,
            child: !shown
                ? const SizedBox(width: double.infinity)
                : Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.gutter,
                      14,
                      AppSpacing.gutter,
                      0,
                    ),
                    child: PauseCard(
                      childName: widget.childName,
                      until: on ? pause.until : null,
                      busy: state.busy,
                      onPause: _pause,
                      onResume: _resume,
                    ),
                  ),
          );
        },
      ),
    );
  }
}

class PauseCard extends StatelessWidget {
  const PauseCard({
    super.key,
    required this.childName,
    required this.until,
    required this.onPause,
    required this.onResume,
    this.busy = false,
  });

  final String childName;

  /// HH:mm while the pause is on, null while it is not.
  final String? until;
  final bool busy;
  final VoidCallback onPause;
  final VoidCallback onResume;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final until = this.until;
    if (until == null) {
      return DsPrimaryButton(
        key: const ValueKey('pause-start'),
        label: s.pauseNow,
        icon: const Icon(
          Icons.pause_rounded,
          color: AppColors.textOnPrimary,
          size: 22,
        ),
        busy: busy,
        onTap: onPause,
      );
    }
    return DsCard(
      key: const ValueKey('pause-on'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const SizedBox(width: 68, height: 64, child: SleepingFini()),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(s.pauseUntil(until), style: AppText.rowTitleLg),
                    const SizedBox(height: 4),
                    Text(s.pauseOnBody(childName), style: AppText.meta),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          DsPrimaryButton.secondary(
            key: const ValueKey('pause-stop'),
            label: s.pauseEnd,
            busy: busy,
            onTap: onResume,
          ),
        ],
      ),
    );
  }
}

/// How long to pause for, in minutes; null when the parent closed the sheet.
Future<int?> showPauseSheet(BuildContext context, {required String childName}) {
  return showDsSheet<int>(
    context: context,
    builder: (context) {
      final s = S.of(context);
      final choices = {30: s.pause30, 60: s.pause60, 120: s.pause120};
      return SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.gutter,
            AppSpacing.md,
            AppSpacing.gutter,
            AppSpacing.lg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(child: Image.asset(FiniPose.relax.asset, height: 88)),
              const SizedBox(height: AppSpacing.md),
              Text(
                s.pauseSheetTitle(childName),
                style: AppText.title4,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Text(
                s.pauseSheetBody,
                style: AppText.meta,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.lg),
              for (final MapEntry(key: minutes, value: label)
                  in choices.entries) ...[
                DsPrimaryButton.secondary(
                  key: ValueKey('pause-$minutes'),
                  label: label,
                  onTap: () => Navigator.of(context).pop(minutes),
                ),
                if (minutes != choices.keys.last) const SizedBox(height: 10),
              ],
            ],
          ),
        ),
      );
    },
  );
}
