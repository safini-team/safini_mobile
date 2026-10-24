import 'package:auto_route/auto_route.dart';
import 'package:safini/core/analytics/meta_app_events.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/features/fini/data/fini_repository.dart';
import 'package:safini/features/fini/domain/fini_models.dart';
import 'package:safini/features/intro/intro_setup.dart';
import 'package:safini/features/intro/intro_store.dart';
import 'package:safini/features/onboarding/fini.dart';
import 'package:safini/features/parent/presentation/cubit/parent_family_cubit.dart';
import 'package:safini/features/subscription/paywall_v3.dart';
import 'package:safini/features/subscription/pro_cubit.dart';

/// Right after sign-in with onboarding answers on the phone (SAF-298): the
/// family, the child and Fini's goals are created, then the parent's home
/// opens. A failure keeps the answers and offers to try again.
class IntroSetupPage extends StatefulWidget {
  const IntroSetupPage({super.key});

  @override
  State<IntroSetupPage> createState() => _IntroSetupPageState();
}

class _IntroSetupPageState extends State<IntroSetupPage> {
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _run());
  }

  Future<void> _run() async {
    final store = getIt<IntroStore>();
    final answers = store.pending;
    final router = context.router;
    if (answers == null) {
      router.replaceAll([const NamedRoute('parentHome')]);
      return;
    }
    setState(() => _failed = false);
    final family = context.read<ParentFamilyCubit>();
    // iPhone parents go on to the App Store trial and paywall (SAF-299),
    // after the kid's phone question.
    final sells = getIt.isRegistered<ProCubit>() && getIt<ProCubit>().canSell;
    final plan = PaywallPlan.fromAnswers(answers, DateTime.now());
    final setup = IntroSetup(
      store: store,
      startsFiniTrial: !sells,
      port: _AppPort(
        family: family,
        fini: getIt<FiniRepository>(),
        familyName: S.of(context).myFamily,
      ),
    );
    try {
      await setup.run(answers);
      trackMetaEvent(MetaEvent.onboardingCompleted);
      await family.loadCurrentFamily(refresh: true);
      // Which phone the kid uses comes first: an iPhone kid skips the
      // paywall while iPhone kid mode is in beta.
      router.replaceAll([NamedRoute('kidPhone', args: plan)]);
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Scaffold(
      backgroundColor: AppColors.bgParent,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Center(
                child: Image.asset(
                  (_failed ? FiniPose.oops : FiniPose.wait).asset,
                  width: 120,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                _failed ? s.introSetupFailed : s.introSettingUp,
                textAlign: TextAlign.center,
                style: AppText.title3,
              ),
              const SizedBox(height: 20),
              if (!_failed)
                const Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                ),
              const Spacer(),
              if (_failed)
                Semantics(
                  identifier: 'intro.retry',
                  container: true,
                  child: DsPrimaryButton(label: s.retry, onTap: _run),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AppPort implements IntroSetupPort {
  _AppPort({
    required this.family,
    required this.fini,
    required this.familyName,
  });

  final ParentFamilyCubit family;
  final FiniRepository fini;
  final String familyName;

  @override
  Future<String?> familyId() async {
    await family.loadCurrentFamily(refresh: true);
    return family.state.family?.id;
  }

  @override
  Future<void> createFamily() async {
    await family.createFamily(name: familyName);
    if (!family.state.hasFamily) throw StateError('no family');
  }

  @override
  Future<List<(String, String)>> children() async {
    await family.loadCurrentFamily(refresh: true);
    return [
      for (final child in family.state.family?.children ?? const [])
        (child.id, child.nickname),
    ];
  }

  @override
  Future<void> createChild({required String name, required int age}) async {
    final failure = await family.createChild(nickname: name, age: age);
    if (failure != null) throw failure;
  }

  @override
  Future<Set<GoalIntent>> goalsOf(String childId) async => {
    for (final goal in await fini.goals(childId)) goal.intent,
  };

  @override
  Future<void> createGoal(String childId, Map<String, dynamic> body) =>
      fini.createGoal(childId, body);

  @override
  Future<void> startFiniTrial() => fini.startTrial();
}
