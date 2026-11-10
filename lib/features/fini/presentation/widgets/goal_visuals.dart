import 'package:flutter/widgets.dart';
import 'package:safini/core/art/safini_art.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/features/fini/domain/fini_models.dart';

/// A goal tile's category colours; the picture is [goalArt].
class GoalLook {
  const GoalLook(this.color, this.background);

  final Color color;
  final Color background;
}

GoalLook goalLook(GoalIntent intent) => switch (intent) {
  GoalIntent.games => const GoalLook(
    AppColors.catLogic,
    AppColors.catLogicBg,
  ),
  GoalIntent.scrolling => const GoalLook(
    AppColors.catFitness,
    AppColors.catFitnessBg,
  ),
  GoalIntent.video => const GoalLook(
    AppColors.catChore,
    AppColors.catChoreBg,
  ),
  GoalIntent.homework => const GoalLook(
    AppColors.catLearn,
    AppColors.catLearnBg,
  ),
  GoalIntent.bedtime => const GoalLook(
    AppColors.inkSoft,
    AppColors.fill,
  ),
  GoalIntent.school => const GoalLook(
    AppColors.primary,
    AppColors.primaryTint,
  ),
  GoalIntent.dinner => const GoalLook(
    AppColors.catFitness,
    AppColors.catFitnessBg,
  ),
  GoalIntent.learning => const GoalLook(
    AppColors.catLearn,
    AppColors.catLearnBg,
  ),
  GoalIntent.custom => const GoalLook(
    AppColors.inkSoft,
    AppColors.fill,
  ),
};

String goalTitle(S s, GoalIntent intent) => switch (intent) {
  GoalIntent.games => s.goalGames,
  GoalIntent.scrolling => s.goalScrolling,
  GoalIntent.video => s.goalVideo,
  GoalIntent.homework => s.goalHomework,
  GoalIntent.bedtime => s.goalBedtime,
  GoalIntent.school => s.goalSchool,
  GoalIntent.dinner => s.goalDinner,
  GoalIntent.learning => s.goalLearning,
  GoalIntent.custom => s.finiAddGoal,
};

/// The goal's icon in its rounded tile.
class GoalIcon extends StatelessWidget {
  const GoalIcon({super.key, required this.intent, this.size = 36});

  final GoalIntent intent;
  final double size;

  @override
  Widget build(BuildContext context) {
    final look = goalLook(intent);
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: look.background,
        borderRadius: BorderRadius.circular(size * 0.28),
      ),
      child: SafiniArtImage(goalArt(intent), size: size * 0.78),
    );
  }
}

/// Each goal's Safini picture, used on its tile everywhere (onboarding quiz,
/// Fini's goal list, the add-goal sheet).
SafiniArt goalArt(GoalIntent intent) => switch (intent) {
  GoalIntent.games => SafiniArt.gamepad,
  GoalIntent.scrolling => SafiniArt.scrollPhone,
  GoalIntent.video => SafiniArt.tv,
  GoalIntent.homework => SafiniArt.notebookPencil,
  GoalIntent.bedtime => SafiniArt.moon,
  GoalIntent.school => SafiniArt.school,
  GoalIntent.dinner => SafiniArt.dinner,
  GoalIntent.learning => SafiniArt.lightbulb,
  GoalIntent.custom => SafiniArt.pencil,
};
