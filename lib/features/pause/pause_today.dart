import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_radius.dart';
import 'package:safini/core/theme/app_spacing.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/core/utils/widgets/on_app_resume.dart';
import 'package:safini/features/closed_mode/closed_mode_today.dart';
import 'package:safini/features/onboarding/fini.dart';
import 'package:safini/features/pause/child_pause.dart';

/// Builds Today around the pause: [pausedUntil] is HH:mm while one is on, and
/// [button] starts or ends it. Both belong to the screen time card.
typedef PauseTodayBuilder =
    Widget Function(BuildContext context, String? pausedUntil, Widget? button);

/// "Pause" on Today, for the selected child. Nothing at all until the server
/// says the child's phone can be paused.
class PauseTodayHost extends StatefulWidget {
  const PauseTodayHost({
    super.key,
    required this.childId,
    required this.childName,
    required this.builder,
    this.cubit,
  });

  final String? childId;
  final String childName;

  final PauseTodayBuilder builder;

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
          final button = on
              ? PauseButton.stop(busy: state.busy, onTap: _resume)
              : pause == null || !pause.available
              ? null
              : PauseButton(busy: state.busy, onTap: _pause);
          return widget.builder(context, on ? pause.until ?? '' : null, button);
        },
      ),
    );
  }
}

/// The white pill in the corner of the screen time card. The same spot pauses
/// and lifts the pause.
class PauseButton extends StatelessWidget {
  const PauseButton({super.key, required this.onTap, this.busy = false})
    : stop = false;

  const PauseButton.stop({super.key, required this.onTap, this.busy = false})
    : stop = true;

  final bool stop;

  final VoidCallback onTap;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: Pressable(
        key: ValueKey(stop ? 'pause-stop' : 'pause-start'),
        onTap: busy ? null : onTap,
        scale: 0.95,
        child: Container(
          constraints: const BoxConstraints(minHeight: 44),
          padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 16, 8),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.pill),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 22,
                height: 22,
                child: busy
                    ? const Padding(
                        padding: EdgeInsets.all(3),
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.primary,
                        ),
                      )
                    : Icon(
                        stop ? Icons.play_arrow_rounded : Icons.pause_rounded,
                        size: 22,
                        color: AppColors.primary,
                      ),
              ),
              const SizedBox(width: 6),
              Text(
                stop ? S.of(context).pauseStop : S.of(context).pauseShort,
                style: AppText.rowTitleStrong.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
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
