// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `SAFINI`
  String get appName {
    return Intl.message('SAFINI', name: 'appName', desc: '', args: []);
  }

  /// `Learn. Earn. Play.`
  String get tagline {
    return Intl.message(
      'Learn. Earn. Play.',
      name: 'tagline',
      desc: '',
      args: [],
    );
  }

  /// `I'm a Kid!`
  String get imAKid {
    return Intl.message('I\'m a Kid!', name: 'imAKid', desc: '', args: []);
  }

  /// `Earn coins & play`
  String get kidSubtitle {
    return Intl.message(
      'Earn coins & play',
      name: 'kidSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `I'm a Parent`
  String get imAParent {
    return Intl.message('I\'m a Parent', name: 'imAParent', desc: '', args: []);
  }

  /// `Monitor & reward`
  String get parentSubtitle {
    return Intl.message(
      'Monitor & reward',
      name: 'parentSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Safe screen time for smart kids`
  String get footerText {
    return Intl.message(
      'Safe screen time for smart kids',
      name: 'footerText',
      desc: '',
      args: [],
    );
  }

  /// `Today's Quests`
  String get todaysQuests {
    return Intl.message(
      'Today\'s Quests',
      name: 'todaysQuests',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home {
    return Intl.message('Home', name: 'home', desc: '', args: []);
  }

  /// `Tasks`
  String get tasks {
    return Intl.message('Tasks', name: 'tasks', desc: '', args: []);
  }

  /// `Store`
  String get store {
    return Intl.message('Store', name: 'store', desc: '', args: []);
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `Monitor`
  String get monitor {
    return Intl.message('Monitor', name: 'monitor', desc: '', args: []);
  }

  /// `Apps`
  String get apps {
    return Intl.message('Apps', name: 'apps', desc: '', args: []);
  }

  /// `Family`
  String get family {
    return Intl.message('Family', name: 'family', desc: '', args: []);
  }

  /// `Parent Home Screen`
  String get parentHomeScreen {
    return Intl.message(
      'Parent Home Screen',
      name: 'parentHomeScreen',
      desc: '',
      args: [],
    );
  }

  /// `Change Language`
  String get changeLanguage {
    return Intl.message(
      'Change Language',
      name: 'changeLanguage',
      desc: '',
      args: [],
    );
  }

  /// `English`
  String get english {
    return Intl.message('English', name: 'english', desc: '', args: []);
  }

  /// `Russian`
  String get russian {
    return Intl.message('Russian', name: 'russian', desc: '', args: []);
  }

  /// `Uzbek`
  String get uzbek {
    return Intl.message('Uzbek', name: 'uzbek', desc: '', args: []);
  }

  /// `Kyrgyz`
  String get kyrgyz {
    return Intl.message('Kyrgyz', name: 'kyrgyz', desc: '', args: []);
  }

  /// `Kazakh`
  String get kazakh {
    return Intl.message('Kazakh', name: 'kazakh', desc: '', args: []);
  }

  /// `Turkish`
  String get turkish {
    return Intl.message('Turkish', name: 'turkish', desc: '', args: []);
  }

  /// `Spanish`
  String get spanish {
    return Intl.message('Spanish', name: 'spanish', desc: '', args: []);
  }

  /// `Portuguese`
  String get portuguese {
    return Intl.message('Portuguese', name: 'portuguese', desc: '', args: []);
  }

  /// `German`
  String get german {
    return Intl.message('German', name: 'german', desc: '', args: []);
  }

  /// `French`
  String get french {
    return Intl.message('French', name: 'french', desc: '', args: []);
  }

  /// `Indonesian`
  String get indonesian {
    return Intl.message('Indonesian', name: 'indonesian', desc: '', args: []);
  }

  /// `Arabic`
  String get arabic {
    return Intl.message('Arabic', name: 'arabic', desc: '', args: []);
  }

  /// `My Profile`
  String get myProfile {
    return Intl.message('My Profile', name: 'myProfile', desc: '', args: []);
  }

  /// `Save`
  String get save {
    return Intl.message('Save', name: 'save', desc: '', args: []);
  }

  /// `Coins`
  String get coins {
    return Intl.message('Coins', name: 'coins', desc: '', args: []);
  }

  /// `Minutes`
  String get minutes {
    return Intl.message('Minutes', name: 'minutes', desc: '', args: []);
  }

  /// `{count, plural, =1{{count} coin} other{{count} coins}}`
  String coinCount(int count) {
    return Intl.plural(
      count,
      one: '$count coin',
      other: '$count coins',
      name: 'coinCount',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1{{count} minute} other{{count} minutes}}`
  String minuteCount(int count) {
    return Intl.plural(
      count,
      one: '$count minute',
      other: '$count minutes',
      name: 'minuteCount',
      desc: '',
      args: [count],
    );
  }

  /// `Quests Done`
  String get questsDone {
    return Intl.message('Quests Done', name: 'questsDone', desc: '', args: []);
  }

  /// `Day Streak`
  String get dayStreak {
    return Intl.message('Day Streak', name: 'dayStreak', desc: '', args: []);
  }

  /// `Customize Avatar`
  String get customizeAvatar {
    return Intl.message(
      'Customize Avatar',
      name: 'customizeAvatar',
      desc: '',
      args: [],
    );
  }

  /// `Change outfit, hair & more`
  String get changeOutfit {
    return Intl.message(
      'Change outfit, hair & more',
      name: 'changeOutfit',
      desc: '',
      args: [],
    );
  }

  /// `Achievements`
  String get achievements {
    return Intl.message(
      'Achievements',
      name: 'achievements',
      desc: '',
      args: [],
    );
  }

  /// `unlocked`
  String get unlocked {
    return Intl.message('unlocked', name: 'unlocked', desc: '', args: []);
  }

  /// `Reward Store`
  String get rewardStore {
    return Intl.message(
      'Reward Store',
      name: 'rewardStore',
      desc: '',
      args: [],
    );
  }

  /// `Unlock Extra Time`
  String get unlockExtraTime {
    return Intl.message(
      'Unlock Extra Time',
      name: 'unlockExtraTime',
      desc: '',
      args: [],
    );
  }

  /// `Outfits & Items`
  String get outfitsAndItems {
    return Intl.message(
      'Outfits & Items',
      name: 'outfitsAndItems',
      desc: '',
      args: [],
    );
  }

  /// `My Quests`
  String get myQuests {
    return Intl.message('My Quests', name: 'myQuests', desc: '', args: []);
  }

  /// `Done Today`
  String get doneToday {
    return Intl.message('Done Today', name: 'doneToday', desc: '', args: []);
  }

  /// `Remaining`
  String get remaining {
    return Intl.message('Remaining', name: 'remaining', desc: '', args: []);
  }

  /// `Earned Today`
  String get earnedToday {
    return Intl.message(
      'Earned Today',
      name: 'earnedToday',
      desc: '',
      args: [],
    );
  }

  /// `No quests in this category`
  String get noQuestsInCategory {
    return Intl.message(
      'No quests in this category',
      name: 'noQuestsInCategory',
      desc: '',
      args: [],
    );
  }

  /// `Select Language`
  String get selectLanguage {
    return Intl.message(
      'Select Language',
      name: 'selectLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Good morning`
  String get goodMorning {
    return Intl.message(
      'Good morning',
      name: 'goodMorning',
      desc: '',
      args: [],
    );
  }

  /// `Good afternoon`
  String get goodAfternoon {
    return Intl.message(
      'Good afternoon',
      name: 'goodAfternoon',
      desc: '',
      args: [],
    );
  }

  /// `Good evening`
  String get goodEvening {
    return Intl.message(
      'Good evening',
      name: 'goodEvening',
      desc: '',
      args: [],
    );
  }

  /// `Good night`
  String get goodNight {
    return Intl.message('Good night', name: 'goodNight', desc: '', args: []);
  }

  /// `Safini Parent`
  String get parentName {
    return Intl.message(
      'Safini Parent',
      name: 'parentName',
      desc: '',
      args: [],
    );
  }

  /// `{name}'s Progress`
  String childProgressTitle(String name) {
    return Intl.message(
      '$name\'s Progress',
      name: 'childProgressTitle',
      desc: '',
      args: [name],
    );
  }

  /// `Steps`
  String get steps {
    return Intl.message('Steps', name: 'steps', desc: '', args: []);
  }

  /// `Steps Today`
  String get stepsToday {
    return Intl.message('Steps Today', name: 'stepsToday', desc: '', args: []);
  }

  /// `+12% vs yesterday`
  String get stepsChangeText {
    return Intl.message(
      '+12% vs yesterday',
      name: 'stepsChangeText',
      desc: '',
      args: [],
    );
  }

  /// `Lessons`
  String get lessons {
    return Intl.message('Lessons', name: 'lessons', desc: '', args: []);
  }

  /// `+1 today`
  String get lessonsChangeText {
    return Intl.message(
      '+1 today',
      name: 'lessonsChangeText',
      desc: '',
      args: [],
    );
  }

  /// `App Limits`
  String get appLimits {
    return Intl.message('App Limits', name: 'appLimits', desc: '', args: []);
  }

  /// `Set daily screen time limits`
  String get appLimitsSubtitle {
    return Intl.message(
      'Set daily screen time limits',
      name: 'appLimitsSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Manage All`
  String get manageAll {
    return Intl.message('Manage All', name: 'manageAll', desc: '', args: []);
  }

  /// `Real-world Tasks`
  String get realWorldTasks {
    return Intl.message(
      'Real-world Tasks',
      name: 'realWorldTasks',
      desc: '',
      args: [],
    );
  }

  /// `New Task`
  String get newTask {
    return Intl.message('New Task', name: 'newTask', desc: '', args: []);
  }

  /// `{count, plural, =1{{count} coin reward} other{{count} coins reward}}`
  String coinsReward(int count) {
    return Intl.plural(
      count,
      one: '$count coin reward',
      other: '$count coins reward',
      name: 'coinsReward',
      desc: '',
      args: [count],
    );
  }

  /// `Clean the room`
  String get cleanTheRoom {
    return Intl.message(
      'Clean the room',
      name: 'cleanTheRoom',
      desc: '',
      args: [],
    );
  }

  /// `Daily Chore`
  String get dailyChore {
    return Intl.message('Daily Chore', name: 'dailyChore', desc: '', args: []);
  }

  /// `Read for 20 mins`
  String get readFor20Mins {
    return Intl.message(
      'Read for 20 mins',
      name: 'readFor20Mins',
      desc: '',
      args: [],
    );
  }

  /// `Educational`
  String get educational {
    return Intl.message('Educational', name: 'educational', desc: '', args: []);
  }

  /// `Do homework`
  String get doHomework {
    return Intl.message('Do homework', name: 'doHomework', desc: '', args: []);
  }

  /// `Kids earn Time Coins to unlock extra minutes for these apps.`
  String get kidsEarnTimeCoins {
    return Intl.message(
      'Kids earn Time Coins to unlock extra minutes for these apps.',
      name: 'kidsEarnTimeCoins',
      desc: '',
      args: [],
    );
  }

  /// `Daily Limit`
  String get dailyLimit {
    return Intl.message('Daily Limit', name: 'dailyLimit', desc: '', args: []);
  }

  /// `Daily limit · {time}`
  String dailyLimitValue(Object time) {
    return Intl.message(
      'Daily limit · $time',
      name: 'dailyLimitValue',
      desc: '',
      args: [time],
    );
  }

  /// `No daily limit`
  String get noDailyLimit {
    return Intl.message(
      'No daily limit',
      name: 'noDailyLimit',
      desc: '',
      args: [],
    );
  }

  /// `{minutes}m remaining`
  String remainingTime(String minutes) {
    return Intl.message(
      '${minutes}m remaining',
      name: 'remainingTime',
      desc: '',
      args: [minutes],
    );
  }

  /// `Add Another App`
  String get addAnotherApp {
    return Intl.message(
      'Add Another App',
      name: 'addAnotherApp',
      desc: '',
      args: [],
    );
  }

  /// `Tasks & Rewards`
  String get tasksAndRewards {
    return Intl.message(
      'Tasks & Rewards',
      name: 'tasksAndRewards',
      desc: '',
      args: [],
    );
  }

  /// `New`
  String get newBtn {
    return Intl.message('New', name: 'newBtn', desc: '', args: []);
  }

  /// `Pending Approval`
  String get pendingApproval {
    return Intl.message(
      'Pending Approval',
      name: 'pendingApproval',
      desc: '',
      args: [],
    );
  }

  /// `Active Tasks`
  String get activeTasks {
    return Intl.message(
      'Active Tasks',
      name: 'activeTasks',
      desc: '',
      args: [],
    );
  }

  /// `Completed`
  String get completed {
    return Intl.message('Completed', name: 'completed', desc: '', args: []);
  }

  /// `Ready when you are`
  String get readyWhenYouAre {
    return Intl.message(
      'Ready when you are',
      name: 'readyWhenYouAre',
      desc: '',
      args: [],
    );
  }

  /// `YOUR CHILDREN`
  String get yourChildren {
    return Intl.message(
      'YOUR CHILDREN',
      name: 'yourChildren',
      desc: '',
      args: [],
    );
  }

  /// `Add Another Child`
  String get addAnotherChild {
    return Intl.message(
      'Add Another Child',
      name: 'addAnotherChild',
      desc: '',
      args: [],
    );
  }

  /// `Set up a new profile`
  String get setUpANewProfile {
    return Intl.message(
      'Set up a new profile',
      name: 'setUpANewProfile',
      desc: '',
      args: [],
    );
  }

  /// `PARENT ACCOUNT`
  String get parentAccount {
    return Intl.message(
      'PARENT ACCOUNT',
      name: 'parentAccount',
      desc: '',
      args: [],
    );
  }

  /// `Family Admin`
  String get familyAdmin {
    return Intl.message(
      'Family Admin',
      name: 'familyAdmin',
      desc: '',
      args: [],
    );
  }

  /// `Admin`
  String get admin {
    return Intl.message('Admin', name: 'admin', desc: '', args: []);
  }

  /// `Tips for Parents`
  String get tipsForParents {
    return Intl.message(
      'Tips for Parents',
      name: 'tipsForParents',
      desc: '',
      args: [],
    );
  }

  /// `Set meaningful tasks that teach responsibility`
  String get tip1 {
    return Intl.message(
      'Set meaningful tasks that teach responsibility',
      name: 'tip1',
      desc: '',
      args: [],
    );
  }

  /// `Balance screen time rewards with outdoor activities`
  String get tip2 {
    return Intl.message(
      'Balance screen time rewards with outdoor activities',
      name: 'tip2',
      desc: '',
      args: [],
    );
  }

  /// `Celebrate achievements with your child`
  String get tip3 {
    return Intl.message(
      'Celebrate achievements with your child',
      name: 'tip3',
      desc: '',
      args: [],
    );
  }

  /// `Adjust coin values to match effort levels`
  String get tip4 {
    return Intl.message(
      'Adjust coin values to match effort levels',
      name: 'tip4',
      desc: '',
      args: [],
    );
  }

  /// `Switch to Kid Mode / Logout`
  String get switchToKidMode {
    return Intl.message(
      'Switch to Kid Mode / Logout',
      name: 'switchToKidMode',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Back to sign in`
  String get backToSignIn {
    return Intl.message(
      'Back to sign in',
      name: 'backToSignIn',
      desc: '',
      args: [],
    );
  }

  /// `OK`
  String get ok {
    return Intl.message('OK', name: 'ok', desc: '', args: []);
  }

  /// `Ready to spend your coins?`
  String get readyToSpend {
    return Intl.message(
      'Ready to spend your coins?',
      name: 'readyToSpend',
      desc: '',
      args: [],
    );
  }

  /// `Buy it!`
  String get buyIt {
    return Intl.message('Buy it!', name: 'buyIt', desc: '', args: []);
  }

  /// `Not enough coins!`
  String get notEnoughCoins {
    return Intl.message(
      'Not enough coins!',
      name: 'notEnoughCoins',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =1{You need 1 more coin.} other{You need {count} more coins.}}`
  String youNeedMoreCoins(int count) {
    return Intl.plural(
      count,
      one: 'You need 1 more coin.',
      other: 'You need $count more coins.',
      name: 'youNeedMoreCoins',
      desc: '',
      args: [count],
    );
  }

  /// `Coming soon!`
  String get comingSoon {
    return Intl.message('Coming soon!', name: 'comingSoon', desc: '', args: []);
  }

  /// `We're adding more fun stuff. Check back later!`
  String get comingSoonSubtitle {
    return Intl.message(
      'We\'re adding more fun stuff. Check back later!',
      name: 'comingSoonSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =1{1 coin} other{{count} coins}}`
  String coinsCount(int count) {
    return Intl.plural(
      count,
      one: '1 coin',
      other: '$count coins',
      name: 'coinsCount',
      desc: '',
      args: [count],
    );
  }

  /// `Earn More Coins`
  String get earnMoreCoins {
    return Intl.message(
      'Earn More Coins',
      name: 'earnMoreCoins',
      desc: '',
      args: [],
    );
  }

  /// `Complete your daily quests to earn more coins!`
  String get completeDailyQuests {
    return Intl.message(
      'Complete your daily quests to earn more coins!',
      name: 'completeDailyQuests',
      desc: '',
      args: [],
    );
  }

  /// `Go to Tasks`
  String get goToTasks {
    return Intl.message('Go to Tasks', name: 'goToTasks', desc: '', args: []);
  }

  /// `My Avatar`
  String get myAvatar {
    return Intl.message('My Avatar', name: 'myAvatar', desc: '', args: []);
  }

  /// `Save My Look!`
  String get saveMyLook {
    return Intl.message(
      'Save My Look!',
      name: 'saveMyLook',
      desc: '',
      args: [],
    );
  }

  /// `ON`
  String get on {
    return Intl.message('ON', name: 'on', desc: '', args: []);
  }

  /// `FREE`
  String get free {
    return Intl.message('FREE', name: 'free', desc: '', args: []);
  }

  /// `EQUIPPED`
  String get equipped {
    return Intl.message('EQUIPPED', name: 'equipped', desc: '', args: []);
  }

  /// `View as Kid`
  String get viewAsKid {
    return Intl.message('View as Kid', name: 'viewAsKid', desc: '', args: []);
  }

  /// `Edit`
  String get edit {
    return Intl.message('Edit', name: 'edit', desc: '', args: []);
  }

  /// `Age {age} • {gender}`
  String ageAndGender(int age, String gender) {
    return Intl.message(
      'Age $age • $gender',
      name: 'ageAndGender',
      desc: '',
      args: [age, gender],
    );
  }

  /// `Quests`
  String get questsText {
    return Intl.message('Quests', name: 'questsText', desc: '', args: []);
  }

  /// `Streak`
  String get streakText {
    return Intl.message('Streak', name: 'streakText', desc: '', args: []);
  }

  /// `Coins`
  String get coinsText {
    return Intl.message('Coins', name: 'coinsText', desc: '', args: []);
  }

  /// `Spend your Time Coins`
  String get spendYourTimeCoins {
    return Intl.message(
      'Spend your Time Coins',
      name: 'spendYourTimeCoins',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get categoryAll {
    return Intl.message('All', name: 'categoryAll', desc: '', args: []);
  }

  /// `Learn`
  String get categoryLearn {
    return Intl.message('Learn', name: 'categoryLearn', desc: '', args: []);
  }

  /// `Fitness`
  String get categoryFitness {
    return Intl.message('Fitness', name: 'categoryFitness', desc: '', args: []);
  }

  /// `Logic`
  String get categoryLogic {
    return Intl.message('Logic', name: 'categoryLogic', desc: '', args: []);
  }

  /// `Complete Duolingo`
  String get taskDuolingoTitle {
    return Intl.message(
      'Complete Duolingo',
      name: 'taskDuolingoTitle',
      desc: '',
      args: [],
    );
  }

  /// `Daily streak bonus!`
  String get taskDuolingoSub {
    return Intl.message(
      'Daily streak bonus!',
      name: 'taskDuolingoSub',
      desc: '',
      args: [],
    );
  }

  /// `Walk 5,000 Steps`
  String get taskStepsTitle {
    return Intl.message(
      'Walk 5,000 Steps',
      name: 'taskStepsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Keep it moving!`
  String get taskStepsSub {
    return Intl.message(
      'Keep it moving!',
      name: 'taskStepsSub',
      desc: '',
      args: [],
    );
  }

  /// `Logical Puzzle`
  String get taskPuzzleTitle {
    return Intl.message(
      'Logical Puzzle',
      name: 'taskPuzzleTitle',
      desc: '',
      args: [],
    );
  }

  /// `Brain power boost`
  String get taskPuzzleSub {
    return Intl.message(
      'Brain power boost',
      name: 'taskPuzzleSub',
      desc: '',
      args: [],
    );
  }

  /// `Chess Lesson`
  String get taskChessTitle {
    return Intl.message(
      'Chess Lesson',
      name: 'taskChessTitle',
      desc: '',
      args: [],
    );
  }

  /// `Master the board`
  String get taskChessSub {
    return Intl.message(
      'Master the board',
      name: 'taskChessSub',
      desc: '',
      args: [],
    );
  }

  /// `Read for 20 mins`
  String get taskReadingTitle {
    return Intl.message(
      'Read for 20 mins',
      name: 'taskReadingTitle',
      desc: '',
      args: [],
    );
  }

  /// `Expand your mind`
  String get taskReadingSub {
    return Intl.message(
      'Expand your mind',
      name: 'taskReadingSub',
      desc: '',
      args: [],
    );
  }

  /// `Clean your room`
  String get taskRoomTitle {
    return Intl.message(
      'Clean your room',
      name: 'taskRoomTitle',
      desc: '',
      args: [],
    );
  }

  /// `Daily chore`
  String get taskRoomSub {
    return Intl.message('Daily chore', name: 'taskRoomSub', desc: '', args: []);
  }

  /// `App Time`
  String get appTimeTab {
    return Intl.message('App Time', name: 'appTimeTab', desc: '', args: []);
  }

  /// `Avatar Items`
  String get avatarItemsTab {
    return Intl.message(
      'Avatar Items',
      name: 'avatarItemsTab',
      desc: '',
      args: [],
    );
  }

  /// `Level {level} Hero`
  String levelHero(int level) {
    return Intl.message(
      'Level $level Hero',
      name: 'levelHero',
      desc: '',
      args: [level],
    );
  }

  /// `Time Coins`
  String get timeCoins {
    return Intl.message('Time Coins', name: 'timeCoins', desc: '', args: []);
  }

  /// `Weekly Screen Time`
  String get weeklyScreenTime {
    return Intl.message(
      'Weekly Screen Time',
      name: 'weeklyScreenTime',
      desc: '',
      args: [],
    );
  }

  /// `MON`
  String get mon {
    return Intl.message('MON', name: 'mon', desc: '', args: []);
  }

  /// `TUE`
  String get tue {
    return Intl.message('TUE', name: 'tue', desc: '', args: []);
  }

  /// `WED`
  String get wed {
    return Intl.message('WED', name: 'wed', desc: '', args: []);
  }

  /// `THU`
  String get thu {
    return Intl.message('THU', name: 'thu', desc: '', args: []);
  }

  /// `FRI`
  String get fri {
    return Intl.message('FRI', name: 'fri', desc: '', args: []);
  }

  /// `SAT`
  String get sat {
    return Intl.message('SAT', name: 'sat', desc: '', args: []);
  }

  /// `SUN`
  String get sun {
    return Intl.message('SUN', name: 'sun', desc: '', args: []);
  }

  /// `{used} used / {limit} limit`
  String usedLimit(int used, int limit) {
    return Intl.message(
      '$used used / $limit limit',
      name: 'usedLimit',
      desc: '',
      args: [used, limit],
    );
  }

  /// `{minutes, plural, =1{1 minute remaining} other{{minutes} minutes remaining}}`
  String minutesRemainingLong(int minutes) {
    return Intl.plural(
      minutes,
      one: '1 minute remaining',
      other: '$minutes minutes remaining',
      name: 'minutesRemainingLong',
      desc: '',
      args: [minutes],
    );
  }

  /// `PENDING`
  String get statusPending {
    return Intl.message('PENDING', name: 'statusPending', desc: '', args: []);
  }

  /// `DONE`
  String get statusDone {
    return Intl.message('DONE', name: 'statusDone', desc: '', args: []);
  }

  /// `ACTIVE`
  String get statusActive {
    return Intl.message('ACTIVE', name: 'statusActive', desc: '', args: []);
  }

  /// `Sign in`
  String get loginTitle {
    return Intl.message('Sign in', name: 'loginTitle', desc: '', args: []);
  }

  /// `Sign in to continue`
  String get loginSubtitle {
    return Intl.message(
      'Sign in to continue',
      name: 'loginSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Continue with Google`
  String get loginWithGoogle {
    return Intl.message(
      'Continue with Google',
      name: 'loginWithGoogle',
      desc: '',
      args: [],
    );
  }

  /// `Continue with Apple`
  String get loginWithApple {
    return Intl.message(
      'Continue with Apple',
      name: 'loginWithApple',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with email`
  String get loginWithEmail {
    return Intl.message(
      'Sign in with email',
      name: 'loginWithEmail',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with email`
  String get emailSignInTitle {
    return Intl.message(
      'Sign in with email',
      name: 'emailSignInTitle',
      desc: '',
      args: [],
    );
  }

  /// `Use the email and password of an existing Safini account.`
  String get emailSignInDescription {
    return Intl.message(
      'Use the email and password of an existing Safini account.',
      name: 'emailSignInDescription',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get emailLabel {
    return Intl.message('Email', name: 'emailLabel', desc: '', args: []);
  }

  /// `you@example.com`
  String get emailHint {
    return Intl.message(
      'you@example.com',
      name: 'emailHint',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get passwordLabel {
    return Intl.message('Password', name: 'passwordLabel', desc: '', args: []);
  }

  /// `Enter password`
  String get passwordHint {
    return Intl.message(
      'Enter password',
      name: 'passwordHint',
      desc: '',
      args: [],
    );
  }

  /// `Enter a valid email address`
  String get emailRequired {
    return Intl.message(
      'Enter a valid email address',
      name: 'emailRequired',
      desc: '',
      args: [],
    );
  }

  /// `Enter your password`
  String get passwordRequired {
    return Intl.message(
      'Enter your password',
      name: 'passwordRequired',
      desc: '',
      args: [],
    );
  }

  /// `Sign in`
  String get signInAction {
    return Intl.message('Sign in', name: 'signInAction', desc: '', args: []);
  }

  /// `Signing in...`
  String get signingIn {
    return Intl.message('Signing in...', name: 'signingIn', desc: '', args: []);
  }

  /// `Back`
  String get loginBack {
    return Intl.message('Back', name: 'loginBack', desc: '', args: []);
  }

  /// `Supabase URL or anon key is missing. Set SUPABASE_URL and SUPABASE_ANON_KEY when running the app.`
  String get supabaseConfigMissing {
    return Intl.message(
      'Supabase URL or anon key is missing. Set SUPABASE_URL and SUPABASE_ANON_KEY when running the app.',
      name: 'supabaseConfigMissing',
      desc: '',
      args: [],
    );
  }

  /// `Google Web Client ID is missing. Set GOOGLE_WEB_CLIENT_ID (OAuth Web client from Google Cloud).`
  String get googleClientIdMissing {
    return Intl.message(
      'Google Web Client ID is missing. Set GOOGLE_WEB_CLIENT_ID (OAuth Web client from Google Cloud).',
      name: 'googleClientIdMissing',
      desc: '',
      args: [],
    );
  }

  /// `Signed in successfully`
  String get signedInSuccess {
    return Intl.message(
      'Signed in successfully',
      name: 'signedInSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Choose Your Role`
  String get chooseYourRole {
    return Intl.message(
      'Choose Your Role',
      name: 'chooseYourRole',
      desc: '',
      args: [],
    );
  }

  /// `How will you use Safini?`
  String get roleSelectionSubtitle {
    return Intl.message(
      'How will you use Safini?',
      name: 'roleSelectionSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Set Up Your Family`
  String get setupYourFamily {
    return Intl.message(
      'Set Up Your Family',
      name: 'setupYourFamily',
      desc: '',
      args: [],
    );
  }

  /// `Create your family space and invite your kids to start earning screen time.`
  String get familyDecisionSubtitle {
    return Intl.message(
      'Create your family space and invite your kids to start earning screen time.',
      name: 'familyDecisionSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Sign in failed. Please try again.`
  String get signInError {
    return Intl.message(
      'Sign in failed. Please try again.',
      name: 'signInError',
      desc: '',
      args: [],
    );
  }

  /// `Network error. Check your connection.`
  String get networkError {
    return Intl.message(
      'Network error. Check your connection.',
      name: 'networkError',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get retry {
    return Intl.message('Retry', name: 'retry', desc: '', args: []);
  }

  /// `Category`
  String get createTaskCategoryTitle {
    return Intl.message(
      'Category',
      name: 'createTaskCategoryTitle',
      desc: '',
      args: [],
    );
  }

  /// `Other`
  String get createTaskCategoryOther {
    return Intl.message(
      'Other',
      name: 'createTaskCategoryOther',
      desc: '',
      args: [],
    );
  }

  /// `New Task`
  String get createTaskSheetTitle {
    return Intl.message(
      'New Task',
      name: 'createTaskSheetTitle',
      desc: '',
      args: [],
    );
  }

  /// `Task Name`
  String get createTaskNameLabel {
    return Intl.message(
      'Task Name',
      name: 'createTaskNameLabel',
      desc: '',
      args: [],
    );
  }

  /// `e.g. Clean your room`
  String get createTaskNameHint {
    return Intl.message(
      'e.g. Clean your room',
      name: 'createTaskNameHint',
      desc: '',
      args: [],
    );
  }

  /// `Pick an Emoji`
  String get createTaskPickEmojiLabel {
    return Intl.message(
      'Pick an Emoji',
      name: 'createTaskPickEmojiLabel',
      desc: '',
      args: [],
    );
  }

  /// `Reward (Time Coins)`
  String get createTaskRewardLabel {
    return Intl.message(
      'Reward (Time Coins)',
      name: 'createTaskRewardLabel',
      desc: '',
      args: [],
    );
  }

  /// `Add Task`
  String get createTaskAddButton {
    return Intl.message(
      'Add Task',
      name: 'createTaskAddButton',
      desc: '',
      args: [],
    );
  }

  /// `Daily Chore`
  String get createTaskCategoryDailyChore {
    return Intl.message(
      'Daily Chore',
      name: 'createTaskCategoryDailyChore',
      desc: '',
      args: [],
    );
  }

  /// `Educational`
  String get createTaskCategoryEducational {
    return Intl.message(
      'Educational',
      name: 'createTaskCategoryEducational',
      desc: '',
      args: [],
    );
  }

  /// `Hobby`
  String get createTaskCategoryHobby {
    return Intl.message(
      'Hobby',
      name: 'createTaskCategoryHobby',
      desc: '',
      args: [],
    );
  }

  /// `Task created!`
  String get taskCreatedMessage {
    return Intl.message(
      'Task created!',
      name: 'taskCreatedMessage',
      desc: '',
      args: [],
    );
  }

  /// `Task updated!`
  String get taskUpdatedMessage {
    return Intl.message(
      'Task updated!',
      name: 'taskUpdatedMessage',
      desc: '',
      args: [],
    );
  }

  /// `Task deleted.`
  String get taskDeletedMessage {
    return Intl.message(
      'Task deleted.',
      name: 'taskDeletedMessage',
      desc: '',
      args: [],
    );
  }

  /// `No tasks for this day yet.`
  String get noTasksYet {
    return Intl.message(
      'No tasks for this day yet.',
      name: 'noTasksYet',
      desc: '',
      args: [],
    );
  }

  /// `Edit Task`
  String get editTaskSheetTitle {
    return Intl.message(
      'Edit Task',
      name: 'editTaskSheetTitle',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get createTaskSaveButton {
    return Intl.message(
      'Save',
      name: 'createTaskSaveButton',
      desc: '',
      args: [],
    );
  }

  /// `Delete`
  String get deleteTaskButton {
    return Intl.message('Delete', name: 'deleteTaskButton', desc: '', args: []);
  }

  /// `Delete task?`
  String get deleteTaskTitle {
    return Intl.message(
      'Delete task?',
      name: 'deleteTaskTitle',
      desc: '',
      args: [],
    );
  }

  /// `This can't be undone.`
  String get deleteTaskBody {
    return Intl.message(
      'This can\'t be undone.',
      name: 'deleteTaskBody',
      desc: '',
      args: [],
    );
  }

  /// `Approved tasks can't be edited or deleted.`
  String get approvedTaskConflict {
    return Intl.message(
      'Approved tasks can\'t be edited or deleted.',
      name: 'approvedTaskConflict',
      desc: '',
      args: [],
    );
  }

  /// `Review Task`
  String get reviewTaskSheetTitle {
    return Intl.message(
      'Review Task',
      name: 'reviewTaskSheetTitle',
      desc: '',
      args: [],
    );
  }

  /// `Approve`
  String get approve {
    return Intl.message('Approve', name: 'approve', desc: '', args: []);
  }

  /// `Reject`
  String get reject {
    return Intl.message('Reject', name: 'reject', desc: '', args: []);
  }

  /// `Task approved!`
  String get taskApprovedMessage {
    return Intl.message(
      'Task approved!',
      name: 'taskApprovedMessage',
      desc: '',
      args: [],
    );
  }

  /// `Task rejected.`
  String get taskRejectedMessage {
    return Intl.message(
      'Task rejected.',
      name: 'taskRejectedMessage',
      desc: '',
      args: [],
    );
  }

  /// `Optional`
  String get reviewNoteHint {
    return Intl.message('Optional', name: 'reviewNoteHint', desc: '', args: []);
  }

  /// `Settings`
  String get settings {
    return Intl.message('Settings', name: 'settings', desc: '', args: []);
  }

  /// `Back`
  String get navBack {
    return Intl.message('Back', name: 'navBack', desc: '', args: []);
  }

  /// `Edit Profile`
  String get editProfile {
    return Intl.message(
      'Edit Profile',
      name: 'editProfile',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get logout {
    return Intl.message('Logout', name: 'logout', desc: '', args: []);
  }

  /// `My Family`
  String get myFamily {
    return Intl.message('My Family', name: 'myFamily', desc: '', args: []);
  }

  /// `Parents`
  String get parents {
    return Intl.message('Parents', name: 'parents', desc: '', args: []);
  }

  /// `Create Parent Invite Code`
  String get createParentInviteCode {
    return Intl.message(
      'Create Parent Invite Code',
      name: 'createParentInviteCode',
      desc: '',
      args: [],
    );
  }

  /// `Edit Child`
  String get editChild {
    return Intl.message('Edit Child', name: 'editChild', desc: '', args: []);
  }

  /// `Age: {age}`
  String ageLabel(int age) {
    return Intl.message('Age: $age', name: 'ageLabel', desc: '', args: [age]);
  }

  /// `Create Child Invite Code`
  String get createChildInviteCode {
    return Intl.message(
      'Create Child Invite Code',
      name: 'createChildInviteCode',
      desc: '',
      args: [],
    );
  }

  /// `Add Child`
  String get addChild {
    return Intl.message('Add Child', name: 'addChild', desc: '', args: []);
  }

  /// `Name`
  String get name {
    return Intl.message('Name', name: 'name', desc: '', args: []);
  }

  /// `Surname`
  String get surname {
    return Intl.message('Surname', name: 'surname', desc: '', args: []);
  }

  /// `No family set up yet`
  String get noFamilySetupYet {
    return Intl.message(
      'No family set up yet',
      name: 'noFamilySetupYet',
      desc: '',
      args: [],
    );
  }

  /// `Create a family or join one with an invite code.`
  String get createOrJoinFamily {
    return Intl.message(
      'Create a family or join one with an invite code.',
      name: 'createOrJoinFamily',
      desc: '',
      args: [],
    );
  }

  /// `Parent Invite Code`
  String get parentInviteCodeTitle {
    return Intl.message(
      'Parent Invite Code',
      name: 'parentInviteCodeTitle',
      desc: '',
      args: [],
    );
  }

  /// `Child Invite Code`
  String get childInviteCodeTitle {
    return Intl.message(
      'Child Invite Code',
      name: 'childInviteCodeTitle',
      desc: '',
      args: [],
    );
  }

  /// `Expires: {date}, {time}`
  String expiresLabel(String date, String time) {
    return Intl.message(
      'Expires: $date, $time',
      name: 'expiresLabel',
      desc: '',
      args: [date, time],
    );
  }

  /// `Invite code copied`
  String get inviteCodeCopied {
    return Intl.message(
      'Invite code copied',
      name: 'inviteCodeCopied',
      desc: '',
      args: [],
    );
  }

  /// `Close`
  String get close {
    return Intl.message('Close', name: 'close', desc: '', args: []);
  }

  /// `Copy`
  String get copy {
    return Intl.message('Copy', name: 'copy', desc: '', args: []);
  }

  /// `No children found yet`
  String get noChildrenFoundYet {
    return Intl.message(
      'No children found yet',
      name: 'noChildrenFoundYet',
      desc: '',
      args: [],
    );
  }

  /// `Invite a child or refresh after linking a family member.`
  String get inviteChildOrRefresh {
    return Intl.message(
      'Invite a child or refresh after linking a family member.',
      name: 'inviteChildOrRefresh',
      desc: '',
      args: [],
    );
  }

  /// `Delete Account`
  String get deleteAccount {
    return Intl.message(
      'Delete Account',
      name: 'deleteAccount',
      desc: '',
      args: [],
    );
  }

  /// `Delete Account?`
  String get deleteAccountConfirmTitle {
    return Intl.message(
      'Delete Account?',
      name: 'deleteAccountConfirmTitle',
      desc: '',
      args: [],
    );
  }

  /// `Your account and personal data will be permanently deleted. If you are the only parent, the family and all child activity will also be deleted. This cannot be undone.`
  String get deleteAccountParentConfirmBody {
    return Intl.message(
      'Your account and personal data will be permanently deleted. If you are the only parent, the family and all child activity will also be deleted. This cannot be undone.',
      name: 'deleteAccountParentConfirmBody',
      desc: '',
      args: [],
    );
  }

  /// `To delete your account, ask a parent.`
  String get askParentToDeleteAccount {
    return Intl.message(
      'To delete your account, ask a parent.',
      name: 'askParentToDeleteAccount',
      desc: '',
      args: [],
    );
  }

  /// `Deleting your account…`
  String get deletingAccount {
    return Intl.message(
      'Deleting your account…',
      name: 'deletingAccount',
      desc: '',
      args: [],
    );
  }

  /// `Account deletion is temporarily unavailable. Please try again.`
  String get deleteAccountRetry {
    return Intl.message(
      'Account deletion is temporarily unavailable. Please try again.',
      name: 'deleteAccountRetry',
      desc: '',
      args: [],
    );
  }

  /// `Your session is no longer valid. Sign in again before deleting your account.`
  String get deleteAccountFailed {
    return Intl.message(
      'Your session is no longer valid. Sign in again before deleting your account.',
      name: 'deleteAccountFailed',
      desc: '',
      args: [],
    );
  }

  /// `Privacy Policy`
  String get privacyPolicy {
    return Intl.message(
      'Privacy Policy',
      name: 'privacyPolicy',
      desc: '',
      args: [],
    );
  }

  /// `How Safini handles family data`
  String get privacyPolicySubtitle {
    return Intl.message(
      'How Safini handles family data',
      name: 'privacyPolicySubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Rate Safini`
  String get rateApp {
    return Intl.message('Rate Safini', name: 'rateApp', desc: '', args: []);
  }

  /// `Could not open the Privacy Policy.`
  String get privacyPolicyOpenFailed {
    return Intl.message(
      'Could not open the Privacy Policy.',
      name: 'privacyPolicyOpenFailed',
      desc: '',
      args: [],
    );
  }

  /// `Share Safini`
  String get shareApp {
    return Intl.message('Share Safini', name: 'shareApp', desc: '', args: []);
  }

  /// `Invite friends to join`
  String get shareAppSubtitle {
    return Intl.message(
      'Invite friends to join',
      name: 'shareAppSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Check out Safini. Kids earn screen time by completing tasks!`
  String get shareAppMessage {
    return Intl.message(
      'Check out Safini. Kids earn screen time by completing tasks!',
      name: 'shareAppMessage',
      desc: '',
      args: [],
    );
  }

  /// `Could not open the share sheet.`
  String get shareAppFailed {
    return Intl.message(
      'Could not open the share sheet.',
      name: 'shareAppFailed',
      desc: '',
      args: [],
    );
  }

  /// `Remove from Family`
  String get removeParent {
    return Intl.message(
      'Remove from Family',
      name: 'removeParent',
      desc: '',
      args: [],
    );
  }

  /// `Remove Parent?`
  String get removeParentConfirmTitle {
    return Intl.message(
      'Remove Parent?',
      name: 'removeParentConfirmTitle',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to remove this parent from the family?`
  String get removeParentConfirmBody {
    return Intl.message(
      'Are you sure you want to remove this parent from the family?',
      name: 'removeParentConfirmBody',
      desc: '',
      args: [],
    );
  }

  /// `Log out?`
  String get logoutConfirmTitle {
    return Intl.message(
      'Log out?',
      name: 'logoutConfirmTitle',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to log out?`
  String get logoutConfirmBody {
    return Intl.message(
      'Are you sure you want to log out?',
      name: 'logoutConfirmBody',
      desc: '',
      args: [],
    );
  }

  /// `Create a child profile`
  String get createChildProfileTitle {
    return Intl.message(
      'Create a child profile',
      name: 'createChildProfileTitle',
      desc: '',
      args: [],
    );
  }

  /// `Fill out the details below to add a child to your family.`
  String get createChildProfileSubtitle {
    return Intl.message(
      'Fill out the details below to add a child to your family.',
      name: 'createChildProfileSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Nickname`
  String get nicknameLabel {
    return Intl.message('Nickname', name: 'nicknameLabel', desc: '', args: []);
  }

  /// `Nickname is required.`
  String get nicknameRequired {
    return Intl.message(
      'Nickname is required.',
      name: 'nicknameRequired',
      desc: '',
      args: [],
    );
  }

  /// `Nickname must be at most 80 characters.`
  String get nicknameTooLong {
    return Intl.message(
      'Nickname must be at most 80 characters.',
      name: 'nicknameTooLong',
      desc: '',
      args: [],
    );
  }

  /// `Age`
  String get ageFieldLabel {
    return Intl.message('Age', name: 'ageFieldLabel', desc: '', args: []);
  }

  /// `Age is required.`
  String get ageRequired {
    return Intl.message(
      'Age is required.',
      name: 'ageRequired',
      desc: '',
      args: [],
    );
  }

  /// `Age must be an integer.`
  String get ageMustBeInteger {
    return Intl.message(
      'Age must be an integer.',
      name: 'ageMustBeInteger',
      desc: '',
      args: [],
    );
  }

  /// `Age must be between 0 and 18.`
  String get ageRange {
    return Intl.message(
      'Age must be between 0 and 18.',
      name: 'ageRange',
      desc: '',
      args: [],
    );
  }

  /// `Gender (optional)`
  String get genderOptional {
    return Intl.message(
      'Gender (optional)',
      name: 'genderOptional',
      desc: '',
      args: [],
    );
  }

  /// `Boy`
  String get genderBoy {
    return Intl.message('Boy', name: 'genderBoy', desc: '', args: []);
  }

  /// `Girl`
  String get genderGirl {
    return Intl.message('Girl', name: 'genderGirl', desc: '', args: []);
  }

  /// `Create Child`
  String get createChildButton {
    return Intl.message(
      'Create Child',
      name: 'createChildButton',
      desc: '',
      args: [],
    );
  }

  /// `Update your child's information below.`
  String get editProfileSubtitle {
    return Intl.message(
      'Update your child\'s information below.',
      name: 'editProfileSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Save Changes`
  String get saveChanges {
    return Intl.message(
      'Save Changes',
      name: 'saveChanges',
      desc: '',
      args: [],
    );
  }

  /// `Child profile updated successfully.`
  String get childUpdatedSuccess {
    return Intl.message(
      'Child profile updated successfully.',
      name: 'childUpdatedSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Today`
  String get tabToday {
    return Intl.message('Today', name: 'tabToday', desc: '', args: []);
  }

  /// `Limits`
  String get tabLimits {
    return Intl.message('Limits', name: 'tabLimits', desc: '', args: []);
  }

  /// `Me`
  String get tabMe {
    return Intl.message('Me', name: 'tabMe', desc: '', args: []);
  }

  /// `Family`
  String get tabFamily {
    return Intl.message('Family', name: 'tabFamily', desc: '', args: []);
  }

  /// `Tasks`
  String get tabTasks {
    return Intl.message('Tasks', name: 'tabTasks', desc: '', args: []);
  }

  /// `Store`
  String get tabStore {
    return Intl.message('Store', name: 'tabStore', desc: '', args: []);
  }

  /// `Create a family`
  String get createFamilyAction {
    return Intl.message(
      'Create a family',
      name: 'createFamilyAction',
      desc: '',
      args: [],
    );
  }

  /// `Join with a code`
  String get joinFamilyAction {
    return Intl.message(
      'Join with a code',
      name: 'joinFamilyAction',
      desc: '',
      args: [],
    );
  }

  /// `Sent to your parent`
  String get taskSubmittedForReview {
    return Intl.message(
      'Sent to your parent',
      name: 'taskSubmittedForReview',
      desc: '',
      args: [],
    );
  }

  /// `Saved`
  String get profileUpdated {
    return Intl.message('Saved', name: 'profileUpdated', desc: '', args: []);
  }

  /// `Your coins, your choice`
  String get storeSubtitle {
    return Intl.message(
      'Your coins, your choice',
      name: 'storeSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Screen time`
  String get screenTime {
    return Intl.message('Screen time', name: 'screenTime', desc: '', args: []);
  }

  /// `{name} has {time} left today`
  String kidHasLeftToday(Object name, Object time) {
    return Intl.message(
      '$name has $time left today',
      name: 'kidHasLeftToday',
      desc: '',
      args: [name, time],
    );
  }

  /// `{name} used {time} today`
  String kidUsedToday(Object name, Object time) {
    return Intl.message(
      '$name used $time today',
      name: 'kidUsedToday',
      desc: '',
      args: [name, time],
    );
  }

  /// `Most of it in {app}`
  String mostOfItIn(Object app) {
    return Intl.message(
      'Most of it in $app',
      name: 'mostOfItIn',
      desc: '',
      args: [app],
    );
  }

  /// `Tasks done`
  String get statTasksDone {
    return Intl.message(
      'Tasks done',
      name: 'statTasksDone',
      desc: '',
      args: [],
    );
  }

  /// `Day streak`
  String get statDayStreak {
    return Intl.message(
      'Day streak',
      name: 'statDayStreak',
      desc: '',
      args: [],
    );
  }

  /// `Coins`
  String get statCoins {
    return Intl.message('Coins', name: 'statCoins', desc: '', args: []);
  }

  /// `Needs your review`
  String get needsYourReview {
    return Intl.message(
      'Needs your review',
      name: 'needsYourReview',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =1{1 waiting} other{{count} waiting}}`
  String waitingCount(num count) {
    return Intl.plural(
      count,
      one: '1 waiting',
      other: '$count waiting',
      name: 'waitingCount',
      desc: '',
      args: [count],
    );
  }

  /// `Look closer`
  String get lookCloser {
    return Intl.message('Look closer', name: 'lookCloser', desc: '', args: []);
  }

  /// `All caught up`
  String get allCaughtUp {
    return Intl.message(
      'All caught up',
      name: 'allCaughtUp',
      desc: '',
      args: [],
    );
  }

  /// `New submissions land here.`
  String get newSubmissionsLandHere {
    return Intl.message(
      'New submissions land here.',
      name: 'newSubmissionsLandHere',
      desc: '',
      args: [],
    );
  }

  /// `Where the time went`
  String get whereTheTimeWent {
    return Intl.message(
      'Where the time went',
      name: 'whereTheTimeWent',
      desc: '',
      args: [],
    );
  }

  /// `{name} hasn't used the phone today`
  String quietNotUsed(Object name) {
    return Intl.message(
      '$name hasn\'t used the phone today',
      name: 'quietNotUsed',
      desc: '',
      args: [name],
    );
  }

  /// `{name} hasn't used the phone today`
  String quietNotUsedGirl(Object name) {
    return Intl.message(
      '$name hasn\'t used the phone today',
      name: 'quietNotUsedGirl',
      desc: '',
      args: [name],
    );
  }

  /// `Lost contact with {name}'s phone`
  String quietLost(Object name) {
    return Intl.message(
      'Lost contact with $name\'s phone',
      name: 'quietLost',
      desc: '',
      args: [name],
    );
  }

  /// `Check that the phone is on and has internet.`
  String get quietLostBody {
    return Intl.message(
      'Check that the phone is on and has internet.',
      name: 'quietLostBody',
      desc: '',
      args: [],
    );
  }

  /// `{name}'s phone is signed out of Safini`
  String quietSignedOut(Object name) {
    return Intl.message(
      '$name\'s phone is signed out of Safini',
      name: 'quietSignedOut',
      desc: '',
      args: [name],
    );
  }

  /// `Limits don't work until someone signs in on it again.`
  String get quietSignedOutBody {
    return Intl.message(
      'Limits don\'t work until someone signs in on it again.',
      name: 'quietSignedOutBody',
      desc: '',
      args: [],
    );
  }

  /// `{name}'s phone isn't connected to Safini`
  String quietNotConnected(Object name) {
    return Intl.message(
      '$name\'s phone isn\'t connected to Safini',
      name: 'quietNotConnected',
      desc: '',
      args: [name],
    );
  }

  /// `Open Family to connect it.`
  String get quietNotConnectedBody {
    return Intl.message(
      'Open Family to connect it.',
      name: 'quietNotConnectedBody',
      desc: '',
      args: [],
    );
  }

  /// `Safini can't see the time on {name}'s phone`
  String quietNoAccess(Object name) {
    return Intl.message(
      'Safini can\'t see the time on $name\'s phone',
      name: 'quietNoAccess',
      desc: '',
      args: [name],
    );
  }

  /// `Open Safini on the child's phone and turn on the access it asks for.`
  String get quietNoAccessBody {
    return Intl.message(
      'Open Safini on the child\'s phone and turn on the access it asks for.',
      name: 'quietNoAccessBody',
      desc: '',
      args: [],
    );
  }

  /// `Set one up and their day shows here.`
  String get noChildYetBody {
    return Intl.message(
      'Set one up and their day shows here.',
      name: 'noChildYetBody',
      desc: '',
      args: [],
    );
  }

  /// `To review`
  String get laneToReview {
    return Intl.message('To review', name: 'laneToReview', desc: '', args: []);
  }

  /// `Active`
  String get laneActive {
    return Intl.message('Active', name: 'laneActive', desc: '', args: []);
  }

  /// `Done`
  String get laneDone {
    return Intl.message('Done', name: 'laneDone', desc: '', args: []);
  }

  /// `Check`
  String get pillCheck {
    return Intl.message('Check', name: 'pillCheck', desc: '', args: []);
  }

  /// `Paid`
  String get pillPaid {
    return Intl.message('Paid', name: 'pillPaid', desc: '', args: []);
  }

  /// `Waiting`
  String get pillWaiting {
    return Intl.message('Waiting', name: 'pillWaiting', desc: '', args: []);
  }

  /// `Everyone`
  String get scopeEveryone {
    return Intl.message('Everyone', name: 'scopeEveryone', desc: '', args: []);
  }

  /// `{count, plural, =1{1 task} other{{count} tasks}}`
  String taskCount(num count) {
    return Intl.plural(
      count,
      one: '1 task',
      other: '$count tasks',
      name: 'taskCount',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1{1 coin} other{{count} coins}}`
  String coinCountShort(num count) {
    return Intl.plural(
      count,
      one: '1 coin',
      other: '$count coins',
      name: 'coinCountShort',
      desc: '',
      args: [count],
    );
  }

  /// `{scope} · {tasks}`
  String taskScopeLine(Object scope, Object tasks) {
    return Intl.message(
      '$scope · $tasks',
      name: 'taskScopeLine',
      desc: '',
      args: [scope, tasks],
    );
  }

  /// `{tasks} · {coins}`
  String taskGroupSummary(Object tasks, Object coins) {
    return Intl.message(
      '$tasks · $coins',
      name: 'taskGroupSummary',
      desc: '',
      args: [tasks, coins],
    );
  }

  /// `Coins are paid out only after you approve. Repeating tasks come back the next day.`
  String get coinsPaidAfterApproval {
    return Intl.message(
      'Coins are paid out only after you approve. Repeating tasks come back the next day.',
      name: 'coinsPaidAfterApproval',
      desc: '',
      args: [],
    );
  }

  /// `Nothing to review`
  String get emptyNothingToReview {
    return Intl.message(
      'Nothing to review',
      name: 'emptyNothingToReview',
      desc: '',
      args: [],
    );
  }

  /// `No active tasks`
  String get emptyNoActiveTasks {
    return Intl.message(
      'No active tasks',
      name: 'emptyNoActiveTasks',
      desc: '',
      args: [],
    );
  }

  /// `Nothing paid yet`
  String get emptyNothingPaidYet {
    return Intl.message(
      'Nothing paid yet',
      name: 'emptyNothingPaidYet',
      desc: '',
      args: [],
    );
  }

  /// `New submissions land here.`
  String get emptyReviewBody {
    return Intl.message(
      'New submissions land here.',
      name: 'emptyReviewBody',
      desc: '',
      args: [],
    );
  }

  /// `Add one with the button below.`
  String get emptyActiveBody {
    return Intl.message(
      'Add one with the button below.',
      name: 'emptyActiveBody',
      desc: '',
      args: [],
    );
  }

  /// `Approved tasks show up here.`
  String get emptyDoneBody {
    return Intl.message(
      'Approved tasks show up here.',
      name: 'emptyDoneBody',
      desc: '',
      args: [],
    );
  }

  /// `No tasks yet`
  String get taskIdeasEmptyTitle {
    return Intl.message(
      'No tasks yet',
      name: 'taskIdeasEmptyTitle',
      desc: '',
      args: [],
    );
  }

  /// `More ideas`
  String get taskIdeasMoreTitle {
    return Intl.message(
      'More ideas',
      name: 'taskIdeasMoreTitle',
      desc: '',
      args: [],
    );
  }

  /// `Tap an idea to check the details, then add it.`
  String get taskIdeasHint {
    return Intl.message(
      'Tap an idea to check the details, then add it.',
      name: 'taskIdeasHint',
      desc: '',
      args: [],
    );
  }

  /// `Create a task`
  String get chooseTaskTitle {
    return Intl.message(
      'Create a task',
      name: 'chooseTaskTitle',
      desc: '',
      args: [],
    );
  }

  /// `Start with a ready-made routine or create your own.`
  String get chooseTaskBody {
    return Intl.message(
      'Start with a ready-made routine or create your own.',
      name: 'chooseTaskBody',
      desc: '',
      args: [],
    );
  }

  /// `New custom task`
  String get newCustomTask {
    return Intl.message(
      'New custom task',
      name: 'newCustomTask',
      desc: '',
      args: [],
    );
  }

  /// `Templates`
  String get taskTemplatesTitle {
    return Intl.message(
      'Templates',
      name: 'taskTemplatesTitle',
      desc: '',
      args: [],
    );
  }

  /// `Make the bed`
  String get taskIdeaMakeBedTitle {
    return Intl.message(
      'Make the bed',
      name: 'taskIdeaMakeBedTitle',
      desc: '',
      args: [],
    );
  }

  /// `Make your bed neatly after getting up and send a photo.`
  String get taskIdeaMakeBedDetails {
    return Intl.message(
      'Make your bed neatly after getting up and send a photo.',
      name: 'taskIdeaMakeBedDetails',
      desc: '',
      args: [],
    );
  }

  /// `Tidy your room`
  String get taskIdeaTidyRoomTitle {
    return Intl.message(
      'Tidy your room',
      name: 'taskIdeaTidyRoomTitle',
      desc: '',
      args: [],
    );
  }

  /// `Put things back in their places and leave the floor clear.`
  String get taskIdeaTidyRoomDetails {
    return Intl.message(
      'Put things back in their places and leave the floor clear.',
      name: 'taskIdeaTidyRoomDetails',
      desc: '',
      args: [],
    );
  }

  /// `Put away your toys`
  String get taskIdeaPutAwayToysTitle {
    return Intl.message(
      'Put away your toys',
      name: 'taskIdeaPutAwayToysTitle',
      desc: '',
      args: [],
    );
  }

  /// `Put every toy back in its box or on its shelf.`
  String get taskIdeaPutAwayToysDetails {
    return Intl.message(
      'Put every toy back in its box or on its shelf.',
      name: 'taskIdeaPutAwayToysDetails',
      desc: '',
      args: [],
    );
  }

  /// `Finish your homework`
  String get taskIdeaHomeworkTitle {
    return Intl.message(
      'Finish your homework',
      name: 'taskIdeaHomeworkTitle',
      desc: '',
      args: [],
    );
  }

  /// `Complete the homework due for the next school day.`
  String get taskIdeaHomeworkDetails {
    return Intl.message(
      'Complete the homework due for the next school day.',
      name: 'taskIdeaHomeworkDetails',
      desc: '',
      args: [],
    );
  }

  /// `Pack your school bag`
  String get taskIdeaPackSchoolBagTitle {
    return Intl.message(
      'Pack your school bag',
      name: 'taskIdeaPackSchoolBagTitle',
      desc: '',
      args: [],
    );
  }

  /// `Pack the books and supplies needed for the next school day.`
  String get taskIdeaPackSchoolBagDetails {
    return Intl.message(
      'Pack the books and supplies needed for the next school day.',
      name: 'taskIdeaPackSchoolBagDetails',
      desc: '',
      args: [],
    );
  }

  /// `Read for 20 minutes`
  String get taskIdeaRead20Title {
    return Intl.message(
      'Read for 20 minutes',
      name: 'taskIdeaRead20Title',
      desc: '',
      args: [],
    );
  }

  /// `Read a book for at least 20 minutes without using another app.`
  String get taskIdeaRead20Details {
    return Intl.message(
      'Read a book for at least 20 minutes without using another app.',
      name: 'taskIdeaRead20Details',
      desc: '',
      args: [],
    );
  }

  /// `Complete a Duolingo lesson`
  String get taskIdeaDuolingoTitle {
    return Intl.message(
      'Complete a Duolingo lesson',
      name: 'taskIdeaDuolingoTitle',
      desc: '',
      args: [],
    );
  }

  /// `Finish at least one lesson in Duolingo today.`
  String get taskIdeaDuolingoDetails {
    return Intl.message(
      'Finish at least one lesson in Duolingo today.',
      name: 'taskIdeaDuolingoDetails',
      desc: '',
      args: [],
    );
  }

  /// `Brush teeth in the morning`
  String get taskIdeaBrushTeethTitle {
    return Intl.message(
      'Brush teeth in the morning',
      name: 'taskIdeaBrushTeethTitle',
      desc: '',
      args: [],
    );
  }

  /// `Brush for two minutes after you wake up, then send a photo.`
  String get taskIdeaBrushTeethDetails {
    return Intl.message(
      'Brush for two minutes after you wake up, then send a photo.',
      name: 'taskIdeaBrushTeethDetails',
      desc: '',
      args: [],
    );
  }

  /// `Practice an instrument`
  String get taskIdeaPracticeInstrumentTitle {
    return Intl.message(
      'Practice an instrument',
      name: 'taskIdeaPracticeInstrumentTitle',
      desc: '',
      args: [],
    );
  }

  /// `Practice your instrument with focus for at least 20 minutes.`
  String get taskIdeaPracticeInstrumentDetails {
    return Intl.message(
      'Practice your instrument with focus for at least 20 minutes.',
      name: 'taskIdeaPracticeInstrumentDetails',
      desc: '',
      args: [],
    );
  }

  /// `Solve a puzzle`
  String get taskIdeaSolvePuzzleTitle {
    return Intl.message(
      'Solve a puzzle',
      name: 'taskIdeaSolvePuzzleTitle',
      desc: '',
      args: [],
    );
  }

  /// `Finish one age-appropriate puzzle, riddle, or chess exercise.`
  String get taskIdeaSolvePuzzleDetails {
    return Intl.message(
      'Finish one age-appropriate puzzle, riddle, or chess exercise.',
      name: 'taskIdeaSolvePuzzleDetails',
      desc: '',
      args: [],
    );
  }

  /// `Exercise for 20 minutes`
  String get taskIdeaExerciseTitle {
    return Intl.message(
      'Exercise for 20 minutes',
      name: 'taskIdeaExerciseTitle',
      desc: '',
      args: [],
    );
  }

  /// `Move actively for at least 20 minutes indoors or outside.`
  String get taskIdeaExerciseDetails {
    return Intl.message(
      'Move actively for at least 20 minutes indoors or outside.',
      name: 'taskIdeaExerciseDetails',
      desc: '',
      args: [],
    );
  }

  /// `Feed the pet`
  String get taskIdeaFeedPetTitle {
    return Intl.message(
      'Feed the pet',
      name: 'taskIdeaFeedPetTitle',
      desc: '',
      args: [],
    );
  }

  /// `Give the pet the right food and fresh water.`
  String get taskIdeaFeedPetDetails {
    return Intl.message(
      'Give the pet the right food and fresh water.',
      name: 'taskIdeaFeedPetDetails',
      desc: '',
      args: [],
    );
  }

  /// `Water the plants`
  String get taskIdeaWaterPlantsTitle {
    return Intl.message(
      'Water the plants',
      name: 'taskIdeaWaterPlantsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Check the plants and water the ones that need it.`
  String get taskIdeaWaterPlantsDetails {
    return Intl.message(
      'Check the plants and water the ones that need it.',
      name: 'taskIdeaWaterPlantsDetails',
      desc: '',
      args: [],
    );
  }

  /// `Set the table`
  String get taskIdeaSetTableTitle {
    return Intl.message(
      'Set the table',
      name: 'taskIdeaSetTableTitle',
      desc: '',
      args: [],
    );
  }

  /// `Put out the plates, cups, and cutlery for the family meal.`
  String get taskIdeaSetTableDetails {
    return Intl.message(
      'Put out the plates, cups, and cutlery for the family meal.',
      name: 'taskIdeaSetTableDetails',
      desc: '',
      args: [],
    );
  }

  /// `Put away clean laundry`
  String get taskIdeaPutAwayLaundryTitle {
    return Intl.message(
      'Put away clean laundry',
      name: 'taskIdeaPutAwayLaundryTitle',
      desc: '',
      args: [],
    );
  }

  /// `Fold your clean clothes and put them in the right drawers.`
  String get taskIdeaPutAwayLaundryDetails {
    return Intl.message(
      'Fold your clean clothes and put them in the right drawers.',
      name: 'taskIdeaPutAwayLaundryDetails',
      desc: '',
      args: [],
    );
  }

  /// `{name}'s phone · today`
  String limitsSubtitle(Object name) {
    return Intl.message(
      '$name\'s phone · today',
      name: 'limitsSubtitle',
      desc: '',
      args: [name],
    );
  }

  /// `{name} · daily allowance`
  String dailyAllowanceFor(Object name) {
    return Intl.message(
      '$name · daily allowance',
      name: 'dailyAllowanceFor',
      desc: '',
      args: [name],
    );
  }

  /// `No limits set`
  String get noLimitsSet {
    return Intl.message(
      'No limits set',
      name: 'noLimitsSet',
      desc: '',
      args: [],
    );
  }

  /// `{time} used`
  String timeUsed(Object time) {
    return Intl.message('$time used', name: 'timeUsed', desc: '', args: [time]);
  }

  /// `{time} left`
  String timeLeft(Object time) {
    return Intl.message('$time left', name: 'timeLeft', desc: '', args: [time]);
  }

  /// `{name}'s apps`
  String kidsApps(Object name) {
    return Intl.message(
      '$name\'s apps',
      name: 'kidsApps',
      desc: '',
      args: [name],
    );
  }

  /// `Add an app`
  String get addAnApp {
    return Intl.message('Add an app', name: 'addAnApp', desc: '', args: []);
  }

  /// `Add an app limit`
  String get addAnAppLimit {
    return Intl.message(
      'Add an app limit',
      name: 'addAnAppLimit',
      desc: '',
      args: [],
    );
  }

  /// `When the daily limit runs out, the app stops opening and shows the Safini screen instead.`
  String get limitsFootnote {
    return Intl.message(
      'When the daily limit runs out, the app stops opening and shows the Safini screen instead.',
      name: 'limitsFootnote',
      desc: '',
      args: [],
    );
  }

  /// `App blocking starts once Safini is set up on your child’s phone.`
  String get limitsNotYetEnforced {
    return Intl.message(
      'App blocking starts once Safini is set up on your child’s phone.',
      name: 'limitsNotYetEnforced',
      desc: '',
      args: [],
    );
  }

  /// `See all apps on this phone`
  String get seeAllApps {
    return Intl.message(
      'See all apps on this phone',
      name: 'seeAllApps',
      desc: '',
      args: [],
    );
  }

  /// `Installed apps`
  String get installedAppsTitle {
    return Intl.message(
      'Installed apps',
      name: 'installedAppsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Everything installed on {name}'s phone`
  String installedAppsSubtitle(Object name) {
    return Intl.message(
      'Everything installed on $name\'s phone',
      name: 'installedAppsSubtitle',
      desc: '',
      args: [name],
    );
  }

  /// `{count, plural, =0{No apps} =1{1 app} other{{count} apps}}`
  String installedAppsCount(int count) {
    return Intl.plural(
      count,
      zero: 'No apps',
      one: '1 app',
      other: '$count apps',
      name: 'installedAppsCount',
      desc: '',
      args: [count],
    );
  }

  /// `No apps synced yet`
  String get installedAppsEmptyTitle {
    return Intl.message(
      'No apps synced yet',
      name: 'installedAppsEmptyTitle',
      desc: '',
      args: [],
    );
  }

  /// `When {name} opens Safini on their phone, their installed apps show up here.`
  String installedAppsEmptyBody(Object name) {
    return Intl.message(
      'When $name opens Safini on their phone, their installed apps show up here.',
      name: 'installedAppsEmptyBody',
      desc: '',
      args: [name],
    );
  }

  /// `Last synced {date}`
  String installedAppsLastSynced(String date) {
    return Intl.message(
      'Last synced $date',
      name: 'installedAppsLastSynced',
      desc: '',
      args: [date],
    );
  }

  /// `Tap an app you recognise to set a limit or block it.`
  String get installedAppsTapHint {
    return Intl.message(
      'Tap an app you recognise to set a limit or block it.',
      name: 'installedAppsTapHint',
      desc: '',
      args: [],
    );
  }

  /// `Search installed apps`
  String get installedAppsSearchHint {
    return Intl.message(
      'Search installed apps',
      name: 'installedAppsSearchHint',
      desc: '',
      args: [],
    );
  }

  /// `No installed apps match your search.`
  String get installedAppsNoMatch {
    return Intl.message(
      'No installed apps match your search.',
      name: 'installedAppsNoMatch',
      desc: '',
      args: [],
    );
  }

  /// `Limited`
  String get installedAppsLimited {
    return Intl.message(
      'Limited',
      name: 'installedAppsLimited',
      desc: '',
      args: [],
    );
  }

  /// `Safini can't limit this app yet.`
  String get installedAppsNotControllable {
    return Intl.message(
      'Safini can\'t limit this app yet.',
      name: 'installedAppsNotControllable',
      desc: '',
      args: [],
    );
  }

  /// `Always allowed`
  String get installedAppsAlwaysAllowed {
    return Intl.message(
      'Always allowed',
      name: 'installedAppsAlwaysAllowed',
      desc: '',
      args: [],
    );
  }

  /// `Phone, Messages and Settings are always allowed, so your child can always reach you.`
  String get installedAppsAlwaysAllowedInfo {
    return Intl.message(
      'Phone, Messages and Settings are always allowed, so your child can always reach you.',
      name: 'installedAppsAlwaysAllowedInfo',
      desc: '',
      args: [],
    );
  }

  /// `Limit {name}?`
  String installedAppsAddTitle(Object name) {
    return Intl.message(
      'Limit $name?',
      name: 'installedAppsAddTitle',
      desc: '',
      args: [name],
    );
  }

  /// `Add it to this phone's limits. You can adjust the daily limit next.`
  String get installedAppsAddBody {
    return Intl.message(
      'Add it to this phone\'s limits. You can adjust the daily limit next.',
      name: 'installedAppsAddBody',
      desc: '',
      args: [],
    );
  }

  /// `Set a daily limit`
  String get installedAppsSetLimit {
    return Intl.message(
      'Set a daily limit',
      name: 'installedAppsSetLimit',
      desc: '',
      args: [],
    );
  }

  /// `Block completely`
  String get installedAppsBlockCompletely {
    return Intl.message(
      'Block completely',
      name: 'installedAppsBlockCompletely',
      desc: '',
      args: [],
    );
  }

  /// `{name} is now blocked`
  String installedAppsBlockedSnack(Object name) {
    return Intl.message(
      '$name is now blocked',
      name: 'installedAppsBlockedSnack',
      desc: '',
      args: [name],
    );
  }

  /// `Always allowed · no redemption`
  String get alwaysAllowedNoRedemption {
    return Intl.message(
      'Always allowed · no redemption',
      name: 'alwaysAllowedNoRedemption',
      desc: '',
      args: [],
    );
  }

  /// `{used} of {limit}`
  String usedOfLimit(Object used, Object limit) {
    return Intl.message(
      '$used of $limit',
      name: 'usedOfLimit',
      desc: '',
      args: [used, limit],
    );
  }

  /// `{used} of {limit} · over`
  String usedOfLimitOver(Object used, Object limit) {
    return Intl.message(
      '$used of $limit · over',
      name: 'usedOfLimitOver',
      desc: '',
      args: [used, limit],
    );
  }

  /// `{used} · no limit`
  String usedNoLimit(Object used) {
    return Intl.message(
      '$used · no limit',
      name: 'usedNoLimit',
      desc: '',
      args: [used],
    );
  }

  /// `Invited`
  String get invited {
    return Intl.message('Invited', name: 'invited', desc: '', args: []);
  }

  /// `All invited adults see the same tasks and can approve them.`
  String get bothParentsSee {
    return Intl.message(
      'All invited adults see the same tasks and can approve them.',
      name: 'bothParentsSee',
      desc: '',
      args: [],
    );
  }

  /// `Your account`
  String get yourAccount {
    return Intl.message(
      'Your account',
      name: 'yourAccount',
      desc: '',
      args: [],
    );
  }

  /// `Invite a parent`
  String get inviteAParent {
    return Intl.message(
      'Invite a parent',
      name: 'inviteAParent',
      desc: '',
      args: [],
    );
  }

  /// `Add`
  String get addShort {
    return Intl.message('Add', name: 'addShort', desc: '', args: []);
  }

  /// `Level`
  String get levelShort {
    return Intl.message('Level', name: 'levelShort', desc: '', args: []);
  }

  /// `Level {level}`
  String levelValue(Object level) {
    return Intl.message(
      'Level $level',
      name: 'levelValue',
      desc: '',
      args: [level],
    );
  }

  /// `No children yet`
  String get noChildrenYet {
    return Intl.message(
      'No children yet',
      name: 'noChildrenYet',
      desc: '',
      args: [],
    );
  }

  /// `Add one and they get a pairing code.`
  String get noChildrenYetBody {
    return Intl.message(
      'Add one and they get a pairing code.',
      name: 'noChildrenYetBody',
      desc: '',
      args: [],
    );
  }

  /// `Add a child`
  String get addAChild {
    return Intl.message('Add a child', name: 'addAChild', desc: '', args: []);
  }

  /// `Owner`
  String get roleOwner {
    return Intl.message('Owner', name: 'roleOwner', desc: '', args: []);
  }

  /// `Parent`
  String get roleParent {
    return Intl.message('Parent', name: 'roleParent', desc: '', args: []);
  }

  /// `Not recorded`
  String get notRecorded {
    return Intl.message(
      'Not recorded',
      name: 'notRecorded',
      desc: '',
      args: [],
    );
  }

  /// `Paired`
  String get paired {
    return Intl.message('Paired', name: 'paired', desc: '', args: []);
  }

  /// `Not paired yet`
  String get notPairedYet {
    return Intl.message(
      'Not paired yet',
      name: 'notPairedYet',
      desc: '',
      args: [],
    );
  }

  /// `Role`
  String get roleLabel {
    return Intl.message('Role', name: 'roleLabel', desc: '', args: []);
  }

  /// `In the family since`
  String get inTheFamilySince {
    return Intl.message(
      'In the family since',
      name: 'inTheFamilySince',
      desc: '',
      args: [],
    );
  }

  /// `Invite code · valid 24 hours`
  String get inviteCodeValid {
    return Intl.message(
      'Invite code · valid 24 hours',
      name: 'inviteCodeValid',
      desc: '',
      args: [],
    );
  }

  /// `Re-connect code · valid 24 hours`
  String get reconnectCodeValid {
    return Intl.message(
      'Re-connect code · valid 24 hours',
      name: 'reconnectCodeValid',
      desc: '',
      args: [],
    );
  }

  /// `Pairing code`
  String get pairingCodeCaption {
    return Intl.message(
      'Pairing code',
      name: 'pairingCodeCaption',
      desc: '',
      args: [],
    );
  }

  /// `They install Safini and sign in, then enter this code.`
  String get theyInstallSafini {
    return Intl.message(
      'They install Safini and sign in, then enter this code.',
      name: 'theyInstallSafini',
      desc: '',
      args: [],
    );
  }

  /// `Type it on {name}'s phone, under "I'm a kid".`
  String typeItOnPhone(Object name) {
    return Intl.message(
      'Type it on $name\'s phone, under "I\'m a kid".',
      name: 'typeItOnPhone',
      desc: '',
      args: [name],
    );
  }

  /// `Send to {name}'s phone`
  String sendCodeToPhone(Object name) {
    return Intl.message(
      'Send to $name\'s phone',
      name: 'sendCodeToPhone',
      desc: '',
      args: [name],
    );
  }

  /// `Open this link on your phone to connect it to Safini: {link}\nIf it asks for a code, choose "I'm a kid" and enter {code}.`
  String pairingShareText(Object link, Object code) {
    return Intl.message(
      'Open this link on your phone to connect it to Safini: $link\nIf it asks for a code, choose "I\'m a kid" and enter $code.',
      name: 'pairingShareText',
      desc: '',
      args: [link, code],
    );
  }

  /// `Edit my profile`
  String get editMyProfile {
    return Intl.message(
      'Edit my profile',
      name: 'editMyProfile',
      desc: '',
      args: [],
    );
  }

  /// `Remove from family`
  String get removeFromFamily {
    return Intl.message(
      'Remove from family',
      name: 'removeFromFamily',
      desc: '',
      args: [],
    );
  }

  /// `Edit {name}`
  String editName(Object name) {
    return Intl.message('Edit $name', name: 'editName', desc: '', args: [name]);
  }

  /// `Copy code`
  String get copyCode {
    return Intl.message('Copy code', name: 'copyCode', desc: '', args: []);
  }

  /// `Code copied`
  String get codeCopied {
    return Intl.message('Code copied', name: 'codeCopied', desc: '', args: []);
  }

  /// `Not set`
  String get notSet {
    return Intl.message('Not set', name: 'notSet', desc: '', args: []);
  }

  /// `{age, plural, =1{1 year old} other{{age} years old}}`
  String yearsOld(num age) {
    return Intl.plural(
      age,
      one: '1 year old',
      other: '$age years old',
      name: 'yearsOld',
      desc: '',
      args: [age],
    );
  }

  /// `Create an invite code`
  String get createAnInviteCode {
    return Intl.message(
      'Create an invite code',
      name: 'createAnInviteCode',
      desc: '',
      args: [],
    );
  }

  /// `Re-connect with a code`
  String get reconnectWithCode {
    return Intl.message(
      'Re-connect with a code',
      name: 'reconnectWithCode',
      desc: '',
      args: [],
    );
  }

  /// `Done`
  String get doneAction {
    return Intl.message('Done', name: 'doneAction', desc: '', args: []);
  }

  /// `Account`
  String get sectionAccount {
    return Intl.message('Account', name: 'sectionAccount', desc: '', args: []);
  }

  /// `App`
  String get sectionApp {
    return Intl.message('App', name: 'sectionApp', desc: '', args: []);
  }

  /// `Alerts`
  String get sectionAlerts {
    return Intl.message('Alerts', name: 'sectionAlerts', desc: '', args: []);
  }

  /// `New submissions`
  String get alertSubmissionsTitle {
    return Intl.message(
      'New submissions',
      name: 'alertSubmissionsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Push as soon as a task is sent`
  String get alertSubmissionsSubtitle {
    return Intl.message(
      'Push as soon as a task is sent',
      name: 'alertSubmissionsSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Limit reached`
  String get alertLimitsTitle {
    return Intl.message(
      'Limit reached',
      name: 'alertLimitsTitle',
      desc: '',
      args: [],
    );
  }

  /// `When a kid runs out of time`
  String get alertLimitsSubtitle {
    return Intl.message(
      'When a kid runs out of time',
      name: 'alertLimitsSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Daily and weekly summary`
  String get alertDigestTitle {
    return Intl.message(
      'Daily and weekly summary',
      name: 'alertDigestTitle',
      desc: '',
      args: [],
    );
  }

  /// `Every evening, and the whole week on Sunday`
  String get alertDigestSubtitle {
    return Intl.message(
      'Every evening, and the whole week on Sunday',
      name: 'alertDigestSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Alerts about protection on a kid's phone are always on.`
  String get alertsAlwaysOn {
    return Intl.message(
      'Alerts about protection on a kid\'s phone are always on.',
      name: 'alertsAlwaysOn',
      desc: '',
      args: [],
    );
  }

  /// `Notifications are off for Safini`
  String get notificationsOffTitle {
    return Intl.message(
      'Notifications are off for Safini',
      name: 'notificationsOffTitle',
      desc: '',
      args: [],
    );
  }

  /// `Turn them on in the phone's settings to get these alerts.`
  String get notificationsOffBody {
    return Intl.message(
      'Turn them on in the phone\'s settings to get these alerts.',
      name: 'notificationsOffBody',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't save that. Check the connection and try again.`
  String get alertSaveFailed {
    return Intl.message(
      'Couldn\'t save that. Check the connection and try again.',
      name: 'alertSaveFailed',
      desc: '',
      args: [],
    );
  }

  /// `Who are we setting up?`
  String get whoAreWeSettingUp {
    return Intl.message(
      'Who are we setting up?',
      name: 'whoAreWeSettingUp',
      desc: '',
      args: [],
    );
  }

  /// `Step 1 of 2 - you can add more kids later.`
  String get step1of2 {
    return Intl.message(
      'Step 1 of 2 - you can add more kids later.',
      name: 'step1of2',
      desc: '',
      args: [],
    );
  }

  /// `Step 2 of 2 - the code works for 24 hours.`
  String get step2of2 {
    return Intl.message(
      'Step 2 of 2 - the code works for 24 hours.',
      name: 'step2of2',
      desc: '',
      args: [],
    );
  }

  /// `{name}'s code is ready`
  String codeIsReady(Object name) {
    return Intl.message(
      '$name\'s code is ready',
      name: 'codeIsReady',
      desc: '',
      args: [name],
    );
  }

  /// `Install Safini on {name}'s phone`
  String pairStepInstall(Object name) {
    return Intl.message(
      'Install Safini on $name\'s phone',
      name: 'pairStepInstall',
      desc: '',
      args: [name],
    );
  }

  /// `Tap "I'm a kid" and type the code`
  String get pairStepTap {
    return Intl.message(
      'Tap "I\'m a kid" and type the code',
      name: 'pairStepTap',
      desc: '',
      args: [],
    );
  }

  /// `Allow screen time access when asked`
  String get pairStepAllow {
    return Intl.message(
      'Allow screen time access when asked',
      name: 'pairStepAllow',
      desc: '',
      args: [],
    );
  }

  /// `Waiting for {name}'s phone…`
  String waitingForPhone(Object name) {
    return Intl.message(
      'Waiting for $name\'s phone…',
      name: 'waitingForPhone',
      desc: '',
      args: [name],
    );
  }

  /// `Go to my family`
  String get goToMyFamily {
    return Intl.message(
      'Go to my family',
      name: 'goToMyFamily',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get continueAction {
    return Intl.message('Continue', name: 'continueAction', desc: '', args: []);
  }

  /// `Details`
  String get detailsSection {
    return Intl.message('Details', name: 'detailsSection', desc: '', args: []);
  }

  /// `Type the code from your parent`
  String get typeCodeFromParent {
    return Intl.message(
      'Type the code from your parent',
      name: 'typeCodeFromParent',
      desc: '',
      args: [],
    );
  }

  /// `Type the code from the other parent`
  String get typeCodeFromOtherParent {
    return Intl.message(
      'Type the code from the other parent',
      name: 'typeCodeFromOtherParent',
      desc: '',
      args: [],
    );
  }

  /// `No code? Ask your parent to open Safini, then My family.`
  String get noCodeAskParent {
    return Intl.message(
      'No code? Ask your parent to open Safini, then My family.',
      name: 'noCodeAskParent',
      desc: '',
      args: [],
    );
  }

  /// `No code? Ask them to open Safini, then My family.`
  String get noCodeAskThem {
    return Intl.message(
      'No code? Ask them to open Safini, then My family.',
      name: 'noCodeAskThem',
      desc: '',
      args: [],
    );
  }

  /// `Name it something the whole family recognises. You can invite people once it exists.`
  String get nameYourFamily {
    return Intl.message(
      'Name it something the whole family recognises. You can invite people once it exists.',
      name: 'nameYourFamily',
      desc: '',
      args: [],
    );
  }

  /// `Family`
  String get familyLabel {
    return Intl.message('Family', name: 'familyLabel', desc: '', args: []);
  }

  /// `Start a family space and invite others`
  String get createFamilySubtitle {
    return Intl.message(
      'Start a family space and invite others',
      name: 'createFamilySubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Use an invite code from the other parent`
  String get joinFamilySubtitle {
    return Intl.message(
      'Use an invite code from the other parent',
      name: 'joinFamilySubtitle',
      desc: '',
      args: [],
    );
  }

  /// `All tasks`
  String get allTasks {
    return Intl.message('All tasks', name: 'allTasks', desc: '', args: []);
  }

  /// `Do this next`
  String get doThisNext {
    return Intl.message('Do this next', name: 'doThisNext', desc: '', args: []);
  }

  /// `Nothing left`
  String get nothingLeft {
    return Intl.message(
      'Nothing left',
      name: 'nothingLeft',
      desc: '',
      args: [],
    );
  }

  /// `Buy more time`
  String get buyMoreTime {
    return Intl.message(
      'Buy more time',
      name: 'buyMoreTime',
      desc: '',
      args: [],
    );
  }

  /// `of {total}`
  String ofTotal(Object total) {
    return Intl.message('of $total', name: 'ofTotal', desc: '', args: [total]);
  }

  /// `{tasks} · {coins}`
  String tasksLeftCoinsOnTable(Object tasks, Object coins) {
    return Intl.message(
      '$tasks · $coins',
      name: 'tasksLeftCoinsOnTable',
      desc: '',
      args: [tasks, coins],
    );
  }

  /// `Everything is with your parent`
  String get everythingIsWithParent {
    return Intl.message(
      'Everything is with your parent',
      name: 'everythingIsWithParent',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =1{1-day streak} other{{count}-day streak}}`
  String nDayStreak(num count) {
    return Intl.plural(
      count,
      one: '1-day streak',
      other: '$count-day streak',
      name: 'nDayStreak',
      desc: '',
      args: [count],
    );
  }

  /// `Hold to mark it done`
  String get holdToMarkDone {
    return Intl.message(
      'Hold to mark it done',
      name: 'holdToMarkDone',
      desc: '',
      args: [],
    );
  }

  /// `Mark it done`
  String get markItDone {
    return Intl.message('Mark it done', name: 'markItDone', desc: '', args: []);
  }

  /// `Keep holding…`
  String get keepHolding {
    return Intl.message(
      'Keep holding…',
      name: 'keepHolding',
      desc: '',
      args: [],
    );
  }

  /// `Everything's sent`
  String get everythingSent {
    return Intl.message(
      'Everything\'s sent',
      name: 'everythingSent',
      desc: '',
      args: [],
    );
  }

  /// `All done today`
  String get allDoneToday {
    return Intl.message(
      'All done today',
      name: 'allDoneToday',
      desc:
          'Child Today hero headline when every task for the day is approved.',
      args: [],
    );
  }

  /// `Every task is approved and the coins are in your wallet.`
  String get allDoneTodayBody {
    return Intl.message(
      'Every task is approved and the coins are in your wallet.',
      name: 'allDoneTodayBody',
      desc: 'Child Today card body when every task for the day is approved.',
      args: [],
    );
  }

  /// `Nothing for today`
  String get nothingForToday {
    return Intl.message(
      'Nothing for today',
      name: 'nothingForToday',
      desc: 'Child Today hero headline when the day has no tasks at all.',
      args: [],
    );
  }

  /// `No tasks yet. Enjoy the day.`
  String get nothingForTodayBody {
    return Intl.message(
      'No tasks yet. Enjoy the day.',
      name: 'nothingForTodayBody',
      desc: 'Child Today card body when the day has no tasks at all.',
      args: [],
    );
  }

  /// `No connection`
  String get todayOffline {
    return Intl.message(
      'No connection',
      name: 'todayOffline',
      desc:
          'Child Today headline and card title when today\'s tasks could not be loaded.',
      args: [],
    );
  }

  /// `Your tasks show up once you are online. Pull down to try again.`
  String get todayOfflineBody {
    return Intl.message(
      'Your tasks show up once you are online. Pull down to try again.',
      name: 'todayOfflineBody',
      desc: 'Child Today card body when today\'s tasks could not be loaded.',
      args: [],
    );
  }

  /// `Your parent reviews them next. Coins land after that.`
  String get parentReviewsNext {
    return Intl.message(
      'Your parent reviews them next. Coins land after that.',
      name: 'parentReviewsNext',
      desc: '',
      args: [],
    );
  }

  /// `{done} of {total} done today · {coins} coins waiting`
  String childTasksSubtitle(Object done, Object total, Object coins) {
    return Intl.message(
      '$done of $total done today · $coins coins waiting',
      name: 'childTasksSubtitle',
      desc: '',
      args: [done, total, coins],
    );
  }

  /// `Nothing here yet`
  String get nothingHereYet {
    return Intl.message(
      'Nothing here yet',
      name: 'nothingHereYet',
      desc: '',
      args: [],
    );
  }

  /// `Ask for something new and your parent can add it to the store.`
  String get askForSomethingNew {
    return Intl.message(
      'Ask for something new and your parent can add it to the store.',
      name: 'askForSomethingNew',
      desc: '',
      args: [],
    );
  }

  /// `Yours`
  String get yoursLabel {
    return Intl.message('Yours', name: 'yoursLabel', desc: '', args: []);
  }

  /// `{count} to go`
  String toGo(Object count) {
    return Intl.message('$count to go', name: 'toGo', desc: '', args: [count]);
  }

  /// `Nothing in the store yet.`
  String get nothingInStore {
    return Intl.message(
      'Nothing in the store yet.',
      name: 'nothingInStore',
      desc: '',
      args: [],
    );
  }

  /// `App time`
  String get storeAppTimeTab {
    return Intl.message(
      'App time',
      name: 'storeAppTimeTab',
      desc: '',
      args: [],
    );
  }

  /// `Avatar`
  String get storeAvatarTab {
    return Intl.message('Avatar', name: 'storeAvatarTab', desc: '', args: []);
  }

  /// `{app} · {minutes} min`
  String appTimeItem(Object app, Object minutes) {
    return Intl.message(
      '$app · $minutes min',
      name: 'appTimeItem',
      desc: '',
      args: [app, minutes],
    );
  }

  /// `{minutes} min`
  String appTimeMinutes(Object minutes) {
    return Intl.message(
      '$minutes min',
      name: 'appTimeMinutes',
      desc: '',
      args: [minutes],
    );
  }

  /// `Avatar item`
  String get avatarItem {
    return Intl.message('Avatar item', name: 'avatarItem', desc: '', args: []);
  }

  /// `{minutes} m left`
  String minutesLeftShort(Object minutes) {
    return Intl.message(
      '$minutes m left',
      name: 'minutesLeftShort',
      desc: '',
      args: [minutes],
    );
  }

  /// `Added straight away. Use it today, it expires at midnight.`
  String get rewardBlurbAppTime {
    return Intl.message(
      'Added straight away. Use it today, it expires at midnight.',
      name: 'rewardBlurbAppTime',
      desc: '',
      args: [],
    );
  }

  /// `Wear it on your avatar. Yours to keep.`
  String get rewardBlurbAvatar {
    return Intl.message(
      'Wear it on your avatar. Yours to keep.',
      name: 'rewardBlurbAvatar',
      desc: '',
      args: [],
    );
  }

  /// `Unlock now`
  String get askForThis {
    return Intl.message('Unlock now', name: 'askForThis', desc: '', args: []);
  }

  /// `Not yet`
  String get notYet {
    return Intl.message('Not yet', name: 'notYet', desc: '', args: []);
  }

  /// `{count, plural, =1{1 more coin needed} other{{count} more coins needed}}`
  String moreCoinsNeeded(num count) {
    return Intl.plural(
      count,
      one: '1 more coin needed',
      other: '$count more coins needed',
      name: 'moreCoinsNeeded',
      desc: '',
      args: [count],
    );
  }

  /// `This week`
  String get thisWeek {
    return Intl.message('This week', name: 'thisWeek', desc: '', args: []);
  }

  /// `Badges`
  String get badges {
    return Intl.message('Badges', name: 'badges', desc: '', args: []);
  }

  /// `Change avatar`
  String get changeAvatar {
    return Intl.message(
      'Change avatar',
      name: 'changeAvatar',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =1{1 task done} other{{count} tasks done}}`
  String badgeTasksDone(num count) {
    return Intl.plural(
      count,
      one: '1 task done',
      other: '$count tasks done',
      name: 'badgeTasksDone',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1{1 coin} other{{count} coins}}`
  String badgeCoins(num count) {
    return Intl.plural(
      count,
      one: '1 coin',
      other: '$count coins',
      name: 'badgeCoins',
      desc: '',
      args: [count],
    );
  }

  /// `{percent}% to the next level`
  String percentToNextLevel(Object percent) {
    return Intl.message(
      '$percent% to the next level',
      name: 'percentToNextLevel',
      desc: '',
      args: [percent],
    );
  }

  /// `Your avatar`
  String get yourAvatar {
    return Intl.message('Your avatar', name: 'yourAvatar', desc: '', args: []);
  }

  /// `Face`
  String get faceSection {
    return Intl.message('Face', name: 'faceSection', desc: '', args: []);
  }

  /// `Extras`
  String get extrasSection {
    return Intl.message('Extras', name: 'extrasSection', desc: '', args: []);
  }

  /// `Extras cost coins once. Nothing here changes your tasks.`
  String get extrasFootnote {
    return Intl.message(
      'Extras cost coins once. Nothing here changes your tasks.',
      name: 'extrasFootnote',
      desc: '',
      args: [],
    );
  }

  /// `On`
  String get wornLabel {
    return Intl.message('On', name: 'wornLabel', desc: '', args: []);
  }

  /// `Wear`
  String get wearLabel {
    return Intl.message('Wear', name: 'wearLabel', desc: '', args: []);
  }

  /// `Locked`
  String get lockedLabel {
    return Intl.message('Locked', name: 'lockedLabel', desc: '', args: []);
  }

  /// `Unlock once, keep forever`
  String get unlockOnceKeepForever {
    return Intl.message(
      'Unlock once, keep forever',
      name: 'unlockOnceKeepForever',
      desc: '',
      args: [],
    );
  }

  /// `Outfit`
  String get extraOutfit {
    return Intl.message('Outfit', name: 'extraOutfit', desc: '', args: []);
  }

  /// `Hair`
  String get extraHair {
    return Intl.message('Hair', name: 'extraHair', desc: '', args: []);
  }

  /// `Backpack`
  String get extraBackpack {
    return Intl.message('Backpack', name: 'extraBackpack', desc: '', args: []);
  }

  /// `Note from your parent`
  String get noteFromParent {
    return Intl.message(
      'Note from your parent',
      name: 'noteFromParent',
      desc: '',
      args: [],
    );
  }

  /// `Note`
  String get noteForParent {
    return Intl.message('Note', name: 'noteForParent', desc: '', args: []);
  }

  /// `Waiting for your parent to check it`
  String get waitingForParentCheck {
    return Intl.message(
      'Waiting for your parent to check it',
      name: 'waitingForParentCheck',
      desc: '',
      args: [],
    );
  }

  /// `Paid out. Nice one.`
  String get paidOutNice {
    return Intl.message(
      'Paid out. Nice one.',
      name: 'paidOutNice',
      desc: '',
      args: [],
    );
  }

  /// `Their note`
  String get theirNote {
    return Intl.message('Their note', name: 'theirNote', desc: '', args: []);
  }

  /// `Photo proof was asked for`
  String get photoProofAsked {
    return Intl.message(
      'Photo proof was asked for',
      name: 'photoProofAsked',
      desc: '',
      args: [],
    );
  }

  /// `Approve · pay {coins}`
  String approvePayCoins(Object coins) {
    return Intl.message(
      'Approve · pay $coins',
      name: 'approvePayCoins',
      desc: '',
      args: [coins],
    );
  }

  /// `Ask to redo`
  String get askToRedo {
    return Intl.message('Ask to redo', name: 'askToRedo', desc: '', args: []);
  }

  /// `{name} · worth {coins}`
  String worthCoins(Object name, Object coins) {
    return Intl.message(
      '$name · worth $coins',
      name: 'worthCoins',
      desc: '',
      args: [name, coins],
    );
  }

  /// `Done task`
  String get doneTaskSheetTitle {
    return Intl.message(
      'Done task',
      name: 'doneTaskSheetTitle',
      desc: '',
      args: [],
    );
  }

  /// `{name} · paid {coins}`
  String paidCoinsTo(Object name, Object coins) {
    return Intl.message(
      '$name · paid $coins',
      name: 'paidCoinsTo',
      desc: '',
      args: [name, coins],
    );
  }

  /// `Approved · {when}`
  String approvedWhen(Object when) {
    return Intl.message(
      'Approved · $when',
      name: 'approvedWhen',
      desc: '',
      args: [when],
    );
  }

  /// `Sent for approval`
  String get sentForApproval {
    return Intl.message(
      'Sent for approval',
      name: 'sentForApproval',
      desc: '',
      args: [],
    );
  }

  /// `Approved`
  String get approvedLabel {
    return Intl.message('Approved', name: 'approvedLabel', desc: '', args: []);
  }

  /// `Approved by {name}`
  String approvedBy(Object name) {
    return Intl.message(
      'Approved by $name',
      name: 'approvedBy',
      desc: '',
      args: [name],
    );
  }

  /// `Asked to redo`
  String get askedToRedoLabel {
    return Intl.message(
      'Asked to redo',
      name: 'askedToRedoLabel',
      desc: '',
      args: [],
    );
  }

  /// `Asked to redo by {name}`
  String askedToRedoBy(Object name) {
    return Intl.message(
      'Asked to redo by $name',
      name: 'askedToRedoBy',
      desc: '',
      args: [name],
    );
  }

  /// `What should they fix? Optional.`
  String get redoNoteHint {
    return Intl.message(
      'What should they fix? Optional.',
      name: 'redoNoteHint',
      desc: '',
      args: [],
    );
  }

  /// `View photo`
  String get viewPhoto {
    return Intl.message('View photo', name: 'viewPhoto', desc: '', args: []);
  }

  /// `Parent's note`
  String get parentsNote {
    return Intl.message(
      'Parent\'s note',
      name: 'parentsNote',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't load the photo`
  String get proofPhotoFailed {
    return Intl.message(
      'Couldn\'t load the photo',
      name: 'proofPhotoFailed',
      desc: '',
      args: [],
    );
  }

  /// `Nothing was sent with this task`
  String get nothingSentWithTask {
    return Intl.message(
      'Nothing was sent with this task',
      name: 'nothingSentWithTask',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get catHome {
    return Intl.message('Home', name: 'catHome', desc: '', args: []);
  }

  /// `School`
  String get catSchool {
    return Intl.message('School', name: 'catSchool', desc: '', args: []);
  }

  /// `Health`
  String get catHealth {
    return Intl.message('Health', name: 'catHealth', desc: '', args: []);
  }

  /// `Outdoor`
  String get catOutdoor {
    return Intl.message('Outdoor', name: 'catOutdoor', desc: '', args: []);
  }

  /// `Who`
  String get whoSection {
    return Intl.message('Who', name: 'whoSection', desc: '', args: []);
  }

  /// `Icon`
  String get iconSection {
    return Intl.message('Icon', name: 'iconSection', desc: '', args: []);
  }

  /// `Task`
  String get taskFieldLabel {
    return Intl.message('Task', name: 'taskFieldLabel', desc: '', args: []);
  }

  /// `Details`
  String get detailsFieldLabel {
    return Intl.message(
      'Details',
      name: 'detailsFieldLabel',
      desc: '',
      args: [],
    );
  }

  /// `Reward`
  String get rewardFieldLabel {
    return Intl.message('Reward', name: 'rewardFieldLabel', desc: '', args: []);
  }

  /// `Needs photo proof`
  String get needsPhotoProof {
    return Intl.message(
      'Needs photo proof',
      name: 'needsPhotoProof',
      desc: '',
      args: [],
    );
  }

  /// `Water the plants`
  String get taskTitleHint {
    return Intl.message(
      'Water the plants',
      name: 'taskTitleHint',
      desc: '',
      args: [],
    );
  }

  /// `What counts as done? Optional.`
  String get taskDetailsHint {
    return Intl.message(
      'What counts as done? Optional.',
      name: 'taskDetailsHint',
      desc: '',
      args: [],
    );
  }

  /// `Add to {name}'s list`
  String addToList(Object name) {
    return Intl.message(
      'Add to $name\'s list',
      name: 'addToList',
      desc: '',
      args: [name],
    );
  }

  /// `Add for everyone`
  String get addToEveryonesList {
    return Intl.message(
      'Add for everyone',
      name: 'addToEveryonesList',
      desc: '',
      args: [],
    );
  }

  /// `Limit this app`
  String get limitThisApp {
    return Intl.message(
      'Limit this app',
      name: 'limitThisApp',
      desc: '',
      args: [],
    );
  }

  /// `Off means it is always allowed`
  String get offMeansAlwaysAllowed {
    return Intl.message(
      'Off means it is always allowed',
      name: 'offMeansAlwaysAllowed',
      desc: '',
      args: [],
    );
  }

  /// `{time} today`
  String usedTodayShort(Object time) {
    return Intl.message(
      '$time today',
      name: 'usedTodayShort',
      desc: '',
      args: [time],
    );
  }

  /// `Save for {name}`
  String saveForName(Object name) {
    return Intl.message(
      'Save for $name',
      name: 'saveForName',
      desc: '',
      args: [name],
    );
  }

  /// `Saved for {name}`
  String savedForName(Object name) {
    return Intl.message(
      'Saved for $name',
      name: 'savedForName',
      desc: '',
      args: [name],
    );
  }

  /// `Every app is already set up`
  String get everyAppSetUp {
    return Intl.message(
      'Every app is already set up',
      name: 'everyAppSetUp',
      desc: '',
      args: [],
    );
  }

  /// `Open one from the list to change its limit.`
  String get openOneFromList {
    return Intl.message(
      'Open one from the list to change its limit.',
      name: 'openOneFromList',
      desc: '',
      args: [],
    );
  }

  /// `Add app`
  String get addAppAction {
    return Intl.message('Add app', name: 'addAppAction', desc: '', args: []);
  }

  /// `Costs`
  String get costsLabel {
    return Intl.message('Costs', name: 'costsLabel', desc: '', args: []);
  }

  /// `Buys`
  String get buysLabel {
    return Intl.message('Buys', name: 'buysLabel', desc: '', args: []);
  }

  /// `The child can spend {cost} coins to unlock {time} beyond the daily limit.`
  String redeemExplainer(Object cost, Object time) {
    return Intl.message(
      'The child can spend $cost coins to unlock $time beyond the daily limit.',
      name: 'redeemExplainer',
      desc: '',
      args: [cost, time],
    );
  }

  /// `No limit`
  String get noLimitLabel {
    return Intl.message('No limit', name: 'noLimitLabel', desc: '', args: []);
  }

  /// `Try again`
  String get tryAgain {
    return Intl.message('Try again', name: 'tryAgain', desc: '', args: []);
  }

  /// `Something went wrong. Please try again.`
  String get genericErrorRetry {
    return Intl.message(
      'Something went wrong. Please try again.',
      name: 'genericErrorRetry',
      desc: '',
      args: [],
    );
  }

  /// `Your name`
  String get yourName {
    return Intl.message('Your name', name: 'yourName', desc: '', args: []);
  }

  /// `Amir`
  String get nameHintExample {
    return Intl.message('Amir', name: 'nameHintExample', desc: '', args: []);
  }

  /// `{name} (you)`
  String youSuffix(Object name) {
    return Intl.message(
      '$name (you)',
      name: 'youSuffix',
      desc: '',
      args: [name],
    );
  }

  /// `This parent`
  String get displayNameFallback {
    return Intl.message(
      'This parent',
      name: 'displayNameFallback',
      desc: '',
      args: [],
    );
  }

  /// `They install Safini, sign in, then enter this code.`
  String get inviteAParentBody {
    return Intl.message(
      'They install Safini, sign in, then enter this code.',
      name: 'inviteAParentBody',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get catAll {
    return Intl.message('All', name: 'catAll', desc: '', args: []);
  }

  /// `Learn`
  String get catLearn {
    return Intl.message('Learn', name: 'catLearn', desc: '', args: []);
  }

  /// `Fitness`
  String get catFitness {
    return Intl.message('Fitness', name: 'catFitness', desc: '', args: []);
  }

  /// `Logic`
  String get catLogic {
    return Intl.message('Logic', name: 'catLogic', desc: '', args: []);
  }

  /// `h`
  String get unitHour {
    return Intl.message('h', name: 'unitHour', desc: '', args: []);
  }

  /// `m`
  String get unitMinute {
    return Intl.message('m', name: 'unitMinute', desc: '', args: []);
  }

  /// `Other`
  String get catOther {
    return Intl.message('Other', name: 'catOther', desc: '', args: []);
  }

  /// `Repeat`
  String get repeatLabel {
    return Intl.message('Repeat', name: 'repeatLabel', desc: '', args: []);
  }

  /// `Once`
  String get repeatOnce {
    return Intl.message('Once', name: 'repeatOnce', desc: '', args: []);
  }

  /// `Every day`
  String get repeatDaily {
    return Intl.message('Every day', name: 'repeatDaily', desc: '', args: []);
  }

  /// `Some days`
  String get repeatWeekly {
    return Intl.message('Some days', name: 'repeatWeekly', desc: '', args: []);
  }

  /// `Daily`
  String get repeatDailyShort {
    return Intl.message('Daily', name: 'repeatDailyShort', desc: '', args: []);
  }

  /// `Weekly`
  String get repeatWeeklyShort {
    return Intl.message(
      'Weekly',
      name: 'repeatWeeklyShort',
      desc: '',
      args: [],
    );
  }

  /// `Mon`
  String get weekdayMon {
    return Intl.message('Mon', name: 'weekdayMon', desc: '', args: []);
  }

  /// `Tue`
  String get weekdayTue {
    return Intl.message('Tue', name: 'weekdayTue', desc: '', args: []);
  }

  /// `Wed`
  String get weekdayWed {
    return Intl.message('Wed', name: 'weekdayWed', desc: '', args: []);
  }

  /// `Thu`
  String get weekdayThu {
    return Intl.message('Thu', name: 'weekdayThu', desc: '', args: []);
  }

  /// `Fri`
  String get weekdayFri {
    return Intl.message('Fri', name: 'weekdayFri', desc: '', args: []);
  }

  /// `Sat`
  String get weekdaySat {
    return Intl.message('Sat', name: 'weekdaySat', desc: '', args: []);
  }

  /// `Sun`
  String get weekdaySun {
    return Intl.message('Sun', name: 'weekdaySun', desc: '', args: []);
  }

  /// `Pick at least one day.`
  String get pickAtLeastOneDay {
    return Intl.message(
      'Pick at least one day.',
      name: 'pickAtLeastOneDay',
      desc: '',
      args: [],
    );
  }

  /// `Today`
  String get dateToday {
    return Intl.message('Today', name: 'dateToday', desc: '', args: []);
  }

  /// `Tomorrow`
  String get dateTomorrow {
    return Intl.message('Tomorrow', name: 'dateTomorrow', desc: '', args: []);
  }

  /// `Yesterday`
  String get dateYesterday {
    return Intl.message('Yesterday', name: 'dateYesterday', desc: '', args: []);
  }

  /// `Can buy extra time`
  String get canBuyExtraTime {
    return Intl.message(
      'Can buy extra time',
      name: 'canBuyExtraTime',
      desc: '',
      args: [],
    );
  }

  /// `Off means the daily limit is final`
  String get canBuyExtraTimeHint {
    return Intl.message(
      'Off means the daily limit is final',
      name: 'canBuyExtraTimeHint',
      desc: '',
      args: [],
    );
  }

  /// `No free time`
  String get noFreeTime {
    return Intl.message('No free time', name: 'noFreeTime', desc: '', args: []);
  }

  /// `Price`
  String get priceLabel {
    return Intl.message('Price', name: 'priceLabel', desc: '', args: []);
  }

  /// `Use it today, it expires at midnight.`
  String get expiresTonight {
    return Intl.message(
      'Use it today, it expires at midnight.',
      name: 'expiresTonight',
      desc: '',
      args: [],
    );
  }

  /// `{minutes} m left today`
  String minutesLeftToday(Object minutes) {
    return Intl.message(
      '$minutes m left today',
      name: 'minutesLeftToday',
      desc: '',
      args: [minutes],
    );
  }

  /// `Daily screen time`
  String get screenTimeCap {
    return Intl.message(
      'Daily screen time',
      name: 'screenTimeCap',
      desc: '',
      args: [],
    );
  }

  /// `Across every controlled app. Off means per-app limits only.`
  String get screenTimeCapHint {
    return Intl.message(
      'Across every controlled app. Off means per-app limits only.',
      name: 'screenTimeCapHint',
      desc: '',
      args: [],
    );
  }

  /// `No overall cap`
  String get noScreenTimeCap {
    return Intl.message(
      'No overall cap',
      name: 'noScreenTimeCap',
      desc: '',
      args: [],
    );
  }

  /// `Add a photo`
  String get addPhoto {
    return Intl.message('Add a photo', name: 'addPhoto', desc: '', args: []);
  }

  /// `Retake`
  String get retakePhoto {
    return Intl.message('Retake', name: 'retakePhoto', desc: '', args: []);
  }

  /// `Could not upload the photo. Try again.`
  String get photoUploadFailed {
    return Intl.message(
      'Could not upload the photo. Try again.',
      name: 'photoUploadFailed',
      desc: '',
      args: [],
    );
  }

  /// `This task needs a photo.`
  String get photoRequired {
    return Intl.message(
      'This task needs a photo.',
      name: 'photoRequired',
      desc: '',
      args: [],
    );
  }

  /// `Record a voice instruction`
  String get recordVoiceInstruction {
    return Intl.message(
      'Record a voice instruction',
      name: 'recordVoiceInstruction',
      desc: '',
      args: [],
    );
  }

  /// `Recording`
  String get recordingVoice {
    return Intl.message(
      'Recording',
      name: 'recordingVoice',
      desc: '',
      args: [],
    );
  }

  /// `{seconds}s left`
  String voiceSecondsLeft(int seconds) {
    return Intl.message(
      '${seconds}s left',
      name: 'voiceSecondsLeft',
      desc: '',
      args: [seconds],
    );
  }

  /// `Stop`
  String get stopRecording {
    return Intl.message('Stop', name: 'stopRecording', desc: '', args: []);
  }

  /// `Play`
  String get playVoice {
    return Intl.message('Play', name: 'playVoice', desc: '', args: []);
  }

  /// `Pause`
  String get pauseVoice {
    return Intl.message('Pause', name: 'pauseVoice', desc: '', args: []);
  }

  /// `Re-record`
  String get rerecordVoice {
    return Intl.message('Re-record', name: 'rerecordVoice', desc: '', args: []);
  }

  /// `Remove`
  String get removeVoice {
    return Intl.message('Remove', name: 'removeVoice', desc: '', args: []);
  }

  /// `Microphone is off. Turn it on in Settings to record a voice instruction.`
  String get micPermissionDenied {
    return Intl.message(
      'Microphone is off. Turn it on in Settings to record a voice instruction.',
      name: 'micPermissionDenied',
      desc: '',
      args: [],
    );
  }

  /// `Could not attach the voice note. Try again.`
  String get voiceAttachFailed {
    return Intl.message(
      'Could not attach the voice note. Try again.',
      name: 'voiceAttachFailed',
      desc: '',
      args: [],
    );
  }

  /// `Could not play the voice note.`
  String get voicePlaybackFailed {
    return Intl.message(
      'Could not play the voice note.',
      name: 'voicePlaybackFailed',
      desc: '',
      args: [],
    );
  }

  /// `Voice from your parent`
  String get parentVoiceInstruction {
    return Intl.message(
      'Voice from your parent',
      name: 'parentVoiceInstruction',
      desc: '',
      args: [],
    );
  }

  /// `Voice instruction`
  String get voiceInstructionLabel {
    return Intl.message(
      'Voice instruction',
      name: 'voiceInstructionLabel',
      desc: '',
      args: [],
    );
  }

  /// `Take a photo`
  String get takePhoto {
    return Intl.message('Take a photo', name: 'takePhoto', desc: '', args: []);
  }

  /// `Choose from library`
  String get chooseFromLibrary {
    return Intl.message(
      'Choose from library',
      name: 'chooseFromLibrary',
      desc: '',
      args: [],
    );
  }

  /// `Minutes per purchase`
  String get minutesPerPurchase {
    return Intl.message(
      'Minutes per purchase',
      name: 'minutesPerPurchase',
      desc: '',
      args: [],
    );
  }

  /// `Pause this app, including purchased time.`
  String get manualBlockHint {
    return Intl.message(
      'Pause this app, including purchased time.',
      name: 'manualBlockHint',
      desc: '',
      args: [],
    );
  }

  /// `App limits are running`
  String get enforcementActive {
    return Intl.message(
      'App limits are running',
      name: 'enforcementActive',
      desc: '',
      args: [],
    );
  }

  /// `Could not check protection. Tap to retry.`
  String get enforcementUnknown {
    return Intl.message(
      'Could not check protection. Tap to retry.',
      name: 'enforcementUnknown',
      desc: '',
      args: [],
    );
  }

  /// `Child device is offline or has stopped reporting. Check the phone.`
  String get enforcementOffline {
    return Intl.message(
      'Child device is offline or has stopped reporting. Check the phone.',
      name: 'enforcementOffline',
      desc: '',
      args: [],
    );
  }

  /// `App limits need attention on the child’s phone.`
  String get enforcementAttention {
    return Intl.message(
      'App limits need attention on the child’s phone.',
      name: 'enforcementAttention',
      desc: '',
      args: [],
    );
  }

  /// `Set up app limits on your child’s phone.`
  String get enforcementNotConfigured {
    return Intl.message(
      'Set up app limits on your child’s phone.',
      name: 'enforcementNotConfigured',
      desc: '',
      args: [],
    );
  }

  /// `Usage Access`
  String get limitsUsageAccess {
    return Intl.message(
      'Usage Access',
      name: 'limitsUsageAccess',
      desc: '',
      args: [],
    );
  }

  /// `Display over other apps`
  String get limitsOverlayAccess {
    return Intl.message(
      'Display over other apps',
      name: 'limitsOverlayAccess',
      desc: '',
      args: [],
    );
  }

  /// `Prevent uninstall`
  String get limitsDeviceAdmin {
    return Intl.message(
      'Prevent uninstall',
      name: 'limitsDeviceAdmin',
      desc: '',
      args: [],
    );
  }

  /// `Keeps app limits from being deleted; a parent is told if it’s turned off.`
  String get limitsDeviceAdminHint {
    return Intl.message(
      'Keeps app limits from being deleted; a parent is told if it’s turned off.',
      name: 'limitsDeviceAdminHint',
      desc: '',
      args: [],
    );
  }

  /// `Battery settings`
  String get limitsBattery {
    return Intl.message(
      'Battery settings',
      name: 'limitsBattery',
      desc: '',
      args: [],
    );
  }

  /// `On Samsung, allow unrestricted battery use. On Xiaomi, also enable autostart. Keep Safini out of sleeping-app lists.`
  String get limitsBatteryHint {
    return Intl.message(
      'On Samsung, allow unrestricted battery use. On Xiaomi, also enable autostart. Keep Safini out of sleeping-app lists.',
      name: 'limitsBatteryHint',
      desc: '',
      args: [],
    );
  }

  /// `Check and connect`
  String get limitsRetry {
    return Intl.message(
      'Check and connect',
      name: 'limitsRetry',
      desc: '',
      args: [],
    );
  }

  /// `Could not connect app limits. Check the connection and try again.`
  String get limitsSetupError {
    return Intl.message(
      'Could not connect app limits. Check the connection and try again.',
      name: 'limitsSetupError',
      desc: '',
      args: [],
    );
  }

  /// `Block completely`
  String get blockCompletely {
    return Intl.message(
      'Block completely',
      name: 'blockCompletely',
      desc: '',
      args: [],
    );
  }

  /// `Add a limit`
  String get addLimitAction {
    return Intl.message(
      'Add a limit',
      name: 'addLimitAction',
      desc: '',
      args: [],
    );
  }

  /// `Remove limit`
  String get removeLimit {
    return Intl.message(
      'Remove limit',
      name: 'removeLimit',
      desc: '',
      args: [],
    );
  }

  /// `Block`
  String get blockSegment {
    return Intl.message('Block', name: 'blockSegment', desc: '', args: []);
  }

  /// `Not used in the last 7 days`
  String get notUsedLastSevenDays {
    return Intl.message(
      'Not used in the last 7 days',
      name: 'notUsedLastSevenDays',
      desc: '',
      args: [],
    );
  }

  /// `Set up Screen Time`
  String get iosScreenTimeSetup {
    return Intl.message(
      'Set up Screen Time',
      name: 'iosScreenTimeSetup',
      desc: '',
      args: [],
    );
  }

  /// `Allow Screen Time on this iPhone or iPad and confirm Apple’s authorization prompt. Apple Family Sharing is not required. The device user can revoke access or remove Safini.`
  String get iosScreenTimeFamily {
    return Intl.message(
      'Allow Screen Time on this iPhone or iPad and confirm Apple’s authorization prompt. Apple Family Sharing is not required. The device user can revoke access or remove Safini.',
      name: 'iosScreenTimeFamily',
      desc: '',
      args: [],
    );
  }

  /// `Usage reports stay on this device. Safini syncs rules and protection status, not your app usage history.`
  String get iosScreenTimePrivacy {
    return Intl.message(
      'Usage reports stay on this device. Safini syncs rules and protection status, not your app usage history.',
      name: 'iosScreenTimePrivacy',
      desc: '',
      args: [],
    );
  }

  /// `Allow Screen Time`
  String get iosScreenTimeAllow {
    return Intl.message(
      'Allow Screen Time',
      name: 'iosScreenTimeAllow',
      desc: '',
      args: [],
    );
  }

  /// `For each rule, choose its matching app in Apple’s picker. Select exactly one app, not a category. To change a saved link, revoke Safini’s Screen Time access in Settings, then authorize again.`
  String get iosScreenTimeChoose {
    return Intl.message(
      'For each rule, choose its matching app in Apple’s picker. Select exactly one app, not a category. To change a saved link, revoke Safini’s Screen Time access in Settings, then authorize again.',
      name: 'iosScreenTimeChoose',
      desc: '',
      args: [],
    );
  }

  /// `Linked on this device`
  String get iosScreenTimeLinked {
    return Intl.message(
      'Linked on this device',
      name: 'iosScreenTimeLinked',
      desc: '',
      args: [],
    );
  }

  /// `Choose the matching app`
  String get iosScreenTimeSelect {
    return Intl.message(
      'Choose the matching app',
      name: 'iosScreenTimeSelect',
      desc: '',
      args: [],
    );
  }

  /// `Your parent can add app rules in Limits.`
  String get iosScreenTimeNoRules {
    return Intl.message(
      'Your parent can add app rules in Limits.',
      name: 'iosScreenTimeNoRules',
      desc: '',
      args: [],
    );
  }

  /// `7 days`
  String get iosScreenTimeWeek {
    return Intl.message(
      '7 days',
      name: 'iosScreenTimeWeek',
      desc: '',
      args: [],
    );
  }

  /// `Done`
  String get iosScreenTimeDone {
    return Intl.message('Done', name: 'iosScreenTimeDone', desc: '', args: []);
  }

  /// `View activity report`
  String get iosScreenTimeReport {
    return Intl.message(
      'View activity report',
      name: 'iosScreenTimeReport',
      desc: '',
      args: [],
    );
  }

  /// `Open Safini on this device to receive new parent rules. Saved limits continue while Safini is closed. Earned minutes expire at the family’s midnight; limits apply to this device.`
  String get iosScreenTimeSyncHint {
    return Intl.message(
      'Open Safini on this device to receive new parent rules. Saved limits continue while Safini is closed. Earned minutes expire at the family’s midnight; limits apply to this device.',
      name: 'iosScreenTimeSyncHint',
      desc: '',
      args: [],
    );
  }

  /// `Share app time with my parents`
  String get iosUsageSharingTitle {
    return Intl.message(
      'Share app time with my parents',
      name: 'iosUsageSharingTitle',
      desc: '',
      args: [],
    );
  }

  /// `Your parents see about how long you use the apps that have limits. Turn it off any time and what was shared is deleted.`
  String get iosUsageSharingBody {
    return Intl.message(
      'Your parents see about how long you use the apps that have limits. Turn it off any time and what was shared is deleted.',
      name: 'iosUsageSharingBody',
      desc: '',
      args: [],
    );
  }

  /// `Could not update Screen Time. Check your connection and permissions, then retry. Saved limits remain in effect.`
  String get iosScreenTimeRetry {
    return Intl.message(
      'Could not update Screen Time. Check your connection and permissions, then retry. Saved limits remain in effect.',
      name: 'iosScreenTimeRetry',
      desc: '',
      args: [],
    );
  }

  /// `Sync rules and status`
  String get iosScreenTimeSync {
    return Intl.message(
      'Sync rules and status',
      name: 'iosScreenTimeSync',
      desc: '',
      args: [],
    );
  }

  /// `iOS Screen Time · last reported status`
  String get iosScreenTimeParent {
    return Intl.message(
      'iOS Screen Time · last reported status',
      name: 'iosScreenTimeParent',
      desc: '',
      args: [],
    );
  }

  /// `Monitoring configured`
  String get iosScreenTimeOn {
    return Intl.message(
      'Monitoring configured',
      name: 'iosScreenTimeOn',
      desc: '',
      args: [],
    );
  }

  /// `Setup needs attention`
  String get iosScreenTimeOff {
    return Intl.message(
      'Setup needs attention',
      name: 'iosScreenTimeOff',
      desc: '',
      args: [],
    );
  }

  /// `View actual usage in Screen Time on the child’s device.`
  String get iosScreenTimeLocalUsage {
    return Intl.message(
      'View actual usage in Screen Time on the child’s device.',
      name: 'iosScreenTimeLocalUsage',
      desc: '',
      args: [],
    );
  }

  /// `Usage on the child’s device`
  String get iosScreenTimeLocalUsageShort {
    return Intl.message(
      'Usage on the child’s device',
      name: 'iosScreenTimeLocalUsageShort',
      desc: '',
      args: [],
    );
  }

  /// `Screen Time is restricted on this device. A parent or a device management profile has turned it off.`
  String get iosScreenTimeErrorRestricted {
    return Intl.message(
      'Screen Time is restricted on this device. A parent or a device management profile has turned it off.',
      name: 'iosScreenTimeErrorRestricted',
      desc: '',
      args: [],
    );
  }

  /// `Screen Time is unavailable on this device. Turn Screen Time on in Settings, then try again.`
  String get iosScreenTimeErrorUnavailable {
    return Intl.message(
      'Screen Time is unavailable on this device. Turn Screen Time on in Settings, then try again.',
      name: 'iosScreenTimeErrorUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `This Apple Account cannot grant Screen Time access. Check the Apple Account and Screen Time settings on this device, then try again.`
  String get iosScreenTimeErrorInvalidAccount {
    return Intl.message(
      'This Apple Account cannot grant Screen Time access. Check the Apple Account and Screen Time settings on this device, then try again.',
      name: 'iosScreenTimeErrorInvalidAccount',
      desc: '',
      args: [],
    );
  }

  /// `Screen Time access was cancelled.`
  String get iosScreenTimeErrorCanceled {
    return Intl.message(
      'Screen Time access was cancelled.',
      name: 'iosScreenTimeErrorCanceled',
      desc: '',
      args: [],
    );
  }

  /// `Could not reach Apple to confirm Screen Time access. Check your connection and try again.`
  String get iosScreenTimeErrorNetwork {
    return Intl.message(
      'Could not reach Apple to confirm Screen Time access. Check your connection and try again.',
      name: 'iosScreenTimeErrorNetwork',
      desc: '',
      args: [],
    );
  }

  /// `Choose exactly one app that is not already linked. Leave categories and websites unselected.`
  String get iosScreenTimeErrorSelection {
    return Intl.message(
      'Choose exactly one app that is not already linked. Leave categories and websites unselected.',
      name: 'iosScreenTimeErrorSelection',
      desc: '',
      args: [],
    );
  }

  /// `Screen Time access could not be granted. Try again.`
  String get iosScreenTimeErrorGeneric {
    return Intl.message(
      'Screen Time access could not be granted. Try again.',
      name: 'iosScreenTimeErrorGeneric',
      desc: '',
      args: [],
    );
  }

  /// `Show all {count} apps`
  String showAllAppsCount(int count) {
    return Intl.message(
      'Show all $count apps',
      name: 'showAllAppsCount',
      desc: '',
      args: [count],
    );
  }

  /// `Show fewer`
  String get showFewerApps {
    return Intl.message(
      'Show fewer',
      name: 'showFewerApps',
      desc: '',
      args: [],
    );
  }

  /// `My usage today`
  String get myUsageToday {
    return Intl.message(
      'My usage today',
      name: 'myUsageToday',
      desc: '',
      args: [],
    );
  }

  /// `Remove child account`
  String get removeChild {
    return Intl.message(
      'Remove child account',
      name: 'removeChild',
      desc: '',
      args: [],
    );
  }

  /// `Remove {name}'s account?`
  String removeChildConfirmTitle(String name) {
    return Intl.message(
      'Remove $name\'s account?',
      name: 'removeChildConfirmTitle',
      desc: '',
      args: [name],
    );
  }

  /// `This permanently deletes {name}'s child account and all associated data, including tasks, coins, and app settings. This cannot be undone.`
  String removeChildConfirmBody(String name) {
    return Intl.message(
      'This permanently deletes $name\'s child account and all associated data, including tasks, coins, and app settings. This cannot be undone.',
      name: 'removeChildConfirmBody',
      desc: '',
      args: [name],
    );
  }

  /// `Removing child account…`
  String get removeChildInProgress {
    return Intl.message(
      'Removing child account…',
      name: 'removeChildInProgress',
      desc: '',
      args: [],
    );
  }

  /// `{name}'s account was permanently deleted.`
  String removeChildDeletedSuccess(String name) {
    return Intl.message(
      '$name\'s account was permanently deleted.',
      name: 'removeChildDeletedSuccess',
      desc: '',
      args: [name],
    );
  }

  /// `Your session has expired. Please sign in again to delete this child account.`
  String get removeChildUnauthorized {
    return Intl.message(
      'Your session has expired. Please sign in again to delete this child account.',
      name: 'removeChildUnauthorized',
      desc: '',
      args: [],
    );
  }

  /// `You do not have permission to delete this child account.`
  String get removeChildForbidden {
    return Intl.message(
      'You do not have permission to delete this child account.',
      name: 'removeChildForbidden',
      desc: '',
      args: [],
    );
  }

  /// `This child is no longer in your family. The family list has been updated.`
  String get removeChildNotFound {
    return Intl.message(
      'This child is no longer in your family. The family list has been updated.',
      name: 'removeChildNotFound',
      desc: '',
      args: [],
    );
  }

  /// `Could not connect. Check your internet connection and try again.`
  String get removeChildNetworkError {
    return Intl.message(
      'Could not connect. Check your internet connection and try again.',
      name: 'removeChildNetworkError',
      desc: '',
      args: [],
    );
  }

  /// `Could not delete this child account. Please try again.`
  String get removeChildError {
    return Intl.message(
      'Could not delete this child account. Please try again.',
      name: 'removeChildError',
      desc: '',
      args: [],
    );
  }

  /// `The child account was deleted, but the family list could not be refreshed. Please refresh it again.`
  String get removeChildRefreshError {
    return Intl.message(
      'The child account was deleted, but the family list could not be refreshed. Please refresh it again.',
      name: 'removeChildRefreshError',
      desc: '',
      args: [],
    );
  }

  /// `Overall daily budget`
  String get overallDailyBudget {
    return Intl.message(
      'Overall daily budget',
      name: 'overallDailyBudget',
      desc: '',
      args: [],
    );
  }

  /// `Off`
  String get noOverallDailyBudget {
    return Intl.message(
      'Off',
      name: 'noOverallDailyBudget',
      desc: '',
      args: [],
    );
  }

  /// `For apps managed by Safini`
  String get budgetScope {
    return Intl.message(
      'For apps managed by Safini',
      name: 'budgetScope',
      desc: '',
      args: [],
    );
  }

  /// `Used today`
  String get budgetUsedToday {
    return Intl.message(
      'Used today',
      name: 'budgetUsedToday',
      desc: '',
      args: [],
    );
  }

  /// `Remaining`
  String get budgetRemaining {
    return Intl.message(
      'Remaining',
      name: 'budgetRemaining',
      desc: '',
      args: [],
    );
  }

  /// `When the budget runs out, managed apps pause. Individual app limits still apply. Phone, Messages and apps without Safini rules stay available.`
  String get budgetExplanation {
    return Intl.message(
      'When the budget runs out, managed apps pause. Individual app limits still apply. Phone, Messages and apps without Safini rules stay available.',
      name: 'budgetExplanation',
      desc: '',
      args: [],
    );
  }

  /// `How daily limit works`
  String get howDailyLimitWorks {
    return Intl.message(
      'How daily limit works',
      name: 'howDailyLimitWorks',
      desc: '',
      args: [],
    );
  }

  /// `One shared allowance covers all apps managed by Safini.`
  String get dailyLimitSharedMeaning {
    return Intl.message(
      'One shared allowance covers all apps managed by Safini.',
      name: 'dailyLimitSharedMeaning',
      desc: '',
      args: [],
    );
  }

  /// `An app’s own limit can stop it sooner.`
  String get dailyLimitAppRuleMeaning {
    return Intl.message(
      'An app’s own limit can stop it sooner.',
      name: 'dailyLimitAppRuleMeaning',
      desc: '',
      args: [],
    );
  }

  /// `Phone, Messages and apps without Safini rules stay available.`
  String get dailyLimitAvailableMeaning {
    return Intl.message(
      'Phone, Messages and apps without Safini rules stay available.',
      name: 'dailyLimitAvailableMeaning',
      desc: '',
      args: [],
    );
  }

  /// `Only individual app limits apply. Today’s usage is kept.`
  String get budgetOffExplanation {
    return Intl.message(
      'Only individual app limits apply. Today’s usage is kept.',
      name: 'budgetOffExplanation',
      desc: '',
      args: [],
    );
  }

  /// `No free time`
  String get budgetNoFreeTime {
    return Intl.message(
      'No free time',
      name: 'budgetNoFreeTime',
      desc: '',
      args: [],
    );
  }

  /// `Managed apps are paused until the daily reset.`
  String get budgetPaused {
    return Intl.message(
      'Managed apps are paused until the daily reset.',
      name: 'budgetPaused',
      desc: '',
      args: [],
    );
  }

  /// `Resets: {time}`
  String budgetResetAt(Object time) {
    return Intl.message(
      'Resets: $time',
      name: 'budgetResetAt',
      desc: '',
      args: [time],
    );
  }

  /// `0 minutes pauses managed apps.`
  String get budgetMinutesHint {
    return Intl.message(
      '0 minutes pauses managed apps.',
      name: 'budgetMinutesHint',
      desc: '',
      args: [],
    );
  }

  /// `Enter a whole number from 0 to 1440.`
  String get budgetMinutesError {
    return Intl.message(
      'Enter a whole number from 0 to 1440.',
      name: 'budgetMinutesError',
      desc: '',
      args: [],
    );
  }

  /// `Usage reports for iPhone are coming soon.`
  String get budgetUsageUnknown {
    return Intl.message(
      'Usage reports for iPhone are coming soon.',
      name: 'budgetUsageUnknown',
      desc: '',
      args: [],
    );
  }

  /// `Budget information is unavailable. Pull to refresh.`
  String get budgetUnavailable {
    return Intl.message(
      'Budget information is unavailable. Pull to refresh.',
      name: 'budgetUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `Enabled`
  String get budgetEnabled {
    return Intl.message('Enabled', name: 'budgetEnabled', desc: '', args: []);
  }

  /// `Managed apps are paused until {time}.`
  String budgetPausedUntil(Object time) {
    return Intl.message(
      'Managed apps are paused until $time.',
      name: 'budgetPausedUntil',
      desc: '',
      args: [time],
    );
  }

  /// `Gifts`
  String get prizesTab {
    return Intl.message('Gifts', name: 'prizesTab', desc: '', args: []);
  }

  /// `Waiting`
  String get prizeWaiting {
    return Intl.message('Waiting', name: 'prizeWaiting', desc: '', args: []);
  }

  /// `Rewards for you`
  String get rewardsForYou {
    return Intl.message(
      'Rewards for you',
      name: 'rewardsForYou',
      desc: '',
      args: [],
    );
  }

  /// `See all`
  String get seeAllRewards {
    return Intl.message('See all', name: 'seeAllRewards', desc: '', args: []);
  }

  /// `Your parent will see it. Your coins wait on hold until they answer.`
  String get prizeWaitingBody {
    return Intl.message(
      'Your parent will see it. Your coins wait on hold until they answer.',
      name: 'prizeWaitingBody',
      desc: '',
      args: [],
    );
  }

  /// `Your parent hands it over. Until then your coins wait on hold.`
  String get prizeBlurb {
    return Intl.message(
      'Your parent hands it over. Until then your coins wait on hold.',
      name: 'prizeBlurb',
      desc: '',
      args: [],
    );
  }

  /// `Ask for it`
  String get askForPrize {
    return Intl.message('Ask for it', name: 'askForPrize', desc: '', args: []);
  }

  /// `Asked! Your parent will see it.`
  String get prizeAsked {
    return Intl.message(
      'Asked! Your parent will see it.',
      name: 'prizeAsked',
      desc: '',
      args: [],
    );
  }

  /// `Wish for something`
  String get wishForSomething {
    return Intl.message(
      'Wish for something',
      name: 'wishForSomething',
      desc: '',
      args: [],
    );
  }

  /// `What do you wish for?`
  String get wishSheetTitle {
    return Intl.message(
      'What do you wish for?',
      name: 'wishSheetTitle',
      desc: '',
      args: [],
    );
  }

  /// `Say what it is worth. Your parent can add it to your store.`
  String get wishSheetBody {
    return Intl.message(
      'Say what it is worth. Your parent can add it to your store.',
      name: 'wishSheetBody',
      desc: '',
      args: [],
    );
  }

  /// `A football`
  String get wishNameHint {
    return Intl.message('A football', name: 'wishNameHint', desc: '', args: []);
  }

  /// `Worth`
  String get wishPriceLabel {
    return Intl.message('Worth', name: 'wishPriceLabel', desc: '', args: []);
  }

  /// `Send wish`
  String get sendWish {
    return Intl.message('Send wish', name: 'sendWish', desc: '', args: []);
  }

  /// `Wish sent. Your parent will see it.`
  String get wishSent {
    return Intl.message(
      'Wish sent. Your parent will see it.',
      name: 'wishSent',
      desc: '',
      args: [],
    );
  }

  /// `Wish`
  String get wishLabel {
    return Intl.message('Wish', name: 'wishLabel', desc: '', args: []);
  }

  /// `Gift`
  String get prizeLabel {
    return Intl.message('Gift', name: 'prizeLabel', desc: '', args: []);
  }

  /// `No gifts yet. Wish for something and your parent can add it.`
  String get noPrizesYet {
    return Intl.message(
      'No gifts yet. Wish for something and your parent can add it.',
      name: 'noPrizesYet',
      desc: '',
      args: [],
    );
  }

  /// `Real gifts from your parent. Save up, ask, and they hand it over.`
  String get prizesFootnote {
    return Intl.message(
      'Real gifts from your parent. Save up, ask, and they hand it over.',
      name: 'prizesFootnote',
      desc: '',
      args: [],
    );
  }

  /// `Add a gift`
  String get addAPrize {
    return Intl.message('Add a gift', name: 'addAPrize', desc: '', args: []);
  }

  /// `Edit gift`
  String get editPrize {
    return Intl.message('Edit gift', name: 'editPrize', desc: '', args: []);
  }

  /// `Your own gift`
  String get yourOwnPrize {
    return Intl.message(
      'Your own gift',
      name: 'yourOwnPrize',
      desc: '',
      args: [],
    );
  }

  /// `Real gifts {name} can save coins for. You hand them over.`
  String prizesBody(Object name) {
    return Intl.message(
      'Real gifts $name can save coins for. You hand them over.',
      name: 'prizesBody',
      desc: '',
      args: [name],
    );
  }

  /// `Ideas`
  String get prizeIdeasTitle {
    return Intl.message('Ideas', name: 'prizeIdeasTitle', desc: '', args: []);
  }

  /// `Name`
  String get prizeNameLabel {
    return Intl.message('Name', name: 'prizeNameLabel', desc: '', args: []);
  }

  /// `Ice cream`
  String get prizeNameHint {
    return Intl.message('Ice cream', name: 'prizeNameHint', desc: '', args: []);
  }

  /// `Note`
  String get prizeNoteLabel {
    return Intl.message('Note', name: 'prizeNoteLabel', desc: '', args: []);
  }

  /// `Weekends only`
  String get prizeNoteHint {
    return Intl.message(
      'Weekends only',
      name: 'prizeNoteHint',
      desc: '',
      args: [],
    );
  }

  /// `Price`
  String get prizePriceLabel {
    return Intl.message('Price', name: 'prizePriceLabel', desc: '', args: []);
  }

  /// `When {name} asks for a gift, its coins are held. Mark it given when you hand it over, or decline and the coins go back.`
  String prizeHoldExplainer(Object name) {
    return Intl.message(
      'When $name asks for a gift, its coins are held. Mark it given when you hand it over, or decline and the coins go back.',
      name: 'prizeHoldExplainer',
      desc: '',
      args: [name],
    );
  }

  /// `Add for {name}`
  String addPrizeFor(Object name) {
    return Intl.message(
      'Add for $name',
      name: 'addPrizeFor',
      desc: '',
      args: [name],
    );
  }

  /// `Remove gift`
  String get removePrize {
    return Intl.message('Remove gift', name: 'removePrize', desc: '', args: []);
  }

  /// `{name}'s gifts`
  String prizesFor(Object name) {
    return Intl.message(
      '$name\'s gifts',
      name: 'prizesFor',
      desc: '',
      args: [name],
    );
  }

  /// `{name} asked for it`
  String prizeWaitingForYou(Object name) {
    return Intl.message(
      '$name asked for it',
      name: 'prizeWaitingForYou',
      desc: '',
      args: [name],
    );
  }

  /// `{name} wishes for {prize}`
  String wishReviewTitle(Object name, Object prize) {
    return Intl.message(
      '$name wishes for $prize',
      name: 'wishReviewTitle',
      desc: '',
      args: [name, prize],
    );
  }

  /// `{name} asked for {prize}`
  String prizeAskReviewTitle(Object name, Object prize) {
    return Intl.message(
      '$name asked for $prize',
      name: 'prizeAskReviewTitle',
      desc: '',
      args: [name, prize],
    );
  }

  /// `Set a price and it goes into {name}'s store.`
  String wishReviewBody(Object name) {
    return Intl.message(
      'Set a price and it goes into $name\'s store.',
      name: 'wishReviewBody',
      desc: '',
      args: [name],
    );
  }

  /// `{coins} are on hold. Mark it given once you hand it over.`
  String prizeAskReviewBody(Object coins) {
    return Intl.message(
      '$coins are on hold. Mark it given once you hand it over.',
      name: 'prizeAskReviewBody',
      desc: '',
      args: [coins],
    );
  }

  /// `Add to store`
  String get addToStore {
    return Intl.message('Add to store', name: 'addToStore', desc: '', args: []);
  }

  /// `Mark given`
  String get markGiven {
    return Intl.message('Mark given', name: 'markGiven', desc: '', args: []);
  }

  /// `Not this time`
  String get notThisTime {
    return Intl.message(
      'Not this time',
      name: 'notThisTime',
      desc: '',
      args: [],
    );
  }

  /// `Ice cream`
  String get prizeIdeaIceCream {
    return Intl.message(
      'Ice cream',
      name: 'prizeIdeaIceCream',
      desc: '',
      args: [],
    );
  }

  /// `A new book`
  String get prizeIdeaBook {
    return Intl.message(
      'A new book',
      name: 'prizeIdeaBook',
      desc: '',
      args: [],
    );
  }

  /// `Pizza night`
  String get prizeIdeaPizzaNight {
    return Intl.message(
      'Pizza night',
      name: 'prizeIdeaPizzaNight',
      desc: '',
      args: [],
    );
  }

  /// `Trip to the cinema`
  String get prizeIdeaCinema {
    return Intl.message(
      'Trip to the cinema',
      name: 'prizeIdeaCinema',
      desc: '',
      args: [],
    );
  }

  /// `A new toy`
  String get prizeIdeaNewToy {
    return Intl.message(
      'A new toy',
      name: 'prizeIdeaNewToy',
      desc: '',
      args: [],
    );
  }

  /// `A new backpack`
  String get prizeIdeaBackpack {
    return Intl.message(
      'A new backpack',
      name: 'prizeIdeaBackpack',
      desc: '',
      args: [],
    );
  }

  /// `Lego set`
  String get prizeIdeaLego {
    return Intl.message('Lego set', name: 'prizeIdeaLego', desc: '', args: []);
  }

  /// `A new video game`
  String get prizeIdeaVideoGame {
    return Intl.message(
      'A new video game',
      name: 'prizeIdeaVideoGame',
      desc: '',
      args: [],
    );
  }

  /// `A new bike`
  String get prizeIdeaBike {
    return Intl.message(
      'A new bike',
      name: 'prizeIdeaBike',
      desc: '',
      args: [],
    );
  }

  /// `A pet`
  String get prizeIdeaPet {
    return Intl.message('A pet', name: 'prizeIdeaPet', desc: '', args: []);
  }

  /// `Your child signed out of Safini on their phone. App limits are off until they sign back in.`
  String get enforcementSignedOut {
    return Intl.message(
      'Your child signed out of Safini on their phone. App limits are off until they sign back in.',
      name: 'enforcementSignedOut',
      desc: '',
      args: [],
    );
  }

  /// `Type it on {name}'s new phone, under "I'm a kid". Coins, tasks and history move over, and the old phone stops getting app limits.`
  String reconnectMovesProfile(Object name) {
    return Intl.message(
      'Type it on $name\'s new phone, under "I\'m a kid". Coins, tasks and history move over, and the old phone stops getting app limits.',
      name: 'reconnectMovesProfile',
      desc: '',
      args: [name],
    );
  }

  /// `Screen Time isn't set up on your child's iPhone, so app limits aren't working. Open Safini on it and allow Screen Time.`
  String get iosScreenTimeNotSetUp {
    return Intl.message(
      'Screen Time isn\'t set up on your child\'s iPhone, so app limits aren\'t working. Open Safini on it and allow Screen Time.',
      name: 'iosScreenTimeNotSetUp',
      desc: '',
      args: [],
    );
  }

  /// `iPhone apps aren't listed here`
  String get installedAppsIosTitle {
    return Intl.message(
      'iPhone apps aren\'t listed here',
      name: 'installedAppsIosTitle',
      desc: '',
      args: [],
    );
  }

  /// `Apple doesn't let Safini read the app list on {name}'s iPhone, so limits can't be picked from this screen yet.`
  String installedAppsIosBody(Object name) {
    return Intl.message(
      'Apple doesn\'t let Safini read the app list on $name\'s iPhone, so limits can\'t be picked from this screen yet.',
      name: 'installedAppsIosBody',
      desc: '',
      args: [name],
    );
  }

  /// `Ask a parent to sign out`
  String get signoutAskTitle {
    return Intl.message(
      'Ask a parent to sign out',
      name: 'signoutAskTitle',
      desc: '',
      args: [],
    );
  }

  /// `Signing out turns your app limits off, so a parent has to say yes. We sent them a request.`
  String get signoutAskBody {
    return Intl.message(
      'Signing out turns your app limits off, so a parent has to say yes. We sent them a request.',
      name: 'signoutAskBody',
      desc: '',
      args: [],
    );
  }

  /// `Waiting for an answer…`
  String get signoutWaiting {
    return Intl.message(
      'Waiting for an answer…',
      name: 'signoutWaiting',
      desc: '',
      args: [],
    );
  }

  /// `Or type the code your parent tells you`
  String get signoutTypeCode {
    return Intl.message(
      'Or type the code your parent tells you',
      name: 'signoutTypeCode',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =1{That code is not right. 1 try left.} other{That code is not right. {count} tries left.}}`
  String signoutWrongCode(num count) {
    return Intl.plural(
      count,
      one: 'That code is not right. 1 try left.',
      other: 'That code is not right. $count tries left.',
      name: 'signoutWrongCode',
      desc: '',
      args: [count],
    );
  }

  /// `Your parent said no, so you stay signed in.`
  String get signoutDenied {
    return Intl.message(
      'Your parent said no, so you stay signed in.',
      name: 'signoutDenied',
      desc: '',
      args: [],
    );
  }

  /// `This request has ended. Ask again if you still need to sign out.`
  String get signoutEnded {
    return Intl.message(
      'This request has ended. Ask again if you still need to sign out.',
      name: 'signoutEnded',
      desc: '',
      args: [],
    );
  }

  /// `Ask again`
  String get signoutAskAgain {
    return Intl.message(
      'Ask again',
      name: 'signoutAskAgain',
      desc: '',
      args: [],
    );
  }

  /// `{name} wants to sign out`
  String signoutReviewTitle(Object name) {
    return Intl.message(
      '$name wants to sign out',
      name: 'signoutReviewTitle',
      desc: '',
      args: [name],
    );
  }

  /// `Code {code} · app limits turn off`
  String signoutReviewMeta(Object code) {
    return Intl.message(
      'Code $code · app limits turn off',
      name: 'signoutReviewMeta',
      desc: '',
      args: [code],
    );
  }

  /// `Allow`
  String get signoutAllow {
    return Intl.message('Allow', name: 'signoutAllow', desc: '', args: []);
  }

  /// `Keep signed in`
  String get signoutKeep {
    return Intl.message(
      'Keep signed in',
      name: 'signoutKeep',
      desc: '',
      args: [],
    );
  }

  /// `Getting started`
  String get gettingStartedTitle {
    return Intl.message(
      'Getting started',
      name: 'gettingStartedTitle',
      desc: '',
      args: [],
    );
  }

  /// `{done} of {total}`
  String gettingStartedCount(Object done, Object total) {
    return Intl.message(
      '$done of $total',
      name: 'gettingStartedCount',
      desc: '',
      args: [done, total],
    );
  }

  /// `Hide`
  String get gettingStartedHide {
    return Intl.message('Hide', name: 'gettingStartedHide', desc: '', args: []);
  }

  /// `Add your child`
  String get setupStepChild {
    return Intl.message(
      'Add your child',
      name: 'setupStepChild',
      desc: '',
      args: [],
    );
  }

  /// `Connect their phone`
  String get setupStepPhone {
    return Intl.message(
      'Connect their phone',
      name: 'setupStepPhone',
      desc: '',
      args: [],
    );
  }

  /// `Create a task`
  String get setupStepTask {
    return Intl.message(
      'Create a task',
      name: 'setupStepTask',
      desc: '',
      args: [],
    );
  }

  /// `Set a daily limit`
  String get setupStepLimit {
    return Intl.message(
      'Set a daily limit',
      name: 'setupStepLimit',
      desc: '',
      args: [],
    );
  }

  /// `Add a gift`
  String get setupStepPrize {
    return Intl.message(
      'Add a gift',
      name: 'setupStepPrize',
      desc: '',
      args: [],
    );
  }

  /// `Set an app lock PIN`
  String get setupStepAppLock {
    return Intl.message(
      'Set an app lock PIN',
      name: 'setupStepAppLock',
      desc: '',
      args: [],
    );
  }

  /// `Let's add your child first.`
  String get finiNextChild {
    return Intl.message(
      'Let\'s add your child first.',
      name: 'finiNextChild',
      desc: '',
      args: [],
    );
  }

  /// `Now let's connect {name}'s phone.`
  String finiNextPhone(Object name) {
    return Intl.message(
      'Now let\'s connect $name\'s phone.',
      name: 'finiNextPhone',
      desc: '',
      args: [name],
    );
  }

  /// `Add a first task. Tasks earn coins.`
  String get finiNextTask {
    return Intl.message(
      'Add a first task. Tasks earn coins.',
      name: 'finiNextTask',
      desc: '',
      args: [],
    );
  }

  /// `How much screen time a day is enough?`
  String get finiNextLimit {
    return Intl.message(
      'How much screen time a day is enough?',
      name: 'finiNextLimit',
      desc: '',
      args: [],
    );
  }

  /// `Add a gift worth saving coins for.`
  String get finiNextPrize {
    return Intl.message(
      'Add a gift worth saving coins for.',
      name: 'finiNextPrize',
      desc: '',
      args: [],
    );
  }

  /// `Set a PIN so only you can open Safini.`
  String get finiNextAppLock {
    return Intl.message(
      'Set a PIN so only you can open Safini.',
      name: 'finiNextAppLock',
      desc: '',
      args: [],
    );
  }

  /// `All set! Great start.`
  String get finiAllSet {
    return Intl.message(
      'All set! Great start.',
      name: 'finiAllSet',
      desc: '',
      args: [],
    );
  }

  /// `Kid's phone`
  String get kidSetupBadge {
    return Intl.message(
      'Kid\'s phone',
      name: 'kidSetupBadge',
      desc: '',
      args: [],
    );
  }

  /// `{step} of {total}`
  String kidSetupStepOf(Object step, Object total) {
    return Intl.message(
      '$step of $total',
      name: 'kidSetupStepOf',
      desc: '',
      args: [step, total],
    );
  }

  /// `Take me there`
  String get kidSetupGo {
    return Intl.message(
      'Take me there',
      name: 'kidSetupGo',
      desc: '',
      args: [],
    );
  }

  /// `Find Safini in the list and switch it on.`
  String get kidSetupHintList {
    return Intl.message(
      'Find Safini in the list and switch it on.',
      name: 'kidSetupHintList',
      desc: '',
      args: [],
    );
  }

  /// `Scroll down and tap Activate.`
  String get kidSetupHintAdmin {
    return Intl.message(
      'Scroll down and tap Activate.',
      name: 'kidSetupHintAdmin',
      desc: '',
      args: [],
    );
  }

  /// `Almost there!`
  String get kidSetupAlmost {
    return Intl.message(
      'Almost there!',
      name: 'kidSetupAlmost',
      desc: '',
      args: [],
    );
  }

  /// `Safini keeps closing?`
  String get kidSetupBatteryLink {
    return Intl.message(
      'Safini keeps closing?',
      name: 'kidSetupBatteryLink',
      desc: '',
      args: [],
    );
  }

  /// `Keep Safini running`
  String get limitsBatteryStep {
    return Intl.message(
      'Keep Safini running',
      name: 'limitsBatteryStep',
      desc: '',
      args: [],
    );
  }

  /// `Your phone puts apps to sleep. Without this, limits stop working.`
  String get finiWhyBattery {
    return Intl.message(
      'Your phone puts apps to sleep. Without this, limits stop working.',
      name: 'finiWhyBattery',
      desc: '',
      args: [],
    );
  }

  /// `Tap Allow.`
  String get kidSetupHintBattery {
    return Intl.message(
      'Tap Allow.',
      name: 'kidSetupHintBattery',
      desc: '',
      args: [],
    );
  }

  /// `Turn on autostart`
  String get limitsAutostartStep {
    return Intl.message(
      'Turn on autostart',
      name: 'limitsAutostartStep',
      desc: '',
      args: [],
    );
  }

  /// `Your phone closes apps on its own. Autostart lets Safini come back.`
  String get finiWhyAutostart {
    return Intl.message(
      'Your phone closes apps on its own. Autostart lets Safini come back.',
      name: 'finiWhyAutostart',
      desc: '',
      args: [],
    );
  }

  /// `Find Safini, switch autostart on, then come back here.`
  String get kidSetupHintAutostart {
    return Intl.message(
      'Find Safini, switch autostart on, then come back here.',
      name: 'kidSetupHintAutostart',
      desc: '',
      args: [],
    );
  }

  /// `Done, it's on`
  String get kidSetupAutostartDone {
    return Intl.message(
      'Done, it\'s on',
      name: 'kidSetupAutostartDone',
      desc: '',
      args: [],
    );
  }

  /// `Skip for now`
  String get kidSetupSkip {
    return Intl.message(
      'Skip for now',
      name: 'kidSetupSkip',
      desc: '',
      args: [],
    );
  }

  /// `This lets me see which app is open, so I can count time.`
  String get finiWhyUsage {
    return Intl.message(
      'This lets me see which app is open, so I can count time.',
      name: 'finiWhyUsage',
      desc: '',
      args: [],
    );
  }

  /// `This lets me pause an app when time is up.`
  String get finiWhyOverlay {
    return Intl.message(
      'This lets me pause an app when time is up.',
      name: 'finiWhyOverlay',
      desc: '',
      args: [],
    );
  }

  /// `Hi! I'm Fini.`
  String get kidHelloTitle {
    return Intl.message(
      'Hi! I\'m Fini.',
      name: 'kidHelloTitle',
      desc: '',
      args: [],
    );
  }

  /// `Do tasks, earn coins`
  String get kidHelloTasks {
    return Intl.message(
      'Do tasks, earn coins',
      name: 'kidHelloTasks',
      desc: '',
      args: [],
    );
  }

  /// `Spend coins on screen time and gifts`
  String get kidHelloSpend {
    return Intl.message(
      'Spend coins on screen time and gifts',
      name: 'kidHelloSpend',
      desc: '',
      args: [],
    );
  }

  /// `Your parent can see which apps you use`
  String get kidHelloParent {
    return Intl.message(
      'Your parent can see which apps you use',
      name: 'kidHelloParent',
      desc: '',
      args: [],
    );
  }

  /// `Let's go`
  String get kidHelloGo {
    return Intl.message('Let\'s go', name: 'kidHelloGo', desc: '', args: []);
  }

  /// `So Safini stays on. Your parent hears if it gets switched off.`
  String get finiWhyAdmin {
    return Intl.message(
      'So Safini stays on. Your parent hears if it gets switched off.',
      name: 'finiWhyAdmin',
      desc: '',
      args: [],
    );
  }

  /// `{name}'s phone is connected!`
  String phoneConnectedTitle(Object name) {
    return Intl.message(
      '$name\'s phone is connected!',
      name: 'phoneConnectedTitle',
      desc: '',
      args: [name],
    );
  }

  /// `Tasks and limits now reach it.`
  String get phoneConnectedBody {
    return Intl.message(
      'Tasks and limits now reach it.',
      name: 'phoneConnectedBody',
      desc: '',
      args: [],
    );
  }

  /// `Last 7 days`
  String get lastSevenDays {
    return Intl.message(
      'Last 7 days',
      name: 'lastSevenDays',
      desc: '',
      args: [],
    );
  }

  /// `{time} a day on average`
  String averagePerDay(String time) {
    return Intl.message(
      '$time a day on average',
      name: 'averagePerDay',
      desc: '',
      args: [time],
    );
  }

  /// `App lock`
  String get appLock {
    return Intl.message('App lock', name: 'appLock', desc: '', args: []);
  }

  /// `On`
  String get appLockOn {
    return Intl.message('On', name: 'appLockOn', desc: '', args: []);
  }

  /// `Off`
  String get appLockOff {
    return Intl.message('Off', name: 'appLockOff', desc: '', args: []);
  }

  /// `Ask for a PIN when you open Safini`
  String get appLockSubtitle {
    return Intl.message(
      'Ask for a PIN when you open Safini',
      name: 'appLockSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `A 4-digit PIN stays on this phone only. Sign out to reset it.`
  String get appLockOffHint {
    return Intl.message(
      'A 4-digit PIN stays on this phone only. Sign out to reset it.',
      name: 'appLockOffHint',
      desc: '',
      args: [],
    );
  }

  /// `Enter your PIN`
  String get appLockEnterPin {
    return Intl.message(
      'Enter your PIN',
      name: 'appLockEnterPin',
      desc: '',
      args: [],
    );
  }

  /// `Choose a 4-digit PIN`
  String get appLockCreatePin {
    return Intl.message(
      'Choose a 4-digit PIN',
      name: 'appLockCreatePin',
      desc: '',
      args: [],
    );
  }

  /// `Type it again`
  String get appLockConfirmPin {
    return Intl.message(
      'Type it again',
      name: 'appLockConfirmPin',
      desc: '',
      args: [],
    );
  }

  /// `Enter your current PIN`
  String get appLockCurrentPin {
    return Intl.message(
      'Enter your current PIN',
      name: 'appLockCurrentPin',
      desc: '',
      args: [],
    );
  }

  /// `Choose a new PIN`
  String get appLockNewPin {
    return Intl.message(
      'Choose a new PIN',
      name: 'appLockNewPin',
      desc: '',
      args: [],
    );
  }

  /// `Type the new PIN again`
  String get appLockConfirmNewPin {
    return Intl.message(
      'Type the new PIN again',
      name: 'appLockConfirmNewPin',
      desc: '',
      args: [],
    );
  }

  /// `Change PIN`
  String get appLockChange {
    return Intl.message(
      'Change PIN',
      name: 'appLockChange',
      desc: '',
      args: [],
    );
  }

  /// `That PIN doesn't match`
  String get appLockWrongPin {
    return Intl.message(
      'That PIN doesn\'t match',
      name: 'appLockWrongPin',
      desc: '',
      args: [],
    );
  }

  /// `Those PINs didn't match. Try again.`
  String get appLockMismatch {
    return Intl.message(
      'Those PINs didn\'t match. Try again.',
      name: 'appLockMismatch',
      desc: '',
      args: [],
    );
  }

  /// `Use 4 digits`
  String get appLockInvalidPin {
    return Intl.message(
      'Use 4 digits',
      name: 'appLockInvalidPin',
      desc: '',
      args: [],
    );
  }

  /// `Too many tries. Wait a moment.`
  String get appLockLockout {
    return Intl.message(
      'Too many tries. Wait a moment.',
      name: 'appLockLockout',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't save the PIN on this phone.`
  String get appLockStorageError {
    return Intl.message(
      'Couldn\'t save the PIN on this phone.',
      name: 'appLockStorageError',
      desc: '',
      args: [],
    );
  }

  /// `Sign out, then sign in again. This clears the PIN on this phone.`
  String get appLockForgot {
    return Intl.message(
      'Sign out, then sign in again. This clears the PIN on this phone.',
      name: 'appLockForgot',
      desc: '',
      args: [],
    );
  }

  /// `Forgot password?`
  String get appLockForgotAction {
    return Intl.message(
      'Forgot password?',
      name: 'appLockForgotAction',
      desc: '',
      args: [],
    );
  }

  /// `Sign out`
  String get appLockSignOut {
    return Intl.message('Sign out', name: 'appLockSignOut', desc: '', args: []);
  }

  /// `Could not sign out. Try again.`
  String get appLockSignOutFailed {
    return Intl.message(
      'Could not sign out. Try again.',
      name: 'appLockSignOutFailed',
      desc: '',
      args: [],
    );
  }

  /// `App lock is on`
  String get appLockEnabled {
    return Intl.message(
      'App lock is on',
      name: 'appLockEnabled',
      desc: '',
      args: [],
    );
  }

  /// `App lock is off`
  String get appLockDisabled {
    return Intl.message(
      'App lock is off',
      name: 'appLockDisabled',
      desc: '',
      args: [],
    );
  }

  /// `PIN updated`
  String get appLockChanged {
    return Intl.message(
      'PIN updated',
      name: 'appLockChanged',
      desc: '',
      args: [],
    );
  }

  /// `{step} of {total}`
  String tourStep(int step, int total) {
    return Intl.message(
      '$step of $total',
      name: 'tourStep',
      desc: '',
      args: [step, total],
    );
  }

  /// `Skip tour`
  String get tourSkip {
    return Intl.message('Skip tour', name: 'tourSkip', desc: '', args: []);
  }

  /// `Next`
  String get tourNext {
    return Intl.message('Next', name: 'tourNext', desc: '', args: []);
  }

  /// `Got it`
  String get tourDone {
    return Intl.message('Got it', name: 'tourDone', desc: '', args: []);
  }

  /// `Today`
  String get tourParentTodayTitle {
    return Intl.message(
      'Today',
      name: 'tourParentTodayTitle',
      desc: '',
      args: [],
    );
  }

  /// `Screen time, tasks and coins of your child at a glance.`
  String get tourParentTodayBody {
    return Intl.message(
      'Screen time, tasks and coins of your child at a glance.',
      name: 'tourParentTodayBody',
      desc: '',
      args: [],
    );
  }

  /// `To check`
  String get tourParentReviewTitle {
    return Intl.message(
      'To check',
      name: 'tourParentReviewTitle',
      desc: '',
      args: [],
    );
  }

  /// `Done tasks and asks wait here. Accept, and the coins go to the child.`
  String get tourParentReviewBody {
    return Intl.message(
      'Done tasks and asks wait here. Accept, and the coins go to the child.',
      name: 'tourParentReviewBody',
      desc: '',
      args: [],
    );
  }

  /// `Tasks`
  String get tourParentTasksTitle {
    return Intl.message(
      'Tasks',
      name: 'tourParentTasksTitle',
      desc: '',
      args: [],
    );
  }

  /// `Chores and homework for coins. The child marks them, you check.`
  String get tourParentTasksBody {
    return Intl.message(
      'Chores and homework for coins. The child marks them, you check.',
      name: 'tourParentTasksBody',
      desc: '',
      args: [],
    );
  }

  /// `Limits`
  String get tourParentLimitsTitle {
    return Intl.message(
      'Limits',
      name: 'tourParentLimitsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Time a day and rules for each app. The green + limits an app.`
  String get tourParentLimitsBody {
    return Intl.message(
      'Time a day and rules for each app. The green + limits an app.',
      name: 'tourParentLimitsBody',
      desc: '',
      args: [],
    );
  }

  /// `Gifts`
  String get tourParentGiftsTitle {
    return Intl.message(
      'Gifts',
      name: 'tourParentGiftsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Real gifts the child saves coins for: ice cream, cinema, a day out.`
  String get tourParentGiftsBody {
    return Intl.message(
      'Real gifts the child saves coins for: ice cream, cinema, a day out.',
      name: 'tourParentGiftsBody',
      desc: '',
      args: [],
    );
  }

  /// `Family`
  String get tourParentFamilyTitle {
    return Intl.message(
      'Family',
      name: 'tourParentFamilyTitle',
      desc: '',
      args: [],
    );
  }

  /// `Add a child, connect their phone, invite the second parent. Settings are here too.`
  String get tourParentFamilyBody {
    return Intl.message(
      'Add a child, connect their phone, invite the second parent. Settings are here too.',
      name: 'tourParentFamilyBody',
      desc: '',
      args: [],
    );
  }

  /// `Your Today page`
  String get tourChildTodayTitle {
    return Intl.message(
      'Your Today page',
      name: 'tourChildTodayTitle',
      desc: '',
      args: [],
    );
  }

  /// `Your time, coins and next task. Your parents see which apps you use.`
  String get tourChildTodayBody {
    return Intl.message(
      'Your time, coins and next task. Your parents see which apps you use.',
      name: 'tourChildTodayBody',
      desc: '',
      args: [],
    );
  }

  /// `Your tasks`
  String get tourChildTasksTitle {
    return Intl.message(
      'Your tasks',
      name: 'tourChildTasksTitle',
      desc: '',
      args: [],
    );
  }

  /// `Do a task, hold the button, and get coins once your parent checks.`
  String get tourChildTasksBody {
    return Intl.message(
      'Do a task, hold the button, and get coins once your parent checks.',
      name: 'tourChildTasksBody',
      desc: '',
      args: [],
    );
  }

  /// `Spend your coins`
  String get tourChildStoreTitle {
    return Intl.message(
      'Spend your coins',
      name: 'tourChildStoreTitle',
      desc: '',
      args: [],
    );
  }

  /// `Trade coins for game time, avatar clothes or real gifts.`
  String get tourChildStoreBody {
    return Intl.message(
      'Trade coins for game time, avatar clothes or real gifts.',
      name: 'tourChildStoreBody',
      desc: '',
      args: [],
    );
  }

  /// `Your friends`
  String get tourChildFriendsTitle {
    return Intl.message(
      'Your friends',
      name: 'tourChildFriendsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Add a friend by their 6-digit Safini ID.`
  String get tourChildFriendsBody {
    return Intl.message(
      'Add a friend by their 6-digit Safini ID.',
      name: 'tourChildFriendsBody',
      desc: '',
      args: [],
    );
  }

  /// `Your space`
  String get tourChildMeTitle {
    return Intl.message(
      'Your space',
      name: 'tourChildMeTitle',
      desc: '',
      args: [],
    );
  }

  /// `Your avatar, level and badges.`
  String get tourChildMeBody {
    return Intl.message(
      'Your avatar, level and badges.',
      name: 'tourChildMeBody',
      desc: '',
      args: [],
    );
  }

  /// `Friends`
  String get friends {
    return Intl.message('Friends', name: 'friends', desc: '', args: []);
  }

  /// `Your Safini ID`
  String get friendsYourId {
    return Intl.message(
      'Your Safini ID',
      name: 'friendsYourId',
      desc: '',
      args: [],
    );
  }

  /// `A friend types this to add you.`
  String get friendsYourIdHint {
    return Intl.message(
      'A friend types this to add you.',
      name: 'friendsYourIdHint',
      desc: '',
      args: [],
    );
  }

  /// `Copy`
  String get friendsCopy {
    return Intl.message('Copy', name: 'friendsCopy', desc: '', args: []);
  }

  /// `ID copied`
  String get friendsCopied {
    return Intl.message('ID copied', name: 'friendsCopied', desc: '', args: []);
  }

  /// `Add a friend`
  String get friendsAdd {
    return Intl.message('Add a friend', name: 'friendsAdd', desc: '', args: []);
  }

  /// `Add a friend`
  String get friendsAddTitle {
    return Intl.message(
      'Add a friend',
      name: 'friendsAddTitle',
      desc: '',
      args: [],
    );
  }

  /// `Type their 6-digit Safini ID.`
  String get friendsAddHint {
    return Intl.message(
      'Type their 6-digit Safini ID.',
      name: 'friendsAddHint',
      desc: '',
      args: [],
    );
  }

  /// `No friends yet`
  String get friendsEmptyTitle {
    return Intl.message(
      'No friends yet',
      name: 'friendsEmptyTitle',
      desc: '',
      args: [],
    );
  }

  /// `Ask a friend for their Safini ID and add them here.`
  String get friendsEmptyBody {
    return Intl.message(
      'Ask a friend for their Safini ID and add them here.',
      name: 'friendsEmptyBody',
      desc: '',
      args: [],
    );
  }

  /// `By level`
  String get friendsSortLevel {
    return Intl.message(
      'By level',
      name: 'friendsSortLevel',
      desc: '',
      args: [],
    );
  }

  /// `Recent`
  String get friendsSortRecent {
    return Intl.message(
      'Recent',
      name: 'friendsSortRecent',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =1{1 task today} other{{count} tasks today}}`
  String friendsTasksToday(num count) {
    return Intl.plural(
      count,
      one: '1 task today',
      other: '$count tasks today',
      name: 'friendsTasksToday',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1{1 prize} other{{count} prizes}}`
  String friendsPrizes(num count) {
    return Intl.plural(
      count,
      one: '1 prize',
      other: '$count prizes',
      name: 'friendsPrizes',
      desc: '',
      args: [count],
    );
  }

  /// `Remove`
  String get friendsRemove {
    return Intl.message('Remove', name: 'friendsRemove', desc: '', args: []);
  }

  /// `Remove {name}?`
  String friendsRemoveTitle(Object name) {
    return Intl.message(
      'Remove $name?',
      name: 'friendsRemoveTitle',
      desc: '',
      args: [name],
    );
  }

  /// `You can add them again with their ID.`
  String get friendsRemoveBody {
    return Intl.message(
      'You can add them again with their ID.',
      name: 'friendsRemoveBody',
      desc: '',
      args: [],
    );
  }

  /// `No one has that ID.`
  String get friendsNotFound {
    return Intl.message(
      'No one has that ID.',
      name: 'friendsNotFound',
      desc: '',
      args: [],
    );
  }

  /// `You're already friends.`
  String get friendsAlready {
    return Intl.message(
      'You\'re already friends.',
      name: 'friendsAlready',
      desc: '',
      args: [],
    );
  }

  /// `That's your own ID.`
  String get friendsYourself {
    return Intl.message(
      'That\'s your own ID.',
      name: 'friendsYourself',
      desc: '',
      args: [],
    );
  }

  /// `Enter all 6 digits.`
  String get friendsInvalid {
    return Intl.message(
      'Enter all 6 digits.',
      name: 'friendsInvalid',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't load friends. Pull to try again.`
  String get friendsError {
    return Intl.message(
      'Couldn\'t load friends. Pull to try again.',
      name: 'friendsError',
      desc: '',
      args: [],
    );
  }

  /// `See how your friends are doing`
  String get friendsRowSubtitle {
    return Intl.message(
      'See how your friends are doing',
      name: 'friendsRowSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Update required`
  String get updateHardTitle {
    return Intl.message(
      'Update required',
      name: 'updateHardTitle',
      desc: '',
      args: [],
    );
  }

  /// `This version is no longer supported. Please update to continue.`
  String get updateHardBody {
    return Intl.message(
      'This version is no longer supported. Please update to continue.',
      name: 'updateHardBody',
      desc: '',
      args: [],
    );
  }

  /// `Update available`
  String get updateSoftTitle {
    return Intl.message(
      'Update available',
      name: 'updateSoftTitle',
      desc: '',
      args: [],
    );
  }

  /// `A newer version is ready.`
  String get updateSoftBody {
    return Intl.message(
      'A newer version is ready.',
      name: 'updateSoftBody',
      desc: '',
      args: [],
    );
  }

  /// `Update`
  String get updateCta {
    return Intl.message('Update', name: 'updateCta', desc: '', args: []);
  }

  /// `Not now`
  String get updateDismiss {
    return Intl.message('Not now', name: 'updateDismiss', desc: '', args: []);
  }

  /// `Characters`
  String get avatarTabCharacters {
    return Intl.message(
      'Characters',
      name: 'avatarTabCharacters',
      desc: '',
      args: [],
    );
  }

  /// `Head`
  String get avatarTabHead {
    return Intl.message('Head', name: 'avatarTabHead', desc: '', args: []);
  }

  /// `Accessories`
  String get avatarTabAccessories {
    return Intl.message(
      'Accessories',
      name: 'avatarTabAccessories',
      desc: '',
      args: [],
    );
  }

  /// `Vehicles`
  String get avatarTabVehicles {
    return Intl.message(
      'Vehicles',
      name: 'avatarTabVehicles',
      desc: '',
      args: [],
    );
  }

  /// `No items yet`
  String get noCosmeticsYet {
    return Intl.message(
      'No items yet',
      name: 'noCosmeticsYet',
      desc: '',
      args: [],
    );
  }

  /// `Head`
  String get extraHead {
    return Intl.message('Head', name: 'extraHead', desc: '', args: []);
  }

  /// `Accessory`
  String get extraAccessory {
    return Intl.message(
      'Accessory',
      name: 'extraAccessory',
      desc: '',
      args: [],
    );
  }

  /// `Vehicle`
  String get extraVehicle {
    return Intl.message('Vehicle', name: 'extraVehicle', desc: '', args: []);
  }

  /// `{time} left today`
  String kidScreenTimeLeft(Object time) {
    return Intl.message(
      '$time left today',
      name: 'kidScreenTimeLeft',
      desc: '',
      args: [time],
    );
  }

  /// `No free time left today`
  String get kidScreenTimeUp {
    return Intl.message(
      'No free time left today',
      name: 'kidScreenTimeUp',
      desc: '',
      args: [],
    );
  }

  /// `{time} a day`
  String kidScreenTimeDaily(Object time) {
    return Intl.message(
      '$time a day',
      name: 'kidScreenTimeDaily',
      desc: '',
      args: [time],
    );
  }

  /// `Back at {time}`
  String kidScreenTimeBackAt(Object time) {
    return Intl.message(
      'Back at $time',
      name: 'kidScreenTimeBackAt',
      desc: '',
      args: [time],
    );
  }

  /// `Shared by the apps your parent manages`
  String get kidBudgetShared {
    return Intl.message(
      'Shared by the apps your parent manages',
      name: 'kidBudgetShared',
      desc: '',
      args: [],
    );
  }

  /// `Blocked`
  String get kidAppBlocked {
    return Intl.message('Blocked', name: 'kidAppBlocked', desc: '', args: []);
  }

  /// `Your parent turned this app off`
  String get kidAppBlockedBody {
    return Intl.message(
      'Your parent turned this app off',
      name: 'kidAppBlockedBody',
      desc: '',
      args: [],
    );
  }

  /// `Time's up`
  String get kidAppTimesUp {
    return Intl.message(
      'Time\'s up',
      name: 'kidAppTimesUp',
      desc: '',
      args: [],
    );
  }

  /// `Get more time in the Store`
  String get kidGetMoreInStore {
    return Intl.message(
      'Get more time in the Store',
      name: 'kidGetMoreInStore',
      desc: '',
      args: [],
    );
  }

  /// `+{time} from coins`
  String kidBonusFromCoins(Object time) {
    return Intl.message(
      '+$time from coins',
      name: 'kidBonusFromCoins',
      desc: '',
      args: [time],
    );
  }

  /// `Safini Pro`
  String get proTitle {
    return Intl.message('Safini Pro', name: 'proTitle', desc: '', args: []);
  }

  /// `Free plan`
  String get proSettingsFree {
    return Intl.message(
      'Free plan',
      name: 'proSettingsFree',
      desc: '',
      args: [],
    );
  }

  /// `Active until {date}`
  String proActiveUntil(Object date) {
    return Intl.message(
      'Active until $date',
      name: 'proActiveUntil',
      desc: '',
      args: [date],
    );
  }

  /// `Renews on {date}`
  String proRenewsOn(Object date) {
    return Intl.message(
      'Renews on $date',
      name: 'proRenewsOn',
      desc: '',
      args: [date],
    );
  }

  /// `One plan for the whole family`
  String get proHeadline {
    return Intl.message(
      'One plan for the whole family',
      name: 'proHeadline',
      desc: '',
      args: [],
    );
  }

  /// `Both parents and every child share it. Cancel anytime.`
  String get proLede {
    return Intl.message(
      'Both parents and every child share it. Cancel anytime.',
      name: 'proLede',
      desc: '',
      args: [],
    );
  }

  /// `Every child, not just one`
  String get proFeatureChildren {
    return Intl.message(
      'Every child, not just one',
      name: 'proFeatureChildren',
      desc: '',
      args: [],
    );
  }

  /// `Limits on every app, not just five`
  String get proFeatureApps {
    return Intl.message(
      'Limits on every app, not just five',
      name: 'proFeatureApps',
      desc: '',
      args: [],
    );
  }

  /// `Unlimited recurring tasks`
  String get proFeatureTasks {
    return Intl.message(
      'Unlimited recurring tasks',
      name: 'proFeatureTasks',
      desc: '',
      args: [],
    );
  }

  /// `Room for a second parent`
  String get proFeatureParents {
    return Intl.message(
      'Room for a second parent',
      name: 'proFeatureParents',
      desc: '',
      args: [],
    );
  }

  /// `Yearly`
  String get proYearly {
    return Intl.message('Yearly', name: 'proYearly', desc: '', args: []);
  }

  /// `Monthly`
  String get proMonthly {
    return Intl.message('Monthly', name: 'proMonthly', desc: '', args: []);
  }

  /// `{price} per year`
  String proPerYear(Object price) {
    return Intl.message(
      '$price per year',
      name: 'proPerYear',
      desc: '',
      args: [price],
    );
  }

  /// `{price} per month`
  String proPerMonth(Object price) {
    return Intl.message(
      '$price per month',
      name: 'proPerMonth',
      desc: '',
      args: [price],
    );
  }

  /// `Save {percent}%`
  String proSave(Object percent) {
    return Intl.message(
      'Save $percent%',
      name: 'proSave',
      desc: '',
      args: [percent],
    );
  }

  /// `Subscribe`
  String get proSubscribe {
    return Intl.message('Subscribe', name: 'proSubscribe', desc: '', args: []);
  }

  /// `Restore purchases`
  String get proRestore {
    return Intl.message(
      'Restore purchases',
      name: 'proRestore',
      desc: '',
      args: [],
    );
  }

  /// `Terms of Use`
  String get proTerms {
    return Intl.message('Terms of Use', name: 'proTerms', desc: '', args: []);
  }

  /// `Payment is charged to your Apple ID. The subscription renews automatically at the same price unless you cancel at least 24 hours before the period ends. Manage or cancel it in your App Store settings.`
  String get proLegal {
    return Intl.message(
      'Payment is charged to your Apple ID. The subscription renews automatically at the same price unless you cancel at least 24 hours before the period ends. Manage or cancel it in your App Store settings.',
      name: 'proLegal',
      desc: '',
      args: [],
    );
  }

  /// `You pay on safini.fun through Paddle, our reseller. The subscription renews automatically at the same price until you cancel. Manage or cancel it in your Safini account on safini.fun.`
  String get proLegalWeb {
    return Intl.message(
      'You pay on safini.fun through Paddle, our reseller. The subscription renews automatically at the same price until you cancel. Manage or cancel it in your Safini account on safini.fun.',
      name: 'proLegalWeb',
      desc: '',
      args: [],
    );
  }

  /// `Your family has Safini Pro`
  String get proActiveTitle {
    return Intl.message(
      'Your family has Safini Pro',
      name: 'proActiveTitle',
      desc: '',
      args: [],
    );
  }

  /// `Manage subscription`
  String get proManage {
    return Intl.message(
      'Manage subscription',
      name: 'proManage',
      desc: '',
      args: [],
    );
  }

  /// `Apple couldn't charge your card. Update it to keep Pro.`
  String get proPaymentIssue {
    return Intl.message(
      'Apple couldn\'t charge your card. Update it to keep Pro.',
      name: 'proPaymentIssue',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't reach the App Store.`
  String get proStoreUnavailable {
    return Intl.message(
      'Couldn\'t reach the App Store.',
      name: 'proStoreUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `Welcome to Safini Pro!`
  String get proWelcome {
    return Intl.message(
      'Welcome to Safini Pro!',
      name: 'proWelcome',
      desc: '',
      args: [],
    );
  }

  /// `Safini Pro is restored.`
  String get proRestored {
    return Intl.message(
      'Safini Pro is restored.',
      name: 'proRestored',
      desc: '',
      args: [],
    );
  }

  /// `No Safini Pro subscription on this Apple ID.`
  String get proNothingToRestore {
    return Intl.message(
      'No Safini Pro subscription on this Apple ID.',
      name: 'proNothingToRestore',
      desc: '',
      args: [],
    );
  }

  /// `Waiting for approval. Pro turns on once it's approved.`
  String get proPending {
    return Intl.message(
      'Waiting for approval. Pro turns on once it\'s approved.',
      name: 'proPending',
      desc: '',
      args: [],
    );
  }

  /// `The purchase didn't go through. Try again.`
  String get proFailed {
    return Intl.message(
      'The purchase didn\'t go through. Try again.',
      name: 'proFailed',
      desc: '',
      args: [],
    );
  }

  /// `Payment received. Pro turns on in a minute.`
  String get proActivating {
    return Intl.message(
      'Payment received. Pro turns on in a minute.',
      name: 'proActivating',
      desc: '',
      args: [],
    );
  }

  /// `Another parent in your family pays for Safini Pro. Only they can change or cancel it.`
  String get proPaidByOtherParent {
    return Intl.message(
      'Another parent in your family pays for Safini Pro. Only they can change or cancel it.',
      name: 'proPaidByOtherParent',
      desc: '',
      args: [],
    );
  }

  /// `That's the free plan's limit`
  String get freeLimitTitle {
    return Intl.message(
      'That\'s the free plan\'s limit',
      name: 'freeLimitTitle',
      desc: '',
      args: [],
    );
  }

  /// `The free plan has one child. With Safini Pro you can add every child in your family.`
  String get freeLimitChildren {
    return Intl.message(
      'The free plan has one child. With Safini Pro you can add every child in your family.',
      name: 'freeLimitChildren',
      desc: '',
      args: [],
    );
  }

  /// `The free plan limits five apps per child. With Safini Pro you can limit every app.`
  String get freeLimitApps {
    return Intl.message(
      'The free plan limits five apps per child. With Safini Pro you can limit every app.',
      name: 'freeLimitApps',
      desc: '',
      args: [],
    );
  }

  /// `The free plan repeats five tasks per child. With Safini Pro every task can repeat.`
  String get freeLimitTasks {
    return Intl.message(
      'The free plan repeats five tasks per child. With Safini Pro every task can repeat.',
      name: 'freeLimitTasks',
      desc: '',
      args: [],
    );
  }

  /// `See Safini Pro`
  String get freeLimitSeePro {
    return Intl.message(
      'See Safini Pro',
      name: 'freeLimitSeePro',
      desc: '',
      args: [],
    );
  }

  /// `{name}'s limits are paused`
  String proLockedTitle(Object name) {
    return Intl.message(
      '$name\'s limits are paused',
      name: 'proLockedTitle',
      desc: '',
      args: [name],
    );
  }

  /// `Safini Pro has ended. The free plan covers one child, so {name}'s app limits, daily time and repeating tasks are paused. Nothing is deleted: with Pro, everything comes back as it was.`
  String proLockedBody(Object name) {
    return Intl.message(
      'Safini Pro has ended. The free plan covers one child, so $name\'s app limits, daily time and repeating tasks are paused. Nothing is deleted: with Pro, everything comes back as it was.',
      name: 'proLockedBody',
      desc: '',
      args: [name],
    );
  }

  /// `Plans are managed in your Safini account.`
  String get freeLimitWeb {
    return Intl.message(
      'Plans are managed in your Safini account.',
      name: 'freeLimitWeb',
      desc: '',
      args: [],
    );
  }

  /// `Start free trial`
  String get proStartTrial {
    return Intl.message(
      'Start free trial',
      name: 'proStartTrial',
      desc: '',
      args: [],
    );
  }

  /// `{trial}, then {price}`
  String proTrialThen(Object trial, Object price) {
    return Intl.message(
      '$trial, then $price',
      name: 'proTrialThen',
      desc: '',
      args: [trial, price],
    );
  }

  /// `{count, plural, one{{count} day free} other{{count} days free}}`
  String proTrialDays(num count) {
    return Intl.plural(
      count,
      one: '$count day free',
      other: '$count days free',
      name: 'proTrialDays',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, one{{count} week free} other{{count} weeks free}}`
  String proTrialWeeks(num count) {
    return Intl.plural(
      count,
      one: '$count week free',
      other: '$count weeks free',
      name: 'proTrialWeeks',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, one{{count} month free} other{{count} months free}}`
  String proTrialMonths(num count) {
    return Intl.plural(
      count,
      one: '$count month free',
      other: '$count months free',
      name: 'proTrialMonths',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, one{{count} year free} other{{count} years free}}`
  String proTrialYears(num count) {
    return Intl.plural(
      count,
      one: '$count year free',
      other: '$count years free',
      name: 'proTrialYears',
      desc: '',
      args: [count],
    );
  }

  /// `Nothing is charged during the free trial. Cancel at least 24 hours before it ends and you pay nothing; otherwise the subscription starts when the trial ends.`
  String get proLegalTrial {
    return Intl.message(
      'Nothing is charged during the free trial. Cancel at least 24 hours before it ends and you pay nothing; otherwise the subscription starts when the trial ends.',
      name: 'proLegalTrial',
      desc: '',
      args: [],
    );
  }

  /// `Free trial until {date}`
  String proTrialUntil(Object date) {
    return Intl.message(
      'Free trial until $date',
      name: 'proTrialUntil',
      desc: '',
      args: [date],
    );
  }

  /// `Promo code`
  String get promoTitle {
    return Intl.message('Promo code', name: 'promoTitle', desc: '', args: []);
  }

  /// `Enter code`
  String get promoHint {
    return Intl.message('Enter code', name: 'promoHint', desc: '', args: []);
  }

  /// `Apply`
  String get promoApply {
    return Intl.message('Apply', name: 'promoApply', desc: '', args: []);
  }

  /// `Promo code applied. Your family has Safini Pro.`
  String get promoApplied {
    return Intl.message(
      'Promo code applied. Your family has Safini Pro.',
      name: 'promoApplied',
      desc: '',
      args: [],
    );
  }

  /// `This promo code isn't valid.`
  String get promoInvalid {
    return Intl.message(
      'This promo code isn\'t valid.',
      name: 'promoInvalid',
      desc: '',
      args: [],
    );
  }

  /// `This promo code has been used up.`
  String get promoUsedUp {
    return Intl.message(
      'This promo code has been used up.',
      name: 'promoUsedUp',
      desc: '',
      args: [],
    );
  }

  /// `Your family already used this promo code.`
  String get promoAlreadyUsed {
    return Intl.message(
      'Your family already used this promo code.',
      name: 'promoAlreadyUsed',
      desc: '',
      args: [],
    );
  }

  /// `Your family already has Safini Pro.`
  String get promoAlreadyPro {
    return Intl.message(
      'Your family already has Safini Pro.',
      name: 'promoAlreadyPro',
      desc: '',
      args: [],
    );
  }

  /// `Too many tries. Wait a few minutes and try again.`
  String get promoTooMany {
    return Intl.message(
      'Too many tries. Wait a few minutes and try again.',
      name: 'promoTooMany',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't check the code. Try again.`
  String get promoFailed {
    return Intl.message(
      'Couldn\'t check the code. Try again.',
      name: 'promoFailed',
      desc: '',
      args: [],
    );
  }

  /// `Your plan and payments are managed in your Safini account. You stay signed in. Have a promo code? Enter it below.`
  String get proWebLede {
    return Intl.message(
      'Your plan and payments are managed in your Safini account. You stay signed in. Have a promo code? Enter it below.',
      name: 'proWebLede',
      desc: '',
      args: [],
    );
  }

  /// `Manage account`
  String get proBuyOnWeb {
    return Intl.message(
      'Manage account',
      name: 'proBuyOnWeb',
      desc: '',
      args: [],
    );
  }

  /// `Plan and account`
  String get planAccountTitle {
    return Intl.message(
      'Plan and account',
      name: 'planAccountTitle',
      desc: '',
      args: [],
    );
  }

  /// `Manage on safini.fun`
  String get proManageOnWeb {
    return Intl.message(
      'Manage on safini.fun',
      name: 'proManageOnWeb',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't open safini.fun. Try again.`
  String get proWebFailed {
    return Intl.message(
      'Couldn\'t open safini.fun. Try again.',
      name: 'proWebFailed',
      desc: '',
      args: [],
    );
  }

  /// `The free plan has one parent. With Safini Pro a second parent can join your family.`
  String get freeLimitParents {
    return Intl.message(
      'The free plan has one parent. With Safini Pro a second parent can join your family.',
      name: 'freeLimitParents',
      desc: '',
      args: [],
    );
  }

  /// `Fini`
  String get tabFini {
    return Intl.message('Fini', name: 'tabFini', desc: '', args: []);
  }

  /// `Goals`
  String get finiGoalsHeader {
    return Intl.message('Goals', name: 'finiGoalsHeader', desc: '', args: []);
  }

  /// `Add a goal`
  String get finiAddGoal {
    return Intl.message('Add a goal', name: 'finiAddGoal', desc: '', args: []);
  }

  /// `Add a goal for {name}`
  String finiAddGoalFor(Object name) {
    return Intl.message(
      'Add a goal for $name',
      name: 'finiAddGoalFor',
      desc: '',
      args: [name],
    );
  }

  /// `What Fini can do`
  String get finiWhatItCanDo {
    return Intl.message(
      'What Fini can do',
      name: 'finiWhatItCanDo',
      desc: '',
      args: [],
    );
  }

  /// `{on} of {total} on`
  String finiSwitchesOn(Object on, Object total) {
    return Intl.message(
      '$on of $total on',
      name: 'finiSwitchesOn',
      desc: '',
      args: [on, total],
    );
  }

  /// `Activity`
  String get finiActivity {
    return Intl.message('Activity', name: 'finiActivity', desc: '', args: []);
  }

  /// `{count, plural, =0{Nothing yet today} =1{1 thing today} other{{count} things today}}`
  String finiThingsToday(num count) {
    return Intl.plural(
      count,
      zero: 'Nothing yet today',
      one: '1 thing today',
      other: '$count things today',
      name: 'finiThingsToday',
      desc: '',
      args: [count],
    );
  }

  /// `Needs you`
  String get finiNeedsYou {
    return Intl.message('Needs you', name: 'finiNeedsYou', desc: '', args: []);
  }

  /// `Approve`
  String get finiApprove {
    return Intl.message('Approve', name: 'finiApprove', desc: '', args: []);
  }

  /// `Not now`
  String get finiNotNow {
    return Intl.message('Not now', name: 'finiNotNow', desc: '', args: []);
  }

  /// `Undo`
  String get finiUndo {
    return Intl.message('Undo', name: 'finiUndo', desc: '', args: []);
  }

  /// `What it looked at`
  String get finiWhatItLookedAt {
    return Intl.message(
      'What it looked at',
      name: 'finiWhatItLookedAt',
      desc: '',
      args: [],
    );
  }

  /// `Never the child's name or photos`
  String get finiNeverNames {
    return Intl.message(
      'Never the child\'s name or photos',
      name: 'finiNeverNames',
      desc: '',
      args: [],
    );
  }

  /// `Pick a goal for {name} and I'll take it from here.`
  String finiStatusNoGoals(Object name) {
    return Intl.message(
      'Pick a goal for $name and I\'ll take it from here.',
      name: 'finiStatusNoGoals',
      desc: '',
      args: [name],
    );
  }

  /// `{count, plural, =1{1 thing needs you.} other{{count} things need you.}}`
  String finiStatusPending(num count) {
    return Intl.plural(
      count,
      one: '1 thing needs you.',
      other: '$count things need you.',
      name: 'finiStatusPending',
      desc: '',
      args: [count],
    );
  }

  /// `I'm paused for {name}. Every rule stays as it is.`
  String finiStatusPaused(Object name) {
    return Intl.message(
      'I\'m paused for $name. Every rule stays as it is.',
      name: 'finiStatusPaused',
      desc: '',
      args: [name],
    );
  }

  /// `I'll suggest changes for {name}; you decide.`
  String finiStatusSuggest(Object name) {
    return Intl.message(
      'I\'ll suggest changes for $name; you decide.',
      name: 'finiStatusSuggest',
      desc: '',
      args: [name],
    );
  }

  /// `I'm on it for {name}. Next small step on Monday.`
  String finiStatusOnTrack(Object name) {
    return Intl.message(
      'I\'m on it for $name. Next small step on Monday.',
      name: 'finiStatusOnTrack',
      desc: '',
      args: [name],
    );
  }

  /// `I never loosen a limit without your OK.`
  String get finiPromise {
    return Intl.message(
      'I never loosen a limit without your OK.',
      name: 'finiPromise',
      desc: '',
      args: [],
    );
  }

  /// `Add your child to meet Fini.`
  String get finiNoChild {
    return Intl.message(
      'Add your child to meet Fini.',
      name: 'finiNoChild',
      desc: '',
      args: [],
    );
  }

  /// `Fini starts once {name}'s phone is connected.`
  String finiNotConnected(Object name) {
    return Intl.message(
      'Fini starts once $name\'s phone is connected.',
      name: 'finiNotConnected',
      desc: '',
      args: [name],
    );
  }

  /// `Limits work; step-by-step plans need Android for now.`
  String get finiIosNote {
    return Intl.message(
      'Limits work; step-by-step plans need Android for now.',
      name: 'finiIosNote',
      desc: '',
      args: [],
    );
  }

  /// `Pick a goal`
  String get finiPickGoal {
    return Intl.message(
      'Pick a goal',
      name: 'finiPickGoal',
      desc: '',
      args: [],
    );
  }

  /// `Less gaming`
  String get goalGames {
    return Intl.message('Less gaming', name: 'goalGames', desc: '', args: []);
  }

  /// `Less scrolling`
  String get goalScrolling {
    return Intl.message(
      'Less scrolling',
      name: 'goalScrolling',
      desc: '',
      args: [],
    );
  }

  /// `Less video`
  String get goalVideo {
    return Intl.message('Less video', name: 'goalVideo', desc: '', args: []);
  }

  /// `Homework first`
  String get goalHomework {
    return Intl.message(
      'Homework first',
      name: 'goalHomework',
      desc: '',
      args: [],
    );
  }

  /// `Bedtime`
  String get goalBedtime {
    return Intl.message('Bedtime', name: 'goalBedtime', desc: '', args: []);
  }

  /// `School hours`
  String get goalSchool {
    return Intl.message('School hours', name: 'goalSchool', desc: '', args: []);
  }

  /// `Screen-free dinner`
  String get goalDinner {
    return Intl.message(
      'Screen-free dinner',
      name: 'goalDinner',
      desc: '',
      args: [],
    );
  }

  /// `Learning apps free`
  String get goalLearning {
    return Intl.message(
      'Learning apps free',
      name: 'goalLearning',
      desc: '',
      args: [],
    );
  }

  /// `Roblox, Minecraft, Brawl Stars…`
  String get goalGamesSub {
    return Intl.message(
      'Roblox, Minecraft, Brawl Stars…',
      name: 'goalGamesSub',
      desc: '',
      args: [],
    );
  }

  /// `TikTok, Shorts, Reels`
  String get goalScrollingSub {
    return Intl.message(
      'TikTok, Shorts, Reels',
      name: 'goalScrollingSub',
      desc: '',
      args: [],
    );
  }

  /// `YouTube, not Shorts · soon`
  String get goalVideoSub {
    return Intl.message(
      'YouTube, not Shorts · soon',
      name: 'goalVideoSub',
      desc: '',
      args: [],
    );
  }

  /// `Games open when it's done`
  String get goalHomeworkSub {
    return Intl.message(
      'Games open when it\'s done',
      name: 'goalHomeworkSub',
      desc: '',
      args: [],
    );
  }

  /// `Duolingo never counts`
  String get goalLearningSub {
    return Intl.message(
      'Duolingo never counts',
      name: 'goalLearningSub',
      desc: '',
      args: [],
    );
  }

  /// `Added`
  String get goalAdded {
    return Intl.message('Added', name: 'goalAdded', desc: '', args: []);
  }

  /// `{time} a day`
  String goalMinutesADay(Object time) {
    return Intl.message(
      '$time a day',
      name: 'goalMinutesADay',
      desc: '',
      args: [time],
    );
  }

  /// `{from}-{to}`
  String goalWindow(Object from, Object to) {
    return Intl.message(
      '$from-$to',
      name: 'goalWindow',
      desc: '',
      args: [from, to],
    );
  }

  /// `Screens off {from}-{to}`
  String goalScreensOff(Object from, Object to) {
    return Intl.message(
      'Screens off $from-$to',
      name: 'goalScreensOff',
      desc: '',
      args: [from, to],
    );
  }

  /// `No more than`
  String get goalNoMoreThan {
    return Intl.message(
      'No more than',
      name: 'goalNoMoreThan',
      desc: '',
      args: [],
    );
  }

  /// `a day, all of them together`
  String get goalADayTogether {
    return Intl.message(
      'a day, all of them together',
      name: 'goalADayTogether',
      desc: '',
      args: [],
    );
  }

  /// `The plan`
  String get goalThePlan {
    return Intl.message('The plan', name: 'goalThePlan', desc: '', args: []);
  }

  /// `Gentle`
  String get paceGentle {
    return Intl.message('Gentle', name: 'paceGentle', desc: '', args: []);
  }

  /// `Steady`
  String get paceSteady {
    return Intl.message('Steady', name: 'paceSteady', desc: '', args: []);
  }

  /// `Right away`
  String get paceNow {
    return Intl.message('Right away', name: 'paceNow', desc: '', args: []);
  }

  /// `About {start} a day now. A small step every Monday, {target} in {weeks} weeks.`
  String goalPlanText(Object start, Object target, Object weeks) {
    return Intl.message(
      'About $start a day now. A small step every Monday, $target in $weeks weeks.',
      name: 'goalPlanText',
      desc: '',
      args: [start, target, weeks],
    );
  }

  /// `Starts tomorrow at {target}. Expect some push-back the first days.`
  String goalPlanNow(Object target) {
    return Intl.message(
      'Starts tomorrow at $target. Expect some push-back the first days.',
      name: 'goalPlanNow',
      desc: '',
      args: [target],
    );
  }

  /// `I'll watch 3 days of usage first, then plan the steps.`
  String get goalPlanWatching {
    return Intl.message(
      'I\'ll watch 3 days of usage first, then plan the steps.',
      name: 'goalPlanWatching',
      desc: '',
      args: [],
    );
  }

  /// `now`
  String get goalWeekNow {
    return Intl.message('now', name: 'goalWeekNow', desc: '', args: []);
  }

  /// `wk {n}`
  String goalWeekN(Object n) {
    return Intl.message('wk $n', name: 'goalWeekN', desc: '', args: [n]);
  }

  /// `Extra on weekends`
  String get goalWeekendExtra {
    return Intl.message(
      'Extra on weekends',
      name: 'goalWeekendExtra',
      desc: '',
      args: [],
    );
  }

  /// `+30 min Saturday and Sunday`
  String get goalWeekendExtraSub {
    return Intl.message(
      '+30 min Saturday and Sunday',
      name: 'goalWeekendExtraSub',
      desc: '',
      args: [],
    );
  }

  /// `Remove goal`
  String get goalRemove {
    return Intl.message('Remove goal', name: 'goalRemove', desc: '', args: []);
  }

  /// `Limits it already set stay as they are.`
  String get goalRemoveNote {
    return Intl.message(
      'Limits it already set stay as they are.',
      name: 'goalRemoveNote',
      desc: '',
      args: [],
    );
  }

  /// `From`
  String get goalFrom {
    return Intl.message('From', name: 'goalFrom', desc: '', args: []);
  }

  /// `Until`
  String get goalUntil {
    return Intl.message('Until', name: 'goalUntil', desc: '', args: []);
  }

  /// `Games stay closed until a study task is approved.`
  String get goalHomeworkDetail {
    return Intl.message(
      'Games stay closed until a study task is approved.',
      name: 'goalHomeworkDetail',
      desc: '',
      args: [],
    );
  }

  /// `Learning apps never count against a limit.`
  String get goalLearningDetail {
    return Intl.message(
      'Learning apps never count against a limit.',
      name: 'goalLearningDetail',
      desc: '',
      args: [],
    );
  }

  /// `Fini sorts apps into this goal as it learns them.`
  String get goalPoolNote {
    return Intl.message(
      'Fini sorts apps into this goal as it learns them.',
      name: 'goalPoolNote',
      desc: '',
      args: [],
    );
  }

  /// `On its own`
  String get finiOnItsOwn {
    return Intl.message('On its own', name: 'finiOnItsOwn', desc: '', args: []);
  }

  /// `Fini acts on his own`
  String get finiActAlone {
    return Intl.message(
      'Fini acts on his own',
      name: 'finiActAlone',
      desc: '',
      args: [],
    );
  }

  /// `Off: Fini asks you before every step`
  String get finiActAloneSub {
    return Intl.message(
      'Off: Fini asks you before every step',
      name: 'finiActAloneSub',
      desc: '',
      args: [],
    );
  }

  /// `Lower the limit bit by bit`
  String get finiRuleLower {
    return Intl.message(
      'Lower the limit bit by bit',
      name: 'finiRuleLower',
      desc: '',
      args: [],
    );
  }

  /// `Every Monday, as in the plan`
  String get finiRuleLowerSub {
    return Intl.message(
      'Every Monday, as in the plan',
      name: 'finiRuleLowerSub',
      desc: '',
      args: [],
    );
  }

  /// `Sort new apps`
  String get finiRuleSort {
    return Intl.message(
      'Sort new apps',
      name: 'finiRuleSort',
      desc: '',
      args: [],
    );
  }

  /// `A new game falls under the games limit at once`
  String get finiRuleSortSub {
    return Intl.message(
      'A new game falls under the games limit at once',
      name: 'finiRuleSortSub',
      desc: '',
      args: [],
    );
  }

  /// `Check tasks done in apps`
  String get finiRuleUsage {
    return Intl.message(
      'Check tasks done in apps',
      name: 'finiRuleUsage',
      desc: '',
      args: [],
    );
  }

  /// `10 minutes in Duolingo, coins come on their own`
  String get finiRuleUsageSub {
    return Intl.message(
      '10 minutes in Duolingo, coins come on their own',
      name: 'finiRuleUsageSub',
      desc: '',
      args: [],
    );
  }

  /// `Check task photos`
  String get finiRulePhoto {
    return Intl.message(
      'Check task photos',
      name: 'finiRulePhoto',
      desc: '',
      args: [],
    );
  }

  /// `A clear photo is approved, otherwise Fini asks you`
  String get finiRulePhotoSub {
    return Intl.message(
      'A clear photo is approved, otherwise Fini asks you',
      name: 'finiRulePhotoSub',
      desc: '',
      args: [],
    );
  }

  /// `Give bonus time`
  String get finiRuleTime {
    return Intl.message(
      'Give bonus time',
      name: 'finiRuleTime',
      desc: '',
      args: [],
    );
  }

  /// `Up to {minutes} min a day when the child tried hard`
  String finiRuleTimeSub(Object minutes) {
    return Intl.message(
      'Up to $minutes min a day when the child tried hard',
      name: 'finiRuleTimeSub',
      desc: '',
      args: [minutes],
    );
  }

  /// `Always asks you`
  String get finiAlwaysAsks {
    return Intl.message(
      'Always asks you',
      name: 'finiAlwaysAsks',
      desc: '',
      args: [],
    );
  }

  /// `Raising any limit`
  String get finiAskRaise {
    return Intl.message(
      'Raising any limit',
      name: 'finiAskRaise',
      desc: '',
      args: [],
    );
  }

  /// `Unblocking an app`
  String get finiAskUnblock {
    return Intl.message(
      'Unblocking an app',
      name: 'finiAskUnblock',
      desc: '',
      args: [],
    );
  }

  /// `Saying no to a task`
  String get finiAskReject {
    return Intl.message(
      'Saying no to a task',
      name: 'finiAskReject',
      desc: '',
      args: [],
    );
  }

  /// `Coins beyond a task's reward`
  String get finiAskCoins {
    return Intl.message(
      'Coins beyond a task\'s reward',
      name: 'finiAskCoins',
      desc: '',
      args: [],
    );
  }

  /// `Pause Fini for {name}`
  String finiPauseFor(Object name) {
    return Intl.message(
      'Pause Fini for $name',
      name: 'finiPauseFor',
      desc: '',
      args: [name],
    );
  }

  /// `Turn Fini back on for {name}`
  String finiResumeFor(Object name) {
    return Intl.message(
      'Turn Fini back on for $name',
      name: 'finiResumeFor',
      desc: '',
      args: [name],
    );
  }

  /// `Pausing keeps every rule as it is now.`
  String get finiPauseNote {
    return Intl.message(
      'Pausing keeps every rule as it is now.',
      name: 'finiPauseNote',
      desc: '',
      args: [],
    );
  }

  /// `Everything Fini did for {name}`
  String finiActivitySub(Object name) {
    return Intl.message(
      'Everything Fini did for $name',
      name: 'finiActivitySub',
      desc: '',
      args: [name],
    );
  }

  /// `Nothing yet. What Fini does shows up here, with Undo.`
  String get finiActivityEmpty {
    return Intl.message(
      'Nothing yet. What Fini does shows up here, with Undo.',
      name: 'finiActivityEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Today`
  String get finiDayToday {
    return Intl.message('Today', name: 'finiDayToday', desc: '', args: []);
  }

  /// `Earlier`
  String get finiDayEarlier {
    return Intl.message('Earlier', name: 'finiDayEarlier', desc: '', args: []);
  }

  /// `Notifications`
  String get notificationsTitle {
    return Intl.message(
      'Notifications',
      name: 'notificationsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Mark all as read`
  String get notificationsReadAll {
    return Intl.message(
      'Mark all as read',
      name: 'notificationsReadAll',
      desc: '',
      args: [],
    );
  }

  /// `Nothing yet. Everything Safini sends you will show up here.`
  String get notificationsEmpty {
    return Intl.message(
      'Nothing yet. Everything Safini sends you will show up here.',
      name: 'notificationsEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Hi, {name}!`
  String interviewHi(Object name) {
    return Intl.message(
      'Hi, $name!',
      name: 'interviewHi',
      desc: '',
      args: [name],
    );
  }

  /// `Hi!`
  String get interviewHiNoName {
    return Intl.message('Hi!', name: 'interviewHiNoName', desc: '', args: []);
  }

  /// `Share your experience with Safini in a 5-minute phone call. Leave your WhatsApp and we'll get in touch. As a thank-you, you get 1 month of Safini Pro free.`
  String get interviewBodyFree {
    return Intl.message(
      'Share your experience with Safini in a 5-minute phone call. Leave your WhatsApp and we\'ll get in touch. As a thank-you, you get 1 month of Safini Pro free.',
      name: 'interviewBodyFree',
      desc: '',
      args: [],
    );
  }

  /// `Share your experience with Safini in a 5-minute phone call. Leave your WhatsApp and we'll get in touch. As a thank-you, we'll add 1 month to your Safini Pro.`
  String get interviewBodyPro {
    return Intl.message(
      'Share your experience with Safini in a 5-minute phone call. Leave your WhatsApp and we\'ll get in touch. As a thank-you, we\'ll add 1 month to your Safini Pro.',
      name: 'interviewBodyPro',
      desc: '',
      args: [],
    );
  }

  /// `Enter your number with the country code, for example +996 555 123 456.`
  String get interviewBadNumber {
    return Intl.message(
      'Enter your number with the country code, for example +996 555 123 456.',
      name: 'interviewBadNumber',
      desc: '',
      args: [],
    );
  }

  /// `Send`
  String get interviewSend {
    return Intl.message('Send', name: 'interviewSend', desc: '', args: []);
  }

  /// `Not now`
  String get interviewNotNow {
    return Intl.message('Not now', name: 'interviewNotNow', desc: '', args: []);
  }

  /// `Thank you!`
  String get interviewThanksTitle {
    return Intl.message(
      'Thank you!',
      name: 'interviewThanksTitle',
      desc: '',
      args: [],
    );
  }

  /// `We'll message you on WhatsApp soon. Your month of Pro comes right after the call.`
  String get interviewThanksBody {
    return Intl.message(
      'We\'ll message you on WhatsApp soon. Your month of Pro comes right after the call.',
      name: 'interviewThanksBody',
      desc: '',
      args: [],
    );
  }

  /// `Set {app} to {time} a day`
  String finiDidLimit(Object app, Object time) {
    return Intl.message(
      'Set $app to $time a day',
      name: 'finiDidLimit',
      desc: '',
      args: [app, time],
    );
  }

  /// `Blocked {app}`
  String finiDidBlock(Object app) {
    return Intl.message(
      'Blocked $app',
      name: 'finiDidBlock',
      desc: '',
      args: [app],
    );
  }

  /// `Unblocked {app}`
  String finiDidUnblock(Object app) {
    return Intl.message(
      'Unblocked $app',
      name: 'finiDidUnblock',
      desc: '',
      args: [app],
    );
  }

  /// `Approved a task`
  String get finiDidApprove {
    return Intl.message(
      'Approved a task',
      name: 'finiDidApprove',
      desc: '',
      args: [],
    );
  }

  /// `Sent a task back`
  String get finiDidReject {
    return Intl.message(
      'Sent a task back',
      name: 'finiDidReject',
      desc: '',
      args: [],
    );
  }

  /// `Gave {minutes} min extra`
  String finiDidGrant(Object minutes) {
    return Intl.message(
      'Gave $minutes min extra',
      name: 'finiDidGrant',
      desc: '',
      args: [minutes],
    );
  }

  /// `Suggested new tasks`
  String get finiDidTasks {
    return Intl.message(
      'Suggested new tasks',
      name: 'finiDidTasks',
      desc: '',
      args: [],
    );
  }

  /// `Drafted a goal`
  String get finiDidGoal {
    return Intl.message(
      'Drafted a goal',
      name: 'finiDidGoal',
      desc: '',
      args: [],
    );
  }

  /// `Sent a note to {name}`
  String finiDidMessage(Object name) {
    return Intl.message(
      'Sent a note to $name',
      name: 'finiDidMessage',
      desc: '',
      args: [name],
    );
  }

  /// `Undone`
  String get finiResultUndone {
    return Intl.message('Undone', name: 'finiResultUndone', desc: '', args: []);
  }

  /// `You said no`
  String get finiResultDismissed {
    return Intl.message(
      'You said no',
      name: 'finiResultDismissed',
      desc: '',
      args: [],
    );
  }

  /// `You said yes`
  String get finiResultAccepted {
    return Intl.message(
      'You said yes',
      name: 'finiResultAccepted',
      desc: '',
      args: [],
    );
  }

  /// `Not allowed, so it didn't run`
  String get finiResultRefused {
    return Intl.message(
      'Not allowed, so it didn\'t run',
      name: 'finiResultRefused',
      desc: '',
      args: [],
    );
  }

  /// `{name} asks for {minutes} more minutes`
  String finiAskGrant(Object name, Object minutes) {
    return Intl.message(
      '$name asks for $minutes more minutes',
      name: 'finiAskGrant',
      desc: '',
      args: [name, minutes],
    );
  }

  /// `Lower {app} to {time} a day?`
  String finiAskLimit(Object app, Object time) {
    return Intl.message(
      'Lower $app to $time a day?',
      name: 'finiAskLimit',
      desc: '',
      args: [app, time],
    );
  }

  /// `Raise {app} to {time} a day?`
  String finiAskRaiseLimit(Object app, Object time) {
    return Intl.message(
      'Raise $app to $time a day?',
      name: 'finiAskRaiseLimit',
      desc: '',
      args: [app, time],
    );
  }

  /// `Approve this task?`
  String get finiAskApprove {
    return Intl.message(
      'Approve this task?',
      name: 'finiAskApprove',
      desc: '',
      args: [],
    );
  }

  /// `Fini has a suggestion`
  String get finiAskGeneric {
    return Intl.message(
      'Fini has a suggestion',
      name: 'finiAskGeneric',
      desc: '',
      args: [],
    );
  }

  /// `Give {minutes} min`
  String finiGive(Object minutes) {
    return Intl.message(
      'Give $minutes min',
      name: 'finiGive',
      desc: '',
      args: [minutes],
    );
  }

  /// `Done`
  String get finiDone {
    return Intl.message('Done', name: 'finiDone', desc: '', args: []);
  }

  /// `Hi, I'm Fini! Who are we helping?`
  String get obHiWho {
    return Intl.message(
      'Hi, I\'m Fini! Who are we helping?',
      name: 'obHiWho',
      desc: '',
      args: [],
    );
  }

  /// `Child's name`
  String get obChildName {
    return Intl.message(
      'Child\'s name',
      name: 'obChildName',
      desc: '',
      args: [],
    );
  }

  /// `16+`
  String get obAge16Plus {
    return Intl.message('16+', name: 'obAge16Plus', desc: '', args: []);
  }

  /// `Their phone`
  String get obTheirPhone {
    return Intl.message(
      'Their phone',
      name: 'obTheirPhone',
      desc: '',
      args: [],
    );
  }

  /// `Android`
  String get obAndroid {
    return Intl.message('Android', name: 'obAndroid', desc: '', args: []);
  }

  /// `iPhone`
  String get obIphone {
    return Intl.message('iPhone', name: 'obIphone', desc: '', args: []);
  }

  /// `Skip`
  String get obSkip {
    return Intl.message('Skip', name: 'obSkip', desc: '', args: []);
  }

  /// `Long time no see`
  String get snowAwayTitle {
    return Intl.message(
      'Long time no see',
      name: 'snowAwayTitle',
      desc: '',
      args: [],
    );
  }

  /// `Fini got snowed in`
  String get snowAwayBody {
    return Intl.message(
      'Fini got snowed in',
      name: 'snowAwayBody',
      desc: '',
      args: [],
    );
  }

  /// `Wipe off the snow`
  String get snowWipeTitle {
    return Intl.message(
      'Wipe off the snow',
      name: 'snowWipeTitle',
      desc: '',
      args: [],
    );
  }

  /// `Slide your finger across the screen`
  String get snowWipeBody {
    return Intl.message(
      'Slide your finger across the screen',
      name: 'snowWipeBody',
      desc: '',
      args: [],
    );
  }

  /// `Yay, you're back!`
  String get snowBackTitle {
    return Intl.message(
      'Yay, you\'re back!',
      name: 'snowBackTitle',
      desc: '',
      args: [],
    );
  }

  /// `Fini woke up and was waiting for you`
  String get snowBackBody {
    return Intl.message(
      'Fini woke up and was waiting for you',
      name: 'snowBackBody',
      desc: '',
      args: [],
    );
  }

  /// `What would you like to change for {name}?`
  String obGoalsTitle(Object name) {
    return Intl.message(
      'What would you like to change for $name?',
      name: 'obGoalsTitle',
      desc: '',
      args: [name],
    );
  }

  /// `Pick as many as you like.`
  String get obGoalsSub {
    return Intl.message(
      'Pick as many as you like.',
      name: 'obGoalsSub',
      desc: '',
      args: [],
    );
  }

  /// `Set the limits you want`
  String get obTuneTitle {
    return Intl.message(
      'Set the limits you want',
      name: 'obTuneTitle',
      desc: '',
      args: [],
    );
  }

  /// `Where you want to end up. Fini gets {name} there step by step.`
  String obTuneSub(Object name) {
    return Intl.message(
      'Where you want to end up. Fini gets $name there step by step.',
      name: 'obTuneSub',
      desc: '',
      args: [name],
    );
  }

  /// `a day, at most`
  String get obADayAtMost {
    return Intl.message(
      'a day, at most',
      name: 'obADayAtMost',
      desc: '',
      args: [],
    );
  }

  /// `Games open after this task`
  String get obHomeworkGate {
    return Intl.message(
      'Games open after this task',
      name: 'obHomeworkGate',
      desc: '',
      args: [],
    );
  }

  /// `Any study task you approve`
  String get obAnyStudyTask {
    return Intl.message(
      'Any study task you approve',
      name: 'obAnyStudyTask',
      desc: '',
      args: [],
    );
  }

  /// `Not sure? These are our suggested starting points for age {age}. You can change them any time.`
  String obSuggested(Object age) {
    return Intl.message(
      'Not sure? These are our suggested starting points for age $age. You can change them any time.',
      name: 'obSuggested',
      desc: '',
      args: [age],
    );
  }

  /// `Here's my plan. No sudden cut-offs, so fewer fights.`
  String get obPlanTitle {
    return Intl.message(
      'Here\'s my plan. No sudden cut-offs, so fewer fights.',
      name: 'obPlanTitle',
      desc: '',
      args: [],
    );
  }

  /// `First 3 days: I watch`
  String get obPlanWatchTitle {
    return Intl.message(
      'First 3 days: I watch',
      name: 'obPlanWatchTitle',
      desc: '',
      args: [],
    );
  }

  /// `Once {name}'s phone is connected I learn a normal day. Nothing changes yet.`
  String obPlanWatchBody(Object name) {
    return Intl.message(
      'Once $name\'s phone is connected I learn a normal day. Nothing changes yet.',
      name: 'obPlanWatchBody',
      desc: '',
      args: [name],
    );
  }

  /// `Every Monday: a small step`
  String get obPlanMondayTitle {
    return Intl.message(
      'Every Monday: a small step',
      name: 'obPlanMondayTitle',
      desc: '',
      args: [],
    );
  }

  /// `About a quarter less each week, until each limit reaches what you set.`
  String get obPlanMondayBody {
    return Intl.message(
      'About a quarter less each week, until each limit reaches what you set.',
      name: 'obPlanMondayBody',
      desc: '',
      args: [],
    );
  }

  /// `Every day: homework first`
  String get obPlanHomeworkTitle {
    return Intl.message(
      'Every day: homework first',
      name: 'obPlanHomeworkTitle',
      desc: '',
      args: [],
    );
  }

  /// `Games stay closed until you approve a study task.`
  String get obPlanHomeworkBody {
    return Intl.message(
      'Games stay closed until you approve a study task.',
      name: 'obPlanHomeworkBody',
      desc: '',
      args: [],
    );
  }

  /// `Every night: screens off`
  String get obPlanNightTitle {
    return Intl.message(
      'Every night: screens off',
      name: 'obPlanNightTitle',
      desc: '',
      args: [],
    );
  }

  /// `From {from} until {to}, apps stay closed.`
  String obPlanNightBody(Object from, Object to) {
    return Intl.message(
      'From $from until $to, apps stay closed.',
      name: 'obPlanNightBody',
      desc: '',
      args: [from, to],
    );
  }

  /// `You stay in charge. I never loosen a limit or unblock an app without asking you.`
  String get obInCharge {
    return Intl.message(
      'You stay in charge. I never loosen a limit or unblock an app without asking you.',
      name: 'obInCharge',
      desc: '',
      args: [],
    );
  }

  /// `Sounds good`
  String get obSoundsGood {
    return Intl.message(
      'Sounds good',
      name: 'obSoundsGood',
      desc: '',
      args: [],
    );
  }

  /// `Change the limits`
  String get obChangeLimits {
    return Intl.message(
      'Change the limits',
      name: 'obChangeLimits',
      desc: '',
      args: [],
    );
  }

  /// `We're giving you`
  String get obTrialLead {
    return Intl.message(
      'We\'re giving you',
      name: 'obTrialLead',
      desc: '',
      args: [],
    );
  }

  /// `7 days of Fini for free`
  String get obTrialTitle {
    return Intl.message(
      '7 days of Fini for free',
      name: 'obTrialTitle',
      desc: '',
      args: [],
    );
  }

  /// `No card needed. Fini runs the plan, you just check in.`
  String get obTrialSub {
    return Intl.message(
      'No card needed. Fini runs the plan, you just check in.',
      name: 'obTrialSub',
      desc: '',
      args: [],
    );
  }

  /// `Every Fini feature, for every child`
  String get obTrialTodayBody {
    return Intl.message(
      'Every Fini feature, for every child',
      name: 'obTrialTodayBody',
      desc: '',
      args: [],
    );
  }

  /// `Day {day}`
  String obTrialDay(Object day) {
    return Intl.message('Day $day', name: 'obTrialDay', desc: '', args: [day]);
  }

  /// `We remind you before the trial ends`
  String get obTrialDay12Body {
    return Intl.message(
      'We remind you before the trial ends',
      name: 'obTrialDay12Body',
      desc: '',
      args: [],
    );
  }

  /// `Keep it with Safini Pro. Or Fini pauses and your rules stay as they are.`
  String get obTrialDay14Body {
    return Intl.message(
      'Keep it with Safini Pro. Or Fini pauses and your rules stay as they are.',
      name: 'obTrialDay14Body',
      desc: '',
      args: [],
    );
  }

  /// `Start 7 days free`
  String get obStartTrial {
    return Intl.message(
      'Start 7 days free',
      name: 'obStartTrial',
      desc: '',
      args: [],
    );
  }

  /// `Screens off`
  String get obScreensOff {
    return Intl.message(
      'Screens off',
      name: 'obScreensOff',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, one{Free trial · {count} day left} other{Free trial · {count} days left}}`
  String finiTrialPill(num count) {
    return Intl.plural(
      count,
      one: 'Free trial · $count day left',
      other: 'Free trial · $count days left',
      name: 'finiTrialPill',
      desc: '',
      args: [count],
    );
  }

  /// `Fini is resting. Your rules still work.`
  String get finiPausedTitle {
    return Intl.message(
      'Fini is resting. Your rules still work.',
      name: 'finiPausedTitle',
      desc: '',
      args: [],
    );
  }

  /// `The free trial has ended. Every limit stays as it is.`
  String get finiPausedBody {
    return Intl.message(
      'The free trial has ended. Every limit stays as it is.',
      name: 'finiPausedBody',
      desc: '',
      args: [],
    );
  }

  /// `Continue with Fini Pro`
  String get finiKeepWithPro {
    return Intl.message(
      'Continue with Fini Pro',
      name: 'finiKeepWithPro',
      desc: '',
      args: [],
    );
  }

  /// `Fini runs your plan, step by step`
  String get proFeatureFini {
    return Intl.message(
      'Fini runs your plan, step by step',
      name: 'proFeatureFini',
      desc: '',
      args: [],
    );
  }

  /// `Watching: day {seen} of {total}. Then the plan starts at what {name} really uses.`
  String goalPlanWatchingDays(Object seen, Object total, Object name) {
    return Intl.message(
      'Watching: day $seen of $total. Then the plan starts at what $name really uses.',
      name: 'goalPlanWatchingDays',
      desc: '',
      args: [seen, total, name],
    );
  }

  /// `I start watching when {name}'s phone is connected.`
  String goalPlanWaitingPhone(Object name) {
    return Intl.message(
      'I start watching when $name\'s phone is connected.',
      name: 'goalPlanWaitingPhone',
      desc: '',
      args: [name],
    );
  }

  /// `Today's limit is {current}. Next Monday it goes to {next}, the goal in {weeks} weeks.`
  String goalPlanStepping(Object current, Object next, Object weeks) {
    return Intl.message(
      'Today\'s limit is $current. Next Monday it goes to $next, the goal in $weeks weeks.',
      name: 'goalPlanStepping',
      desc: '',
      args: [current, next, weeks],
    );
  }

  /// `At the goal: {target} a day. I keep it there.`
  String goalPlanAtTarget(Object target) {
    return Intl.message(
      'At the goal: $target a day. I keep it there.',
      name: 'goalPlanAtTarget',
      desc: '',
      args: [target],
    );
  }

  /// `On iPhone I can't see app time, so the goal applies as set: {target} a day, with no steps.`
  String goalPlanIphone(Object target) {
    return Intl.message(
      'On iPhone I can\'t see app time, so the goal applies as set: $target a day, with no steps.',
      name: 'goalPlanIphone',
      desc: '',
      args: [target],
    );
  }

  /// `Go to {target} now`
  String goalJumpNow(Object target) {
    return Intl.message(
      'Go to $target now',
      name: 'goalJumpNow',
      desc: '',
      args: [target],
    );
  }

  /// `Skips the rest of the steps. Expect some push-back the first days.`
  String get goalJumpNote {
    return Intl.message(
      'Skips the rest of the steps. Expect some push-back the first days.',
      name: 'goalJumpNote',
      desc: '',
      args: [],
    );
  }

  /// `Fini budgets`
  String get limitsPools {
    return Intl.message(
      'Fini budgets',
      name: 'limitsPools',
      desc: '',
      args: [],
    );
  }

  /// `{used} of {limit} today`
  String poolUsedOf(Object used, Object limit) {
    return Intl.message(
      '$used of $limit today',
      name: 'poolUsedOf',
      desc: '',
      args: [used, limit],
    );
  }

  /// `{limit} used up today`
  String poolUsedUp(Object limit) {
    return Intl.message(
      '$limit used up today',
      name: 'poolUsedUp',
      desc: '',
      args: [limit],
    );
  }

  /// `The plan started at {to} a day, after watching.`
  String planLineStart(Object to) {
    return Intl.message(
      'The plan started at $to a day, after watching.',
      name: 'planLineStart',
      desc: '',
      args: [to],
    );
  }

  /// `Monday step: {from} to {to} a day, on the way to {target}.`
  String planLineStep(Object from, Object to, Object target) {
    return Intl.message(
      'Monday step: $from to $to a day, on the way to $target.',
      name: 'planLineStep',
      desc: '',
      args: [from, to, target],
    );
  }

  /// `The limit never ran out last week. Go to {to} a day now?`
  String planLineJump(Object to) {
    return Intl.message(
      'The limit never ran out last week. Go to $to a day now?',
      name: 'planLineJump',
      desc: '',
      args: [to],
    );
  }

  /// `{from} ran out every day last week. Ease off to {to} for a week?`
  String planLineEase(Object from, Object to) {
    return Intl.message(
      '$from ran out every day last week. Ease off to $to for a week?',
      name: 'planLineEase',
      desc: '',
      args: [from, to],
    );
  }

  /// `Jumped to the goal: {to} a day.`
  String planLineJumped(Object to) {
    return Intl.message(
      'Jumped to the goal: $to a day.',
      name: 'planLineJumped',
      desc: '',
      args: [to],
    );
  }

  /// `The goal applies as set: {to} a day.`
  String planLineAtTarget(Object to) {
    return Intl.message(
      'The goal applies as set: $to a day.',
      name: 'planLineAtTarget',
      desc: '',
      args: [to],
    );
  }

  /// `Want more game time?`
  String get kidAskTitleGames {
    return Intl.message(
      'Want more game time?',
      name: 'kidAskTitleGames',
      desc: '',
      args: [],
    );
  }

  /// `Want more scrolling time?`
  String get kidAskTitleScrolling {
    return Intl.message(
      'Want more scrolling time?',
      name: 'kidAskTitleScrolling',
      desc: '',
      args: [],
    );
  }

  /// `Want more time?`
  String get kidAskTitleOther {
    return Intl.message(
      'Want more time?',
      name: 'kidAskTitleOther',
      desc: '',
      args: [],
    );
  }

  /// `Your family's plan is {limit} of games a day.`
  String kidAskPlanGames(Object limit) {
    return Intl.message(
      'Your family\'s plan is $limit of games a day.',
      name: 'kidAskPlanGames',
      desc: '',
      args: [limit],
    );
  }

  /// `Your family's plan is {limit} of scrolling a day.`
  String kidAskPlanScrolling(Object limit) {
    return Intl.message(
      'Your family\'s plan is $limit of scrolling a day.',
      name: 'kidAskPlanScrolling',
      desc: '',
      args: [limit],
    );
  }

  /// `Your family's plan is {limit} a day.`
  String kidAskPlanOther(Object limit) {
    return Intl.message(
      'Your family\'s plan is $limit a day.',
      name: 'kidAskPlanOther',
      desc: '',
      args: [limit],
    );
  }

  /// `{apps} · time's up for today`
  String kidAskAppsUp(Object apps) {
    return Intl.message(
      '$apps · time\'s up for today',
      name: 'kidAskAppsUp',
      desc: '',
      args: [apps],
    );
  }

  /// `Ask a parent for {minutes}`
  String kidAskButton(Object minutes) {
    return Intl.message(
      'Ask a parent for $minutes',
      name: 'kidAskButton',
      desc: '',
      args: [minutes],
    );
  }

  /// `You can ask once a day.`
  String get kidAskOnceADay {
    return Intl.message(
      'You can ask once a day.',
      name: 'kidAskOnceADay',
      desc: '',
      args: [],
    );
  }

  /// `Asked! A parent will answer soon.`
  String get kidAskPending {
    return Intl.message(
      'Asked! A parent will answer soon.',
      name: 'kidAskPending',
      desc: '',
      args: [],
    );
  }

  /// `{parent} said yes: +{minutes}`
  String kidAskGrantedBy(Object parent, Object minutes) {
    return Intl.message(
      '$parent said yes: +$minutes',
      name: 'kidAskGrantedBy',
      desc: '',
      args: [parent, minutes],
    );
  }

  /// `Yes: +{minutes}. Your tasks are done.`
  String kidAskGrantedFini(Object minutes) {
    return Intl.message(
      'Yes: +$minutes. Your tasks are done.',
      name: 'kidAskGrantedFini',
      desc: '',
      args: [minutes],
    );
  }

  /// `Not today. Your time comes back tomorrow.`
  String get kidAskDeclined {
    return Intl.message(
      'Not today. Your time comes back tomorrow.',
      name: 'kidAskDeclined',
      desc: '',
      args: [],
    );
  }

  /// `{goal}: today's time is up.`
  String finiAskReason(Object goal) {
    return Intl.message(
      '$goal: today\'s time is up.',
      name: 'finiAskReason',
      desc: '',
      args: [goal],
    );
  }

  /// `Not today`
  String get finiNotToday {
    return Intl.message('Not today', name: 'finiNotToday', desc: '', args: []);
  }

  /// `Let Fini check`
  String get taskFiniCheck {
    return Intl.message(
      'Let Fini check',
      name: 'taskFiniCheck',
      desc: '',
      args: [],
    );
  }

  /// `Fini reads the task with today's app time and the photo, if there is one, and approves only when it's clear. You can undo it for 24 h.`
  String get taskFiniCheckSub {
    return Intl.message(
      'Fini reads the task with today\'s app time and the photo, if there is one, and approves only when it\'s clear. You can undo it for 24 h.',
      name: 'taskFiniCheckSub',
      desc: '',
      args: [],
    );
  }

  /// `Approved by Fini`
  String get taskFiniApproved {
    return Intl.message(
      'Approved by Fini',
      name: 'taskFiniApproved',
      desc: '',
      args: [],
    );
  }

  /// `Undo`
  String get taskFiniUndo {
    return Intl.message('Undo', name: 'taskFiniUndo', desc: '', args: []);
  }

  /// `Fini: {app}, {used} of {needed} today`
  String taskFiniSawApp(Object app, Object used, Object needed) {
    return Intl.message(
      'Fini: $app, $used of $needed today',
      name: 'taskFiniSawApp',
      desc: '',
      args: [app, used, needed],
    );
  }

  /// `Fini: {note}`
  String taskFiniSawPhoto(Object note) {
    return Intl.message(
      'Fini: $note',
      name: 'taskFiniSawPhoto',
      desc: '',
      args: [note],
    );
  }

  /// `{app}: {used} today, the task asked for {needed}.`
  String finiUsageProof(Object app, Object used, Object needed) {
    return Intl.message(
      '$app: $used today, the task asked for $needed.',
      name: 'finiUsageProof',
      desc: '',
      args: [app, used, needed],
    );
  }

  /// `Fini is checking`
  String get taskFiniCheckingTask {
    return Intl.message(
      'Fini is checking',
      name: 'taskFiniCheckingTask',
      desc: '',
      args: [],
    );
  }

  /// `Fini: no app time or photo to check today`
  String get taskFiniNoSignals {
    return Intl.message(
      'Fini: no app time or photo to check today',
      name: 'taskFiniNoSignals',
      desc: '',
      args: [],
    );
  }

  /// `Games`
  String get finiAppCategoryGames {
    return Intl.message(
      'Games',
      name: 'finiAppCategoryGames',
      desc: '',
      args: [],
    );
  }

  /// `Social`
  String get finiAppCategorySocial {
    return Intl.message(
      'Social',
      name: 'finiAppCategorySocial',
      desc: '',
      args: [],
    );
  }

  /// `Short videos`
  String get finiAppCategoryShortVideo {
    return Intl.message(
      'Short videos',
      name: 'finiAppCategoryShortVideo',
      desc: '',
      args: [],
    );
  }

  /// `Video`
  String get finiAppCategoryVideo {
    return Intl.message(
      'Video',
      name: 'finiAppCategoryVideo',
      desc: '',
      args: [],
    );
  }

  /// `Learning`
  String get finiAppCategoryEducation {
    return Intl.message(
      'Learning',
      name: 'finiAppCategoryEducation',
      desc: '',
      args: [],
    );
  }

  /// `No limit`
  String get finiAppCategoryOther {
    return Intl.message(
      'No limit',
      name: 'finiAppCategoryOther',
      desc: '',
      args: [],
    );
  }

  /// `New app`
  String get finiNewApp {
    return Intl.message('New app', name: 'finiNewApp', desc: '', args: []);
  }

  /// `Added {app} to {category}`
  String finiDidSortApp(Object app, Object category) {
    return Intl.message(
      'Added $app to $category',
      name: 'finiDidSortApp',
      desc: '',
      args: [app, category],
    );
  }

  /// `{app}: {time} a day of its own`
  String finiDidAllowApp(Object app, Object time) {
    return Intl.message(
      '$app: $time a day of its own',
      name: 'finiDidAllowApp',
      desc: '',
      args: [app, time],
    );
  }

  /// `{app} → {category}`
  String finiDidMoveApp(Object app, Object category) {
    return Intl.message(
      '$app → $category',
      name: 'finiDidMoveApp',
      desc: '',
      args: [app, category],
    );
  }

  /// `That time is blocked for now, so the app is too.`
  String get finiAppSortedBlocked {
    return Intl.message(
      'That time is blocked for now, so the app is too.',
      name: 'finiAppSortedBlocked',
      desc: '',
      args: [],
    );
  }

  /// `It shares the {time} a day.`
  String finiAppSortedShares(Object time) {
    return Intl.message(
      'It shares the $time a day.',
      name: 'finiAppSortedShares',
      desc: '',
      args: [time],
    );
  }

  /// `New app: {app}. Where does it go?`
  String finiAskSortApp(Object app) {
    return Intl.message(
      'New app: $app. Where does it go?',
      name: 'finiAskSortApp',
      desc: '',
      args: [app],
    );
  }

  /// `Fini can't tell what it is. Until you pick, new apps share {time} a day.`
  String finiAppCantSort(Object time) {
    return Intl.message(
      'Fini can\'t tell what it is. Until you pick, new apps share $time a day.',
      name: 'finiAppCantSort',
      desc: '',
      args: [time],
    );
  }

  /// `Put {app} with {category}?`
  String finiAskSortedApp(Object app, Object category) {
    return Intl.message(
      'Put $app with $category?',
      name: 'finiAskSortedApp',
      desc: '',
      args: [app, category],
    );
  }

  /// `Allow {time} a day`
  String finiAllowApp(Object time) {
    return Intl.message(
      'Allow $time a day',
      name: 'finiAllowApp',
      desc: '',
      args: [time],
    );
  }

  /// `Not a game`
  String get finiNotAGame {
    return Intl.message('Not a game', name: 'finiNotAGame', desc: '', args: []);
  }

  /// `Not {category}`
  String finiNotInCategory(Object category) {
    return Intl.message(
      'Not $category',
      name: 'finiNotInCategory',
      desc: '',
      args: [category],
    );
  }

  /// `Days`
  String get goalWindowDays {
    return Intl.message('Days', name: 'goalWindowDays', desc: '', args: []);
  }

  /// `Screens rest until {time}`
  String kidWindowBedtime(Object time) {
    return Intl.message(
      'Screens rest until $time',
      name: 'kidWindowBedtime',
      desc: '',
      args: [time],
    );
  }

  /// `School time until {time}`
  String kidWindowSchool(Object time) {
    return Intl.message(
      'School time until $time',
      name: 'kidWindowSchool',
      desc: '',
      args: [time],
    );
  }

  /// `Dinner time until {time}`
  String kidWindowDinner(Object time) {
    return Intl.message(
      'Dinner time until $time',
      name: 'kidWindowDinner',
      desc: '',
      args: [time],
    );
  }

  /// `Apps rest until then. Phone and messages still work.`
  String get kidWindowSub {
    return Intl.message(
      'Apps rest until then. Phone and messages still work.',
      name: 'kidWindowSub',
      desc: '',
      args: [],
    );
  }

  /// `{child}'s week`
  String finiReportTitle(Object child) {
    return Intl.message(
      '$child\'s week',
      name: 'finiReportTitle',
      desc: '',
      args: [child],
    );
  }

  /// `Sunday report`
  String get finiReportOverline {
    return Intl.message(
      'Sunday report',
      name: 'finiReportOverline',
      desc: '',
      args: [],
    );
  }

  /// `{name} · today`
  String introPreviewToday(Object name) {
    return Intl.message(
      '$name · today',
      name: 'introPreviewToday',
      desc: '',
      args: [name],
    );
  }

  /// `+15 coins`
  String get introPreviewCoins {
    return Intl.message(
      '+15 coins',
      name: 'introPreviewCoins',
      desc: '',
      args: [],
    );
  }

  /// `1h 15m of 2h used`
  String get introPreviewUsed {
    return Intl.message(
      '1h 15m of 2h used',
      name: 'introPreviewUsed',
      desc: '',
      args: [],
    );
  }

  /// `Homework done ✓`
  String get introPreviewHomework {
    return Intl.message(
      'Homework done ✓',
      name: 'introPreviewHomework',
      desc: '',
      args: [],
    );
  }

  /// `Screen time without the fights.`
  String get introWelcomeTitle {
    return Intl.message(
      'Screen time without the fights.',
      name: 'introWelcomeTitle',
      desc: '',
      args: [],
    );
  }

  /// `Kids earn their screen time with real tasks. You set the rules once, Fini runs them every day.`
  String get introWelcomeBody {
    return Intl.message(
      'Kids earn their screen time with real tasks. You set the rules once, Fini runs them every day.',
      name: 'introWelcomeBody',
      desc: '',
      args: [],
    );
  }

  /// `Make a plan for my child`
  String get introMakePlan {
    return Intl.message(
      'Make a plan for my child',
      name: 'introMakePlan',
      desc: '',
      args: [],
    );
  }

  /// `I already have an account`
  String get introHaveAccount {
    return Intl.message(
      'I already have an account',
      name: 'introHaveAccount',
      desc: '',
      args: [],
    );
  }

  /// `I'm a child`
  String get introImAChild {
    return Intl.message(
      'I\'m a child',
      name: 'introImAChild',
      desc: '',
      args: [],
    );
  }

  /// `{step} of {total}`
  String introStepOf(Object step, Object total) {
    return Intl.message(
      '$step of $total',
      name: 'introStepOf',
      desc: '',
      args: [step, total],
    );
  }

  /// `Hi, I'm Fini. Three quick questions and I'll build a plan that fits your family.`
  String get introFiniHello {
    return Intl.message(
      'Hi, I\'m Fini. Three quick questions and I\'ll build a plan that fits your family.',
      name: 'introFiniHello',
      desc: '',
      args: [],
    );
  }

  /// `Who is the plan for?`
  String get introWhoTitle {
    return Intl.message(
      'Who is the plan for?',
      name: 'introWhoTitle',
      desc: '',
      args: [],
    );
  }

  /// `Age`
  String get introAge {
    return Intl.message('Age', name: 'introAge', desc: '', args: []);
  }

  /// `How long is {name} on screens on a school day?`
  String introScreenTimeTitle(Object name) {
    return Intl.message(
      'How long is $name on screens on a school day?',
      name: 'introScreenTimeTitle',
      desc: '',
      args: [name],
    );
  }

  /// `A guess is fine. Fini measures the real number once {name}'s phone is connected.`
  String introScreenTimeBody(Object name) {
    return Intl.message(
      'A guess is fine. Fini measures the real number once $name\'s phone is connected.',
      name: 'introScreenTimeBody',
      desc: '',
      args: [name],
    );
  }

  /// `Under 2 hours`
  String get introUnderTwo {
    return Intl.message(
      'Under 2 hours',
      name: 'introUnderTwo',
      desc: '',
      args: [],
    );
  }

  /// `2 to 4 hours`
  String get introTwoToFour {
    return Intl.message(
      '2 to 4 hours',
      name: 'introTwoToFour',
      desc: '',
      args: [],
    );
  }

  /// `4 to 6 hours`
  String get introFourToSix {
    return Intl.message(
      '4 to 6 hours',
      name: 'introFourToSix',
      desc: '',
      args: [],
    );
  }

  /// `More than 6 hours`
  String get introOverSix {
    return Intl.message(
      'More than 6 hours',
      name: 'introOverSix',
      desc: '',
      args: [],
    );
  }

  /// `What's the hardest part right now?`
  String get introPainTitle {
    return Intl.message(
      'What\'s the hardest part right now?',
      name: 'introPainTitle',
      desc: '',
      args: [],
    );
  }

  /// `Pick all that apply. Each one becomes a goal Fini runs.`
  String get introPainSub {
    return Intl.message(
      'Pick all that apply. Each one becomes a goal Fini runs.',
      name: 'introPainSub',
      desc: '',
      args: [],
    );
  }

  /// `Build my plan`
  String get introBuildMyPlan {
    return Intl.message(
      'Build my plan',
      name: 'introBuildMyPlan',
      desc: '',
      args: [],
    );
  }

  /// `Let's be honest for a second`
  String get introHonest {
    return Intl.message(
      'Let\'s be honest for a second',
      name: 'introHonest',
      desc: '',
      args: [],
    );
  }

  /// `At {time} a day, {name} will spend`
  String introTruthLead(Object time, Object name) {
    return Intl.message(
      'At $time a day, $name will spend',
      name: 'introTruthLead',
      desc: '',
      args: [time, name],
    );
  }

  /// `{years} years`
  String introYears(Object years) {
    return Intl.message(
      '$years years',
      name: 'introYears',
      desc: '',
      args: [years],
    );
  }

  /// `on screens, day and night, before turning 18.`
  String get introTruthTail {
    return Intl.message(
      'on screens, day and night, before turning 18.',
      name: 'introTruthTail',
      desc: '',
      args: [],
    );
  }

  /// `THE GOOD NEWS`
  String get introGoodNews {
    return Intl.message(
      'THE GOOD NEWS',
      name: 'introGoodNews',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, one{A plan gives {name} back about 1 hour a week for sleep, school and friends.} other{A plan gives {name} back about {count} hours a week for sleep, school and friends.}}`
  String introGoodNewsBody(num count, Object name) {
    return Intl.plural(
      count,
      one:
          'A plan gives $name back about 1 hour a week for sleep, school and friends.',
      other:
          'A plan gives $name back about $count hours a week for sleep, school and friends.',
      name: 'introGoodNewsBody',
      desc: '',
      args: [count, name],
    );
  }

  /// `From your answer: {now} a day from age {age} to 18. A plan of {target} a day frees {freed} a day, 7 days a week.`
  String introTruthMath(Object now, Object age, Object target, Object freed) {
    return Intl.message(
      'From your answer: $now a day from age $age to 18. A plan of $target a day frees $freed a day, 7 days a week.',
      name: 'introTruthMath',
      desc: '',
      args: [now, age, target, freed],
    );
  }

  /// `Set {name}'s goals`
  String introSetGoals(Object name) {
    return Intl.message(
      'Set $name\'s goals',
      name: 'introSetGoals',
      desc: '',
      args: [name],
    );
  }

  /// `Fini filled these in for a {band} year old. Change anything, it's one tap.`
  String introGoalsSub(Object band) {
    return Intl.message(
      'Fini filled these in for a $band year old. Change anything, it\'s one tap.',
      name: 'introGoalsSub',
      desc: '',
      args: [band],
    );
  }

  /// `Fun apps by {date}`
  String introFunAppsBy(Object date) {
    return Intl.message(
      'Fun apps by $date',
      name: 'introFunAppsBy',
      desc: '',
      args: [date],
    );
  }

  /// `Fun apps from tomorrow`
  String get introFunAppsNow {
    return Intl.message(
      'Fun apps from tomorrow',
      name: 'introFunAppsNow',
      desc: '',
      args: [],
    );
  }

  /// `Bold`
  String get introBadgeBold {
    return Intl.message('Bold', name: 'introBadgeBold', desc: '', args: []);
  }

  /// `Recommended`
  String get introBadgeRecommended {
    return Intl.message(
      'Recommended',
      name: 'introBadgeRecommended',
      desc: '',
      args: [],
    );
  }

  /// `Gentle`
  String get introBadgeGentle {
    return Intl.message('Gentle', name: 'introBadgeGentle', desc: '', args: []);
  }

  /// `Calls, messages, maps and learning apps like Duolingo never count.`
  String get introNeverCount {
    return Intl.message(
      'Calls, messages, maps and learning apps like Duolingo never count.',
      name: 'introNeverCount',
      desc: '',
      args: [],
    );
  }

  /// `How fast should Fini go?`
  String get introPaceTitle {
    return Intl.message(
      'How fast should Fini go?',
      name: 'introPaceTitle',
      desc: '',
      args: [],
    );
  }

  /// `Fini lowers the limit a little every Monday, so {name} has time to adjust. Start gentle, you can speed up any week.`
  String introPaceBody(Object name) {
    return Intl.message(
      'Fini lowers the limit a little every Monday, so $name has time to adjust. Start gentle, you can speed up any week.',
      name: 'introPaceBody',
      desc: '',
      args: [name],
    );
  }

  /// `Gentle`
  String get introPaceGentle {
    return Intl.message('Gentle', name: 'introPaceGentle', desc: '', args: []);
  }

  /// `{count, plural, one{A small step every Monday, 1 week} other{A small step every Monday, {count} weeks}}`
  String introPaceGentleSub(num count) {
    return Intl.plural(
      count,
      one: 'A small step every Monday, 1 week',
      other: 'A small step every Monday, $count weeks',
      name: 'introPaceGentleSub',
      desc: '',
      args: [count],
    );
  }

  /// `Steady`
  String get introPaceSteady {
    return Intl.message('Steady', name: 'introPaceSteady', desc: '', args: []);
  }

  /// `{count, plural, one{Bigger steps, 1 week} other{Bigger steps, {count} weeks}}`
  String introPaceSteadySub(num count) {
    return Intl.plural(
      count,
      one: 'Bigger steps, 1 week',
      other: 'Bigger steps, $count weeks',
      name: 'introPaceSteadySub',
      desc: '',
      args: [count],
    );
  }

  /// `Right away`
  String get introPaceNow {
    return Intl.message('Right away', name: 'introPaceNow', desc: '', args: []);
  }

  /// `From tomorrow. Expect a bumpy first week`
  String get introPaceNowSub {
    return Intl.message(
      'From tomorrow. Expect a bumpy first week',
      name: 'introPaceNowSub',
      desc: '',
      args: [],
    );
  }

  /// `{name} reaches {time} a day`
  String introReaches(Object name, Object time) {
    return Intl.message(
      '$name reaches $time a day',
      name: 'introReaches',
      desc: '',
      args: [name, time],
    );
  }

  /// `by {date}`
  String introByDate(Object date) {
    return Intl.message(
      'by $date',
      name: 'introByDate',
      desc: '',
      args: [date],
    );
  }

  /// `from tomorrow`
  String get introFromTomorrow {
    return Intl.message(
      'from tomorrow',
      name: 'introFromTomorrow',
      desc: '',
      args: [],
    );
  }

  /// `Build the plan`
  String get introBuildPlanFor {
    return Intl.message(
      'Build the plan',
      name: 'introBuildPlanFor',
      desc: '',
      args: [],
    );
  }

  /// `Fini is building the plan`
  String get introBuilding {
    return Intl.message(
      'Fini is building the plan',
      name: 'introBuilding',
      desc: '',
      args: [],
    );
  }

  /// `The plan is ready`
  String get introPlanReady {
    return Intl.message(
      'The plan is ready',
      name: 'introPlanReady',
      desc: '',
      args: [],
    );
  }

  /// `Reading your answers`
  String get introRowAnswers {
    return Intl.message(
      'Reading your answers',
      name: 'introRowAnswers',
      desc: '',
      args: [],
    );
  }

  /// `Limits for ages {band}`
  String introRowAge(Object band) {
    return Intl.message(
      'Limits for ages $band',
      name: 'introRowAge',
      desc: '',
      args: [band],
    );
  }

  /// `loaded`
  String get introRowAgeNote {
    return Intl.message('loaded', name: 'introRowAgeNote', desc: '', args: []);
  }

  /// `Sorting apps by goal`
  String get introRowSort {
    return Intl.message(
      'Sorting apps by goal',
      name: 'introRowSort',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, one{1 goal} other{{count} goals}}`
  String introGoalCount(num count) {
    return Intl.plural(
      count,
      one: '1 goal',
      other: '$count goals',
      name: 'introGoalCount',
      desc: '',
      args: [count],
    );
  }

  /// `Monday steps, {from} to {to}`
  String introRowSteps(Object from, Object to) {
    return Intl.message(
      'Monday steps, $from to $to',
      name: 'introRowSteps',
      desc: '',
      args: [from, to],
    );
  }

  /// `{count, plural, one{1 week} other{{count} weeks}}`
  String introWeekCount(num count) {
    return Intl.plural(
      count,
      one: '1 week',
      other: '$count weeks',
      name: 'introWeekCount',
      desc: '',
      args: [count],
    );
  }

  /// `See the plan`
  String get introSeePlan {
    return Intl.message(
      'See the plan',
      name: 'introSeePlan',
      desc: '',
      args: [],
    );
  }

  /// `{time} a day by {date}`
  String introPlanHeadline(Object time, Object date) {
    return Intl.message(
      '$time a day by $date',
      name: 'introPlanHeadline',
      desc: '',
      args: [time, date],
    );
  }

  /// `{time} a day from tomorrow`
  String introPlanHeadlineNow(Object time) {
    return Intl.message(
      '$time a day from tomorrow',
      name: 'introPlanHeadlineNow',
      desc: '',
      args: [time],
    );
  }

  /// `One small step every Monday. Here's what each goal does.`
  String get introPlanSub {
    return Intl.message(
      'One small step every Monday. Here\'s what each goal does.',
      name: 'introPlanSub',
      desc: '',
      args: [],
    );
  }

  /// `Now`
  String get introNow {
    return Intl.message('Now', name: 'introNow', desc: '', args: []);
  }

  /// `"Now" is your guess. Fini uses {name}'s real numbers once the phone is connected.`
  String introGuessNote(Object name) {
    return Intl.message(
      '"Now" is your guess. Fini uses $name\'s real numbers once the phone is connected.',
      name: 'introGuessNote',
      desc: '',
      args: [name],
    );
  }

  /// `Calls and messages to family still work.`
  String get introWindowHow {
    return Intl.message(
      'Calls and messages to family still work.',
      name: 'introWindowHow',
      desc: '',
      args: [],
    );
  }

  /// `Earn extra time`
  String get introEarnTitle {
    return Intl.message(
      'Earn extra time',
      name: 'introEarnTitle',
      desc: '',
      args: [],
    );
  }

  /// `Up to 30 minutes a day`
  String get introEarnRule {
    return Intl.message(
      'Up to 30 minutes a day',
      name: 'introEarnRule',
      desc: '',
      args: [],
    );
  }

  /// `Tasks pay coins, coins buy minutes.`
  String get introEarnHow {
    return Intl.message(
      'Tasks pay coins, coins buy minutes.',
      name: 'introEarnHow',
      desc: '',
      args: [],
    );
  }

  /// `How the plan runs`
  String get introHowTitle {
    return Intl.message(
      'How the plan runs',
      name: 'introHowTitle',
      desc: '',
      args: [],
    );
  }

  /// `You set it up once. After that it takes about a minute a day.`
  String get introHowSub {
    return Intl.message(
      'You set it up once. After that it takes about a minute a day.',
      name: 'introHowSub',
      desc: '',
      args: [],
    );
  }

  /// `TODAY · 2 MINUTES`
  String get introHowTodayWhen {
    return Intl.message(
      'TODAY · 2 MINUTES',
      name: 'introHowTodayWhen',
      desc: '',
      args: [],
    );
  }

  /// `Connect {name}'s phone`
  String introHowTodayTitle(Object name) {
    return Intl.message(
      'Connect $name\'s phone',
      name: 'introHowTodayTitle',
      desc: '',
      args: [name],
    );
  }

  /// `Install Safini on {name}'s phone and scan the code. The plan starts right away.`
  String introHowTodayBody(Object name) {
    return Intl.message(
      'Install Safini on $name\'s phone and scan the code. The plan starts right away.',
      name: 'introHowTodayBody',
      desc: '',
      args: [name],
    );
  }

  /// `EVERY MONDAY`
  String get introHowMondayWhen {
    return Intl.message(
      'EVERY MONDAY',
      name: 'introHowMondayWhen',
      desc: '',
      args: [],
    );
  }

  /// `Fini takes one small step`
  String get introHowMondayTitle {
    return Intl.message(
      'Fini takes one small step',
      name: 'introHowMondayTitle',
      desc: '',
      args: [],
    );
  }

  /// `Limits come down a little each week. You get a short report every Sunday.`
  String get introHowMondayBody {
    return Intl.message(
      'Limits come down a little each week. You get a short report every Sunday.',
      name: 'introHowMondayBody',
      desc: '',
      args: [],
    );
  }

  /// `EVERY DAY`
  String get introHowDailyWhen {
    return Intl.message(
      'EVERY DAY',
      name: 'introHowDailyWhen',
      desc: '',
      args: [],
    );
  }

  /// `{name} earns extra time`
  String introHowDailyTitle(Object name) {
    return Intl.message(
      '$name earns extra time',
      name: 'introHowDailyTitle',
      desc: '',
      args: [name],
    );
  }

  /// `Finished tasks pay coins. You approve with one tap, {name} spends them on minutes or gifts.`
  String introHowDailyBody(Object name) {
    return Intl.message(
      'Finished tasks pay coins. You approve with one tap, $name spends them on minutes or gifts.',
      name: 'introHowDailyBody',
      desc: '',
      args: [name],
    );
  }

  /// `You're always in charge. Change a limit or give extra time in one tap.`
  String get introInCharge {
    return Intl.message(
      'You\'re always in charge. Change a limit or give extra time in one tap.',
      name: 'introInCharge',
      desc: '',
      args: [],
    );
  }

  /// `Save the plan`
  String get introSavePlan {
    return Intl.message(
      'Save the plan',
      name: 'introSavePlan',
      desc: '',
      args: [],
    );
  }

  /// `{name}'s plan`
  String introPlanCardTitle(Object name) {
    return Intl.message(
      '$name\'s plan',
      name: 'introPlanCardTitle',
      desc: '',
      args: [name],
    );
  }

  /// `{from} → {to} a day · {goals}`
  String introPlanSummary(Object from, Object to, Object goals) {
    return Intl.message(
      '$from → $to a day · $goals',
      name: 'introPlanSummary',
      desc: '',
      args: [from, to, goals],
    );
  }

  /// `Save the plan to your account`
  String get introSaveTitle {
    return Intl.message(
      'Save the plan to your account',
      name: 'introSaveTitle',
      desc: '',
      args: [],
    );
  }

  /// `We create your family from it, so there's nothing to fill in twice.`
  String get introSaveBody {
    return Intl.message(
      'We create your family from it, so there\'s nothing to fill in twice.',
      name: 'introSaveBody',
      desc: '',
      args: [],
    );
  }

  /// `Setting up the plan…`
  String get introSettingUp {
    return Intl.message(
      'Setting up the plan…',
      name: 'introSettingUp',
      desc: '',
      args: [],
    );
  }

  /// `The plan is saved on this phone. Check the connection and try again.`
  String get introSetupFailed {
    return Intl.message(
      'The plan is saved on this phone. Check the connection and try again.',
      name: 'introSetupFailed',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, one{1 day} other{{count} days}}`
  String pwDays(num count) {
    return Intl.plural(
      count,
      one: '1 day',
      other: '$count days',
      name: 'pwDays',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, one{1 month} other{{count} months}}`
  String pwMonths(num count) {
    return Intl.plural(
      count,
      one: '1 month',
      other: '$count months',
      name: 'pwMonths',
      desc: '',
      args: [count],
    );
  }

  /// `We want you to try Safini Pro for free`
  String get trialTryTitle {
    return Intl.message(
      'We want you to try Safini Pro for free',
      name: 'trialTryTitle',
      desc: '',
      args: [],
    );
  }

  /// `Fini runs {name}'s plan free for {length}. If it doesn't help at home, you don't pay anything.`
  String trialTryBody(Object name, Object length) {
    return Intl.message(
      'Fini runs $name\'s plan free for $length. If it doesn\'t help at home, you don\'t pay anything.',
      name: 'trialTryBody',
      desc: '',
      args: [name, length],
    );
  }

  /// `No payment due now`
  String get trialNoPayment {
    return Intl.message(
      'No payment due now',
      name: 'trialNoPayment',
      desc: '',
      args: [],
    );
  }

  /// `We'll remind you 2 days before the trial ends`
  String get trialRemindTitle {
    return Intl.message(
      'We\'ll remind you 2 days before the trial ends',
      name: 'trialRemindTitle',
      desc: '',
      args: [],
    );
  }

  /// `No surprise charges. Turn on notifications so the reminder reaches you, along with {name}'s task requests.`
  String trialRemindBody(Object name) {
    return Intl.message(
      'No surprise charges. Turn on notifications so the reminder reaches you, along with $name\'s task requests.',
      name: 'trialRemindBody',
      desc: '',
      args: [name],
    );
  }

  /// `Trial ends soon`
  String get trialRemindEnds {
    return Intl.message(
      'Trial ends soon',
      name: 'trialRemindEnds',
      desc: '',
      args: [],
    );
  }

  /// `{date}, 2 days before`
  String trialRemindEndsSub(Object date) {
    return Intl.message(
      '$date, 2 days before',
      name: 'trialRemindEndsSub',
      desc: '',
      args: [date],
    );
  }

  /// `{name} asks for time`
  String trialRemindTasks(Object name) {
    return Intl.message(
      '$name asks for time',
      name: 'trialRemindTasks',
      desc: '',
      args: [name],
    );
  }

  /// `Approve tasks in one tap`
  String get trialRemindTasksSub {
    return Intl.message(
      'Approve tasks in one tap',
      name: 'trialRemindTasksSub',
      desc: '',
      args: [],
    );
  }

  /// `Sunday report`
  String get trialRemindReport {
    return Intl.message(
      'Sunday report',
      name: 'trialRemindReport',
      desc: '',
      args: [],
    );
  }

  /// `The week, goal by goal`
  String get trialRemindReportSub {
    return Intl.message(
      'The week, goal by goal',
      name: 'trialRemindReportSub',
      desc: '',
      args: [],
    );
  }

  /// `Then tap Allow`
  String get trialThenAllow {
    return Intl.message(
      'Then tap Allow',
      name: 'trialThenAllow',
      desc: '',
      args: [],
    );
  }

  /// `{name}'s plan · {target} a day by {date}`
  String pwEyebrowPlan(Object name, Object target, Object date) {
    return Intl.message(
      '$name\'s plan · $target a day by $date',
      name: 'pwEyebrowPlan',
      desc: '',
      args: [name, target, date],
    );
  }

  /// `Start the plan free for {length}`
  String pwTitlePlanTrial(Object length) {
    return Intl.message(
      'Start the plan free for $length',
      name: 'pwTitlePlanTrial',
      desc: '',
      args: [length],
    );
  }

  /// `Try Safini Pro free for {length}`
  String pwTitleTrial(Object length) {
    return Intl.message(
      'Try Safini Pro free for $length',
      name: 'pwTitleTrial',
      desc: '',
      args: [length],
    );
  }

  /// `Today, {date}`
  String pwToday(Object date) {
    return Intl.message(
      'Today, $date',
      name: 'pwToday',
      desc: '',
      args: [date],
    );
  }

  /// `Every Pro feature unlocks. Fini starts the plan.`
  String get pwTodayBody {
    return Intl.message(
      'Every Pro feature unlocks. Fini starts the plan.',
      name: 'pwTodayBody',
      desc: '',
      args: [],
    );
  }

  /// `We remind you before the trial ends.`
  String get pwRemindBody {
    return Intl.message(
      'We remind you before the trial ends.',
      name: 'pwRemindBody',
      desc: '',
      args: [],
    );
  }

  /// `{price} for the year. Cancel before then and you pay nothing.`
  String pwChargeYear(Object price) {
    return Intl.message(
      '$price for the year. Cancel before then and you pay nothing.',
      name: 'pwChargeYear',
      desc: '',
      args: [price],
    );
  }

  /// `{price} for the month. Cancel before then and you pay nothing.`
  String pwChargeMonth(Object price) {
    return Intl.message(
      '$price for the month. Cancel before then and you pay nothing.',
      name: 'pwChargeMonth',
      desc: '',
      args: [price],
    );
  }

  /// `{length} free`
  String pwFreeFlag(Object length) {
    return Intl.message(
      '$length free',
      name: 'pwFreeFlag',
      desc: '',
      args: [length],
    );
  }

  /// `Just {price} a week`
  String pwPerWeek(Object price) {
    return Intl.message(
      'Just $price a week',
      name: 'pwPerWeek',
      desc: '',
      args: [price],
    );
  }

  /// `{price} a month`
  String pwPerMonth(Object price) {
    return Intl.message(
      '$price a month',
      name: 'pwPerMonth',
      desc: '',
      args: [price],
    );
  }

  /// `No free trial, billed monthly`
  String get pwNoTrialMonthly {
    return Intl.message(
      'No free trial, billed monthly',
      name: 'pwNoTrialMonthly',
      desc: '',
      args: [],
    );
  }

  /// `No free trial`
  String get pwNoTrial {
    return Intl.message('No free trial', name: 'pwNoTrial', desc: '', args: []);
  }

  /// `{length} free, then {price} a year. Cancel any time.`
  String pwUnderTrialYear(Object length, Object price) {
    return Intl.message(
      '$length free, then $price a year. Cancel any time.',
      name: 'pwUnderTrialYear',
      desc: '',
      args: [length, price],
    );
  }

  /// `{price} a year. Cancel any time.`
  String pwUnderYear(Object price) {
    return Intl.message(
      '$price a year. Cancel any time.',
      name: 'pwUnderYear',
      desc: '',
      args: [price],
    );
  }

  /// `{price} a month. Cancel any time.`
  String pwUnderMonth(Object price) {
    return Intl.message(
      '$price a month. Cancel any time.',
      name: 'pwUnderMonth',
      desc: '',
      args: [price],
    );
  }

  /// `{count, plural, one{1 year} other{{count} years}}`
  String pwYears(num count) {
    return Intl.plural(
      count,
      one: '1 year',
      other: '$count years',
      name: 'pwYears',
      desc: '',
      args: [count],
    );
  }

  /// `{price} a year`
  String pwPerYear(Object price) {
    return Intl.message(
      '$price a year',
      name: 'pwPerYear',
      desc: '',
      args: [price],
    );
  }

  /// `{length} at a discount`
  String pwIntroFor(Object length) {
    return Intl.message(
      '$length at a discount',
      name: 'pwIntroFor',
      desc: '',
      args: [length],
    );
  }

  /// `{first} for {length}, then {price} a year. Cancel any time.`
  String pwUnderIntroYear(Object first, Object length, Object price) {
    return Intl.message(
      '$first for $length, then $price a year. Cancel any time.',
      name: 'pwUnderIntroYear',
      desc: '',
      args: [first, length, price],
    );
  }

  /// `{first} for {length}, then {price} a month. Cancel any time.`
  String pwUnderIntroMonth(Object first, Object length, Object price) {
    return Intl.message(
      '$first for $length, then $price a month. Cancel any time.',
      name: 'pwUnderIntroMonth',
      desc: '',
      args: [first, length, price],
    );
  }

  /// `Code {code} applied`
  String pwCodeApplied(Object code) {
    return Intl.message(
      'Code $code applied',
      name: 'pwCodeApplied',
      desc: '',
      args: [code],
    );
  }

  /// `Discount applied. The new price is on your plans.`
  String get promoDiscountApplied {
    return Intl.message(
      'Discount applied. The new price is on your plans.',
      name: 'promoDiscountApplied',
      desc: '',
      args: [],
    );
  }

  /// `Redeem an App Store code`
  String get promoRedeemAppStore {
    return Intl.message(
      'Redeem an App Store code',
      name: 'promoRedeemAppStore',
      desc: '',
      args: [],
    );
  }

  /// `Secured by Apple`
  String get pwSecured {
    return Intl.message(
      'Secured by Apple',
      name: 'pwSecured',
      desc: '',
      args: [],
    );
  }

  /// `Secure checkout by Paddle`
  String get pwSecuredWeb {
    return Intl.message(
      'Secure checkout by Paddle',
      name: 'pwSecuredWeb',
      desc: '',
      args: [],
    );
  }

  /// `What changes for {name}`
  String pwChangesTitle(Object name) {
    return Intl.message(
      'What changes for $name',
      name: 'pwChangesTitle',
      desc: '',
      args: [name],
    );
  }

  /// `a day now, by your guess`
  String get pwNowCard {
    return Intl.message(
      'a day now, by your guess',
      name: 'pwNowCard',
      desc: '',
      args: [],
    );
  }

  /// `a day, extra time earned with tasks`
  String get pwTargetCard {
    return Intl.message(
      'a day, extra time earned with tasks',
      name: 'pwTargetCard',
      desc: '',
      args: [],
    );
  }

  /// `Free vs Safini Pro`
  String get pwCompareTitle {
    return Intl.message(
      'Free vs Safini Pro',
      name: 'pwCompareTitle',
      desc: '',
      args: [],
    );
  }

  /// `Free`
  String get pwFree {
    return Intl.message('Free', name: 'pwFree', desc: '', args: []);
  }

  /// `All`
  String get pwAll {
    return Intl.message('All', name: 'pwAll', desc: '', args: []);
  }

  /// `Fini's weekly plan`
  String get pwRowFini {
    return Intl.message(
      'Fini\'s weekly plan',
      name: 'pwRowFini',
      desc: '',
      args: [],
    );
  }

  /// `Children`
  String get pwRowChildren {
    return Intl.message('Children', name: 'pwRowChildren', desc: '', args: []);
  }

  /// `Apps with limits`
  String get pwRowApps {
    return Intl.message(
      'Apps with limits',
      name: 'pwRowApps',
      desc: '',
      args: [],
    );
  }

  /// `Repeating tasks`
  String get pwRowTasks {
    return Intl.message(
      'Repeating tasks',
      name: 'pwRowTasks',
      desc: '',
      args: [],
    );
  }

  /// `Second parent`
  String get pwRowParent {
    return Intl.message(
      'Second parent',
      name: 'pwRowParent',
      desc: '',
      args: [],
    );
  }

  /// `Sunday report`
  String get pwRowReport {
    return Intl.message(
      'Sunday report',
      name: 'pwRowReport',
      desc: '',
      args: [],
    );
  }

  /// `Questions parents ask`
  String get pwFaqTitle {
    return Intl.message(
      'Questions parents ask',
      name: 'pwFaqTitle',
      desc: '',
      args: [],
    );
  }

  /// `How do I cancel?`
  String get pwFaqCancelQ {
    return Intl.message(
      'How do I cancel?',
      name: 'pwFaqCancelQ',
      desc: '',
      args: [],
    );
  }

  /// `In iPhone Settings, under your name and Subscriptions, in two taps. Cancel before the trial ends and you are never charged.`
  String get pwFaqCancelA {
    return Intl.message(
      'In iPhone Settings, under your name and Subscriptions, in two taps. Cancel before the trial ends and you are never charged.',
      name: 'pwFaqCancelA',
      desc: '',
      args: [],
    );
  }

  /// `In your Safini account on safini.fun, in two taps. Safini Pro stays on until the end of the period you paid for.`
  String get pwFaqCancelWebA {
    return Intl.message(
      'In your Safini account on safini.fun, in two taps. Safini Pro stays on until the end of the period you paid for.',
      name: 'pwFaqCancelWebA',
      desc: '',
      args: [],
    );
  }

  /// `Does the other parent need to pay too?`
  String get pwFaqPartnerQ {
    return Intl.message(
      'Does the other parent need to pay too?',
      name: 'pwFaqPartnerQ',
      desc: '',
      args: [],
    );
  }

  /// `No. Both parents and every child share one Safini Pro.`
  String get pwFaqPartnerA {
    return Intl.message(
      'No. Both parents and every child share one Safini Pro.',
      name: 'pwFaqPartnerA',
      desc: '',
      args: [],
    );
  }

  /// `What if I stop paying?`
  String get pwFaqStopQ {
    return Intl.message(
      'What if I stop paying?',
      name: 'pwFaqStopQ',
      desc: '',
      args: [],
    );
  }

  /// `Safini goes back to the free plan. Your limits and tasks keep working, Fini stops stepping the plan down.`
  String get pwFaqStopA {
    return Intl.message(
      'Safini goes back to the free plan. Your limits and tasks keep working, Fini stops stepping the plan down.',
      name: 'pwFaqStopA',
      desc: '',
      args: [],
    );
  }

  /// `Will my child see the limits?`
  String get pwFaqKnowQ {
    return Intl.message(
      'Will my child see the limits?',
      name: 'pwFaqKnowQ',
      desc: '',
      args: [],
    );
  }

  /// `Yes. They see the daily budget and earn extra time with tasks, so it feels fair, not secret.`
  String get pwFaqKnowA {
    return Intl.message(
      'Yes. They see the daily budget and earn extra time with tasks, so it feels fair, not secret.',
      name: 'pwFaqKnowA',
      desc: '',
      args: [],
    );
  }

  /// `Calmer evenings, free for {length}`
  String pwShortTitle(Object length) {
    return Intl.message(
      'Calmer evenings, free for $length',
      name: 'pwShortTitle',
      desc: '',
      args: [length],
    );
  }

  /// `Close`
  String get pwClose {
    return Intl.message('Close', name: 'pwClose', desc: '', args: []);
  }

  /// `Fini runs the plan with Safini Pro`
  String get finiNeedsProTitle {
    return Intl.message(
      'Fini runs the plan with Safini Pro',
      name: 'finiNeedsProTitle',
      desc: '',
      args: [],
    );
  }

  /// `Your limits and tasks already work. Start the free trial and Fini steps the plan down every Monday.`
  String get finiNeedsProBody {
    return Intl.message(
      'Your limits and tasks already work. Start the free trial and Fini steps the plan down every Monday.',
      name: 'finiNeedsProBody',
      desc: '',
      args: [],
    );
  }

  /// `Try Safini Pro free`
  String get finiTryPro {
    return Intl.message(
      'Try Safini Pro free',
      name: 'finiTryPro',
      desc: '',
      args: [],
    );
  }

  /// `Choose an app from Safini’s catalog. {name} links the matching installed app in Screen Time setup on their iPhone.`
  String iosAppCatalogBody(Object name) {
    return Intl.message(
      'Choose an app from Safini’s catalog. $name links the matching installed app in Screen Time setup on their iPhone.',
      name: 'iosAppCatalogBody',
      desc: '',
      args: [name],
    );
  }

  /// `Search app catalog`
  String get iosAppCatalogSearchHint {
    return Intl.message(
      'Search app catalog',
      name: 'iosAppCatalogSearchHint',
      desc: '',
      args: [],
    );
  }

  /// `No apps match your search.`
  String get iosAppCatalogNoMatch {
    return Intl.message(
      'No apps match your search.',
      name: 'iosAppCatalogNoMatch',
      desc: '',
      args: [],
    );
  }

  /// `The selected child changed. Close this rule and open it again.`
  String get appRuleChildChanged {
    return Intl.message(
      'The selected child changed. Close this rule and open it again.',
      name: 'appRuleChildChanged',
      desc: '',
      args: [],
    );
  }

  /// `Installed apps`
  String get iosInventoryTitle {
    return Intl.message(
      'Installed apps',
      name: 'iosInventoryTitle',
      desc: '',
      args: [],
    );
  }

  /// `With your permission, Safini shares app names and identifiers with your parent. Usage reports stay on this iPhone.`
  String get iosInventoryPrivacy {
    return Intl.message(
      'With your permission, Safini shares app names and identifiers with your parent. Usage reports stay on this iPhone.',
      name: 'iosInventoryPrivacy',
      desc: '',
      args: [],
    );
  }

  /// `Share installed apps`
  String get iosInventoryAllow {
    return Intl.message(
      'Share installed apps',
      name: 'iosInventoryAllow',
      desc: '',
      args: [],
    );
  }

  /// `Allow app data access to share the installed-app list with your parent.`
  String get iosInventoryPermission {
    return Intl.message(
      'Allow app data access to share the installed-app list with your parent.',
      name: 'iosInventoryPermission',
      desc: '',
      args: [],
    );
  }

  /// `Installed-app sharing requires iOS 26.4 or later. Customer access is available in the EU with an EU-region Apple Account.`
  String get iosInventoryUnavailable {
    return Intl.message(
      'Installed-app sharing requires iOS 26.4 or later. Customer access is available in the EU with an EU-region Apple Account.',
      name: 'iosInventoryUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `This is the last successfully synced app list. Open Safini on the child’s iPhone to refresh access.`
  String get iosInventoryCached {
    return Intl.message(
      'This is the last successfully synced app list. Open Safini on the child’s iPhone to refresh access.',
      name: 'iosInventoryCached',
      desc: '',
      args: [],
    );
  }

  /// `Not installed on this iPhone`
  String get iosInventoryNotInstalled {
    return Intl.message(
      'Not installed on this iPhone',
      name: 'iosInventoryNotInstalled',
      desc: '',
      args: [],
    );
  }

  /// `Set up installed-app sharing on the child’s iPhone to see its full list. The catalog below does not show which apps are installed.`
  String get iosInventorySetup {
    return Intl.message(
      'Set up installed-app sharing on the child’s iPhone to see its full list. The catalog below does not show which apps are installed.',
      name: 'iosInventorySetup',
      desc: '',
      args: [],
    );
  }

  /// `This iPhone reported no installed apps.`
  String get iosInventoryEmpty {
    return Intl.message(
      'This iPhone reported no installed apps.',
      name: 'iosInventoryEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Which phone does {name} use?`
  String introKidPhoneTitle(Object name) {
    return Intl.message(
      'Which phone does $name use?',
      name: 'introKidPhoneTitle',
      desc: '',
      args: [name],
    );
  }

  /// `Which phone does your kid use?`
  String get introKidPhoneTitleNoName {
    return Intl.message(
      'Which phone does your kid use?',
      name: 'introKidPhoneTitleNoName',
      desc: '',
      args: [],
    );
  }

  /// `We'll set up kid mode for that phone.`
  String get introKidPhoneBody {
    return Intl.message(
      'We\'ll set up kid mode for that phone.',
      name: 'introKidPhoneBody',
      desc: '',
      args: [],
    );
  }

  /// `Pick your kid's phone, not yours`
  String get introKidPhoneNotYours {
    return Intl.message(
      'Pick your kid\'s phone, not yours',
      name: 'introKidPhoneNotYours',
      desc: '',
      args: [],
    );
  }

  /// `Beta`
  String get introIphoneBetaBadge {
    return Intl.message(
      'Beta',
      name: 'introIphoneBetaBadge',
      desc: '',
      args: [],
    );
  }

  /// `iPhone kid mode is in beta`
  String get introIphoneBetaTitle {
    return Intl.message(
      'iPhone kid mode is in beta',
      name: 'introIphoneBetaTitle',
      desc: '',
      args: [],
    );
  }

  /// `Tasks and app limits already work on iPhone, so you can try Safini now. Some features may be missing for now.`
  String get introIphoneBetaBody {
    return Intl.message(
      'Tasks and app limits already work on iPhone, so you can try Safini now. Some features may be missing for now.',
      name: 'introIphoneBetaBody',
      desc: '',
      args: [],
    );
  }

  /// `Safini Pro for iPhone is coming soon.`
  String get introIphoneBetaPro {
    return Intl.message(
      'Safini Pro for iPhone is coming soon.',
      name: 'introIphoneBetaPro',
      desc: '',
      args: [],
    );
  }

  /// `Stay tuned: we'll let you know when it's ready.`
  String get introIphoneBetaStayTuned {
    return Intl.message(
      'Stay tuned: we\'ll let you know when it\'s ready.',
      name: 'introIphoneBetaStayTuned',
      desc: '',
      args: [],
    );
  }

  /// `iPhone usage reports are coming soon`
  String get iosUsageSoonTitle {
    return Intl.message(
      'iPhone usage reports are coming soon',
      name: 'iosUsageSoonTitle',
      desc: '',
      args: [],
    );
  }

  /// `Daily limits for apps already work on iPhone, so you can set them now.`
  String get iosUsageSoonBody {
    return Intl.message(
      'Daily limits for apps already work on iPhone, so you can set them now.',
      name: 'iosUsageSoonBody',
      desc: '',
      args: [],
    );
  }

  /// `Set app limits`
  String get iosSetAppLimits {
    return Intl.message(
      'Set app limits',
      name: 'iosSetAppLimits',
      desc: '',
      args: [],
    );
  }

  /// `Fini is coming to iPhone kid mode soon`
  String get finiIosSoonTitle {
    return Intl.message(
      'Fini is coming to iPhone kid mode soon',
      name: 'finiIosSoonTitle',
      desc: '',
      args: [],
    );
  }

  /// `Weekly plans with Fini aren't on iPhone yet. Until then, daily app limits and tasks already work.`
  String get finiIosSoonBody {
    return Intl.message(
      'Weekly plans with Fini aren\'t on iPhone yet. Until then, daily app limits and tasks already work.',
      name: 'finiIosSoonBody',
      desc: '',
      args: [],
    );
  }

  /// `Apps in a separate space aren't limited`
  String get separateSpaceTitle {
    return Intl.message(
      'Apps in a separate space aren\'t limited',
      name: 'separateSpaceTitle',
      desc: '',
      args: [],
    );
  }

  /// `Your child's phone has a secure folder, private space, work profile or cloned apps. Safini can't see or limit apps there.`
  String get separateSpaceBody {
    return Intl.message(
      'Your child\'s phone has a secure folder, private space, work profile or cloned apps. Safini can\'t see or limit apps there.',
      name: 'separateSpaceBody',
      desc: '',
      args: [],
    );
  }

  /// `About {time} spent there today`
  String separateSpaceTime(Object time) {
    return Intl.message(
      'About $time spent there today',
      name: 'separateSpaceTime',
      desc: '',
      args: [time],
    );
  }

  /// `Wait, a gift before you go`
  String get giftTitle {
    return Intl.message(
      'Wait, a gift before you go',
      name: 'giftTitle',
      desc: '',
      args: [],
    );
  }

  /// `Safini Pro is easier to judge after a couple of real weeks at home than from a price. So it's yours free for {length}, then you decide.`
  String giftBody(Object length) {
    return Intl.message(
      'Safini Pro is easier to judge after a couple of real weeks at home than from a price. So it\'s yours free for $length, then you decide.',
      name: 'giftBody',
      desc: '',
      args: [length],
    );
  }

  /// `Fini runs the weekly plan`
  String get giftRowPlan {
    return Intl.message(
      'Fini runs the weekly plan',
      name: 'giftRowPlan',
      desc: '',
      args: [],
    );
  }

  /// `Tasks, rewards and screen time, set up for you`
  String get giftRowPlanSub {
    return Intl.message(
      'Tasks, rewards and screen time, set up for you',
      name: 'giftRowPlanSub',
      desc: '',
      args: [],
    );
  }

  /// `Every child, every app`
  String get giftRowAll {
    return Intl.message(
      'Every child, every app',
      name: 'giftRowAll',
      desc: '',
      args: [],
    );
  }

  /// `No free-plan limits while you try`
  String get giftRowAllSub {
    return Intl.message(
      'No free-plan limits while you try',
      name: 'giftRowAllSub',
      desc: '',
      args: [],
    );
  }

  /// `Nothing to pay`
  String get giftRowFree {
    return Intl.message(
      'Nothing to pay',
      name: 'giftRowFree',
      desc: '',
      args: [],
    );
  }

  /// `No card. It simply ends, nothing renews`
  String get giftRowFreeSub {
    return Intl.message(
      'No card. It simply ends, nothing renews',
      name: 'giftRowFreeSub',
      desc: '',
      args: [],
    );
  }

  /// `Take {length} free`
  String giftTake(Object length) {
    return Intl.message(
      'Take $length free',
      name: 'giftTake',
      desc: '',
      args: [length],
    );
  }

  /// `No thanks`
  String get giftNoThanks {
    return Intl.message('No thanks', name: 'giftNoThanks', desc: '', args: []);
  }

  /// `We'll remind you 2 days before it ends`
  String get giftRemind {
    return Intl.message(
      'We\'ll remind you 2 days before it ends',
      name: 'giftRemind',
      desc: '',
      args: [],
    );
  }

  /// `Safini Pro is on. Enjoy!`
  String get giftApplied {
    return Intl.message(
      'Safini Pro is on. Enjoy!',
      name: 'giftApplied',
      desc: '',
      args: [],
    );
  }

  /// `Share location`
  String get limitsLocationStep {
    return Intl.message(
      'Share location',
      name: 'limitsLocationStep',
      desc: '',
      args: [],
    );
  }

  /// `Location all the time`
  String get limitsBackgroundLocationStep {
    return Intl.message(
      'Location all the time',
      name: 'limitsBackgroundLocationStep',
      desc: '',
      args: [],
    );
  }

  /// `Turn on location`
  String get limitsLocationOnStep {
    return Intl.message(
      'Turn on location',
      name: 'limitsLocationOnStep',
      desc: '',
      args: [],
    );
  }

  /// `Tap Allow when the phone asks.`
  String get kidSetupHintLocation {
    return Intl.message(
      'Tap Allow when the phone asks.',
      name: 'kidSetupHintLocation',
      desc: '',
      args: [],
    );
  }

  /// `Open Location and pick “Allow all the time”.`
  String get kidSetupHintBackgroundLocation {
    return Intl.message(
      'Open Location and pick “Allow all the time”.',
      name: 'kidSetupHintBackgroundLocation',
      desc: '',
      args: [],
    );
  }

  /// `Switch Location on in Settings.`
  String get kidSetupHintLocationOn {
    return Intl.message(
      'Switch Location on in Settings.',
      name: 'kidSetupHintLocationOn',
      desc: '',
      args: [],
    );
  }

  /// `Safini collects this phone's location and shares it with your parent, so they can see where you are, even when Safini is closed or not in use.`
  String get finiWhyLocation {
    return Intl.message(
      'Safini collects this phone\'s location and shares it with your parent, so they can see where you are, even when Safini is closed or not in use.',
      name: 'finiWhyLocation',
      desc: '',
      args: [],
    );
  }

  /// `Safini uses location in the background, even when it's closed or not in use, so your parent always sees where you are.`
  String get finiWhyBackgroundLocation {
    return Intl.message(
      'Safini uses location in the background, even when it\'s closed or not in use, so your parent always sees where you are.',
      name: 'finiWhyBackgroundLocation',
      desc: '',
      args: [],
    );
  }

  /// `Location is off on this phone, so your parent can't see where you are.`
  String get finiWhyLocationOn {
    return Intl.message(
      'Location is off on this phone, so your parent can\'t see where you are.',
      name: 'finiWhyLocationOn',
      desc: '',
      args: [],
    );
  }

  /// `Map`
  String get mapTitle {
    return Intl.message('Map', name: 'mapTitle', desc: '', args: []);
  }

  /// `Location sharing`
  String get mapSharing {
    return Intl.message(
      'Location sharing',
      name: 'mapSharing',
      desc: '',
      args: [],
    );
  }

  /// `Turn on location sharing to see where {child}'s phone is. {child} will be asked to allow it and will always see that it's on.`
  String mapSharingOff(Object child) {
    return Intl.message(
      'Turn on location sharing to see where $child\'s phone is. $child will be asked to allow it and will always see that it\'s on.',
      name: 'mapSharingOff',
      desc: '',
      args: [child],
    );
  }

  /// `Waiting for {child} to allow location on their phone.`
  String mapWaiting(Object child) {
    return Intl.message(
      'Waiting for $child to allow location on their phone.',
      name: 'mapWaiting',
      desc: '',
      args: [child],
    );
  }

  /// `Location is off on {child}'s phone.`
  String mapTurnedOff(Object child) {
    return Intl.message(
      'Location is off on $child\'s phone.',
      name: 'mapTurnedOff',
      desc: '',
      args: [child],
    );
  }

  /// `Connect {child}'s phone to Safini first.`
  String mapNoPhone(Object child) {
    return Intl.message(
      'Connect $child\'s phone to Safini first.',
      name: 'mapNoPhone',
      desc: '',
      args: [child],
    );
  }

  /// `Here since {time}`
  String mapHereSince(Object time) {
    return Intl.message(
      'Here since $time',
      name: 'mapHereSince',
      desc: '',
      args: [time],
    );
  }

  /// `No connection since {time}`
  String mapOffline(Object time) {
    return Intl.message(
      'No connection since $time',
      name: 'mapOffline',
      desc: '',
      args: [time],
    );
  }

  /// `No places for this day yet.`
  String get mapNoPoints {
    return Intl.message(
      'No places for this day yet.',
      name: 'mapNoPoints',
      desc: '',
      args: [],
    );
  }

  /// `Today`
  String get mapToday {
    return Intl.message('Today', name: 'mapToday', desc: '', args: []);
  }

  /// `Safe zones`
  String get mapZones {
    return Intl.message('Safe zones', name: 'mapZones', desc: '', args: []);
  }

  /// `You'll get a notification when {child} arrives or leaves.`
  String mapZonesHint(Object child) {
    return Intl.message(
      'You\'ll get a notification when $child arrives or leaves.',
      name: 'mapZonesHint',
      desc: '',
      args: [child],
    );
  }

  /// `Name`
  String get mapZoneName {
    return Intl.message('Name', name: 'mapZoneName', desc: '', args: []);
  }

  /// `Home, School…`
  String get mapZoneNameHint {
    return Intl.message(
      'Home, School…',
      name: 'mapZoneNameHint',
      desc: '',
      args: [],
    );
  }

  /// `Radius: {meters} m`
  String mapZoneRadius(Object meters) {
    return Intl.message(
      'Radius: $meters m',
      name: 'mapZoneRadius',
      desc: '',
      args: [meters],
    );
  }

  /// `Delete place`
  String get mapZoneDelete {
    return Intl.message(
      'Delete place',
      name: 'mapZoneDelete',
      desc: '',
      args: [],
    );
  }

  /// `You can add up to 10 places.`
  String get mapZonesFull {
    return Intl.message(
      'You can add up to 10 places.',
      name: 'mapZonesFull',
      desc: '',
      args: [],
    );
  }

  /// `The map isn't available in this version of Safini.`
  String get mapUnavailable {
    return Intl.message(
      'The map isn\'t available in this version of Safini.',
      name: 'mapUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't save. Check the connection and try again.`
  String get mapSaveFailed {
    return Intl.message(
      'Couldn\'t save. Check the connection and try again.',
      name: 'mapSaveFailed',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't load the map. Check the connection.`
  String get mapLoadFailed {
    return Intl.message(
      'Couldn\'t load the map. Check the connection.',
      name: 'mapLoadFailed',
      desc: '',
      args: [],
    );
  }

  /// `New place`
  String get mapAddZoneTitle {
    return Intl.message(
      'New place',
      name: 'mapAddZoneTitle',
      desc: '',
      args: [],
    );
  }

  /// `My location`
  String get mapMyLocation {
    return Intl.message(
      'My location',
      name: 'mapMyLocation',
      desc: '',
      args: [],
    );
  }

  /// `Allow location for Safini to see where you are.`
  String get mapMyLocationDenied {
    return Intl.message(
      'Allow location for Safini to see where you are.',
      name: 'mapMyLocationDenied',
      desc: '',
      args: [],
    );
  }

  /// `Turn on location on your phone to see where you are.`
  String get mapMyLocationOff {
    return Intl.message(
      'Turn on location on your phone to see where you are.',
      name: 'mapMyLocationOff',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't find where you are. Try again in a minute.`
  String get mapMyLocationUnknown {
    return Intl.message(
      'Couldn\'t find where you are. Try again in a minute.',
      name: 'mapMyLocationUnknown',
      desc: '',
      args: [],
    );
  }

  /// `Join our family on Safini: {link}\nIf it asks for a code, enter {code}. The invite is valid for 24 hours.`
  String parentInviteShareText(Object link, Object code) {
    return Intl.message(
      'Join our family on Safini: $link\nIf it asks for a code, enter $code. The invite is valid for 24 hours.',
      name: 'parentInviteShareText',
      desc: '',
      args: [link, code],
    );
  }

  /// `Share invite link`
  String get shareInviteLink {
    return Intl.message(
      'Share invite link',
      name: 'shareInviteLink',
      desc: '',
      args: [],
    );
  }

  /// `Connect this phone to your family?`
  String get inviteChildTitle {
    return Intl.message(
      'Connect this phone to your family?',
      name: 'inviteChildTitle',
      desc: '',
      args: [],
    );
  }

  /// `This becomes a child's phone. A parent will set screen time limits and tasks for it.`
  String get inviteChildBody {
    return Intl.message(
      'This becomes a child\'s phone. A parent will set screen time limits and tasks for it.',
      name: 'inviteChildBody',
      desc: '',
      args: [],
    );
  }

  /// `Join this family as a parent?`
  String get inviteParentTitle {
    return Intl.message(
      'Join this family as a parent?',
      name: 'inviteParentTitle',
      desc: '',
      args: [],
    );
  }

  /// `You will see the children, their tasks and screen time, and can change the rules.`
  String get inviteParentBody {
    return Intl.message(
      'You will see the children, their tasks and screen time, and can change the rules.',
      name: 'inviteParentBody',
      desc: '',
      args: [],
    );
  }

  /// `Invite code`
  String get inviteCodeCaption {
    return Intl.message(
      'Invite code',
      name: 'inviteCodeCaption',
      desc: '',
      args: [],
    );
  }

  /// `Connect this phone`
  String get inviteConnectAction {
    return Intl.message(
      'Connect this phone',
      name: 'inviteConnectAction',
      desc: '',
      args: [],
    );
  }

  /// `Join the family`
  String get inviteJoinAction {
    return Intl.message(
      'Join the family',
      name: 'inviteJoinAction',
      desc: '',
      args: [],
    );
  }

  /// `Sign in to continue`
  String get inviteSignInAction {
    return Intl.message(
      'Sign in to continue',
      name: 'inviteSignInAction',
      desc: '',
      args: [],
    );
  }

  /// `Not now`
  String get inviteNotNow {
    return Intl.message('Not now', name: 'inviteNotNow', desc: '', args: []);
  }

  /// `This account is already in a family, so it can't join another one.`
  String get inviteAlreadyParent {
    return Intl.message(
      'This account is already in a family, so it can\'t join another one.',
      name: 'inviteAlreadyParent',
      desc: '',
      args: [],
    );
  }

  /// `This account is a parent. Open the link on the child's phone instead.`
  String get inviteParentOnChildLink {
    return Intl.message(
      'This account is a parent. Open the link on the child\'s phone instead.',
      name: 'inviteParentOnChildLink',
      desc: '',
      args: [],
    );
  }

  /// `This phone is already connected as a child's phone.`
  String get inviteAlreadyChild {
    return Intl.message(
      'This phone is already connected as a child\'s phone.',
      name: 'inviteAlreadyChild',
      desc: '',
      args: [],
    );
  }

  /// `This invite has expired or was already used. Ask for a new one.`
  String get inviteExpired {
    return Intl.message(
      'This invite has expired or was already used. Ask for a new one.',
      name: 'inviteExpired',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't use this invite right now. Try again in a moment.`
  String get inviteFailed {
    return Intl.message(
      'Couldn\'t use this invite right now. Try again in a moment.',
      name: 'inviteFailed',
      desc: '',
      args: [],
    );
  }

  /// `This family needs Safini Pro to add another parent. Ask the parent who invited you.`
  String get inviteFamilyFull {
    return Intl.message(
      'This family needs Safini Pro to add another parent. Ask the parent who invited you.',
      name: 'inviteFamilyFull',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =1{day in a row} other{days in a row}}`
  String winStreakUnit(num count) {
    return Intl.plural(
      count,
      one: 'day in a row',
      other: 'days in a row',
      name: 'winStreakUnit',
      desc: 'Under the big streak number on a share card: 7 | days in a row.',
      args: [count],
    );
  }

  /// `A task done every day`
  String get winStreakNote {
    return Intl.message(
      'A task done every day',
      name: 'winStreakNote',
      desc: '',
      args: [],
    );
  }

  /// `task done`
  String get winFirstUnit {
    return Intl.message(
      'task done',
      name: 'winFirstUnit',
      desc: 'Under a big 1 on a share card: 1 | task done.',
      args: [],
    );
  }

  /// `The very first! Habits start like this`
  String get winFirstNote {
    return Intl.message(
      'The very first! Habits start like this',
      name: 'winFirstNote',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =1{task this week} other{tasks this week}}`
  String winWeekUnit(num count) {
    return Intl.plural(
      count,
      one: 'task this week',
      other: 'tasks this week',
      name: 'winWeekUnit',
      desc: 'Under the big number of tasks on the Sunday share card.',
      args: [count],
    );
  }

  /// `{coins, plural, =1{{coins} coin earned} other{{coins} coins earned}}`
  String winWeekNote(num coins) {
    return Intl.plural(
      coins,
      one: '$coins coin earned',
      other: '$coins coins earned',
      name: 'winWeekNote',
      desc: 'Small line on the Sunday share card with the coins of the week.',
      args: [coins],
    );
  }

  /// `Share the win`
  String get winShareTitle {
    return Intl.message(
      'Share the win',
      name: 'winShareTitle',
      desc: '',
      args: [],
    );
  }

  /// `Show the name`
  String get winShareShowName {
    return Intl.message(
      'Show the name',
      name: 'winShareShowName',
      desc: '',
      args: [],
    );
  }

  /// `Only the first name. No photo, no place.`
  String get winShareShowNameHint {
    return Intl.message(
      'Only the first name. No photo, no place.',
      name: 'winShareShowNameHint',
      desc: '',
      args: [],
    );
  }

  /// `Share`
  String get winShareButton {
    return Intl.message('Share', name: 'winShareButton', desc: '', args: []);
  }

  /// `Share it with family and friends`
  String get winBannerHint {
    return Intl.message(
      'Share it with family and friends',
      name: 'winBannerHint',
      desc: '',
      args: [],
    );
  }

  /// `How will {name}'s phone work?`
  String closedModeChoiceTitle(String name) {
    return Intl.message(
      'How will $name\'s phone work?',
      name: 'closedModeChoiceTitle',
      desc: 'Closed app mode (SAF-369).',
      args: [name],
    );
  }

  /// `You can change this any time in Limits.`
  String get closedModeChangeLater {
    return Intl.message(
      'You can change this any time in Limits.',
      name: 'closedModeChangeLater',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `Recommended under 12`
  String get closedModeRecommended {
    return Intl.message(
      'Recommended under 12',
      name: 'closedModeRecommended',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `By permission`
  String get closedModeClosedTitle {
    return Intl.message(
      'By permission',
      name: 'closedModeClosedTitle',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `Calls, messengers and school apps stay open. Everything else only with your permission: {name} will ask.`
  String closedModeClosedBody(String name) {
    return Intl.message(
      'Calls, messengers and school apps stay open. Everything else only with your permission: $name will ask.',
      name: 'closedModeClosedBody',
      desc: 'Closed app mode (SAF-369).',
      args: [name],
    );
  }

  /// `Everything open, Fini sets limits`
  String get closedModeOpenTitle {
    return Intl.message(
      'Everything open, Fini sets limits',
      name: 'closedModeOpenTitle',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `Apps work, and games and social media get a daily limit.`
  String get closedModeOpenBody {
    return Intl.message(
      'Apps work, and games and social media get a daily limit.',
      name: 'closedModeOpenBody',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `Next`
  String get closedModeNext {
    return Intl.message(
      'Next',
      name: 'closedModeNext',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `What stays open?`
  String get closedModeEssentialsTitle {
    return Intl.message(
      'What stays open?',
      name: 'closedModeEssentialsTitle',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `Coloured apps stay open. Tap one to close it. Calls and messages always work.`
  String get closedModeEssentialsNote {
    return Intl.message(
      'Coloured apps stay open. Tap one to close it. Calls and messages always work.',
      name: 'closedModeEssentialsNote',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `Usually needed`
  String get closedModeUsuallyNeeded {
    return Intl.message(
      'Usually needed',
      name: 'closedModeUsuallyNeeded',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `Other apps`
  String get closedModeOtherApps {
    return Intl.message(
      'Other apps',
      name: 'closedModeOtherApps',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `What {name} used this week`
  String closedModeWeekTitle(String name) {
    return Intl.message(
      'What $name used this week',
      name: 'closedModeWeekTitle',
      desc: 'Closed app mode (SAF-369).',
      args: [name],
    );
  }

  /// `Nothing used yet. You can sort apps later in Limits.`
  String get closedModeWeekEmpty {
    return Intl.message(
      'Nothing used yet. You can sort apps later in Limits.',
      name: 'closedModeWeekEmpty',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `{time} this week`
  String closedModeWeekTime(String time) {
    return Intl.message(
      '$time this week',
      name: 'closedModeWeekTime',
      desc: 'Closed app mode (SAF-369).',
      args: [time],
    );
  }

  /// `Limit until now: {time} a day`
  String closedModeWeekWasLimit(String time) {
    return Intl.message(
      'Limit until now: $time a day',
      name: 'closedModeWeekWasLimit',
      desc:
          'Closed app mode (SAF-369): the limit the parent set before the mode, shown under an app in the week review.',
      args: [time],
    );
  }

  /// `Paused until now`
  String get closedModeWeekWasPaused {
    return Intl.message(
      'Paused until now',
      name: 'closedModeWeekWasPaused',
      desc:
          'Closed app mode (SAF-369): the app was paused before the mode, shown under it in the week review.',
      args: [],
    );
  }

  /// `Allowed`
  String get closedModeAllow {
    return Intl.message(
      'Allowed',
      name: 'closedModeAllow',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `{time} a day`
  String closedModePerDay(String time) {
    return Intl.message(
      '$time a day',
      name: 'closedModePerDay',
      desc: 'Closed app mode (SAF-369).',
      args: [time],
    );
  }

  /// `Closed`
  String get closedModeBlock {
    return Intl.message(
      'Closed',
      name: 'closedModeBlock',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `Fini suggests`
  String get closedModeFiniSuggests {
    return Intl.message(
      'Fini suggests',
      name: 'closedModeFiniSuggests',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `Games: 1 h a day for all of them`
  String get closedModeFiniGames {
    return Intl.message(
      'Games: 1 h a day for all of them',
      name: 'closedModeFiniGames',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `Accept`
  String get closedModeAccept {
    return Intl.message(
      'Accept',
      name: 'closedModeAccept',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `Done`
  String get closedModeDone {
    return Intl.message(
      'Done',
      name: 'closedModeDone',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `Starting tomorrow`
  String get closedModeStartsTitle {
    return Intl.message(
      'Starting tomorrow',
      name: 'closedModeStartsTitle',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `Today everything on {name}'s phone works as before. Tell {name} about the new rules, for example:`
  String closedModeStartsBody(String name) {
    return Intl.message(
      'Today everything on $name\'s phone works as before. Tell $name about the new rules, for example:',
      name: 'closedModeStartsBody',
      desc: 'Closed app mode (SAF-369).',
      args: [name],
    );
  }

  /// `“From tomorrow, games and apps are by agreement with us. If you need one, tap Ask on the screen.”`
  String get closedModeChildMessage {
    return Intl.message(
      '“From tomorrow, games and apps are by agreement with us. If you need one, tap Ask on the screen.”',
      name: 'closedModeChildMessage',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `Got it`
  String get closedModeGotIt {
    return Intl.message(
      'Got it',
      name: 'closedModeGotIt',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `Update Safini on {name}'s phone to turn this on.`
  String closedModeUpdateChild(String name) {
    return Intl.message(
      'Update Safini on $name\'s phone to turn this on.',
      name: 'closedModeUpdateChild',
      desc: 'Closed app mode (SAF-369).',
      args: [name],
    );
  }

  /// `Could not save. Check the internet and try again.`
  String get closedModeSaveFailed {
    return Intl.message(
      'Could not save. Check the internet and try again.',
      name: 'closedModeSaveFailed',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `Waiting for an answer`
  String get closedModeAsksTitle {
    return Intl.message(
      'Waiting for an answer',
      name: 'closedModeAsksTitle',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `{name} asks for {app}`
  String closedModeAsksFor(String app, String name) {
    return Intl.message(
      '$name asks for $app',
      name: 'closedModeAsksFor',
      desc: 'Closed app mode (SAF-369).',
      args: [app, name],
    );
  }

  /// `All day`
  String get closedModeForToday {
    return Intl.message(
      'All day',
      name: 'closedModeForToday',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `{time} every day`
  String closedModeAlways(String time) {
    return Intl.message(
      '$time every day',
      name: 'closedModeAlways',
      desc: 'Closed app mode (SAF-369).',
      args: [time],
    );
  }

  /// `No`
  String get closedModeNo {
    return Intl.message(
      'No',
      name: 'closedModeNo',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `No answer in {wait} min, and {name} can open it for {minutes} min for {coins}.`
  String closedModeFallbackNote(
    String coins,
    int minutes,
    String name,
    int wait,
  ) {
    return Intl.message(
      'No answer in $wait min, and $name can open it for $minutes min for $coins.',
      name: 'closedModeFallbackNote',
      desc: 'Closed app mode (SAF-369).',
      args: [coins, minutes, name, wait],
    );
  }

  /// `On since {date}`
  String closedModeOnSince(String date) {
    return Intl.message(
      'On since $date',
      name: 'closedModeOnSince',
      desc: 'Closed app mode (SAF-369).',
      args: [date],
    );
  }

  /// `Off`
  String get closedModeOff {
    return Intl.message(
      'Off',
      name: 'closedModeOff',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `Always open`
  String get closedModeAlwaysOpen {
    return Intl.message(
      'Always open',
      name: 'closedModeAlwaysOpen',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `Allowed apps`
  String get closedModeAnswers {
    return Intl.message(
      'Allowed apps',
      name: 'closedModeAnswers',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `{count, plural, =0{None yet} =1{1 app} other{{count} apps}}`
  String closedModeAppCount(int count) {
    return Intl.plural(
      count,
      zero: 'None yet',
      one: '1 app',
      other: '$count apps',
      name: 'closedModeAppCount',
      desc: 'Closed app mode (SAF-369).',
      args: [count],
    );
  }

  /// `No answer in {wait} minutes`
  String closedModeFallbackTitle(int wait) {
    return Intl.message(
      'No answer in $wait minutes',
      name: 'closedModeFallbackTitle',
      desc: 'Closed app mode (SAF-369).',
      args: [wait],
    );
  }

  /// `Can open it for {minutes} min for {coins}`
  String closedModeFallbackOn(String coins, int minutes) {
    return Intl.message(
      'Can open it for $minutes min for $coins',
      name: 'closedModeFallbackOn',
      desc: 'Closed app mode (SAF-369).',
      args: [coins, minutes],
    );
  }

  /// `Waits for your answer`
  String get closedModeFallbackOff {
    return Intl.message(
      'Waits for your answer',
      name: 'closedModeFallbackOff',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `New`
  String get closedModeNewBadge {
    return Intl.message(
      'New',
      name: 'closedModeNewBadge',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `New games and apps on {name}'s phone stay closed until you allow them. {name} asks, you answer with one tap.`
  String closedModeNewBody(String name) {
    return Intl.message(
      'New games and apps on $name\'s phone stay closed until you allow them. $name asks, you answer with one tap.',
      name: 'closedModeNewBody',
      desc: 'Closed app mode (SAF-369).',
      args: [name],
    );
  }

  /// `Calls and messengers always open\nSort the apps in 2 minutes\nTurn it off any time`
  String get closedModeNewPoints {
    return Intl.message(
      'Calls and messengers always open\nSort the apps in 2 minutes\nTurn it off any time',
      name: 'closedModeNewPoints',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `Try it`
  String get closedModeTry {
    return Intl.message(
      'Try it',
      name: 'closedModeTry',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `Not now`
  String get closedModeNotNow {
    return Intl.message(
      'Not now',
      name: 'closedModeNotNow',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `Open all apps on {name}'s phone now? Turning it back on starts the next day.`
  String closedModeTurnOffAsk(String name) {
    return Intl.message(
      'Open all apps on $name\'s phone now? Turning it back on starts the next day.',
      name: 'closedModeTurnOffAsk',
      desc: 'Closed app mode (SAF-369).',
      args: [name],
    );
  }

  /// `Asking to open · {count}`
  String closedModeAsksSection(int count) {
    return Intl.message(
      'Asking to open · $count',
      name: 'closedModeAsksSection',
      desc: 'By permission mode (SAF-369).',
      args: [count],
    );
  }

  /// `No answer in {wait} min, and {name} can open it for {coins}`
  String closedModeFallbackShort(int wait, String name, String coins) {
    return Intl.message(
      'No answer in $wait min, and $name can open it for $coins',
      name: 'closedModeFallbackShort',
      desc: 'By permission mode (SAF-369).',
      args: [wait, name, coins],
    );
  }

  /// `{name} is asking · now`
  String closedModeAskedNow(String name) {
    return Intl.message(
      '$name is asking · now',
      name: 'closedModeAskedNow',
      desc: 'By permission mode (SAF-369).',
      args: [name],
    );
  }

  /// `{name} is asking · {time} ago`
  String closedModeAskedAgo(String name, String time) {
    return Intl.message(
      '$name is asking · $time ago',
      name: 'closedModeAskedAgo',
      desc: 'By permission mode (SAF-369).',
      args: [name, time],
    );
  }

  /// `What’s needed stays open, the rest on request`
  String get closedModeSubtitle {
    return Intl.message(
      'What’s needed stays open, the rest on request',
      name: 'closedModeSubtitle',
      desc: 'By permission mode (SAF-369).',
      args: [],
    );
  }

  /// `always open`
  String get closedModeTileOpen {
    return Intl.message(
      'always open',
      name: 'closedModeTileOpen',
      desc: 'By permission mode (SAF-369).',
      args: [],
    );
  }

  /// `allowed`
  String get closedModeTileAllowed {
    return Intl.message(
      'allowed',
      name: 'closedModeTileAllowed',
      desc: 'By permission mode (SAF-369).',
      args: [],
    );
  }

  /// `no answer`
  String get closedModeTileNoAnswer {
    return Intl.message(
      'no answer',
      name: 'closedModeTileNoAnswer',
      desc: 'By permission mode (SAF-369).',
      args: [],
    );
  }

  /// `What {name} can use`
  String closedModeAllowedTitle(String name) {
    return Intl.message(
      'What $name can use',
      name: 'closedModeAllowedTitle',
      desc: 'By permission mode (SAF-369).',
      args: [name],
    );
  }

  /// `Anything else, {name} asks you first`
  String closedModeAllowedNote(String name) {
    return Intl.message(
      'Anything else, $name asks you first',
      name: 'closedModeAllowedNote',
      desc: 'By permission mode (SAF-369).',
      args: [name],
    );
  }

  /// `All`
  String get closedModeFilterAll {
    return Intl.message(
      'All',
      name: 'closedModeFilterAll',
      desc: 'By permission mode (SAF-369).',
      args: [],
    );
  }

  /// `Limit`
  String get closedModeFilterLimit {
    return Intl.message(
      'Limit',
      name: 'closedModeFilterLimit',
      desc: 'By permission mode (SAF-369).',
      args: [],
    );
  }

  /// `On request`
  String get closedModeOnRequest {
    return Intl.message(
      'On request',
      name: 'closedModeOnRequest',
      desc: 'By permission mode (SAF-369).',
      args: [],
    );
  }

  /// `Save`
  String get closedModeSave {
    return Intl.message(
      'Save',
      name: 'closedModeSave',
      desc: 'By permission mode (SAF-369).',
      args: [],
    );
  }

  /// `Step {step} of {total}`
  String closedModeStepOf(int step, int total) {
    return Intl.message(
      'Step $step of $total',
      name: 'closedModeStepOf',
      desc: '',
      args: [step, total],
    );
  }

  /// `Time a day`
  String get budgetCardTitle {
    return Intl.message(
      'Time a day',
      name: 'budgetCardTitle',
      desc: '',
      args: [],
    );
  }

  /// `For all apps with a limit, together`
  String get budgetCardHint {
    return Intl.message(
      'For all apps with a limit, together',
      name: 'budgetCardHint',
      desc: '',
      args: [],
    );
  }

  /// `All apps`
  String get allAppsButton {
    return Intl.message('All apps', name: 'allAppsButton', desc: '', args: []);
  }

  /// `Nothing here yet`
  String get storeEmptyNow {
    return Intl.message(
      'Nothing here yet',
      name: 'storeEmptyNow',
      desc: '',
      args: [],
    );
  }

  /// `Screen time without fights`
  String get splashTagline {
    return Intl.message(
      'Screen time without fights',
      name: 'splashTagline',
      desc: '',
      args: [],
    );
  }

  /// `Good night`
  String get splashGoodNight {
    return Intl.message(
      'Good night',
      name: 'splashGoodNight',
      desc: '',
      args: [],
    );
  }

  /// `Who will use this phone?`
  String get introWhoUsesPhone {
    return Intl.message(
      'Who will use this phone?',
      name: 'introWhoUsesPhone',
      desc: '',
      args: [],
    );
  }

  /// `I’m a parent`
  String get introImParent {
    return Intl.message(
      'I’m a parent',
      name: 'introImParent',
      desc: '',
      args: [],
    );
  }

  /// `Sign in as a child`
  String get introEnterAsChild {
    return Intl.message(
      'Sign in as a child',
      name: 'introEnterAsChild',
      desc: '',
      args: [],
    );
  }

  /// `Map`
  String get tourParentMapTitle {
    return Intl.message('Map', name: 'tourParentMapTitle', desc: '', args: []);
  }

  /// `Where your child is now. Add home or school, and you get a note when they arrive.`
  String get tourParentMapBody {
    return Intl.message(
      'Where your child is now. Add home or school, and you get a note when they arrive.',
      name: 'tourParentMapBody',
      desc: '',
      args: [],
    );
  }

  /// `Add`
  String get tourParentAddTitle {
    return Intl.message('Add', name: 'tourParentAddTitle', desc: '', args: []);
  }

  /// `The green + adds a new task. It is always here, at the bottom right.`
  String get tourParentAddBody {
    return Intl.message(
      'The green + adds a new task. It is always here, at the bottom right.',
      name: 'tourParentAddBody',
      desc: '',
      args: [],
    );
  }

  /// `Fini`
  String get tourParentFiniTitle {
    return Intl.message(
      'Fini',
      name: 'tourParentFiniTitle',
      desc: '',
      args: [],
    );
  }

  /// `Pick a goal, like fewer games. Fini lowers the limit step by step and reports each week.`
  String get tourParentFiniBody {
    return Intl.message(
      'Pick a goal, like fewer games. Fini lowers the limit step by step and reports each week.',
      name: 'tourParentFiniBody',
      desc: '',
      args: [],
    );
  }

  /// `Show tips again`
  String get tourReplay {
    return Intl.message(
      'Show tips again',
      name: 'tourReplay',
      desc: '',
      args: [],
    );
  }

  /// `Turn off`
  String get closedModeTurnOff {
    return Intl.message(
      'Turn off',
      name: 'closedModeTurnOff',
      desc: 'Closed app mode (SAF-369).',
      args: [],
    );
  }

  /// `You can guess. Fini will see the real number later.`
  String get introScreenTimeHint {
    return Intl.message(
      'You can guess. Fini will see the real number later.',
      name: 'introScreenTimeHint',
      desc: '',
      args: [],
    );
  }

  /// `Pick everything that fits`
  String get introPainHint {
    return Intl.message(
      'Pick everything that fits',
      name: 'introPainHint',
      desc: '',
      args: [],
    );
  }

  /// `Type the code from your parents`
  String get childCodeTitle {
    return Intl.message(
      'Type the code from your parents',
      name: 'childCodeTitle',
      desc: '',
      args: [],
    );
  }

  /// `It's on their phone in Safini`
  String get childCodeSub {
    return Intl.message(
      'It\'s on their phone in Safini',
      name: 'childCodeSub',
      desc: '',
      args: [],
    );
  }

  /// `Where's the code?`
  String get whereIsCode {
    return Intl.message(
      'Where\'s the code?',
      name: 'whereIsCode',
      desc: '',
      args: [],
    );
  }

  /// `Ask a parent to open Safini → Family → Add child. Point your camera at the QR code there, or type the 4-character code, like K7PW.`
  String get whereIsCodeBody {
    return Intl.message(
      'Ask a parent to open Safini → Family → Add child. Point your camera at the QR code there, or type the 4-character code, like K7PW.',
      name: 'whereIsCodeBody',
      desc: '',
      args: [],
    );
  }

  /// `Got it`
  String get gotIt {
    return Intl.message('Got it', name: 'gotIt', desc: '', args: []);
  }

  /// `Open the camera on your child's phone and point it at the code`
  String get pairScanWithCamera {
    return Intl.message(
      'Open the camera on your child\'s phone and point it at the code',
      name: 'pairScanWithCamera',
      desc: '',
      args: [],
    );
  }

  /// `or type the code`
  String get pairOrTypeCode {
    return Intl.message(
      'or type the code',
      name: 'pairOrTypeCode',
      desc: '',
      args: [],
    );
  }

  /// `Paused until {time}`
  String pauseUntil(Object time) {
    return Intl.message(
      'Paused until $time',
      name: 'pauseUntil',
      desc: '',
      args: [time],
    );
  }

  /// `{name}'s apps are closed. Calls and messages still work.`
  String pauseOnBody(Object name) {
    return Intl.message(
      '$name\'s apps are closed. Calls and messages still work.',
      name: 'pauseOnBody',
      desc: '',
      args: [name],
    );
  }

  /// `End the pause`
  String get pauseEnd {
    return Intl.message('End the pause', name: 'pauseEnd', desc: '', args: []);
  }

  /// `How long should {name} take a break?`
  String pauseSheetTitle(Object name) {
    return Intl.message(
      'How long should $name take a break?',
      name: 'pauseSheetTitle',
      desc: '',
      args: [name],
    );
  }

  /// `All apps close right away. Calls and messages still work.`
  String get pauseSheetBody {
    return Intl.message(
      'All apps close right away. Calls and messages still work.',
      name: 'pauseSheetBody',
      desc: '',
      args: [],
    );
  }

  /// `30 minutes`
  String get pause30 {
    return Intl.message('30 minutes', name: 'pause30', desc: '', args: []);
  }

  /// `1 hour`
  String get pause60 {
    return Intl.message('1 hour', name: 'pause60', desc: '', args: []);
  }

  /// `2 hours`
  String get pause120 {
    return Intl.message('2 hours', name: 'pause120', desc: '', args: []);
  }

  /// `Know when {child} gets to school`
  String placesCardTitle(Object child) {
    return Intl.message(
      'Know when $child gets to school',
      name: 'placesCardTitle',
      desc: '',
      args: [child],
    );
  }

  /// `Mark the school on the map. You'll get a notification when {child} arrives or leaves.`
  String placesCardBody(Object child) {
    return Intl.message(
      'Mark the school on the map. You\'ll get a notification when $child arrives or leaves.',
      name: 'placesCardBody',
      desc: '',
      args: [child],
    );
  }

  /// `Mark the school`
  String get placesCardAction {
    return Intl.message(
      'Mark the school',
      name: 'placesCardAction',
      desc: '',
      args: [],
    );
  }

  /// `Add a place`
  String get mapAddPlace {
    return Intl.message('Add a place', name: 'mapAddPlace', desc: '', args: []);
  }

  /// `Choose this place`
  String get mapPlaceHere {
    return Intl.message(
      'Choose this place',
      name: 'mapPlaceHere',
      desc: '',
      args: [],
    );
  }

  /// `Move the map so the pin is on the right place.`
  String get mapPlaceMove {
    return Intl.message(
      'Move the map so the pin is on the right place.',
      name: 'mapPlaceMove',
      desc: '',
      args: [],
    );
  }

  /// `The free plan has one place per child. Safini Pro adds up to 10.`
  String get freeLimitPlaces {
    return Intl.message(
      'The free plan has one place per child. Safini Pro adds up to 10.',
      name: 'freeLimitPlaces',
      desc: '',
      args: [],
    );
  }

  /// `Up to 10 places on the map, not just one`
  String get proFeaturePlaces {
    return Intl.message(
      'Up to 10 places on the map, not just one',
      name: 'proFeaturePlaces',
      desc: '',
      args: [],
    );
  }

  /// `Today, in every app`
  String get screenTimeAllApps {
    return Intl.message(
      'Today, in every app',
      name: 'screenTimeAllApps',
      desc: '',
      args: [],
    );
  }

  /// `Counted toward the limit`
  String get limitCounted {
    return Intl.message(
      'Counted toward the limit',
      name: 'limitCounted',
      desc: '',
      args: [],
    );
  }

  /// `Pause`
  String get pauseShort {
    return Intl.message('Pause', name: 'pauseShort', desc: '', args: []);
  }

  /// `Delete {name}?`
  String mapZoneDeleteAsk(Object name) {
    return Intl.message(
      'Delete $name?',
      name: 'mapZoneDeleteAsk',
      desc: '',
      args: [name],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
      Locale.fromSubtags(languageCode: 'de'),
      Locale.fromSubtags(languageCode: 'es'),
      Locale.fromSubtags(languageCode: 'fr'),
      Locale.fromSubtags(languageCode: 'id'),
      Locale.fromSubtags(languageCode: 'kk'),
      Locale.fromSubtags(languageCode: 'ky'),
      Locale.fromSubtags(languageCode: 'pt'),
      Locale.fromSubtags(languageCode: 'ru'),
      Locale.fromSubtags(languageCode: 'tr'),
      Locale.fromSubtags(languageCode: 'uz'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
