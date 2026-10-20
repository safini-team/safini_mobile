import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter/material.dart';
import 'package:safini/core/analytics/funnel_analytics.dart';
import 'package:safini/features/common/auth/presentation/pages/child_coming_soon_page.dart';
import 'package:safini/core/config/platform_support.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart';
import 'package:safini/core/app/locale_cubit.dart';
import 'package:safini/core/config/supabase_config.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_radius.dart';
import 'package:safini/core/theme/app_shadows.dart';
import 'package:safini/core/theme/app_spacing.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/app_snack_bar.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/core/utils/widgets/language_sheet.dart';
import 'package:safini/features/common/auth/presentation/cubit/auth_session_cubit.dart';
import 'package:safini/features/common/auth/presentation/cubit/auth_session_state.dart';
import 'package:safini/features/fini/domain/fini_goal_specs.dart';
import 'package:safini/features/fini/domain/fini_models.dart';
import 'package:safini/features/fini/onboarding/fini_onboarding.dart';
import 'package:safini/features/fini/presentation/widgets/goal_tile_grid.dart';
import 'package:safini/features/fini/presentation/widgets/goal_visuals.dart';
import 'package:safini/features/intro/after_sign_in.dart';
import 'package:safini/features/intro/creator_code_sheet.dart';
import 'package:safini/features/intro/intro_answers.dart';
import 'package:safini/features/intro/intro_cubit.dart';
import 'package:safini/features/intro/intro_store.dart';
import 'package:safini/features/intro/sample_names.dart';
import 'package:safini/features/onboarding/fini.dart';
import 'package:safini/features/parent/presentation/screens/monitor/parent_today_view.dart'
    show formatHm;

/// Onboarding before sign-in (SAF-298, canvas row 1): a welcome, three
/// questions, the honest math, the goals and pace, Fini building the plan,
/// the plan itself, how it runs, then sign-in. The answers become the
/// family, the child and Fini's goals right after sign-in ([IntroSetupPage]).
class IntroPage extends StatelessWidget {
  const IntroPage({super.key, this.cubit, this.today});

  /// Injected by tests and previews; the app makes one per visit.
  final IntroCubit? cubit;

  /// Fixed by tests and screenshots so dates do not move.
  final DateTime? today;

  @override
  Widget build(BuildContext context) {
    final flow = _IntroFlow(today: today);
    final provided = cubit != null
        ? BlocProvider.value(value: cubit!, child: flow)
        : BlocProvider(
            create: (_) => IntroCubit(getIt<IntroStore>()),
            child: flow,
          );
    final LocaleCubit locales;
    try {
      locales = context.read<LocaleCubit>();
    } catch (_) {
      // Tests and previews run without the app's providers.
      return provided;
    }
    return BlocBuilder<LocaleCubit, Locale?>(
      bloc: locales,
      builder: (context, locale) => Localizations.override(
        context: context,
        locale: locale,
        delegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        child: provided,
      ),
    );
  }
}

class _IntroFlow extends StatelessWidget {
  const _IntroFlow({this.today});

  final DateTime? today;

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<IntroCubit>();
    final state = cubit.state;
    final now = today ?? DateTime.now();

    final Widget screen = switch (state.step) {
      IntroStep.welcome => const _Welcome(),
      IntroStep.building => _Building(answers: state.answers),
      _ => _Board(state: state, today: now),
    };

    return PopScope(
      canPop: state.step == IntroStep.welcome,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) cubit.back();
      },
      child: Scaffold(
        backgroundColor: AppColors.bgParent,
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          child: KeyedSubtree(key: ValueKey(state.step), child: screen),
        ),
      ),
    );
  }
}

String _date(BuildContext context, DateTime date) => DateFormat(
  'd MMM',
  Localizations.localeOf(context).toLanguageTag(),
).format(date);

/// The main button, with the id Maestro taps.
class _Next extends StatelessWidget {
  const _Next({
    required this.label,
    required this.onTap,
    this.enabled = true,
    this.id = 'intro.next',
  });

  final String label;
  final VoidCallback onTap;
  final bool enabled;
  final String id;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      identifier: id,
      container: true,
      child: DsPrimaryButton(
        key: ValueKey(id),
        label: label,
        enabled: enabled,
        onTap: onTap,
      ),
    );
  }
}

// ── 1 · welcome ──

class _Welcome extends StatelessWidget {
  const _Welcome();

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final code = Localizations.localeOf(context).languageCode;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: Pressable(
                onTap: () => showLanguageSheet(context),
                scale: 0.94,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.fill,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                  child: LanguageLabel(code: code, style: AppText.chip),
                ),
              ),
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _PreviewCard(name: sampleChildName(code)),
                  const SizedBox(height: 18),
                  Image.asset(FiniPose.wave.asset, width: 150),
                ],
              ),
            ),
            Text(s.introWelcomeTitle, style: AppText.largeTitle),
            const SizedBox(height: 12),
            Text(s.introWelcomeBody, style: AppText.lede),
            const SizedBox(height: 28),
            _Next(
              id: 'intro.start',
              label: s.introMakePlan,
              onTap: context.read<IntroCubit>().next,
            ),
            const SizedBox(height: 10),
            Semantics(
              identifier: 'intro.child',
              container: true,
              child: DsPrimaryButton(
                key: const ValueKey('intro.child'),
                label: s.introImAChild,
                background: AppColors.info,
                onTap: () => _startAsChild(context),
              ),
            ),
            const SizedBox(height: 6),
            Semantics(
              identifier: 'intro.signIn',
              container: true,
              child: TextButton(
                onPressed: () => context.router.push(const NamedRoute('login')),
                child: Text(
                  s.introHaveAccount,
                  style: AppText.button.copyWith(color: AppColors.primary),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A child holding the phone skips the parent's plan: sign in, then enter the
/// parent's code (SAF-307). Where child mode is still gated (iPhone release
/// builds) it explains that instead, like the role picker does.
Future<void> _startAsChild(BuildContext context) async {
  trackFunnel(FunnelEvent.roleChosen, step: 'child');
  if (!isChildModeAvailable) {
    final s = S.of(context);
    await showDsSheet<void>(
      context: context,
      builder: (sheetContext) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          ChildComingSoonMessage(s: s, compact: true),
          const SizedBox(height: 22),
          DsPrimaryButton(
            label: s.ok,
            onTap: () => Navigator.of(sheetContext).pop(),
          ),
        ],
      ),
    );
    return;
  }
  final router = context.router;
  if (getIt.isRegistered<IntroStore>()) {
    final store = getIt<IntroStore>();
    await store.clear();
    await store.setWantsChild(true);
  }
  router.push(const NamedRoute('login'));
}

/// A day of the plan, as the parent will see it: time used against the
/// budget, homework done, coins earned.
class _PreviewCard extends StatelessWidget {
  const _PreviewCard({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Container(
      width: 280,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.panel),
        boxShadow: AppShadows.cardSoft,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(s.introPreviewToday(name), style: AppText.meta),
              ),
              Text(
                s.introPreviewCoins,
                style: AppText.meta.copyWith(color: AppColors.coinInk),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 0.62),
              duration: const Duration(milliseconds: 1400),
              curve: Curves.easeOutCubic,
              builder: (context, value, _) => LinearProgressIndicator(
                value: value,
                minHeight: 10,
                backgroundColor: AppColors.track,
                color: AppColors.primary,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: Text(s.introPreviewUsed, style: AppText.meta)),
              Text(
                s.introPreviewHomework,
                style: AppText.meta.copyWith(color: AppColors.successDeep),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── 2 to 11 · the boards ──

class _Board extends StatelessWidget {
  const _Board({required this.state, required this.today});

  final IntroState state;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final cubit = context.read<IntroCubit>();
    final answers = state.answers;
    final name = answers.trimmedName;

    final (Widget body, Widget footer) = switch (state.step) {
      IntroStep.child => (
        _ChildBoard(answers: answers),
        _Next(
          label: s.continueAction,
          enabled: state.canContinue,
          onTap: cubit.next,
        ),
      ),
      IntroStep.screenTime => (
        _ScreenTimeBoard(answers: answers),
        _Next(label: s.continueAction, onTap: cubit.next),
      ),
      IntroStep.pain => (
        _PainBoard(answers: answers),
        _Next(
          label: s.introBuildMyPlan,
          enabled: state.canContinue,
          onTap: cubit.next,
        ),
      ),
      IntroStep.truth => (
        _TruthBoard(answers: answers),
        _Next(label: s.introSetGoals(name), onTap: cubit.next),
      ),
      IntroStep.goals => (
        _GoalsBoard(answers: answers, today: today),
        _Next(label: s.continueAction, onTap: cubit.next),
      ),
      IntroStep.pace => (
        _PaceBoard(answers: answers, today: today),
        _Next(label: s.introBuildPlanFor, onTap: cubit.next),
      ),
      IntroStep.plan => (
        _PlanBoard(answers: answers, today: today),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _Next(label: s.obSoundsGood, onTap: cubit.next),
            const SizedBox(height: 10),
            DsPrimaryButton.secondary(
              key: const ValueKey('intro.change'),
              label: s.obChangeLimits,
              onTap: cubit.changeGoals,
            ),
          ],
        ),
      ),
      IntroStep.howItWorks => (
        _HowItWorksBoard(answers: answers),
        _Next(label: s.introSavePlan, onTap: cubit.next),
      ),
      IntroStep.signIn => (
        _SaveBoard(answers: answers, today: today),
        const _SignInButtons(),
      ),
      IntroStep.welcome ||
      IntroStep.building => (const SizedBox.shrink(), const SizedBox.shrink()),
    };

    final quiz = switch (state.step) {
      IntroStep.child => 1,
      IntroStep.screenTime => 2,
      IntroStep.pain => 3,
      _ => null,
    };

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Header(quizStep: quiz, onBack: cubit.back),
          Expanded(
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.xl,
                4,
                AppSpacing.xl,
                24,
              ),
              child: body,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.xl,
              8,
              AppSpacing.xl,
              12,
            ),
            child: footer,
          ),
        ],
      ),
    );
  }
}

/// Back, and during the three questions their progress.
class _Header extends StatelessWidget {
  const _Header({required this.quizStep, required this.onBack});

  final int? quizStep;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final step = quizStep;
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 6, AppSpacing.xl, 6),
      child: Row(
        children: [
          Semantics(
            button: true,
            identifier: 'intro.back',
            label: MaterialLocalizations.of(context).backButtonTooltip,
            child: Pressable(
              onTap: onBack,
              child: SizedBox(
                width: 44,
                height: 44,
                child: Center(child: AppIcons.chevronLeft()),
              ),
            ),
          ),
          if (step != null) ...[
            const SizedBox(width: 4),
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(end: step / 3),
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, _) => LinearProgressIndicator(
                    value: value,
                    minHeight: 6,
                    backgroundColor: AppColors.track,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              s.introStepOf(step, 3),
              style: AppText.meta.copyWith(fontWeight: FontWeight.w600),
            ),
          ],
        ],
      ),
    );
  }
}

/// A single-choice row or chip: white, ringed in pine when picked.
class _Option extends StatelessWidget {
  const _Option({
    super.key,
    required this.selected,
    required this.onTap,
    required this.child,
    this.height = 60,
  });

  final bool selected;
  final VoidCallback onTap;
  final Widget child;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: Pressable(
        onTap: onTap,
        scale: 0.97,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          constraints: BoxConstraints(minHeight: height),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          alignment: Alignment.centerLeft,
          decoration: BoxDecoration(
            color: selected ? AppColors.primaryTint : AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.control),
            border: Border.all(
              color: selected ? AppColors.primary : Colors.transparent,
              width: 2,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}

class _Radio extends StatelessWidget {
  const _Radio({required this.on});

  final bool on;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.surface,
        border: Border.all(
          color: on ? AppColors.primary : AppColors.strokeQuiet,
          width: on ? 7 : 2,
        ),
      ),
    );
  }
}

// ── 2 · who is the plan for ──

class _ChildBoard extends StatefulWidget {
  const _ChildBoard({required this.answers});

  final IntroAnswers answers;

  @override
  State<_ChildBoard> createState() => _ChildBoardState();
}

class _ChildBoardState extends State<_ChildBoard> {
  late final _name = TextEditingController(text: widget.answers.name);

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final cubit = context.read<IntroCubit>();
    final code = Localizations.localeOf(context).languageCode;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 12),
        FiniSays(pose: FiniPose.point, text: s.introFiniHello),
        const SizedBox(height: 26),
        Text(s.introWhoTitle, style: AppText.title1),
        const SizedBox(height: 18),
        Text(s.obChildName, style: AppText.meta),
        const SizedBox(height: 8),
        Semantics(
          identifier: 'intro.name',
          child: TextField(
            key: const ValueKey('intro.name'),
            controller: _name,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.done,
            maxLength: 40,
            style: AppText.field,
            onChanged: cubit.setName,
            decoration: InputDecoration(
              hintText: sampleChildName(code),
              counterText: '',
              filled: true,
              fillColor: AppColors.surface,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.tile),
                borderSide: const BorderSide(color: AppColors.strokeQuiet),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.tile),
                borderSide: const BorderSide(color: AppColors.strokeQuiet),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.tile),
                borderSide: const BorderSide(
                  color: AppColors.primary,
                  width: 2,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 22),
        Text(s.introAge, style: AppText.meta),
        const SizedBox(height: 8),
        Row(
          children: [
            for (final (index, band) in AgeBand.values.indexed) ...[
              if (index > 0) const SizedBox(width: 10),
              Expanded(
                child: _Option(
                  key: ValueKey('intro.age.${band.name}'),
                  height: 52,
                  selected: widget.answers.age == band,
                  onTap: () => cubit.setAge(band),
                  child: Center(
                    child: Text(band.label, style: AppText.rowTitleStrong),
                  ),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

// ── 3 · screen time on a school day ──

class _ScreenTimeBoard extends StatelessWidget {
  const _ScreenTimeBoard({required this.answers});

  final IntroAnswers answers;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final cubit = context.read<IntroCubit>();
    final labels = {
      ScreenTimeBand.underTwo: s.introUnderTwo,
      ScreenTimeBand.twoToFour: s.introTwoToFour,
      ScreenTimeBand.fourToSix: s.introFourToSix,
      ScreenTimeBand.overSix: s.introOverSix,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 20),
        Text(
          s.introScreenTimeTitle(answers.trimmedName),
          style: AppText.title1,
        ),
        const SizedBox(height: 10),
        Text(
          s.introScreenTimeBody(answers.trimmedName),
          style: AppText.subtitle,
        ),
        const SizedBox(height: 24),
        for (final band in ScreenTimeBand.values) ...[
          _Option(
            key: ValueKey('intro.time.${band.name}'),
            selected: answers.screenTime == band,
            onTap: () => cubit.setScreenTime(band),
            child: Row(
              children: [
                Expanded(child: Text(labels[band]!, style: AppText.rowTitleLg)),
                _Radio(on: answers.screenTime == band),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

// ── 4 · the hardest part ──

class _PainBoard extends StatelessWidget {
  const _PainBoard({required this.answers});

  final IntroAnswers answers;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final cubit = context.read<IntroCubit>();
    final order = [for (final spec in goalIntentSpecs) spec.intent];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 14),
        Text(s.introPainTitle, style: AppText.title1),
        const SizedBox(height: 6),
        Text(s.introPainSub, style: AppText.subtitle),
        const SizedBox(height: 16),
        GoalTileGrid(
          multiSelect: true,
          selected: answers.picked.toSet(),
          onTap: (spec) => cubit.toggleGoal(spec.intent, order),
        ),
      ],
    );
  }
}

// ── 5 · the honest math ──

class _TruthBoard extends StatelessWidget {
  const _TruthBoard({required this.answers});

  final IntroAnswers answers;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final years = answers.yearsUntilEighteen;
    final now = answers.screenTime.minutes;
    final target = answers.targetMinutes;
    final freed = answers.hoursFreedAWeek;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(child: Image.asset(FiniPose.wait.asset, width: 92)),
        const SizedBox(height: 12),
        Text(
          s.introHonest,
          textAlign: TextAlign.center,
          style: AppText.subtitle.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 18),
        DsCard(
          shadow: AppShadows.flat,
          radius: AppRadius.group,
          child: Column(
            children: [
              Text(
                s.introTruthLead(formatHm(s, now), answers.trimmedName),
                textAlign: TextAlign.center,
                style: AppText.subtitle,
              ),
              const SizedBox(height: 6),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: years),
                duration: const Duration(milliseconds: 1200),
                curve: Curves.easeOutCubic,
                builder: (context, value, _) => Text(
                  s.introYears(NumberFormat('0.0', locale).format(value)),
                  textAlign: TextAlign.center,
                  style: AppText.display.copyWith(color: AppColors.dangerDeep),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                s.introTruthTail,
                textAlign: TextAlign.center,
                style: AppText.subtitle,
              ),
            ],
          ),
        ),
        if (freed > 0) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
            decoration: BoxDecoration(
              color: AppColors.primaryTint,
              borderRadius: BorderRadius.circular(AppRadius.group),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(AppRadius.tile),
                  ),
                  child: const Icon(
                    Icons.history_rounded,
                    color: AppColors.textOnPrimary,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.introGoodNews,
                        style: AppText.overline.copyWith(
                          color: AppColors.successDeep,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        s.introGoodNewsBody(freed, answers.trimmedName),
                        style: AppText.rowTitleStrong,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 18),
        Text(
          s.introTruthMath(
            formatHm(s, now),
            '${answers.age.age}',
            formatHm(s, target),
            formatHm(s, (now - target).clamp(0, now)),
          ),
          textAlign: TextAlign.center,
          style: AppText.metaSm,
        ),
      ],
    );
  }
}

// ── 6 · one value per goal ──

class _GoalsBoard extends StatelessWidget {
  const _GoalsBoard({required this.answers, required this.today});

  final IntroAnswers answers;
  final DateTime today;

  Future<FiniTime?> _pick(BuildContext context, FiniTime current) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: current.hour, minute: current.minute),
    );
    return picked == null ? null : FiniTime(picked.hour, picked.minute);
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final cubit = context.read<IntroCubit>();
    final fini = answers.fini;
    final total = answers.targetMinutes;
    final reached = answers.reachedOn(today);
    final (String badge, Color badgeBg, Color badgeFg) = total <= 75
        ? (s.introBadgeBold, AppColors.warnBg, AppColors.warnFg)
        : total <= 135
        ? (s.introBadgeRecommended, AppColors.successBg, AppColors.successDeep)
        : (s.introBadgeGentle, AppColors.fill, AppColors.inkSoft);

    Widget row(GoalIntent intent) {
      final Widget control = switch (tuneKindFor(intent)) {
        TuneKind.minutes => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              formatHm(s, fini.minutesFor(intent)),
              key: ValueKey('intro.minutes.${intent.name}'),
              style: AppText.rowTitleStrong,
            ),
            const SizedBox(width: 10),
            DsStepper(
              onLess: fini.minutesFor(intent) <= 15
                  ? null
                  : () =>
                        cubit.setMinutes(intent, fini.minutesFor(intent) - 15),
              onMore: fini.minutesFor(intent) >= 300
                  ? null
                  : () =>
                        cubit.setMinutes(intent, fini.minutesFor(intent) + 15),
            ),
          ],
        ),
        TuneKind.window => Builder(
          builder: (context) {
            final (start, end) = fini.windowFor(intent);
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _TimePill(
                  value: start,
                  onTap: () async {
                    final t = await _pick(context, start);
                    if (t != null) cubit.setWindow(intent, t, end);
                  },
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6),
                  child: Text('–', style: AppText.meta),
                ),
                _TimePill(
                  value: end,
                  onTap: () async {
                    final t = await _pick(context, end);
                    if (t != null) cubit.setWindow(intent, start, t);
                  },
                ),
              ],
            );
          },
        ),
        TuneKind.homework || TuneKind.none => const SizedBox.shrink(),
      };
      return Padding(
        key: ValueKey('intro.goal.${intent.name}'),
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            GoalIcon(intent: intent, size: 40),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(goalTitle(s, intent), style: AppText.rowTitleStrong),
                  const SizedBox(height: 2),
                  Text(
                    tuneKindFor(intent) == TuneKind.minutes
                        ? s.obADayAtMost
                        : s.obScreensOff,
                    style: AppText.meta,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            control,
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 6),
        Text(s.introSetGoals(answers.trimmedName), style: AppText.title1),
        const SizedBox(height: 8),
        Text(s.introGoalsSub(answers.age.label), style: AppText.subtitle),
        if (answers.budgets.isNotEmpty) ...[
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.fromLTRB(18, 14, 14, 14),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(AppRadius.card),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        reached == null || answers.pace == FiniPace.now
                            ? s.introFunAppsNow
                            : s.introFunAppsBy(_date(context, reached)),
                        style: AppText.meta.copyWith(
                          color: AppColors.primaryPale,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        s.goalMinutesADay(formatHm(s, total)),
                        style: AppText.title2.copyWith(
                          color: AppColors.textOnPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: badgeBg,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                  child: Text(
                    badge,
                    style: AppText.metaSm.copyWith(
                      color: badgeFg,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 10),
        DsGroup(
          radius: AppRadius.card,
          shadow: AppShadows.cardSoft,
          horizontalPadding: 14,
          children: [
            for (final intent in fini.tuned)
              if (tuneKindFor(intent) case TuneKind.minutes || TuneKind.window)
                row(intent),
          ],
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(s.introNeverCount, style: AppText.metaSm),
        ),
      ],
    );
  }
}

class _TimePill extends StatelessWidget {
  const _TimePill({required this.value, required this.onTap});

  final FiniTime value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.fill,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(value.label, style: AppText.rowTitleStrong),
      ),
    );
  }
}

// ── 7 · the pace ──

class _PaceBoard extends StatelessWidget {
  const _PaceBoard({required this.answers, required this.today});

  final IntroAnswers answers;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final cubit = context.read<IntroCubit>();
    final name = answers.trimmedName;
    final reached = answers.reachedOn(today);
    final options = [
      (
        FiniPace.gentle,
        s.introPaceGentle,
        s.introPaceGentleSub(answers.copyWith(pace: FiniPace.gentle).weeks),
        true,
      ),
      (
        FiniPace.steady,
        s.introPaceSteady,
        s.introPaceSteadySub(answers.copyWith(pace: FiniPace.steady).weeks),
        false,
      ),
      (FiniPace.now, s.introPaceNow, s.introPaceNowSub, false),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 6),
        Text(s.introPaceTitle, style: AppText.title1),
        const SizedBox(height: 8),
        Text(s.introPaceBody(name), style: AppText.subtitle),
        const SizedBox(height: 20),
        for (final (pace, title, sub, recommended) in options) ...[
          _Option(
            key: ValueKey('intro.pace.${pace.name}'),
            height: 76,
            selected: answers.pace == pace,
            onTap: () => cubit.setPace(pace),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(title, style: AppText.rowTitleLg),
                          if (recommended)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.successBg,
                                borderRadius: BorderRadius.circular(
                                  AppRadius.pill,
                                ),
                              ),
                              child: Text(
                                s.introBadgeRecommended,
                                style: AppText.metaSm.copyWith(
                                  color: AppColors.successDeep,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(sub, style: AppText.meta),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                _Radio(on: answers.pace == pace),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(AppRadius.card),
          ),
          child: Row(
            children: [
              Image.asset(FiniPose.point.asset, width: 46),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.introReaches(name, formatHm(s, answers.targetMinutes)),
                      style: AppText.meta.copyWith(
                        color: AppColors.primaryPale,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      reached == null || answers.pace == FiniPace.now
                          ? s.introFromTomorrow
                          : s.introByDate(_date(context, reached)),
                      style: AppText.title3.copyWith(
                        color: AppColors.textOnPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ── 8 · Fini builds the plan ──

class _Building extends StatefulWidget {
  const _Building({required this.answers});

  final IntroAnswers answers;

  @override
  State<_Building> createState() => _BuildingState();
}

class _BuildingState extends State<_Building>
    with SingleTickerProviderStateMixin {
  late final _progress = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 4400),
  )..forward();

  @override
  void dispose() {
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final answers = widget.answers;
    final rows = [
      (s.introRowAnswers, s.introStepOf(3, 3), 0.0, 0.2),
      (s.introRowAge(answers.age.label), s.introRowAgeNote, 0.2, 0.45),
      (s.introRowSort, s.introGoalCount(answers.fini.picked.length), 0.45, 0.7),
      (
        s.introRowSteps(
          formatHm(s, answers.screenTime.minutes),
          formatHm(s, answers.targetMinutes),
        ),
        s.introWeekCount(answers.weeks),
        0.7,
        1.0,
      ),
    ];
    return SafeArea(
      child: AnimatedBuilder(
        animation: _progress,
        builder: (context, _) {
          final p = _progress.value;
          final done = p >= 1;
          return Padding(
            padding: const EdgeInsets.fromLTRB(24, 40, 24, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: SizedBox(
                    width: 180,
                    height: 180,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox.expand(
                          child: CircularProgressIndicator(
                            value: p,
                            strokeWidth: 10,
                            strokeCap: StrokeCap.round,
                            backgroundColor: AppColors.track,
                            color: AppColors.primary,
                          ),
                        ),
                        Image.asset(FiniPose.wait.asset, width: 96),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  '${(p * 100).round()}%',
                  textAlign: TextAlign.center,
                  style: AppText.largeTitle,
                ),
                Text(
                  done ? s.introPlanReady : s.introBuilding,
                  textAlign: TextAlign.center,
                  style: AppText.title3,
                ),
                const SizedBox(height: 22),
                DsCard(
                  shadow: AppShadows.flat,
                  radius: AppRadius.card,
                  child: Column(
                    children: [
                      for (final (index, (label, note, from, to))
                          in rows.indexed) ...[
                        if (index > 0) const SizedBox(height: 14),
                        _BuildRow(
                          label: label,
                          note: note,
                          local: ((p - from) / (to - from)).clamp(0, 1),
                        ),
                      ],
                    ],
                  ),
                ),
                const Spacer(),
                AnimatedOpacity(
                  opacity: done ? 1 : 0,
                  duration: const Duration(milliseconds: 300),
                  child: IgnorePointer(
                    ignoring: !done,
                    child: _Next(
                      label: s.introSeePlan,
                      onTap: context.read<IntroCubit>().next,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _BuildRow extends StatelessWidget {
  const _BuildRow({
    required this.label,
    required this.note,
    required this.local,
  });

  final String label;
  final String note;

  /// This row's own progress, 0 to 1.
  final double local;

  @override
  Widget build(BuildContext context) {
    final done = local >= 1;
    final busy = local > 0 && !done;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            SizedBox(
              width: 22,
              height: 22,
              child: done
                  ? Container(
                      decoration: const BoxDecoration(
                        color: AppColors.success,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        size: 14,
                        color: AppColors.textOnPrimary,
                      ),
                    )
                  : busy
                  ? const CircularProgressIndicator(
                      strokeWidth: 3,
                      backgroundColor: AppColors.primaryTint,
                      color: AppColors.primary,
                    )
                  : Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.strokeQuiet),
                      ),
                    ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                style: (busy ? AppText.rowTitleStrong : AppText.rowTitle)
                    .copyWith(
                      color: done || busy ? AppColors.ink : AppColors.textMuted,
                    ),
              ),
            ),
            Text(
              done
                  ? note
                  : busy
                  ? '${(local * 100).round()}%'
                  : '',
              style: AppText.meta,
            ),
          ],
        ),
        if (busy)
          Padding(
            padding: const EdgeInsets.only(left: 32, top: 6),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(99),
              child: LinearProgressIndicator(
                value: local,
                minHeight: 4,
                backgroundColor: AppColors.track,
                color: AppColors.primary,
              ),
            ),
          ),
      ],
    );
  }
}

// ── 9 · the plan, goal by goal ──

class _PlanBoard extends StatelessWidget {
  const _PlanBoard({required this.answers, required this.today});

  final IntroAnswers answers;
  final DateTime today;

  /// At most eight bars: the first, the last, and evenly between.
  static List<int> _shown(int count) {
    if (count <= 8) return [for (var i = 0; i < count; i++) i];
    return [for (var i = 0; i < 8; i++) (i * (count - 1) / 7).round()];
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final name = answers.trimmedName;
    final fini = answers.fini;
    final steps = answers.steps;
    final dates = answers.stepDates(today);
    final reached = answers.reachedOn(today);
    final target = formatHm(s, answers.targetMinutes);
    final headline = reached == null || answers.pace == FiniPace.now
        ? s.introPlanHeadlineNow(target)
        : s.introPlanHeadline(target, _date(context, reached));

    final cards = <(GoalIntent?, String, String, String)>[
      for (final intent in fini.picked)
        switch (tuneKindFor(intent)) {
          TuneKind.minutes => (
            intent,
            goalTitle(s, intent),
            s.goalMinutesADay(formatHm(s, fini.minutesFor(intent))),
            intent == GoalIntent.games ? s.goalGamesSub : s.goalScrollingSub,
          ),
          TuneKind.window => (
            intent,
            goalTitle(s, intent),
            s.goalScreensOff(
              fini.windowFor(intent).$1.label,
              fini.windowFor(intent).$2.label,
            ),
            s.introWindowHow,
          ),
          TuneKind.homework => (
            intent,
            goalTitle(s, intent),
            s.goalHomeworkSub,
            s.goalHomeworkDetail,
          ),
          TuneKind.none => (
            intent,
            goalTitle(s, intent),
            s.goalLearningSub,
            s.goalLearningDetail,
          ),
        },
      (null, s.introEarnTitle, s.introEarnRule, s.introEarnHow),
    ];

    final shown = _shown(steps.length);
    final highest = steps.reduce((a, b) => a > b ? a : b);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Image.asset(FiniPose.cheer.asset, width: 52),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                s.introPlanReady,
                style: AppText.rowTitleStrong.copyWith(
                  color: AppColors.successDeep,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(headline, style: AppText.title1),
        const SizedBox(height: 6),
        Text(s.introPlanSub, style: AppText.subtitle),
        const SizedBox(height: 16),
        DsCard(
          shadow: AppShadows.flat,
          radius: AppRadius.card,
          child: SizedBox(
            height: 170,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final (index, step) in shown.indexed) ...[
                  if (index > 0) const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        FittedBox(
                          child: Text(
                            formatHm(s, steps[step]),
                            style: AppText.metaSm.copyWith(
                              fontWeight: FontWeight.w700,
                              color: step == 0
                                  ? AppColors.coinInk
                                  : AppColors.ink,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0, end: steps[step] / highest),
                          duration: Duration(milliseconds: 500 + index * 90),
                          curve: Curves.easeOutCubic,
                          builder: (context, value, _) => Container(
                            height: 110 * value,
                            decoration: BoxDecoration(
                              color: step == 0
                                  ? AppColors.coin
                                  : step == steps.length - 1
                                  ? AppColors.primary
                                  : AppColors.primaryPale,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        FittedBox(
                          child: Text(
                            step == 0
                                ? s.introNow
                                : _date(context, dates[step - 1]),
                            style: AppText.micro,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(s.introGuessNote(name), style: AppText.metaSm),
        const SizedBox(height: 14),
        for (final (intent, title, rule, how) in cards) ...[
          DsCard(
            shadow: AppShadows.flat,
            radius: AppRadius.control,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (intent != null)
                      GoalIcon(intent: intent, size: 36)
                    else
                      Container(
                        width: 36,
                        height: 36,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.coinPillBg,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const DsCoinToken(size: 20),
                      ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title, style: AppText.rowTitleStrong),
                          Text(rule, style: AppText.meta),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(how, style: AppText.metaSm),
              ],
            ),
          ),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}

// ── 10 · how the plan runs ──

class _HowItWorksBoard extends StatelessWidget {
  const _HowItWorksBoard({required this.answers});

  final IntroAnswers answers;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final name = answers.trimmedName;
    final steps = [
      (
        s.introHowTodayWhen,
        s.introHowTodayTitle(name),
        s.introHowTodayBody(name),
        AppColors.primary,
        Icons.smartphone_rounded,
      ),
      (
        s.introHowMondayWhen,
        s.introHowMondayTitle,
        s.introHowMondayBody,
        AppColors.info,
        Icons.trending_down_rounded,
      ),
      (
        s.introHowDailyWhen,
        s.introHowDailyTitle(name),
        s.introHowDailyBody(name),
        AppColors.coin,
        Icons.star_rounded,
      ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 6),
        Text(s.introHowTitle, style: AppText.title1),
        const SizedBox(height: 8),
        Text(s.introHowSub, style: AppText.subtitle),
        const SizedBox(height: 22),
        for (final (index, (moment, title, body, color, icon)) in steps.indexed)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Column(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(AppRadius.tile),
                      ),
                      child: Icon(icon, color: AppColors.textOnPrimary),
                    ),
                    if (index < steps.length - 1)
                      Expanded(
                        child: Container(
                          width: 2,
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          color: AppColors.strokeQuiet,
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 22),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          moment,
                          style: AppText.overline.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(title, style: AppText.rowTitleLg),
                        const SizedBox(height: 4),
                        Text(body, style: AppText.meta),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        DsCard(
          shadow: AppShadows.flat,
          radius: AppRadius.control,
          color: AppColors.primaryTint,
          child: Text(s.introInCharge, style: AppText.rowTitle),
        ),
      ],
    );
  }
}

// ── 11 · save the plan ──

class _SaveBoard extends StatelessWidget {
  const _SaveBoard({required this.answers, required this.today});

  final IntroAnswers answers;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final name = answers.trimmedName;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 8),
        DsCard(
          shadow: AppShadows.cardSoft,
          radius: AppRadius.card,
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.primaryTint,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  name.isEmpty ? '?' : name.characters.first.toUpperCase(),
                  style: AppText.title3.copyWith(color: AppColors.primary),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.introPlanCardTitle(name),
                      style: AppText.rowTitleStrong,
                    ),
                    Text(
                      s.introPlanSummary(
                        formatHm(s, answers.screenTime.minutes),
                        formatHm(s, answers.targetMinutes),
                        s.introGoalCount(answers.fini.picked.length),
                      ),
                      style: AppText.meta,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 26),
        Center(child: Image.asset(FiniPose.wave.asset, width: 130)),
        const SizedBox(height: 22),
        Text(s.introSaveTitle, style: AppText.title1),
        const SizedBox(height: 8),
        Text(s.introSaveBody, style: AppText.subtitle),
        const SizedBox(height: 12),
        // SAF-143: the code a creator's video or post gave the parent.
        Align(
          alignment: Alignment.centerLeft,
          child: Semantics(
            identifier: 'intro.creatorCode',
            container: true,
            child: TextButton(
              key: const ValueKey('intro.creatorCode'),
              style: TextButton.styleFrom(padding: EdgeInsets.zero),
              onPressed: () => showCreatorCodeSheet(context),
              child: Text(
                s.introCreatorCode,
                style: AppText.link.copyWith(color: AppColors.primary),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Apple on iPhone, Google, then email for accounts that exist. Signing in
/// hands over to [routeSignedIn], which sets up the plan.
class _SignInButtons extends StatelessWidget {
  const _SignInButtons();

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final showApple =
        !kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.iOS ||
            defaultTargetPlatform == TargetPlatform.macOS);
    if (!getIt.isRegistered<AuthSessionCubit>()) {
      return _buttons(
        context,
        showApple,
        null,
        const AuthSessionState(status: AuthSessionStatus.unauthenticated),
      );
    }
    return BlocConsumer<AuthSessionCubit, AuthSessionState>(
      bloc: getIt<AuthSessionCubit>(),
      listener: (context, state) {
        if (state.status == AuthSessionStatus.authenticated) {
          routeSignedIn(context, state.accountType);
        }
        if (state.status == AuthSessionStatus.signInError) {
          AppSnackBar.error(context, state.errorMessage ?? s.signInError);
        }
      },
      builder: (context, state) =>
          _buttons(context, showApple, getIt<AuthSessionCubit>(), state),
    );
  }

  Widget _buttons(
    BuildContext context,
    bool showApple,
    AuthSessionCubit? auth,
    AuthSessionState state,
  ) {
    final s = S.of(context);
    final loading =
        state.status == AuthSessionStatus.signingIn ||
        state.status == AuthSessionStatus.fetchingProfile;
    // Previews have no sign-in; the buttons still show as they will.
    final blocked = auth != null && !SupabaseConfig.isSupabaseConfigured;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (showApple) ...[
          Semantics(
            identifier: 'intro.apple',
            container: true,
            child: DsPrimaryButton(
              label: s.loginWithApple,
              enabled: !blocked && !loading,
              busy: loading && state.pendingMethod == AuthMethod.apple,
              background: Colors.black,
              foreground: Colors.white,
              shadow: const [],
              icon: const Icon(Icons.apple, size: 22, color: Colors.white),
              onTap: auth?.signInWithApple,
            ),
          ),
          const SizedBox(height: 10),
        ],
        Semantics(
          identifier: 'intro.google',
          container: true,
          child: DsPrimaryButton(
            label: s.loginWithGoogle,
            enabled:
                !blocked &&
                (auth == null || SupabaseConfig.isGoogleConfigured) &&
                !loading,
            busy: loading && state.pendingMethod == AuthMethod.google,
            background: Colors.white,
            foreground: const Color(0xFF1F1F1F),
            border: Border.all(color: const Color(0xFF747775)),
            shadow: const [],
            icon: AppIcons.google(size: 20),
            onTap: auth?.signInWithGoogle,
          ),
        ),
        const SizedBox(height: 10),
        Semantics(
          identifier: 'intro.email',
          container: true,
          child: DsPrimaryButton.secondary(
            label: s.loginWithEmail,
            enabled: !loading,
            onTap: () => context.router.push(const NamedRoute('login')),
          ),
        ),
      ],
    );
  }
}
