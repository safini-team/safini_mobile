// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(name) => "Add for ${name}";

  static String m1(name) => "Add to ${name}\'s list";

  static String m2(age, gender) => "Age ${age} • ${gender}";

  static String m3(age) => "Age: ${age}";

  static String m4(app, minutes) => "${app} · ${minutes} min";

  static String m5(minutes) => "${minutes} min";

  static String m6(coins) => "Approve · pay ${coins}";

  static String m7(name) => "Approved by ${name}";

  static String m8(when) => "Approved · ${when}";

  static String m9(name) => "Asked to redo by ${name}";

  static String m10(time) => "${time} a day on average";

  static String m11(count) =>
      "${Intl.plural(count, one: '1 coin', other: '${count} coins')}";

  static String m12(count) =>
      "${Intl.plural(count, one: '1 task done', other: '${count} tasks done')}";

  static String m13(time) => "Managed apps are paused until ${time}.";

  static String m14(time) => "Resets: ${time}";

  static String m15(name) => "${name}\'s Progress";

  static String m16(done, total, coins) =>
      "${done} of ${total} done today · ${coins} coins waiting";

  static String m17(name) => "${name}\'s code is ready";

  static String m18(count) =>
      "${Intl.plural(count, one: '${count} coin', other: '${count} coins')}";

  static String m19(count) =>
      "${Intl.plural(count, one: '1 coin', other: '${count} coins')}";

  static String m20(count) =>
      "${Intl.plural(count, one: '1 coin', other: '${count} coins')}";

  static String m21(count) =>
      "${Intl.plural(count, one: '${count} coin reward', other: '${count} coins reward')}";

  static String m22(name) => "${name} · daily allowance";

  static String m23(time) => "Daily limit · ${time}";

  static String m24(name) => "Edit ${name}";

  static String m25(date, time) => "Expires: ${date}, ${time}";

  static String m26(name) => "Everything Fini did for ${name}";

  static String m27(name) => "Add a goal for ${name}";

  static String m28(time) => "Allow ${time} a day";

  static String m29(time) =>
      "Fini can\'t tell what it is. Until you pick, new apps share ${time} a day.";

  static String m30(time) => "It shares the ${time} a day.";

  static String m31(name, minutes) =>
      "${name} asks for ${minutes} more minutes";

  static String m32(app, time) => "Lower ${app} to ${time} a day?";

  static String m33(app, time) => "Raise ${app} to ${time} a day?";

  static String m34(goal) => "${goal}: today\'s time is up.";

  static String m35(app) => "New app: ${app}. Where does it go?";

  static String m36(app, category) => "Put ${app} with ${category}?";

  static String m37(app, time) => "${app}: ${time} a day of its own";

  static String m38(app) => "Blocked ${app}";

  static String m39(minutes) => "Gave ${minutes} min extra";

  static String m40(app, time) => "Set ${app} to ${time} a day";

  static String m41(name) => "Sent a note to ${name}";

  static String m42(app, category) => "Moved ${app} to ${category}";

  static String m43(app, category) => "Added ${app} to ${category}";

  static String m44(app) => "Unblocked ${app}";

  static String m45(minutes) => "Give ${minutes} min";

  static String m46(name) => "Now let\'s connect ${name}\'s phone.";

  static String m47(name) => "Fini starts once ${name}\'s phone is connected.";

  static String m48(category) => "Not ${category}";

  static String m49(name) => "Pause Fini for ${name}";

  static String m50(child) => "${child}\'s week";

  static String m51(name) => "Turn Fini back on for ${name}";

  static String m52(minutes) => "Up to ${minutes} min a day, once";

  static String m53(name) =>
      "Pick a goal for ${name} and I\'ll take it from here.";

  static String m54(name) =>
      "I\'m on it for ${name}. Next small step on Monday.";

  static String m55(name) =>
      "I\'m paused for ${name}. Every rule stays as it is.";

  static String m56(count) =>
      "${Intl.plural(count, one: '1 thing needs you.', other: '${count} things need you.')}";

  static String m57(name) => "I\'ll suggest changes for ${name}; you decide.";

  static String m58(on, total) => "${on} of ${total} on";

  static String m59(count) =>
      "${Intl.plural(count, zero: 'Nothing yet today', one: '1 thing today', other: '${count} things today')}";

  static String m60(count) =>
      "${Intl.plural(count, one: 'Free trial · ${count} day left', other: 'Free trial · ${count} days left')}";

  static String m61(app, used, needed) =>
      "${app}: ${used} today, the task asked for ${needed}.";

  static String m62(count) =>
      "${Intl.plural(count, one: '1 prize', other: '${count} prizes')}";

  static String m63(name) => "Remove ${name}?";

  static String m64(count) =>
      "${Intl.plural(count, one: '1 task today', other: '${count} tasks today')}";

  static String m65(done, total) => "${done} of ${total}";

  static String m66(target) => "Go to ${target} now";

  static String m67(time) => "${time} a day";

  static String m68(target) => "At the goal: ${target} a day. I keep it there.";

  static String m69(target) =>
      "On iPhone I can\'t see app time, so the goal applies as set: ${target} a day, with no steps.";

  static String m70(target) =>
      "Starts tomorrow at ${target}. Expect some push-back the first days.";

  static String m71(current, next, weeks) =>
      "Today\'s limit is ${current}. Next Monday it goes to ${next}, the goal in ${weeks} weeks.";

  static String m72(start, target, weeks) =>
      "About ${start} a day now. A small step every Monday, ${target} in ${weeks} weeks.";

  static String m73(name) =>
      "I start watching when ${name}\'s phone is connected.";

  static String m74(seen, total, name) =>
      "Watching: day ${seen} of ${total}. Then the plan starts at what ${name} really uses.";

  static String m75(from, to) => "Screens off ${from}-${to}";

  static String m76(n) => "wk ${n}";

  static String m77(from, to) => "${from}-${to}";

  static String m78(name) => "Limit ${name}?";

  static String m79(name) => "${name} is now blocked";

  static String m80(count) =>
      "${Intl.plural(count, zero: 'No apps', one: '1 app', other: '${count} apps')}";

  static String m81(name) =>
      "When ${name} opens Safini on their phone, their installed apps show up here.";

  static String m82(name) =>
      "Apple doesn\'t let Safini read the app list on ${name}\'s iPhone, so limits can\'t be picked from this screen yet.";

  static String m83(date) => "Last synced ${date}";

  static String m84(name) => "Everything installed on ${name}\'s phone";

  static String m85(date) => "by ${date}";

  static String m86(date) => "Fun apps by ${date}";

  static String m87(count) =>
      "${Intl.plural(count, one: '1 goal', other: '${count} goals')}";

  static String m88(band) =>
      "Fini filled these in for a ${band} year old. Change anything, it\'s one tap.";

  static String m89(count, name) =>
      "${Intl.plural(count, one: 'A plan gives ${name} back about 1 hour a week for sleep, school and friends.', other: 'A plan gives ${name} back about ${count} hours a week for sleep, school and friends.')}";

  static String m90(name) =>
      "\"Now\" is your guess. Fini uses ${name}\'s real numbers once the phone is connected.";

  static String m91(name) =>
      "Finished tasks pay coins. You approve with one tap, ${name} spends them on minutes or gifts.";

  static String m92(name) => "${name} earns extra time";

  static String m93(name) =>
      "Install Safini on ${name}\'s phone and scan the code. The plan starts right away.";

  static String m94(name) => "Connect ${name}\'s phone";

  static String m95(name) =>
      "Fini lowers the limit a little every Monday, so ${name} has time to adjust. Start gentle, you can speed up any week.";

  static String m96(count) =>
      "${Intl.plural(count, one: 'A small step every Monday, 1 week', other: 'A small step every Monday, ${count} weeks')}";

  static String m97(count) =>
      "${Intl.plural(count, one: 'Bigger steps, 1 week', other: 'Bigger steps, ${count} weeks')}";

  static String m98(name) => "${name}\'s plan";

  static String m99(time, date) => "${time} a day by ${date}";

  static String m100(time) => "${time} a day from tomorrow";

  static String m101(from, to, goals) => "${from} → ${to} a day · ${goals}";

  static String m102(name) => "${name} · today";

  static String m103(name, time) => "${name} reaches ${time} a day";

  static String m104(band) => "Limits for ages ${band}";

  static String m105(from, to) => "Monday steps, ${from} to ${to}";

  static String m106(name) =>
      "A guess is fine. Fini measures the real number once ${name}\'s phone is connected.";

  static String m107(name) => "How long is ${name} on screens on a school day?";

  static String m108(name) => "Set ${name}\'s goals";

  static String m109(step, total) => "${step} of ${total}";

  static String m110(time, name) => "At ${time} a day, ${name} will spend";

  static String m111(now, age, target, freed) =>
      "From your answer: ${now} a day from age ${age} to 18. A plan of ${target} a day frees ${freed} a day, 7 days a week.";

  static String m112(count) =>
      "${Intl.plural(count, one: '1 week', other: '${count} weeks')}";

  static String m113(years) => "${years} years";

  static String m114(name) =>
      "Choose an app from Safini’s catalog. ${name} links the matching installed app in Screen Time setup on their iPhone.";

  static String m115(time) => "Back in ${time}";

  static String m116(minutes, name) =>
      "${Intl.plural(minutes, one: 'That buys ${minutes} more minute of ${name}. Use it today, it expires at midnight.', other: 'That buys ${minutes} more minutes of ${name}. Use them today, they expire at midnight.')}";

  static String m117(coins) =>
      "${Intl.plural(coins, one: 'Spend ${coins} coin?', other: 'Spend ${coins} coins?')}";

  static String m118(name) => "Couldn’t unlock ${name}";

  static String m119(used, limit) => "${used} / ${limit} min";

  static String m120(coins) =>
      "${Intl.plural(coins, one: '${coins} more coin', other: '${coins} more coins')}";

  static String m121(name) => "${name} is paused";

  static String m122(name) => "${name} is resting";

  static String m123(name) =>
      "You can return to ${name} from your Home Screen.";

  static String m124(minutes) => "Towards ${minutes} min";

  static String m125(minutes) => "Unlock ${minutes} min";

  static String m126(minutes) =>
      "${Intl.plural(minutes, one: '${minutes} minute, unlocked', other: '${minutes} minutes, unlocked')}";

  static String m127(apps) => "${apps} · time\'s up for today";

  static String m128(minutes) => "Ask a parent for ${minutes}";

  static String m129(parent, minutes) => "${parent} said yes: +${minutes}";

  static String m130(minutes) => "Yes: +${minutes}. Your tasks are done.";

  static String m131(limit) =>
      "Your family\'s plan is ${limit} of games a day.";

  static String m132(limit) => "Your family\'s plan is ${limit} a day.";

  static String m133(limit) =>
      "Your family\'s plan is ${limit} of scrolling a day.";

  static String m134(time) => "+${time} from coins";

  static String m135(name, time) => "${name} has ${time} left today";

  static String m136(time) => "Back at ${time}";

  static String m137(time) => "${time} a day";

  static String m138(time) => "${time} left today";

  static String m139(step, total) => "${step} of ${total}";

  static String m140(name, time) => "${name} used ${time} today";

  static String m141(time) => "Screens rest until ${time}";

  static String m142(time) => "Dinner time until ${time}";

  static String m143(time) => "School time until ${time}";

  static String m144(name) => "${name}\'s apps";

  static String m145(level) => "Level ${level} Hero";

  static String m146(level) => "Level ${level}";

  static String m147(name) => "${name}\'s phone · today";

  static String m148(count) =>
      "${Intl.plural(count, one: '${count} minute', other: '${count} minutes')}";

  static String m149(minutes) => "${minutes} m left";

  static String m150(minutes) => "${minutes} m left today";

  static String m151(minutes) =>
      "${Intl.plural(minutes, one: '1 minute remaining', other: '${minutes} minutes remaining')}";

  static String m152(count) =>
      "${Intl.plural(count, one: '1 more coin needed', other: '${count} more coins needed')}";

  static String m153(app) => "Most of it in ${app}";

  static String m154(count) =>
      "${Intl.plural(count, one: '1-day streak', other: '${count}-day streak')}";

  static String m155(name) => "What would you like to change for ${name}?";

  static String m156(from, to) => "From ${from} until ${to}, apps stay closed.";

  static String m157(name) =>
      "Once ${name}\'s phone is connected I learn a normal day. Nothing changes yet.";

  static String m158(age) =>
      "Not sure? These are our suggested starting points for age ${age}. You can change them any time.";

  static String m159(day) => "Day ${day}";

  static String m160(name) =>
      "Where you want to end up. Fini gets ${name} there step by step.";

  static String m161(total) => "of ${total}";

  static String m162(name, coins) => "${name} · paid ${coins}";

  static String m163(name) => "Install Safini on ${name}\'s phone";

  static String m164(percent) => "${percent}% to the next level";

  static String m165(name) => "${name}\'s phone is connected!";

  static String m166(to) => "The goal applies as set: ${to} a day.";

  static String m167(from, to) =>
      "${from} ran out every day last week. Ease off to ${to} for a week?";

  static String m168(to) =>
      "The limit never ran out last week. Go to ${to} a day now?";

  static String m169(to) => "Jumped to the goal: ${to} a day.";

  static String m170(to) => "The plan started at ${to} a day, after watching.";

  static String m171(from, to, target) =>
      "Monday step: ${from} to ${to} a day, on the way to ${target}.";

  static String m172(used, limit) => "${used} of ${limit} today";

  static String m173(limit) => "${limit} used up today";

  static String m174(coins) =>
      "${coins} are on hold. Mark it given once you hand it over.";

  static String m175(name, prize) => "${name} asked for ${prize}";

  static String m176(name) =>
      "When ${name} asks for a gift, its coins are held. Mark it given when you hand it over, or decline and the coins go back.";

  static String m177(name) => "${name} asked for it";

  static String m178(name) =>
      "Real gifts ${name} can save coins for. You hand them over.";

  static String m179(name) => "${name}\'s gifts";

  static String m180(date) => "Active until ${date}";

  static String m181(price) => "${price} per month";

  static String m182(price) => "${price} per year";

  static String m183(date) => "Renews on ${date}";

  static String m184(percent) => "Save ${percent}%";

  static String m185(count) =>
      "${Intl.plural(count, one: '${count} day free', other: '${count} days free')}";

  static String m186(count) =>
      "${Intl.plural(count, one: '${count} month free', other: '${count} months free')}";

  static String m187(trial, price) => "${trial}, then ${price}";

  static String m188(date) => "Free trial until ${date}";

  static String m189(count) =>
      "${Intl.plural(count, one: '${count} week free', other: '${count} weeks free')}";

  static String m190(count) =>
      "${Intl.plural(count, one: '${count} year free', other: '${count} years free')}";

  static String m191(name) => "What changes for ${name}";

  static String m192(price) =>
      "${price} for the month. Cancel before then and you pay nothing.";

  static String m193(price) =>
      "${price} for the year. Cancel before then and you pay nothing.";

  static String m194(count) =>
      "${Intl.plural(count, one: '1 day', other: '${count} days')}";

  static String m195(name, target, date) =>
      "${name}\'s plan · ${target} a day by ${date}";

  static String m196(length) => "${length} free";

  static String m197(count) =>
      "${Intl.plural(count, one: '1 month', other: '${count} months')}";

  static String m198(price) => "${price} a month";

  static String m199(price) => "Just ${price} a week";

  static String m200(length) => "Calmer evenings, free for ${length}";

  static String m201(length) => "Start the plan free for ${length}";

  static String m202(length) => "Try Safini Pro free for ${length}";

  static String m203(date) => "Today, ${date}";

  static String m204(price) => "${price} a month. Cancel any time.";

  static String m205(length, price) =>
      "${length} free, then ${price} a year. Cancel any time.";

  static String m206(price) => "${price} a year. Cancel any time.";

  static String m207(name) =>
      "Type it on ${name}\'s new phone, under \"I\'m a kid\". Coins, tasks and history move over, and the old phone stops getting app limits.";

  static String m208(cost, time) =>
      "The child can spend ${cost} coins to unlock ${time} beyond the daily limit.";

  static String m209(minutes) => "${minutes}m remaining";

  static String m210(name) =>
      "This permanently deletes ${name}\'s child account and all associated data, including tasks, coins, and app settings. This cannot be undone.";

  static String m211(name) => "Remove ${name}\'s account?";

  static String m212(name) => "${name}\'s account was permanently deleted.";

  static String m213(name) => "Save for ${name}";

  static String m214(name) => "Saved for ${name}";

  static String m215(count) => "Show all ${count} apps";

  static String m216(code) => "Code ${code} · app limits turn off";

  static String m217(name) => "${name} wants to sign out";

  static String m218(count) =>
      "${Intl.plural(count, one: 'That code is not right. 1 try left.', other: 'That code is not right. ${count} tries left.')}";

  static String m219(count) =>
      "${Intl.plural(count, one: '1 task', other: '${count} tasks')}";

  static String m220(app, used, needed) =>
      "Fini: ${app}, ${used} of ${needed} today";

  static String m221(note) => "Fini: ${note}";

  static String m222(tasks, coins) => "${tasks} · ${coins}";

  static String m223(scope, tasks) => "${scope} · ${tasks}";

  static String m224(tasks, coins) => "${tasks} left - ${coins} on the table";

  static String m225(time) => "${time} left";

  static String m226(time) => "${time} used";

  static String m227(count) => "${count} to go";

  static String m228(step, total) => "${step} of ${total}";

  static String m229(name) =>
      "No surprise charges. Turn on notifications so the reminder reaches you, along with ${name}\'s task requests.";

  static String m230(date) => "${date}, 2 days before";

  static String m231(name) => "${name} asks for time";

  static String m232(name, length) =>
      "Fini runs ${name}\'s plan free for ${length}. If it doesn\'t help at home, you don\'t pay anything.";

  static String m233(name) =>
      "Type it on ${name}\'s phone, under \"I\'m a kid\".";

  static String m234(used, limit) => "${used} used / ${limit} limit";

  static String m235(used) => "${used} · no limit";

  static String m236(used, limit) => "${used} of ${limit}";

  static String m237(used, limit) => "${used} of ${limit} · over";

  static String m238(time) => "${time} today";

  static String m239(seconds) => "${seconds}s left";

  static String m240(count) =>
      "${Intl.plural(count, one: '1 waiting', other: '${count} waiting')}";

  static String m241(name) => "Waiting for ${name}\'s phone…";

  static String m242(name) => "Set a price and it goes into ${name}\'s store.";

  static String m243(name, prize) => "${name} wishes for ${prize}";

  static String m244(name, coins) => "${name} · worth ${coins}";

  static String m245(age) =>
      "${Intl.plural(age, one: '1 year old', other: '${age} years old')}";

  static String m246(count) =>
      "${Intl.plural(count, one: 'You need 1 more coin.', other: 'You need ${count} more coins.')}";

  static String m247(name) => "${name} (you)";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "achievements": MessageLookupByLibrary.simpleMessage("Achievements"),
    "activeTasks": MessageLookupByLibrary.simpleMessage("Active Tasks"),
    "addAChild": MessageLookupByLibrary.simpleMessage("Add a child"),
    "addAPrize": MessageLookupByLibrary.simpleMessage("Add a gift"),
    "addAnApp": MessageLookupByLibrary.simpleMessage("Add an app"),
    "addAnAppLimit": MessageLookupByLibrary.simpleMessage("Add an app limit"),
    "addAnotherApp": MessageLookupByLibrary.simpleMessage("Add Another App"),
    "addAnotherChild": MessageLookupByLibrary.simpleMessage(
      "Add Another Child",
    ),
    "addAppAction": MessageLookupByLibrary.simpleMessage("Add app"),
    "addChild": MessageLookupByLibrary.simpleMessage("Add Child"),
    "addLimitAction": MessageLookupByLibrary.simpleMessage("Add a limit"),
    "addPhoto": MessageLookupByLibrary.simpleMessage("Add a photo"),
    "addPrizeFor": m0,
    "addShort": MessageLookupByLibrary.simpleMessage("Add"),
    "addToEveryonesList": MessageLookupByLibrary.simpleMessage(
      "Add for everyone",
    ),
    "addToList": m1,
    "addToStore": MessageLookupByLibrary.simpleMessage("Add to store"),
    "admin": MessageLookupByLibrary.simpleMessage("Admin"),
    "ageAndGender": m2,
    "ageFieldLabel": MessageLookupByLibrary.simpleMessage("Age"),
    "ageLabel": m3,
    "ageMustBeInteger": MessageLookupByLibrary.simpleMessage(
      "Age must be an integer.",
    ),
    "ageRange": MessageLookupByLibrary.simpleMessage(
      "Age must be between 0 and 18.",
    ),
    "ageRequired": MessageLookupByLibrary.simpleMessage("Age is required."),
    "alertDigestSubtitle": MessageLookupByLibrary.simpleMessage(
      "Sunday evening summary",
    ),
    "alertDigestTitle": MessageLookupByLibrary.simpleMessage("Weekly digest"),
    "alertLimitsSubtitle": MessageLookupByLibrary.simpleMessage(
      "When a kid runs out of time",
    ),
    "alertLimitsTitle": MessageLookupByLibrary.simpleMessage("Limit reached"),
    "alertSaveFailed": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t save that. Check the connection and try again.",
    ),
    "alertSubmissionsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Push as soon as a task is sent",
    ),
    "alertSubmissionsTitle": MessageLookupByLibrary.simpleMessage(
      "New submissions",
    ),
    "alertsAlwaysOn": MessageLookupByLibrary.simpleMessage(
      "Alerts about protection on a kid\'s phone are always on.",
    ),
    "allCaughtUp": MessageLookupByLibrary.simpleMessage("All caught up"),
    "allDoneToday": MessageLookupByLibrary.simpleMessage("All done today"),
    "allDoneTodayBody": MessageLookupByLibrary.simpleMessage(
      "Every task is approved and the coins are in your wallet.",
    ),
    "allTasks": MessageLookupByLibrary.simpleMessage("All tasks"),
    "alwaysAllowedNoRedemption": MessageLookupByLibrary.simpleMessage(
      "Always allowed · no redemption",
    ),
    "appLimits": MessageLookupByLibrary.simpleMessage("App Limits"),
    "appLimitsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Set daily screen time limits",
    ),
    "appLock": MessageLookupByLibrary.simpleMessage("App lock"),
    "appLockChange": MessageLookupByLibrary.simpleMessage("Change PIN"),
    "appLockChanged": MessageLookupByLibrary.simpleMessage("PIN updated"),
    "appLockConfirmNewPin": MessageLookupByLibrary.simpleMessage(
      "Type the new PIN again",
    ),
    "appLockConfirmPin": MessageLookupByLibrary.simpleMessage("Type it again"),
    "appLockCreatePin": MessageLookupByLibrary.simpleMessage(
      "Choose a 4-digit PIN",
    ),
    "appLockCurrentPin": MessageLookupByLibrary.simpleMessage(
      "Enter your current PIN",
    ),
    "appLockDisabled": MessageLookupByLibrary.simpleMessage("App lock is off"),
    "appLockEnabled": MessageLookupByLibrary.simpleMessage("App lock is on"),
    "appLockEnterPin": MessageLookupByLibrary.simpleMessage("Enter your PIN"),
    "appLockForgot": MessageLookupByLibrary.simpleMessage(
      "Sign out, then sign in again. This clears the PIN on this phone.",
    ),
    "appLockForgotAction": MessageLookupByLibrary.simpleMessage(
      "Forgot password?",
    ),
    "appLockInvalidPin": MessageLookupByLibrary.simpleMessage("Use 4 digits"),
    "appLockLockout": MessageLookupByLibrary.simpleMessage(
      "Too many tries. Wait a moment.",
    ),
    "appLockMismatch": MessageLookupByLibrary.simpleMessage(
      "Those PINs didn\'t match. Try again.",
    ),
    "appLockNewPin": MessageLookupByLibrary.simpleMessage("Choose a new PIN"),
    "appLockOff": MessageLookupByLibrary.simpleMessage("Off"),
    "appLockOffHint": MessageLookupByLibrary.simpleMessage(
      "A 4-digit PIN stays on this phone only. Sign out to reset it.",
    ),
    "appLockOn": MessageLookupByLibrary.simpleMessage("On"),
    "appLockSignOut": MessageLookupByLibrary.simpleMessage("Sign out"),
    "appLockSignOutFailed": MessageLookupByLibrary.simpleMessage(
      "Could not sign out. Try again.",
    ),
    "appLockStorageError": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t save the PIN on this phone.",
    ),
    "appLockSubtitle": MessageLookupByLibrary.simpleMessage(
      "Ask for a PIN when you open Safini",
    ),
    "appLockWrongPin": MessageLookupByLibrary.simpleMessage(
      "That PIN doesn\'t match",
    ),
    "appName": MessageLookupByLibrary.simpleMessage("SAFINI"),
    "appRuleChildChanged": MessageLookupByLibrary.simpleMessage(
      "The selected child changed. Close this rule and open it again.",
    ),
    "appTimeItem": m4,
    "appTimeMinutes": m5,
    "appTimeTab": MessageLookupByLibrary.simpleMessage("App Time"),
    "approve": MessageLookupByLibrary.simpleMessage("Approve"),
    "approvePayCoins": m6,
    "approvedBy": m7,
    "approvedLabel": MessageLookupByLibrary.simpleMessage("Approved"),
    "approvedTaskConflict": MessageLookupByLibrary.simpleMessage(
      "Approved tasks can\'t be edited or deleted.",
    ),
    "approvedWhen": m8,
    "apps": MessageLookupByLibrary.simpleMessage("Apps"),
    "askForPrize": MessageLookupByLibrary.simpleMessage("Ask for it"),
    "askForSomethingNew": MessageLookupByLibrary.simpleMessage(
      "Ask for something new and your parent can add it to the store.",
    ),
    "askForThis": MessageLookupByLibrary.simpleMessage("Unlock now"),
    "askParentToDeleteAccount": MessageLookupByLibrary.simpleMessage(
      "If you want your account deleted, ask your parent.",
    ),
    "askToRedo": MessageLookupByLibrary.simpleMessage("Ask to redo"),
    "askedToRedoBy": m9,
    "askedToRedoLabel": MessageLookupByLibrary.simpleMessage("Asked to redo"),
    "avatarItem": MessageLookupByLibrary.simpleMessage("Avatar item"),
    "avatarItemsTab": MessageLookupByLibrary.simpleMessage("Avatar Items"),
    "avatarTabAccessories": MessageLookupByLibrary.simpleMessage("Accessories"),
    "avatarTabCharacters": MessageLookupByLibrary.simpleMessage("Characters"),
    "avatarTabHead": MessageLookupByLibrary.simpleMessage("Head"),
    "avatarTabVehicles": MessageLookupByLibrary.simpleMessage("Vehicles"),
    "averagePerDay": m10,
    "backToSignIn": MessageLookupByLibrary.simpleMessage("Back to sign in"),
    "badgeCoins": m11,
    "badgeTasksDone": m12,
    "badges": MessageLookupByLibrary.simpleMessage("Badges"),
    "blockCompletely": MessageLookupByLibrary.simpleMessage("Block completely"),
    "blockSegment": MessageLookupByLibrary.simpleMessage("Block"),
    "bothParentsSee": MessageLookupByLibrary.simpleMessage(
      "All invited adults see the same tasks and can approve them.",
    ),
    "budgetEnabled": MessageLookupByLibrary.simpleMessage("Enabled"),
    "budgetExplanation": MessageLookupByLibrary.simpleMessage(
      "When the budget runs out, managed apps pause. Individual app limits still apply. Phone, Messages and apps without Safini rules stay available.",
    ),
    "budgetMinutesError": MessageLookupByLibrary.simpleMessage(
      "Enter a whole number from 0 to 1440.",
    ),
    "budgetMinutesHint": MessageLookupByLibrary.simpleMessage(
      "0 minutes pauses managed apps.",
    ),
    "budgetNoFreeTime": MessageLookupByLibrary.simpleMessage("No free time"),
    "budgetOffExplanation": MessageLookupByLibrary.simpleMessage(
      "Only individual app limits apply. Today’s usage is kept.",
    ),
    "budgetPaused": MessageLookupByLibrary.simpleMessage(
      "Managed apps are paused until the daily reset.",
    ),
    "budgetPausedUntil": m13,
    "budgetRemaining": MessageLookupByLibrary.simpleMessage("Remaining"),
    "budgetResetAt": m14,
    "budgetScope": MessageLookupByLibrary.simpleMessage(
      "For apps managed by Safini",
    ),
    "budgetUnavailable": MessageLookupByLibrary.simpleMessage(
      "Budget information is unavailable. Pull to refresh.",
    ),
    "budgetUsageUnknown": MessageLookupByLibrary.simpleMessage(
      "Usage is shown on your child’s device.",
    ),
    "budgetUsedToday": MessageLookupByLibrary.simpleMessage("Used today"),
    "buyIt": MessageLookupByLibrary.simpleMessage("Buy it! 🎉"),
    "buyMoreTime": MessageLookupByLibrary.simpleMessage("Buy more time"),
    "buysLabel": MessageLookupByLibrary.simpleMessage("Buys"),
    "canBuyExtraTime": MessageLookupByLibrary.simpleMessage(
      "Can buy extra time",
    ),
    "canBuyExtraTimeHint": MessageLookupByLibrary.simpleMessage(
      "Off means the daily limit is final",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "catAll": MessageLookupByLibrary.simpleMessage("All"),
    "catFitness": MessageLookupByLibrary.simpleMessage("Fitness"),
    "catHealth": MessageLookupByLibrary.simpleMessage("Health"),
    "catHome": MessageLookupByLibrary.simpleMessage("Home"),
    "catLearn": MessageLookupByLibrary.simpleMessage("Learn"),
    "catLogic": MessageLookupByLibrary.simpleMessage("Logic"),
    "catOther": MessageLookupByLibrary.simpleMessage("Other"),
    "catOutdoor": MessageLookupByLibrary.simpleMessage("Outdoor"),
    "catSchool": MessageLookupByLibrary.simpleMessage("School"),
    "categoryAll": MessageLookupByLibrary.simpleMessage("All"),
    "categoryFitness": MessageLookupByLibrary.simpleMessage("Fitness"),
    "categoryLearn": MessageLookupByLibrary.simpleMessage("Learn"),
    "categoryLogic": MessageLookupByLibrary.simpleMessage("Logic"),
    "changeAvatar": MessageLookupByLibrary.simpleMessage("Change avatar"),
    "changeLanguage": MessageLookupByLibrary.simpleMessage("Change Language"),
    "changeOutfit": MessageLookupByLibrary.simpleMessage(
      "Change outfit, hair & more",
    ),
    "childInviteCodeTitle": MessageLookupByLibrary.simpleMessage(
      "Child Invite Code",
    ),
    "childProgressTitle": m15,
    "childTasksSubtitle": m16,
    "childUpdatedSuccess": MessageLookupByLibrary.simpleMessage(
      "Child profile updated successfully.",
    ),
    "chooseFromLibrary": MessageLookupByLibrary.simpleMessage(
      "Choose from library",
    ),
    "chooseTaskBody": MessageLookupByLibrary.simpleMessage(
      "Start with a ready-made routine or create your own.",
    ),
    "chooseTaskTitle": MessageLookupByLibrary.simpleMessage("Create a task"),
    "chooseYourRole": MessageLookupByLibrary.simpleMessage("Choose Your Role"),
    "cleanTheRoom": MessageLookupByLibrary.simpleMessage("Clean the room"),
    "close": MessageLookupByLibrary.simpleMessage("Close"),
    "codeCopied": MessageLookupByLibrary.simpleMessage("Code copied"),
    "codeIsReady": m17,
    "coinCount": m18,
    "coinCountShort": m19,
    "coins": MessageLookupByLibrary.simpleMessage("Coins"),
    "coinsCount": m20,
    "coinsPaidAfterApproval": MessageLookupByLibrary.simpleMessage(
      "Coins are paid out only after you approve. Repeating tasks come back the next day.",
    ),
    "coinsReward": m21,
    "coinsText": MessageLookupByLibrary.simpleMessage("Coins"),
    "comingSoon": MessageLookupByLibrary.simpleMessage("Coming soon!"),
    "comingSoonSubtitle": MessageLookupByLibrary.simpleMessage(
      "We\'re adding more fun stuff. Check back later!",
    ),
    "completeDailyQuests": MessageLookupByLibrary.simpleMessage(
      "Complete your daily quests to earn more coins!",
    ),
    "completed": MessageLookupByLibrary.simpleMessage("Completed"),
    "continueAction": MessageLookupByLibrary.simpleMessage("Continue"),
    "copy": MessageLookupByLibrary.simpleMessage("Copy"),
    "copyCode": MessageLookupByLibrary.simpleMessage("Copy code"),
    "costsLabel": MessageLookupByLibrary.simpleMessage("Costs"),
    "createAnInviteCode": MessageLookupByLibrary.simpleMessage(
      "Create an invite code",
    ),
    "createChildButton": MessageLookupByLibrary.simpleMessage("Create Child"),
    "createChildInviteCode": MessageLookupByLibrary.simpleMessage(
      "Create Child Invite Code",
    ),
    "createChildProfileSubtitle": MessageLookupByLibrary.simpleMessage(
      "Fill out the details below to add a child to your family.",
    ),
    "createChildProfileTitle": MessageLookupByLibrary.simpleMessage(
      "Create a child profile",
    ),
    "createFamilyAction": MessageLookupByLibrary.simpleMessage(
      "Create a family",
    ),
    "createFamilySubtitle": MessageLookupByLibrary.simpleMessage(
      "Start a family space and invite others",
    ),
    "createOrJoinFamily": MessageLookupByLibrary.simpleMessage(
      "Create a family or join one with an invite code.",
    ),
    "createParentInviteCode": MessageLookupByLibrary.simpleMessage(
      "Create Parent Invite Code",
    ),
    "createTaskAddButton": MessageLookupByLibrary.simpleMessage("Add Task"),
    "createTaskCategoryDailyChore": MessageLookupByLibrary.simpleMessage(
      "Daily Chore",
    ),
    "createTaskCategoryEducational": MessageLookupByLibrary.simpleMessage(
      "Educational",
    ),
    "createTaskCategoryHobby": MessageLookupByLibrary.simpleMessage("Hobby"),
    "createTaskCategoryOther": MessageLookupByLibrary.simpleMessage("Other"),
    "createTaskCategoryTitle": MessageLookupByLibrary.simpleMessage("Category"),
    "createTaskNameHint": MessageLookupByLibrary.simpleMessage(
      "e.g. Clean your room",
    ),
    "createTaskNameLabel": MessageLookupByLibrary.simpleMessage("Task Name"),
    "createTaskPickEmojiLabel": MessageLookupByLibrary.simpleMessage(
      "Pick an Emoji",
    ),
    "createTaskRewardLabel": MessageLookupByLibrary.simpleMessage(
      "Reward (Time Coins)",
    ),
    "createTaskSaveButton": MessageLookupByLibrary.simpleMessage("Save"),
    "createTaskSheetTitle": MessageLookupByLibrary.simpleMessage("New Task"),
    "customizeAvatar": MessageLookupByLibrary.simpleMessage("Customize Avatar"),
    "dailyAllowanceFor": m22,
    "dailyChore": MessageLookupByLibrary.simpleMessage("Daily Chore"),
    "dailyLimit": MessageLookupByLibrary.simpleMessage("Daily Limit"),
    "dailyLimitAppRuleMeaning": MessageLookupByLibrary.simpleMessage(
      "An app’s own limit can stop it sooner.",
    ),
    "dailyLimitAvailableMeaning": MessageLookupByLibrary.simpleMessage(
      "Phone, Messages and apps without Safini rules stay available.",
    ),
    "dailyLimitSharedMeaning": MessageLookupByLibrary.simpleMessage(
      "One shared allowance covers all apps managed by Safini.",
    ),
    "dailyLimitValue": m23,
    "dateToday": MessageLookupByLibrary.simpleMessage("Today"),
    "dateTomorrow": MessageLookupByLibrary.simpleMessage("Tomorrow"),
    "dateYesterday": MessageLookupByLibrary.simpleMessage("Yesterday"),
    "dayStreak": MessageLookupByLibrary.simpleMessage("Day Streak"),
    "deleteAccount": MessageLookupByLibrary.simpleMessage("Delete Account"),
    "deleteAccountConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "Delete Account?",
    ),
    "deleteAccountFailed": MessageLookupByLibrary.simpleMessage(
      "Your session is no longer valid. Sign in again before deleting your account.",
    ),
    "deleteAccountParentConfirmBody": MessageLookupByLibrary.simpleMessage(
      "Your account and personal data will be permanently deleted. If you are the only parent, the family and all child activity will also be deleted. This cannot be undone.",
    ),
    "deleteAccountRetry": MessageLookupByLibrary.simpleMessage(
      "Account deletion is temporarily unavailable. Please try again.",
    ),
    "deleteTaskBody": MessageLookupByLibrary.simpleMessage(
      "This can\'t be undone.",
    ),
    "deleteTaskButton": MessageLookupByLibrary.simpleMessage("Delete"),
    "deleteTaskTitle": MessageLookupByLibrary.simpleMessage("Delete task?"),
    "deletingAccount": MessageLookupByLibrary.simpleMessage(
      "Deleting your account…",
    ),
    "detailsFieldLabel": MessageLookupByLibrary.simpleMessage("Details"),
    "detailsSection": MessageLookupByLibrary.simpleMessage("Details"),
    "displayNameFallback": MessageLookupByLibrary.simpleMessage("This parent"),
    "doHomework": MessageLookupByLibrary.simpleMessage("Do homework"),
    "doThisNext": MessageLookupByLibrary.simpleMessage("Do this next"),
    "doneAction": MessageLookupByLibrary.simpleMessage("Done"),
    "doneTaskSheetTitle": MessageLookupByLibrary.simpleMessage("Done task"),
    "doneToday": MessageLookupByLibrary.simpleMessage("Done Today"),
    "earnMoreCoins": MessageLookupByLibrary.simpleMessage("Earn More Coins"),
    "earnedToday": MessageLookupByLibrary.simpleMessage("Earned Today"),
    "edit": MessageLookupByLibrary.simpleMessage("Edit"),
    "editChild": MessageLookupByLibrary.simpleMessage("Edit Child"),
    "editMyProfile": MessageLookupByLibrary.simpleMessage("Edit my profile"),
    "editName": m24,
    "editPrize": MessageLookupByLibrary.simpleMessage("Edit gift"),
    "editProfile": MessageLookupByLibrary.simpleMessage("Edit Profile"),
    "editProfileSubtitle": MessageLookupByLibrary.simpleMessage(
      "Update your child\'s information below.",
    ),
    "editTaskSheetTitle": MessageLookupByLibrary.simpleMessage("Edit Task"),
    "educational": MessageLookupByLibrary.simpleMessage("Educational"),
    "emailHint": MessageLookupByLibrary.simpleMessage("you@example.com"),
    "emailLabel": MessageLookupByLibrary.simpleMessage("Email"),
    "emailRequired": MessageLookupByLibrary.simpleMessage(
      "Enter a valid email address",
    ),
    "emailSignInDescription": MessageLookupByLibrary.simpleMessage(
      "Use the email and password of an existing Safini account.",
    ),
    "emailSignInTitle": MessageLookupByLibrary.simpleMessage(
      "Sign in with email",
    ),
    "emptyActiveBody": MessageLookupByLibrary.simpleMessage(
      "Add one with the button below.",
    ),
    "emptyDoneBody": MessageLookupByLibrary.simpleMessage(
      "Approved tasks show up here.",
    ),
    "emptyNoActiveTasks": MessageLookupByLibrary.simpleMessage(
      "No active tasks",
    ),
    "emptyNothingPaidYet": MessageLookupByLibrary.simpleMessage(
      "Nothing paid yet",
    ),
    "emptyNothingToReview": MessageLookupByLibrary.simpleMessage(
      "Nothing to review",
    ),
    "emptyReviewBody": MessageLookupByLibrary.simpleMessage(
      "New submissions land here.",
    ),
    "enforcementActive": MessageLookupByLibrary.simpleMessage(
      "App limits are running",
    ),
    "enforcementAttention": MessageLookupByLibrary.simpleMessage(
      "App limits need attention on the child’s phone.",
    ),
    "enforcementNotConfigured": MessageLookupByLibrary.simpleMessage(
      "Set up app limits on your child’s phone.",
    ),
    "enforcementOffline": MessageLookupByLibrary.simpleMessage(
      "Child device is offline or has stopped reporting. Check the phone.",
    ),
    "enforcementSignedOut": MessageLookupByLibrary.simpleMessage(
      "Your child signed out of Safini on their phone. App limits are off until they sign back in.",
    ),
    "enforcementUnknown": MessageLookupByLibrary.simpleMessage(
      "Could not check protection. Tap to retry.",
    ),
    "english": MessageLookupByLibrary.simpleMessage("English"),
    "equipped": MessageLookupByLibrary.simpleMessage("EQUIPPED"),
    "everyAppSetUp": MessageLookupByLibrary.simpleMessage(
      "Every app is already set up",
    ),
    "everythingIsWithParent": MessageLookupByLibrary.simpleMessage(
      "Everything is with your parent",
    ),
    "everythingSent": MessageLookupByLibrary.simpleMessage(
      "Everything\'s sent",
    ),
    "expiresLabel": m25,
    "expiresTonight": MessageLookupByLibrary.simpleMessage(
      "Use it today, it expires at midnight.",
    ),
    "extraAccessory": MessageLookupByLibrary.simpleMessage("Accessory"),
    "extraBackpack": MessageLookupByLibrary.simpleMessage("Backpack"),
    "extraHair": MessageLookupByLibrary.simpleMessage("Hair"),
    "extraHead": MessageLookupByLibrary.simpleMessage("Head"),
    "extraOutfit": MessageLookupByLibrary.simpleMessage("Outfit"),
    "extraVehicle": MessageLookupByLibrary.simpleMessage("Vehicle"),
    "extrasFootnote": MessageLookupByLibrary.simpleMessage(
      "Extras cost coins once. Nothing here changes your tasks.",
    ),
    "extrasSection": MessageLookupByLibrary.simpleMessage("Extras"),
    "faceSection": MessageLookupByLibrary.simpleMessage("Face"),
    "family": MessageLookupByLibrary.simpleMessage("Family"),
    "familyAdmin": MessageLookupByLibrary.simpleMessage("Family Admin"),
    "familyDecisionSubtitle": MessageLookupByLibrary.simpleMessage(
      "Create your family space and invite your kids to start earning screen time.",
    ),
    "familyLabel": MessageLookupByLibrary.simpleMessage("Family"),
    "finiActAlone": MessageLookupByLibrary.simpleMessage(
      "Let Fini act on its own",
    ),
    "finiActAloneSub": MessageLookupByLibrary.simpleMessage(
      "Off: every change waits for you as a card",
    ),
    "finiActivity": MessageLookupByLibrary.simpleMessage("Activity"),
    "finiActivityEmpty": MessageLookupByLibrary.simpleMessage(
      "Nothing yet. What Fini does shows up here, with Undo.",
    ),
    "finiActivitySub": m26,
    "finiAddGoal": MessageLookupByLibrary.simpleMessage("Add a goal"),
    "finiAddGoalFor": m27,
    "finiAllSet": MessageLookupByLibrary.simpleMessage("All set! Great start."),
    "finiAllowApp": m28,
    "finiAlwaysAsks": MessageLookupByLibrary.simpleMessage("Always asks you"),
    "finiAppCantSort": m29,
    "finiAppCategoryEducation": MessageLookupByLibrary.simpleMessage(
      "Learning",
    ),
    "finiAppCategoryGames": MessageLookupByLibrary.simpleMessage("Games"),
    "finiAppCategoryOther": MessageLookupByLibrary.simpleMessage("No limit"),
    "finiAppCategoryShortVideo": MessageLookupByLibrary.simpleMessage(
      "Short videos",
    ),
    "finiAppCategorySocial": MessageLookupByLibrary.simpleMessage("Social"),
    "finiAppCategoryVideo": MessageLookupByLibrary.simpleMessage("Video"),
    "finiAppSortedBlocked": MessageLookupByLibrary.simpleMessage(
      "That time is blocked for now, so the app is too.",
    ),
    "finiAppSortedShares": m30,
    "finiApprove": MessageLookupByLibrary.simpleMessage("Approve"),
    "finiAskApprove": MessageLookupByLibrary.simpleMessage(
      "Approve this task?",
    ),
    "finiAskCoins": MessageLookupByLibrary.simpleMessage(
      "Coins beyond a task\'s reward",
    ),
    "finiAskGeneric": MessageLookupByLibrary.simpleMessage(
      "Fini has a suggestion",
    ),
    "finiAskGrant": m31,
    "finiAskLimit": m32,
    "finiAskRaise": MessageLookupByLibrary.simpleMessage("Raising any limit"),
    "finiAskRaiseLimit": m33,
    "finiAskReason": m34,
    "finiAskReject": MessageLookupByLibrary.simpleMessage(
      "Saying no to a task",
    ),
    "finiAskSortApp": m35,
    "finiAskSortedApp": m36,
    "finiAskUnblock": MessageLookupByLibrary.simpleMessage("Unblocking an app"),
    "finiDayEarlier": MessageLookupByLibrary.simpleMessage("Earlier"),
    "finiDayToday": MessageLookupByLibrary.simpleMessage("Today"),
    "finiDidAllowApp": m37,
    "finiDidApprove": MessageLookupByLibrary.simpleMessage("Approved a task"),
    "finiDidBlock": m38,
    "finiDidGoal": MessageLookupByLibrary.simpleMessage("Drafted a goal"),
    "finiDidGrant": m39,
    "finiDidLimit": m40,
    "finiDidMessage": m41,
    "finiDidMoveApp": m42,
    "finiDidReject": MessageLookupByLibrary.simpleMessage("Sent a task back"),
    "finiDidSortApp": m43,
    "finiDidTasks": MessageLookupByLibrary.simpleMessage("Suggested new tasks"),
    "finiDidUnblock": m44,
    "finiDone": MessageLookupByLibrary.simpleMessage("Done"),
    "finiGive": m45,
    "finiGoalsHeader": MessageLookupByLibrary.simpleMessage("Goals"),
    "finiIosNote": MessageLookupByLibrary.simpleMessage(
      "Limits work; step-by-step plans need Android for now.",
    ),
    "finiKeepWithPro": MessageLookupByLibrary.simpleMessage(
      "Continue with Fini Pro",
    ),
    "finiNeedsProBody": MessageLookupByLibrary.simpleMessage(
      "Your limits and tasks already work. Start the free trial and Fini steps the plan down every Monday.",
    ),
    "finiNeedsProTitle": MessageLookupByLibrary.simpleMessage(
      "Fini runs the plan with Safini Pro",
    ),
    "finiNeedsYou": MessageLookupByLibrary.simpleMessage("Needs you"),
    "finiNeverNames": MessageLookupByLibrary.simpleMessage(
      "Never the child\'s name or photos",
    ),
    "finiNewApp": MessageLookupByLibrary.simpleMessage("New app"),
    "finiNextAppLock": MessageLookupByLibrary.simpleMessage(
      "Set a PIN so only you can open Safini.",
    ),
    "finiNextChild": MessageLookupByLibrary.simpleMessage(
      "Let\'s add your child first.",
    ),
    "finiNextLimit": MessageLookupByLibrary.simpleMessage(
      "How much screen time a day is enough?",
    ),
    "finiNextPhone": m46,
    "finiNextPrize": MessageLookupByLibrary.simpleMessage(
      "Add a gift worth saving coins for.",
    ),
    "finiNextTask": MessageLookupByLibrary.simpleMessage(
      "Add a first task. Tasks earn coins.",
    ),
    "finiNoChild": MessageLookupByLibrary.simpleMessage(
      "Add your child to meet Fini.",
    ),
    "finiNotAGame": MessageLookupByLibrary.simpleMessage("Not a game"),
    "finiNotConnected": m47,
    "finiNotInCategory": m48,
    "finiNotNow": MessageLookupByLibrary.simpleMessage("Not now"),
    "finiNotToday": MessageLookupByLibrary.simpleMessage("Not today"),
    "finiOnItsOwn": MessageLookupByLibrary.simpleMessage("On its own"),
    "finiPauseFor": m49,
    "finiPauseNote": MessageLookupByLibrary.simpleMessage(
      "Pausing keeps every rule as it is now.",
    ),
    "finiPausedBody": MessageLookupByLibrary.simpleMessage(
      "The free trial has ended. Every limit stays as it is.",
    ),
    "finiPausedTitle": MessageLookupByLibrary.simpleMessage(
      "Fini is resting. Your rules still work.",
    ),
    "finiPickGoal": MessageLookupByLibrary.simpleMessage("Pick a goal"),
    "finiPromise": MessageLookupByLibrary.simpleMessage(
      "I never loosen a limit without asking you.",
    ),
    "finiReportOverline": MessageLookupByLibrary.simpleMessage("Sunday report"),
    "finiReportTitle": m50,
    "finiResultAccepted": MessageLookupByLibrary.simpleMessage("You said yes"),
    "finiResultDismissed": MessageLookupByLibrary.simpleMessage("You said no"),
    "finiResultRefused": MessageLookupByLibrary.simpleMessage(
      "Not allowed, so it didn\'t run",
    ),
    "finiResultUndone": MessageLookupByLibrary.simpleMessage("Undone"),
    "finiResumeFor": m51,
    "finiRuleLower": MessageLookupByLibrary.simpleMessage(
      "Lower limits on the plan",
    ),
    "finiRuleLowerSub": MessageLookupByLibrary.simpleMessage(
      "Never faster than the pace you chose",
    ),
    "finiRulePhoto": MessageLookupByLibrary.simpleMessage("Check photo proof"),
    "finiRulePhotoSub": MessageLookupByLibrary.simpleMessage(
      "Approves only a clear photo; otherwise asks you",
    ),
    "finiRuleSort": MessageLookupByLibrary.simpleMessage("Sort new apps"),
    "finiRuleSortSub": MessageLookupByLibrary.simpleMessage(
      "A new game gets a limit right away",
    ),
    "finiRuleTime": MessageLookupByLibrary.simpleMessage("Give extra time"),
    "finiRuleTimeSub": m52,
    "finiRuleUsage": MessageLookupByLibrary.simpleMessage(
      "Approve tasks with app proof",
    ),
    "finiRuleUsageSub": MessageLookupByLibrary.simpleMessage(
      "Duolingo 10 min done? Paid. Undo for 24 h",
    ),
    "finiStatusNoGoals": m53,
    "finiStatusOnTrack": m54,
    "finiStatusPaused": m55,
    "finiStatusPending": m56,
    "finiStatusSuggest": m57,
    "finiSwitchesOn": m58,
    "finiThingsToday": m59,
    "finiTrialPill": m60,
    "finiTryPro": MessageLookupByLibrary.simpleMessage("Try Safini Pro free"),
    "finiUndo": MessageLookupByLibrary.simpleMessage("Undo"),
    "finiUsageProof": m61,
    "finiWhatItCanDo": MessageLookupByLibrary.simpleMessage("What Fini can do"),
    "finiWhatItLookedAt": MessageLookupByLibrary.simpleMessage(
      "What it looked at",
    ),
    "finiWhyAdmin": MessageLookupByLibrary.simpleMessage(
      "So Safini stays on. Your parent hears if it gets switched off.",
    ),
    "finiWhyOverlay": MessageLookupByLibrary.simpleMessage(
      "This lets me pause an app when time is up.",
    ),
    "finiWhyUsage": MessageLookupByLibrary.simpleMessage(
      "This lets me see which app is open, so I can count time.",
    ),
    "footerText": MessageLookupByLibrary.simpleMessage(
      "Safe screen time for smart kids 🌟",
    ),
    "free": MessageLookupByLibrary.simpleMessage("FREE"),
    "freeLimitApps": MessageLookupByLibrary.simpleMessage(
      "The free plan limits five apps per child. With Safini Pro you can limit every app.",
    ),
    "freeLimitChildren": MessageLookupByLibrary.simpleMessage(
      "The free plan has one child. With Safini Pro you can add every child in your family.",
    ),
    "freeLimitParents": MessageLookupByLibrary.simpleMessage(
      "The free plan has one parent. With Safini Pro a second parent can join your family.",
    ),
    "freeLimitSeePro": MessageLookupByLibrary.simpleMessage("See Safini Pro"),
    "freeLimitTasks": MessageLookupByLibrary.simpleMessage(
      "The free plan repeats five tasks per child. With Safini Pro every task can repeat.",
    ),
    "freeLimitTitle": MessageLookupByLibrary.simpleMessage(
      "That\'s the free plan\'s limit",
    ),
    "freeLimitWeb": MessageLookupByLibrary.simpleMessage(
      "Plans are managed in your Safini account.",
    ),
    "fri": MessageLookupByLibrary.simpleMessage("FRI"),
    "friends": MessageLookupByLibrary.simpleMessage("Friends"),
    "friendsAdd": MessageLookupByLibrary.simpleMessage("Add a friend"),
    "friendsAddHint": MessageLookupByLibrary.simpleMessage(
      "Type their 6-digit Safini ID.",
    ),
    "friendsAddTitle": MessageLookupByLibrary.simpleMessage("Add a friend"),
    "friendsAlready": MessageLookupByLibrary.simpleMessage(
      "You\'re already friends.",
    ),
    "friendsCopied": MessageLookupByLibrary.simpleMessage("ID copied"),
    "friendsCopy": MessageLookupByLibrary.simpleMessage("Copy"),
    "friendsEmptyBody": MessageLookupByLibrary.simpleMessage(
      "Ask a friend for their Safini ID and add them here.",
    ),
    "friendsEmptyTitle": MessageLookupByLibrary.simpleMessage("No friends yet"),
    "friendsError": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t load friends. Pull to try again.",
    ),
    "friendsInvalid": MessageLookupByLibrary.simpleMessage(
      "Enter all 6 digits.",
    ),
    "friendsNotFound": MessageLookupByLibrary.simpleMessage(
      "No one has that ID.",
    ),
    "friendsPrizes": m62,
    "friendsRemove": MessageLookupByLibrary.simpleMessage("Remove"),
    "friendsRemoveBody": MessageLookupByLibrary.simpleMessage(
      "You can add them again with their ID.",
    ),
    "friendsRemoveTitle": m63,
    "friendsRowSubtitle": MessageLookupByLibrary.simpleMessage(
      "See how your friends are doing",
    ),
    "friendsSortLevel": MessageLookupByLibrary.simpleMessage("By level"),
    "friendsSortRecent": MessageLookupByLibrary.simpleMessage("Recent"),
    "friendsTasksToday": m64,
    "friendsYourId": MessageLookupByLibrary.simpleMessage("Your Safini ID"),
    "friendsYourIdHint": MessageLookupByLibrary.simpleMessage(
      "A friend types this to add you.",
    ),
    "friendsYourself": MessageLookupByLibrary.simpleMessage(
      "That\'s your own ID.",
    ),
    "genderBoy": MessageLookupByLibrary.simpleMessage("Boy"),
    "genderGirl": MessageLookupByLibrary.simpleMessage("Girl"),
    "genderOptional": MessageLookupByLibrary.simpleMessage("Gender (optional)"),
    "genericErrorRetry": MessageLookupByLibrary.simpleMessage(
      "Something went wrong. Please try again.",
    ),
    "gettingStartedCount": m65,
    "gettingStartedHide": MessageLookupByLibrary.simpleMessage("Hide"),
    "gettingStartedTitle": MessageLookupByLibrary.simpleMessage(
      "Getting started",
    ),
    "goToMyFamily": MessageLookupByLibrary.simpleMessage("Go to my family"),
    "goToTasks": MessageLookupByLibrary.simpleMessage("Go to Tasks"),
    "goalADayTogether": MessageLookupByLibrary.simpleMessage(
      "a day, all of them together",
    ),
    "goalAdded": MessageLookupByLibrary.simpleMessage("Added"),
    "goalBedtime": MessageLookupByLibrary.simpleMessage("Bedtime"),
    "goalDinner": MessageLookupByLibrary.simpleMessage("Screen-free dinner"),
    "goalFrom": MessageLookupByLibrary.simpleMessage("From"),
    "goalGames": MessageLookupByLibrary.simpleMessage("Less gaming"),
    "goalGamesSub": MessageLookupByLibrary.simpleMessage(
      "Roblox, Minecraft, Brawl Stars…",
    ),
    "goalHomework": MessageLookupByLibrary.simpleMessage("Homework first"),
    "goalHomeworkDetail": MessageLookupByLibrary.simpleMessage(
      "Games stay closed until a study task is approved.",
    ),
    "goalHomeworkSub": MessageLookupByLibrary.simpleMessage(
      "Games open when it\'s done",
    ),
    "goalJumpNote": MessageLookupByLibrary.simpleMessage(
      "Skips the rest of the steps. Expect some push-back the first days.",
    ),
    "goalJumpNow": m66,
    "goalLearning": MessageLookupByLibrary.simpleMessage("Learning apps free"),
    "goalLearningDetail": MessageLookupByLibrary.simpleMessage(
      "Learning apps never count against a limit.",
    ),
    "goalLearningSub": MessageLookupByLibrary.simpleMessage(
      "Duolingo never counts",
    ),
    "goalMinutesADay": m67,
    "goalNoMoreThan": MessageLookupByLibrary.simpleMessage("No more than"),
    "goalPlanAtTarget": m68,
    "goalPlanIphone": m69,
    "goalPlanNow": m70,
    "goalPlanStepping": m71,
    "goalPlanText": m72,
    "goalPlanWaitingPhone": m73,
    "goalPlanWatching": MessageLookupByLibrary.simpleMessage(
      "I\'ll watch 3 days of usage first, then plan the steps.",
    ),
    "goalPlanWatchingDays": m74,
    "goalPoolNote": MessageLookupByLibrary.simpleMessage(
      "Fini sorts apps into this goal as it learns them.",
    ),
    "goalRemove": MessageLookupByLibrary.simpleMessage("Remove goal"),
    "goalRemoveNote": MessageLookupByLibrary.simpleMessage(
      "Limits it already set stay as they are.",
    ),
    "goalSchool": MessageLookupByLibrary.simpleMessage("School hours"),
    "goalScreensOff": m75,
    "goalScrolling": MessageLookupByLibrary.simpleMessage("Less scrolling"),
    "goalScrollingSub": MessageLookupByLibrary.simpleMessage(
      "TikTok, Shorts, Reels",
    ),
    "goalThePlan": MessageLookupByLibrary.simpleMessage("The plan"),
    "goalUntil": MessageLookupByLibrary.simpleMessage("Until"),
    "goalVideo": MessageLookupByLibrary.simpleMessage("Less video"),
    "goalVideoSub": MessageLookupByLibrary.simpleMessage(
      "YouTube, not Shorts · soon",
    ),
    "goalWeekN": m76,
    "goalWeekNow": MessageLookupByLibrary.simpleMessage("now"),
    "goalWeekendExtra": MessageLookupByLibrary.simpleMessage(
      "Extra on weekends",
    ),
    "goalWeekendExtraSub": MessageLookupByLibrary.simpleMessage(
      "+30 min Saturday and Sunday",
    ),
    "goalWindow": m77,
    "goalWindowDays": MessageLookupByLibrary.simpleMessage("Days"),
    "goodAfternoon": MessageLookupByLibrary.simpleMessage("Good afternoon 👋"),
    "goodEvening": MessageLookupByLibrary.simpleMessage("Good evening 👋"),
    "goodMorning": MessageLookupByLibrary.simpleMessage("Good morning 👋"),
    "goodNight": MessageLookupByLibrary.simpleMessage("Good night 🌙"),
    "googleClientIdMissing": MessageLookupByLibrary.simpleMessage(
      "Google Web Client ID is missing. Set GOOGLE_WEB_CLIENT_ID (OAuth Web client from Google Cloud).",
    ),
    "holdToMarkDone": MessageLookupByLibrary.simpleMessage(
      "Hold to mark it done",
    ),
    "home": MessageLookupByLibrary.simpleMessage("Home"),
    "howDailyLimitWorks": MessageLookupByLibrary.simpleMessage(
      "How daily limit works",
    ),
    "iconSection": MessageLookupByLibrary.simpleMessage("Icon"),
    "imAKid": MessageLookupByLibrary.simpleMessage("I\'m a Kid!"),
    "imAParent": MessageLookupByLibrary.simpleMessage("I\'m a Parent"),
    "inTheFamilySince": MessageLookupByLibrary.simpleMessage(
      "In the family since",
    ),
    "installedAppsAddBody": MessageLookupByLibrary.simpleMessage(
      "Add it to this phone\'s limits. You can adjust the daily limit next.",
    ),
    "installedAppsAddTitle": m78,
    "installedAppsAlwaysAllowed": MessageLookupByLibrary.simpleMessage(
      "Always allowed",
    ),
    "installedAppsAlwaysAllowedInfo": MessageLookupByLibrary.simpleMessage(
      "Phone, Messages and Settings are always allowed, so your child can always reach you.",
    ),
    "installedAppsBlockCompletely": MessageLookupByLibrary.simpleMessage(
      "Block completely",
    ),
    "installedAppsBlockedSnack": m79,
    "installedAppsCount": m80,
    "installedAppsEmptyBody": m81,
    "installedAppsEmptyTitle": MessageLookupByLibrary.simpleMessage(
      "No apps synced yet",
    ),
    "installedAppsIosBody": m82,
    "installedAppsIosTitle": MessageLookupByLibrary.simpleMessage(
      "iPhone apps aren\'t listed here",
    ),
    "installedAppsLastSynced": m83,
    "installedAppsLimited": MessageLookupByLibrary.simpleMessage("Limited"),
    "installedAppsNoMatch": MessageLookupByLibrary.simpleMessage(
      "No installed apps match your search.",
    ),
    "installedAppsNotControllable": MessageLookupByLibrary.simpleMessage(
      "Safini can\'t limit this app yet.",
    ),
    "installedAppsSearchHint": MessageLookupByLibrary.simpleMessage(
      "Search installed apps",
    ),
    "installedAppsSetLimit": MessageLookupByLibrary.simpleMessage(
      "Set a daily limit",
    ),
    "installedAppsSubtitle": m84,
    "installedAppsTapHint": MessageLookupByLibrary.simpleMessage(
      "Tap an app you recognise to set a limit or block it.",
    ),
    "installedAppsTitle": MessageLookupByLibrary.simpleMessage(
      "Installed apps",
    ),
    "introAge": MessageLookupByLibrary.simpleMessage("Age"),
    "introBadgeBold": MessageLookupByLibrary.simpleMessage("Bold"),
    "introBadgeGentle": MessageLookupByLibrary.simpleMessage("Gentle"),
    "introBadgeRecommended": MessageLookupByLibrary.simpleMessage(
      "Recommended",
    ),
    "introBuildMyPlan": MessageLookupByLibrary.simpleMessage("Build my plan"),
    "introBuildPlanFor": MessageLookupByLibrary.simpleMessage("Build the plan"),
    "introBuilding": MessageLookupByLibrary.simpleMessage(
      "Fini is building the plan",
    ),
    "introByDate": m85,
    "introEarnHow": MessageLookupByLibrary.simpleMessage(
      "Tasks pay coins, coins buy minutes.",
    ),
    "introEarnRule": MessageLookupByLibrary.simpleMessage(
      "Up to 30 minutes a day",
    ),
    "introEarnTitle": MessageLookupByLibrary.simpleMessage("Earn extra time"),
    "introFiniHello": MessageLookupByLibrary.simpleMessage(
      "Hi, I\'m Fini. Three quick questions and I\'ll build a plan that fits your family.",
    ),
    "introFourToSix": MessageLookupByLibrary.simpleMessage("4 to 6 hours"),
    "introFromTomorrow": MessageLookupByLibrary.simpleMessage("from tomorrow"),
    "introFunAppsBy": m86,
    "introFunAppsNow": MessageLookupByLibrary.simpleMessage(
      "Fun apps from tomorrow",
    ),
    "introGoalCount": m87,
    "introGoalsSub": m88,
    "introGoodNews": MessageLookupByLibrary.simpleMessage("THE GOOD NEWS"),
    "introGoodNewsBody": m89,
    "introGuessNote": m90,
    "introHaveAccount": MessageLookupByLibrary.simpleMessage(
      "I already have an account",
    ),
    "introHonest": MessageLookupByLibrary.simpleMessage(
      "Let\'s be honest for a second",
    ),
    "introHowDailyBody": m91,
    "introHowDailyTitle": m92,
    "introHowDailyWhen": MessageLookupByLibrary.simpleMessage("EVERY DAY"),
    "introHowMondayBody": MessageLookupByLibrary.simpleMessage(
      "Limits come down a little each week. You get a short report every Sunday.",
    ),
    "introHowMondayTitle": MessageLookupByLibrary.simpleMessage(
      "Fini takes one small step",
    ),
    "introHowMondayWhen": MessageLookupByLibrary.simpleMessage("EVERY MONDAY"),
    "introHowSub": MessageLookupByLibrary.simpleMessage(
      "You set it up once. After that it takes about a minute a day.",
    ),
    "introHowTitle": MessageLookupByLibrary.simpleMessage("How the plan runs"),
    "introHowTodayBody": m93,
    "introHowTodayTitle": m94,
    "introHowTodayWhen": MessageLookupByLibrary.simpleMessage(
      "TODAY · 2 MINUTES",
    ),
    "introImAChild": MessageLookupByLibrary.simpleMessage("I\'m a child"),
    "introInCharge": MessageLookupByLibrary.simpleMessage(
      "You\'re always in charge. Change a limit or give extra time in one tap.",
    ),
    "introMakePlan": MessageLookupByLibrary.simpleMessage(
      "Make a plan for my child",
    ),
    "introNeverCount": MessageLookupByLibrary.simpleMessage(
      "Calls, messages, maps and learning apps like Duolingo never count.",
    ),
    "introNow": MessageLookupByLibrary.simpleMessage("Now"),
    "introOverSix": MessageLookupByLibrary.simpleMessage("More than 6 hours"),
    "introPaceBody": m95,
    "introPaceGentle": MessageLookupByLibrary.simpleMessage("Gentle"),
    "introPaceGentleSub": m96,
    "introPaceNow": MessageLookupByLibrary.simpleMessage("Right away"),
    "introPaceNowSub": MessageLookupByLibrary.simpleMessage(
      "From tomorrow. Expect a bumpy first week",
    ),
    "introPaceSteady": MessageLookupByLibrary.simpleMessage("Steady"),
    "introPaceSteadySub": m97,
    "introPaceTitle": MessageLookupByLibrary.simpleMessage(
      "How fast should Fini go?",
    ),
    "introPainSub": MessageLookupByLibrary.simpleMessage(
      "Pick all that apply. Each one becomes a goal Fini runs.",
    ),
    "introPainTitle": MessageLookupByLibrary.simpleMessage(
      "What\'s the hardest part right now?",
    ),
    "introPlanCardTitle": m98,
    "introPlanHeadline": m99,
    "introPlanHeadlineNow": m100,
    "introPlanReady": MessageLookupByLibrary.simpleMessage("The plan is ready"),
    "introPlanSub": MessageLookupByLibrary.simpleMessage(
      "One small step every Monday. Here\'s what each goal does.",
    ),
    "introPlanSummary": m101,
    "introPreviewCoins": MessageLookupByLibrary.simpleMessage("+15 coins"),
    "introPreviewHomework": MessageLookupByLibrary.simpleMessage(
      "Homework done ✓",
    ),
    "introPreviewToday": m102,
    "introPreviewUsed": MessageLookupByLibrary.simpleMessage(
      "1h 15m of 2h used",
    ),
    "introReaches": m103,
    "introRowAge": m104,
    "introRowAgeNote": MessageLookupByLibrary.simpleMessage("loaded"),
    "introRowAnswers": MessageLookupByLibrary.simpleMessage(
      "Reading your answers",
    ),
    "introRowSort": MessageLookupByLibrary.simpleMessage(
      "Sorting apps by goal",
    ),
    "introRowSteps": m105,
    "introSaveBody": MessageLookupByLibrary.simpleMessage(
      "We create your family from it, so there\'s nothing to fill in twice.",
    ),
    "introSavePlan": MessageLookupByLibrary.simpleMessage("Save the plan"),
    "introSaveTitle": MessageLookupByLibrary.simpleMessage(
      "Save the plan to your account",
    ),
    "introScreenTimeBody": m106,
    "introScreenTimeTitle": m107,
    "introSeePlan": MessageLookupByLibrary.simpleMessage("See the plan"),
    "introSetGoals": m108,
    "introSettingUp": MessageLookupByLibrary.simpleMessage(
      "Setting up the plan…",
    ),
    "introSetupFailed": MessageLookupByLibrary.simpleMessage(
      "The plan is saved on this phone. Check the connection and try again.",
    ),
    "introStepOf": m109,
    "introTruthLead": m110,
    "introTruthMath": m111,
    "introTruthTail": MessageLookupByLibrary.simpleMessage(
      "on screens, day and night, before turning 18.",
    ),
    "introTwoToFour": MessageLookupByLibrary.simpleMessage("2 to 4 hours"),
    "introUnderTwo": MessageLookupByLibrary.simpleMessage("Under 2 hours"),
    "introWeekCount": m112,
    "introWelcomeBody": MessageLookupByLibrary.simpleMessage(
      "Kids earn their screen time with real tasks. You set the rules once, Fini runs them every day.",
    ),
    "introWelcomeTitle": MessageLookupByLibrary.simpleMessage(
      "Screen time without the fights.",
    ),
    "introWhoTitle": MessageLookupByLibrary.simpleMessage(
      "Who is the plan for?",
    ),
    "introWindowHow": MessageLookupByLibrary.simpleMessage(
      "Calls and messages to family still work.",
    ),
    "introYears": m113,
    "inviteAParent": MessageLookupByLibrary.simpleMessage("Invite a parent"),
    "inviteAParentBody": MessageLookupByLibrary.simpleMessage(
      "They install Safini, sign in, then enter this code.",
    ),
    "inviteChildOrRefresh": MessageLookupByLibrary.simpleMessage(
      "Invite a child or refresh after linking a family member.",
    ),
    "inviteCodeCopied": MessageLookupByLibrary.simpleMessage(
      "Invite code copied",
    ),
    "inviteCodeValid": MessageLookupByLibrary.simpleMessage(
      "Invite code · valid 24 hours",
    ),
    "invited": MessageLookupByLibrary.simpleMessage("Invited"),
    "iosAppCatalogBody": m114,
    "iosAppCatalogNoMatch": MessageLookupByLibrary.simpleMessage(
      "No apps match your search.",
    ),
    "iosAppCatalogSearchHint": MessageLookupByLibrary.simpleMessage(
      "Search app catalog",
    ),
    "iosBlockAllowanceLabel": MessageLookupByLibrary.simpleMessage(
      "Today’s allowance",
    ),
    "iosBlockBackIn": m115,
    "iosBlockBalanceUnknown": MessageLookupByLibrary.simpleMessage(
      "Balance unavailable",
    ),
    "iosBlockCheckActivity": MessageLookupByLibrary.simpleMessage(
      "Exact usage is available in Screen Time activity.",
    ),
    "iosBlockCoinsOnlyBody": MessageLookupByLibrary.simpleMessage(
      "There’s no free time for it today. Unlock some with your coins.",
    ),
    "iosBlockConfirmBody": m116,
    "iosBlockConfirmNo": MessageLookupByLibrary.simpleMessage("Not yet"),
    "iosBlockConfirmTitle": m117,
    "iosBlockConfirmYes": MessageLookupByLibrary.simpleMessage(
      "Yes, unlock it",
    ),
    "iosBlockDayBody": MessageLookupByLibrary.simpleMessage(
      "You’ve used all your screen time. Everything wakes up again tomorrow.",
    ),
    "iosBlockDayTitle": MessageLookupByLibrary.simpleMessage(
      "That’s all for today",
    ),
    "iosBlockEarnCoins": MessageLookupByLibrary.simpleMessage(
      "Earn coins in Safini",
    ),
    "iosBlockEarnSubtitle": MessageLookupByLibrary.simpleMessage(
      "Finish a task in Safini",
    ),
    "iosBlockEarnTitle": MessageLookupByLibrary.simpleMessage(
      "Or earn more coins",
    ),
    "iosBlockFailedBody": MessageLookupByLibrary.simpleMessage(
      "Nothing was spent. Open Safini to check your coins and limits.",
    ),
    "iosBlockFailedHint": MessageLookupByLibrary.simpleMessage(
      "Check the connection, your balance and your parent’s limits.",
    ),
    "iosBlockFailedTitle": m118,
    "iosBlockLastBalance": MessageLookupByLibrary.simpleMessage(
      "Last synced balance",
    ),
    "iosBlockMinutesOf": m119,
    "iosBlockNeedBody": MessageLookupByLibrary.simpleMessage(
      "Finish a task in Safini to earn them.",
    ),
    "iosBlockNeedTitle": m120,
    "iosBlockNoTasks": MessageLookupByLibrary.simpleMessage(
      "No tasks available right now. Ask your parent for a new one.",
    ),
    "iosBlockOfferChanged": MessageLookupByLibrary.simpleMessage(
      "This offer changed. Check the new price before confirming.",
    ),
    "iosBlockOfflineBody": MessageLookupByLibrary.simpleMessage(
      "Your coins are safe. Get back online and try again.",
    ),
    "iosBlockOfflineTitle": MessageLookupByLibrary.simpleMessage(
      "Couldn’t reach Safini",
    ),
    "iosBlockOpenSafini": MessageLookupByLibrary.simpleMessage("Open Safini"),
    "iosBlockPausedBody": MessageLookupByLibrary.simpleMessage(
      "A parent paused this app, so coins can’t open it. Ask them to switch it back on.",
    ),
    "iosBlockPausedTitle": m121,
    "iosBlockRestingBody": MessageLookupByLibrary.simpleMessage(
      "That’s all your time for today. It wakes up again tomorrow.",
    ),
    "iosBlockRestingTitle": m122,
    "iosBlockReturnHint": m123,
    "iosBlockSyncPending": MessageLookupByLibrary.simpleMessage(
      "Your time was purchased. Keep Safini open to finish applying it; do not buy again.",
    ),
    "iosBlockTaskInstead": MessageLookupByLibrary.simpleMessage(
      "Or earn it instead",
    ),
    "iosBlockTaskMeanwhile": MessageLookupByLibrary.simpleMessage(
      "Meanwhile, earn coins",
    ),
    "iosBlockTasksToday": MessageLookupByLibrary.simpleMessage("Today’s tasks"),
    "iosBlockTowards": m124,
    "iosBlockUnavailableBody": MessageLookupByLibrary.simpleMessage(
      "It isn’t open today.",
    ),
    "iosBlockUnlock": m125,
    "iosBlockUnlockedTitle": m126,
    "iosBlockUnlocking": MessageLookupByLibrary.simpleMessage("Unlocking…"),
    "iosInventoryAllow": MessageLookupByLibrary.simpleMessage(
      "Share installed apps",
    ),
    "iosInventoryCached": MessageLookupByLibrary.simpleMessage(
      "This is the last successfully synced app list. Open Safini on the child’s iPhone to refresh access.",
    ),
    "iosInventoryEmpty": MessageLookupByLibrary.simpleMessage(
      "This iPhone reported no installed apps.",
    ),
    "iosInventoryNotInstalled": MessageLookupByLibrary.simpleMessage(
      "Not installed on this iPhone",
    ),
    "iosInventoryPermission": MessageLookupByLibrary.simpleMessage(
      "Allow app data access to share the installed-app list with your parent.",
    ),
    "iosInventoryPrivacy": MessageLookupByLibrary.simpleMessage(
      "With your permission, Safini shares app names and identifiers with your parent. Usage reports stay on this iPhone.",
    ),
    "iosInventorySetup": MessageLookupByLibrary.simpleMessage(
      "Set up installed-app sharing on the child’s iPhone to see its full list. The catalog below does not show which apps are installed.",
    ),
    "iosInventoryTitle": MessageLookupByLibrary.simpleMessage("Installed apps"),
    "iosInventoryUnavailable": MessageLookupByLibrary.simpleMessage(
      "Installed-app sharing requires iOS 26.4 or later. Customer access is available in the EU with an EU-region Apple Account.",
    ),
    "iosScreenTimeAllow": MessageLookupByLibrary.simpleMessage(
      "Allow Screen Time",
    ),
    "iosScreenTimeChoose": MessageLookupByLibrary.simpleMessage(
      "For each rule, choose its matching app in Apple’s picker. Select exactly one app, not a category. To change a saved link, revoke Safini’s Screen Time access in Settings, then authorize again.",
    ),
    "iosScreenTimeDone": MessageLookupByLibrary.simpleMessage("Done"),
    "iosScreenTimeErrorCanceled": MessageLookupByLibrary.simpleMessage(
      "Screen Time access was cancelled.",
    ),
    "iosScreenTimeErrorGeneric": MessageLookupByLibrary.simpleMessage(
      "Screen Time access could not be granted. Try again.",
    ),
    "iosScreenTimeErrorInvalidAccount": MessageLookupByLibrary.simpleMessage(
      "This Apple Account cannot grant Screen Time access. Check the Apple Account and Screen Time settings on this device, then try again.",
    ),
    "iosScreenTimeErrorNetwork": MessageLookupByLibrary.simpleMessage(
      "Could not reach Apple to confirm Screen Time access. Check your connection and try again.",
    ),
    "iosScreenTimeErrorRestricted": MessageLookupByLibrary.simpleMessage(
      "Screen Time is restricted on this device. A parent or a device management profile has turned it off.",
    ),
    "iosScreenTimeErrorSelection": MessageLookupByLibrary.simpleMessage(
      "Choose exactly one app that is not already linked. Leave categories and websites unselected.",
    ),
    "iosScreenTimeErrorUnavailable": MessageLookupByLibrary.simpleMessage(
      "Screen Time is unavailable on this device. Turn Screen Time on in Settings, then try again.",
    ),
    "iosScreenTimeFamily": MessageLookupByLibrary.simpleMessage(
      "Allow Screen Time on this iPhone or iPad and confirm Apple’s authorization prompt. Apple Family Sharing is not required. The device user can revoke access or remove Safini.",
    ),
    "iosScreenTimeLinked": MessageLookupByLibrary.simpleMessage(
      "Linked on this device",
    ),
    "iosScreenTimeLocalUsage": MessageLookupByLibrary.simpleMessage(
      "View actual usage in Screen Time on the child’s device.",
    ),
    "iosScreenTimeLocalUsageShort": MessageLookupByLibrary.simpleMessage(
      "Usage on the child’s device",
    ),
    "iosScreenTimeNoRules": MessageLookupByLibrary.simpleMessage(
      "Your parent can add app rules in Limits.",
    ),
    "iosScreenTimeNotSetUp": MessageLookupByLibrary.simpleMessage(
      "Screen Time isn\'t set up on your child\'s iPhone, so app limits aren\'t working. Open Safini on it and allow Screen Time.",
    ),
    "iosScreenTimeOff": MessageLookupByLibrary.simpleMessage(
      "Setup needs attention",
    ),
    "iosScreenTimeOn": MessageLookupByLibrary.simpleMessage(
      "Monitoring configured",
    ),
    "iosScreenTimeParent": MessageLookupByLibrary.simpleMessage(
      "iOS Screen Time · last reported status",
    ),
    "iosScreenTimePrivacy": MessageLookupByLibrary.simpleMessage(
      "Usage reports stay on this device. Safini syncs rules and protection status, not your app usage history.",
    ),
    "iosScreenTimeReport": MessageLookupByLibrary.simpleMessage(
      "View activity report",
    ),
    "iosScreenTimeRetry": MessageLookupByLibrary.simpleMessage(
      "Could not update Screen Time. Check your connection and permissions, then retry. Saved limits remain in effect.",
    ),
    "iosScreenTimeSelect": MessageLookupByLibrary.simpleMessage(
      "Choose the matching app",
    ),
    "iosScreenTimeSetup": MessageLookupByLibrary.simpleMessage(
      "Set up Screen Time",
    ),
    "iosScreenTimeSync": MessageLookupByLibrary.simpleMessage(
      "Sync rules and status",
    ),
    "iosScreenTimeSyncHint": MessageLookupByLibrary.simpleMessage(
      "Open Safini on this device to receive new parent rules. Saved limits continue while Safini is closed. Earned minutes expire at the family’s midnight; limits apply to this device.",
    ),
    "iosScreenTimeWeek": MessageLookupByLibrary.simpleMessage("7 days"),
    "joinFamilyAction": MessageLookupByLibrary.simpleMessage(
      "Join with a code",
    ),
    "joinFamilySubtitle": MessageLookupByLibrary.simpleMessage(
      "Use an invite code from the other parent",
    ),
    "kazakh": MessageLookupByLibrary.simpleMessage("Kazakh"),
    "keepHolding": MessageLookupByLibrary.simpleMessage("Keep holding…"),
    "kidAppBlocked": MessageLookupByLibrary.simpleMessage("Blocked"),
    "kidAppBlockedBody": MessageLookupByLibrary.simpleMessage(
      "Your parent turned this app off",
    ),
    "kidAppTimesUp": MessageLookupByLibrary.simpleMessage("Time\'s up"),
    "kidAskAppsUp": m127,
    "kidAskButton": m128,
    "kidAskDeclined": MessageLookupByLibrary.simpleMessage(
      "Not today. Your time comes back tomorrow.",
    ),
    "kidAskGrantedBy": m129,
    "kidAskGrantedFini": m130,
    "kidAskOnceADay": MessageLookupByLibrary.simpleMessage(
      "You can ask once a day.",
    ),
    "kidAskPending": MessageLookupByLibrary.simpleMessage(
      "Asked! A parent will answer soon.",
    ),
    "kidAskPlanGames": m131,
    "kidAskPlanOther": m132,
    "kidAskPlanScrolling": m133,
    "kidAskTitleGames": MessageLookupByLibrary.simpleMessage(
      "Want more game time?",
    ),
    "kidAskTitleOther": MessageLookupByLibrary.simpleMessage("Want more time?"),
    "kidAskTitleScrolling": MessageLookupByLibrary.simpleMessage(
      "Want more scrolling time?",
    ),
    "kidBonusFromCoins": m134,
    "kidBudgetShared": MessageLookupByLibrary.simpleMessage(
      "Shared by the apps your parent manages",
    ),
    "kidComingSoonIos": MessageLookupByLibrary.simpleMessage(
      "Coming soon on iOS",
    ),
    "kidComingSoonIosBody": MessageLookupByLibrary.simpleMessage(
      "Kid mode isn\'t available on iPhone yet. Set up Safini on your child\'s Android phone. Parent mode works on iPhone.",
    ),
    "kidComingSoonIosTitle": MessageLookupByLibrary.simpleMessage(
      "Kid mode is coming to iPhone",
    ),
    "kidGetMoreInStore": MessageLookupByLibrary.simpleMessage(
      "Get more time in the Store",
    ),
    "kidHasLeftToday": m135,
    "kidHelloGo": MessageLookupByLibrary.simpleMessage("Let\'s go"),
    "kidHelloParent": MessageLookupByLibrary.simpleMessage(
      "Your parent can see which apps you use",
    ),
    "kidHelloSpend": MessageLookupByLibrary.simpleMessage(
      "Spend coins on screen time and gifts",
    ),
    "kidHelloTasks": MessageLookupByLibrary.simpleMessage(
      "Do tasks, earn coins",
    ),
    "kidHelloTitle": MessageLookupByLibrary.simpleMessage("Hi! I\'m Fini."),
    "kidScreenTimeBackAt": m136,
    "kidScreenTimeDaily": m137,
    "kidScreenTimeLeft": m138,
    "kidScreenTimeUp": MessageLookupByLibrary.simpleMessage(
      "No free time left today",
    ),
    "kidSetupAlmost": MessageLookupByLibrary.simpleMessage("Almost there!"),
    "kidSetupBadge": MessageLookupByLibrary.simpleMessage("Kid\'s phone"),
    "kidSetupBatteryLink": MessageLookupByLibrary.simpleMessage(
      "Safini keeps closing?",
    ),
    "kidSetupGo": MessageLookupByLibrary.simpleMessage("Take me there"),
    "kidSetupHintAdmin": MessageLookupByLibrary.simpleMessage(
      "Scroll down and tap Activate.",
    ),
    "kidSetupHintList": MessageLookupByLibrary.simpleMessage(
      "Find Safini in the list and switch it on.",
    ),
    "kidSetupStepOf": m139,
    "kidSubtitle": MessageLookupByLibrary.simpleMessage("Earn coins & play"),
    "kidUsedToday": m140,
    "kidWindowBedtime": m141,
    "kidWindowDinner": m142,
    "kidWindowSchool": m143,
    "kidWindowSub": MessageLookupByLibrary.simpleMessage(
      "Apps rest until then. Phone and messages still work.",
    ),
    "kidsApps": m144,
    "kidsEarnTimeCoins": MessageLookupByLibrary.simpleMessage(
      "Kids earn Time Coins to unlock extra minutes for these apps.",
    ),
    "kyrgyz": MessageLookupByLibrary.simpleMessage("Kyrgyz"),
    "laneActive": MessageLookupByLibrary.simpleMessage("Active"),
    "laneDone": MessageLookupByLibrary.simpleMessage("Done"),
    "laneToReview": MessageLookupByLibrary.simpleMessage("To review"),
    "lastSevenDays": MessageLookupByLibrary.simpleMessage("Last 7 days"),
    "lessons": MessageLookupByLibrary.simpleMessage("Lessons"),
    "lessonsChangeText": MessageLookupByLibrary.simpleMessage("+1 today"),
    "levelHero": m145,
    "levelShort": MessageLookupByLibrary.simpleMessage("Level"),
    "levelValue": m146,
    "limitThisApp": MessageLookupByLibrary.simpleMessage("Limit this app"),
    "limitsBattery": MessageLookupByLibrary.simpleMessage("Battery settings"),
    "limitsBatteryHint": MessageLookupByLibrary.simpleMessage(
      "On Samsung, allow unrestricted battery use. On Xiaomi, also enable autostart. Keep Safini out of sleeping-app lists.",
    ),
    "limitsDeviceAdmin": MessageLookupByLibrary.simpleMessage(
      "Prevent uninstall",
    ),
    "limitsDeviceAdminHint": MessageLookupByLibrary.simpleMessage(
      "Keeps app limits from being deleted; a parent is told if it’s turned off.",
    ),
    "limitsFootnote": MessageLookupByLibrary.simpleMessage(
      "When the daily limit runs out, the app stops opening and shows the Safini screen instead.",
    ),
    "limitsNotYetEnforced": MessageLookupByLibrary.simpleMessage(
      "App blocking starts once Safini is set up on your child’s phone.",
    ),
    "limitsOverlayAccess": MessageLookupByLibrary.simpleMessage(
      "Display over other apps",
    ),
    "limitsPools": MessageLookupByLibrary.simpleMessage("Fini budgets"),
    "limitsPoolsNote": MessageLookupByLibrary.simpleMessage(
      "One shared limit for every app in the group. A new game joins the day Fini sees it.",
    ),
    "limitsRetry": MessageLookupByLibrary.simpleMessage("Check and connect"),
    "limitsSetupError": MessageLookupByLibrary.simpleMessage(
      "Could not connect app limits. Check the connection and try again.",
    ),
    "limitsSubtitle": m147,
    "limitsUsageAccess": MessageLookupByLibrary.simpleMessage("Usage Access"),
    "lockedLabel": MessageLookupByLibrary.simpleMessage("Locked"),
    "loginBack": MessageLookupByLibrary.simpleMessage("Back"),
    "loginSubtitle": MessageLookupByLibrary.simpleMessage(
      "Sign in to continue",
    ),
    "loginTitle": MessageLookupByLibrary.simpleMessage("Sign in"),
    "loginWithApple": MessageLookupByLibrary.simpleMessage(
      "Continue with Apple",
    ),
    "loginWithEmail": MessageLookupByLibrary.simpleMessage(
      "Sign in with email",
    ),
    "loginWithGoogle": MessageLookupByLibrary.simpleMessage(
      "Continue with Google",
    ),
    "logout": MessageLookupByLibrary.simpleMessage("Logout"),
    "logoutConfirmBody": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to log out?",
    ),
    "logoutConfirmTitle": MessageLookupByLibrary.simpleMessage("Log out?"),
    "lookCloser": MessageLookupByLibrary.simpleMessage("Look closer"),
    "manageAll": MessageLookupByLibrary.simpleMessage("Manage All"),
    "manualBlockHint": MessageLookupByLibrary.simpleMessage(
      "Pause this app, including purchased time.",
    ),
    "markGiven": MessageLookupByLibrary.simpleMessage("Mark given"),
    "markItDone": MessageLookupByLibrary.simpleMessage("Mark it done"),
    "micPermissionDenied": MessageLookupByLibrary.simpleMessage(
      "Microphone is off. Turn it on in Settings to record a voice instruction.",
    ),
    "minuteCount": m148,
    "minutes": MessageLookupByLibrary.simpleMessage("Minutes"),
    "minutesLeftShort": m149,
    "minutesLeftToday": m150,
    "minutesPerPurchase": MessageLookupByLibrary.simpleMessage(
      "Minutes per purchase",
    ),
    "minutesRemainingLong": m151,
    "mon": MessageLookupByLibrary.simpleMessage("MON"),
    "monitor": MessageLookupByLibrary.simpleMessage("Monitor"),
    "moreCoinsNeeded": m152,
    "mostOfItIn": m153,
    "myAvatar": MessageLookupByLibrary.simpleMessage("My Avatar"),
    "myFamily": MessageLookupByLibrary.simpleMessage("My Family"),
    "myProfile": MessageLookupByLibrary.simpleMessage("My Profile"),
    "myQuests": MessageLookupByLibrary.simpleMessage("My Quests"),
    "myUsageToday": MessageLookupByLibrary.simpleMessage("My usage today"),
    "nDayStreak": m154,
    "name": MessageLookupByLibrary.simpleMessage("Name"),
    "nameHintExample": MessageLookupByLibrary.simpleMessage("Amir"),
    "nameYourFamily": MessageLookupByLibrary.simpleMessage(
      "Name it something the whole family recognises. You can invite people once it exists.",
    ),
    "navBack": MessageLookupByLibrary.simpleMessage("Back"),
    "needsPhotoProof": MessageLookupByLibrary.simpleMessage(
      "Needs photo proof",
    ),
    "needsYourReview": MessageLookupByLibrary.simpleMessage(
      "Needs your review",
    ),
    "networkError": MessageLookupByLibrary.simpleMessage(
      "Network error. Check your connection.",
    ),
    "newBtn": MessageLookupByLibrary.simpleMessage("New"),
    "newCustomTask": MessageLookupByLibrary.simpleMessage("New custom task"),
    "newSubmissionsLandHere": MessageLookupByLibrary.simpleMessage(
      "New submissions land here.",
    ),
    "newTask": MessageLookupByLibrary.simpleMessage("New Task"),
    "nicknameLabel": MessageLookupByLibrary.simpleMessage("Nickname"),
    "nicknameRequired": MessageLookupByLibrary.simpleMessage(
      "Nickname is required.",
    ),
    "nicknameTooLong": MessageLookupByLibrary.simpleMessage(
      "Nickname must be at most 80 characters.",
    ),
    "noChildYetBody": MessageLookupByLibrary.simpleMessage(
      "Set one up and their day shows here.",
    ),
    "noChildrenFoundYet": MessageLookupByLibrary.simpleMessage(
      "No children found yet",
    ),
    "noChildrenYet": MessageLookupByLibrary.simpleMessage("No children yet"),
    "noChildrenYetBody": MessageLookupByLibrary.simpleMessage(
      "Add one and they get a pairing code.",
    ),
    "noCodeAskParent": MessageLookupByLibrary.simpleMessage(
      "No code? Ask your parent to open Safini, then My family.",
    ),
    "noCodeAskThem": MessageLookupByLibrary.simpleMessage(
      "No code? Ask them to open Safini, then My family.",
    ),
    "noCosmeticsYet": MessageLookupByLibrary.simpleMessage("No items yet"),
    "noDailyLimit": MessageLookupByLibrary.simpleMessage("No daily limit"),
    "noFamilySetupYet": MessageLookupByLibrary.simpleMessage(
      "No family set up yet",
    ),
    "noFreeTime": MessageLookupByLibrary.simpleMessage("No free time"),
    "noLimitLabel": MessageLookupByLibrary.simpleMessage("No limit"),
    "noLimitsSet": MessageLookupByLibrary.simpleMessage("No limits set"),
    "noOverallDailyBudget": MessageLookupByLibrary.simpleMessage("Off"),
    "noPrizesYet": MessageLookupByLibrary.simpleMessage(
      "No gifts yet. Wish for something and your parent can add it.",
    ),
    "noQuestsInCategory": MessageLookupByLibrary.simpleMessage(
      "No quests in this category",
    ),
    "noScreenTimeCap": MessageLookupByLibrary.simpleMessage("No overall cap"),
    "noTasksYet": MessageLookupByLibrary.simpleMessage(
      "No tasks for this day yet.",
    ),
    "notEnoughCoins": MessageLookupByLibrary.simpleMessage("Not enough coins!"),
    "notPairedYet": MessageLookupByLibrary.simpleMessage("Not paired yet"),
    "notRecorded": MessageLookupByLibrary.simpleMessage("Not recorded"),
    "notSet": MessageLookupByLibrary.simpleMessage("Not set"),
    "notThisTime": MessageLookupByLibrary.simpleMessage("Not this time"),
    "notUsedLastSevenDays": MessageLookupByLibrary.simpleMessage(
      "Not used in the last 7 days",
    ),
    "notYet": MessageLookupByLibrary.simpleMessage("Not yet"),
    "noteForParent": MessageLookupByLibrary.simpleMessage("Note"),
    "noteFromParent": MessageLookupByLibrary.simpleMessage(
      "Note from your parent",
    ),
    "nothingForToday": MessageLookupByLibrary.simpleMessage(
      "Nothing for today",
    ),
    "nothingForTodayBody": MessageLookupByLibrary.simpleMessage(
      "No tasks yet. Enjoy the day.",
    ),
    "nothingHereYet": MessageLookupByLibrary.simpleMessage("Nothing here yet"),
    "nothingInStore": MessageLookupByLibrary.simpleMessage(
      "Nothing in the store yet.",
    ),
    "nothingLeft": MessageLookupByLibrary.simpleMessage("Nothing left"),
    "nothingSentWithTask": MessageLookupByLibrary.simpleMessage(
      "Nothing was sent with this task",
    ),
    "notificationsOffBody": MessageLookupByLibrary.simpleMessage(
      "Turn them on in the phone\'s settings to get these alerts.",
    ),
    "notificationsOffTitle": MessageLookupByLibrary.simpleMessage(
      "Notifications are off for Safini",
    ),
    "obADayAtMost": MessageLookupByLibrary.simpleMessage("a day, at most"),
    "obAge16Plus": MessageLookupByLibrary.simpleMessage("16+"),
    "obAndroid": MessageLookupByLibrary.simpleMessage("Android"),
    "obAnyStudyTask": MessageLookupByLibrary.simpleMessage(
      "Any study task you approve",
    ),
    "obChangeLimits": MessageLookupByLibrary.simpleMessage("Change the limits"),
    "obChildName": MessageLookupByLibrary.simpleMessage("Child\'s name"),
    "obGoalsSub": MessageLookupByLibrary.simpleMessage(
      "Pick as many as you like.",
    ),
    "obGoalsTitle": m155,
    "obHiWho": MessageLookupByLibrary.simpleMessage(
      "Hi, I\'m Fini! Who are we helping?",
    ),
    "obHomeworkGate": MessageLookupByLibrary.simpleMessage(
      "Games open after this task",
    ),
    "obInCharge": MessageLookupByLibrary.simpleMessage(
      "You stay in charge. I never loosen a limit or unblock an app without asking you.",
    ),
    "obIphone": MessageLookupByLibrary.simpleMessage("iPhone"),
    "obPlanHomeworkBody": MessageLookupByLibrary.simpleMessage(
      "Games stay closed until you approve a study task.",
    ),
    "obPlanHomeworkTitle": MessageLookupByLibrary.simpleMessage(
      "Every day: homework first",
    ),
    "obPlanMondayBody": MessageLookupByLibrary.simpleMessage(
      "About a quarter less each week, until each limit reaches what you set.",
    ),
    "obPlanMondayTitle": MessageLookupByLibrary.simpleMessage(
      "Every Monday: a small step",
    ),
    "obPlanNightBody": m156,
    "obPlanNightTitle": MessageLookupByLibrary.simpleMessage(
      "Every night: screens off",
    ),
    "obPlanTitle": MessageLookupByLibrary.simpleMessage(
      "Here\'s my plan. No sudden cut-offs, so fewer fights.",
    ),
    "obPlanWatchBody": m157,
    "obPlanWatchTitle": MessageLookupByLibrary.simpleMessage(
      "First 3 days: I watch",
    ),
    "obScreensOff": MessageLookupByLibrary.simpleMessage("Screens off"),
    "obSkip": MessageLookupByLibrary.simpleMessage("Skip"),
    "obSoundsGood": MessageLookupByLibrary.simpleMessage("Sounds good"),
    "obStartTrial": MessageLookupByLibrary.simpleMessage("Start 7 days free"),
    "obSuggested": m158,
    "obTheirPhone": MessageLookupByLibrary.simpleMessage("Their phone"),
    "obTrialDay": m159,
    "obTrialDay12Body": MessageLookupByLibrary.simpleMessage(
      "We remind you before the trial ends",
    ),
    "obTrialDay14Body": MessageLookupByLibrary.simpleMessage(
      "Keep it with Safini Pro. Or Fini pauses and your rules stay as they are.",
    ),
    "obTrialLead": MessageLookupByLibrary.simpleMessage("We\'re giving you"),
    "obTrialSub": MessageLookupByLibrary.simpleMessage(
      "No card needed. Fini runs the plan, you just check in.",
    ),
    "obTrialTitle": MessageLookupByLibrary.simpleMessage(
      "7 days of Fini for free",
    ),
    "obTrialTodayBody": MessageLookupByLibrary.simpleMessage(
      "Every Fini feature, for every child",
    ),
    "obTuneSub": m160,
    "obTuneTitle": MessageLookupByLibrary.simpleMessage(
      "Set the limits you want",
    ),
    "ofTotal": m161,
    "offMeansAlwaysAllowed": MessageLookupByLibrary.simpleMessage(
      "Off means it is always allowed",
    ),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "on": MessageLookupByLibrary.simpleMessage("ON"),
    "openOneFromList": MessageLookupByLibrary.simpleMessage(
      "Open one from the list to change its limit.",
    ),
    "outfitsAndItems": MessageLookupByLibrary.simpleMessage("Outfits & Items"),
    "overallDailyBudget": MessageLookupByLibrary.simpleMessage(
      "Overall daily budget",
    ),
    "paceGentle": MessageLookupByLibrary.simpleMessage("Gentle"),
    "paceNow": MessageLookupByLibrary.simpleMessage("Right away"),
    "paceSteady": MessageLookupByLibrary.simpleMessage("Steady"),
    "paidCoinsTo": m162,
    "paidOutNice": MessageLookupByLibrary.simpleMessage("Paid out. Nice one."),
    "pairStepAllow": MessageLookupByLibrary.simpleMessage(
      "Allow screen time access when asked",
    ),
    "pairStepInstall": m163,
    "pairStepTap": MessageLookupByLibrary.simpleMessage(
      "Tap \"I\'m a kid\" and type the code",
    ),
    "paired": MessageLookupByLibrary.simpleMessage("Paired"),
    "pairingCodeCaption": MessageLookupByLibrary.simpleMessage("Pairing code"),
    "parentAccount": MessageLookupByLibrary.simpleMessage("PARENT ACCOUNT"),
    "parentHomeScreen": MessageLookupByLibrary.simpleMessage(
      "Parent Home Screen",
    ),
    "parentInviteCodeTitle": MessageLookupByLibrary.simpleMessage(
      "Parent Invite Code",
    ),
    "parentName": MessageLookupByLibrary.simpleMessage("Safini Parent"),
    "parentReviewsNext": MessageLookupByLibrary.simpleMessage(
      "Your parent reviews them next. Coins land after that.",
    ),
    "parentSubtitle": MessageLookupByLibrary.simpleMessage("Monitor & reward"),
    "parentVoiceInstruction": MessageLookupByLibrary.simpleMessage(
      "Voice from your parent",
    ),
    "parents": MessageLookupByLibrary.simpleMessage("Parents"),
    "parentsNote": MessageLookupByLibrary.simpleMessage("Parent\'s note"),
    "passwordHint": MessageLookupByLibrary.simpleMessage("Enter password"),
    "passwordLabel": MessageLookupByLibrary.simpleMessage("Password"),
    "passwordRequired": MessageLookupByLibrary.simpleMessage(
      "Enter your password",
    ),
    "pauseVoice": MessageLookupByLibrary.simpleMessage("Pause"),
    "pendingApproval": MessageLookupByLibrary.simpleMessage("Pending Approval"),
    "percentToNextLevel": m164,
    "phoneConnectedBody": MessageLookupByLibrary.simpleMessage(
      "Tasks and limits now reach it.",
    ),
    "phoneConnectedTitle": m165,
    "photoProofAsked": MessageLookupByLibrary.simpleMessage(
      "Photo proof was asked for",
    ),
    "photoRequired": MessageLookupByLibrary.simpleMessage(
      "This task needs a photo.",
    ),
    "photoUploadFailed": MessageLookupByLibrary.simpleMessage(
      "Could not upload the photo. Try again.",
    ),
    "pickAtLeastOneDay": MessageLookupByLibrary.simpleMessage(
      "Pick at least one day.",
    ),
    "pillCheck": MessageLookupByLibrary.simpleMessage("Check"),
    "pillPaid": MessageLookupByLibrary.simpleMessage("Paid"),
    "pillWaiting": MessageLookupByLibrary.simpleMessage("Waiting"),
    "planAccountTitle": MessageLookupByLibrary.simpleMessage(
      "Plan and account",
    ),
    "planLineAtTarget": m166,
    "planLineEase": m167,
    "planLineJump": m168,
    "planLineJumped": m169,
    "planLineStart": m170,
    "planLineStep": m171,
    "playVoice": MessageLookupByLibrary.simpleMessage("Play"),
    "poolUsedOf": m172,
    "poolUsedUp": m173,
    "priceLabel": MessageLookupByLibrary.simpleMessage("Price"),
    "privacyPolicy": MessageLookupByLibrary.simpleMessage("Privacy Policy"),
    "privacyPolicyOpenFailed": MessageLookupByLibrary.simpleMessage(
      "Could not open the Privacy Policy.",
    ),
    "privacyPolicySubtitle": MessageLookupByLibrary.simpleMessage(
      "How Safini handles family data",
    ),
    "prizeAskReviewBody": m174,
    "prizeAskReviewTitle": m175,
    "prizeAsked": MessageLookupByLibrary.simpleMessage(
      "Asked! Your parent will see it.",
    ),
    "prizeBlurb": MessageLookupByLibrary.simpleMessage(
      "Your parent hands it over. Until then your coins wait on hold.",
    ),
    "prizeHoldExplainer": m176,
    "prizeIdeaBackpack": MessageLookupByLibrary.simpleMessage("A new backpack"),
    "prizeIdeaBike": MessageLookupByLibrary.simpleMessage("A new bike"),
    "prizeIdeaBook": MessageLookupByLibrary.simpleMessage("A new book"),
    "prizeIdeaCinema": MessageLookupByLibrary.simpleMessage(
      "Trip to the cinema",
    ),
    "prizeIdeaIceCream": MessageLookupByLibrary.simpleMessage("Ice cream"),
    "prizeIdeaLego": MessageLookupByLibrary.simpleMessage("Lego set"),
    "prizeIdeaNewToy": MessageLookupByLibrary.simpleMessage("A new toy"),
    "prizeIdeaPet": MessageLookupByLibrary.simpleMessage("A pet"),
    "prizeIdeaPizzaNight": MessageLookupByLibrary.simpleMessage("Pizza night"),
    "prizeIdeaVideoGame": MessageLookupByLibrary.simpleMessage(
      "A new video game",
    ),
    "prizeIdeasTitle": MessageLookupByLibrary.simpleMessage("Ideas"),
    "prizeLabel": MessageLookupByLibrary.simpleMessage("Gift"),
    "prizeNameHint": MessageLookupByLibrary.simpleMessage("Ice cream"),
    "prizeNameLabel": MessageLookupByLibrary.simpleMessage("Name"),
    "prizeNoteHint": MessageLookupByLibrary.simpleMessage("Weekends only"),
    "prizeNoteLabel": MessageLookupByLibrary.simpleMessage("Note"),
    "prizePriceLabel": MessageLookupByLibrary.simpleMessage("Price"),
    "prizeWaiting": MessageLookupByLibrary.simpleMessage("Waiting"),
    "prizeWaitingBody": MessageLookupByLibrary.simpleMessage(
      "Your parent will see it. Your coins wait on hold until they answer.",
    ),
    "prizeWaitingForYou": m177,
    "prizesBody": m178,
    "prizesFootnote": MessageLookupByLibrary.simpleMessage(
      "Real gifts from your parent. Save up, ask, and they hand it over.",
    ),
    "prizesFor": m179,
    "prizesTab": MessageLookupByLibrary.simpleMessage("Gifts"),
    "proActivating": MessageLookupByLibrary.simpleMessage(
      "Payment received. Pro turns on in a minute.",
    ),
    "proActiveTitle": MessageLookupByLibrary.simpleMessage(
      "Your family has Safini Pro",
    ),
    "proActiveUntil": m180,
    "proBuyOnWeb": MessageLookupByLibrary.simpleMessage("Manage account"),
    "proFailed": MessageLookupByLibrary.simpleMessage(
      "The purchase didn\'t go through. Try again.",
    ),
    "proFeatureApps": MessageLookupByLibrary.simpleMessage(
      "Limits on every app, not just five",
    ),
    "proFeatureChildren": MessageLookupByLibrary.simpleMessage(
      "Every child, not just one",
    ),
    "proFeatureFini": MessageLookupByLibrary.simpleMessage(
      "Fini runs your plan, step by step",
    ),
    "proFeatureParents": MessageLookupByLibrary.simpleMessage(
      "Room for a second parent",
    ),
    "proFeatureTasks": MessageLookupByLibrary.simpleMessage(
      "Unlimited recurring tasks",
    ),
    "proHeadline": MessageLookupByLibrary.simpleMessage(
      "One plan for the whole family",
    ),
    "proLede": MessageLookupByLibrary.simpleMessage(
      "Both parents and every child share it. Cancel anytime.",
    ),
    "proLegal": MessageLookupByLibrary.simpleMessage(
      "Payment is charged to your Apple ID. The subscription renews automatically at the same price unless you cancel at least 24 hours before the period ends. Manage or cancel it in your App Store settings.",
    ),
    "proLegalTrial": MessageLookupByLibrary.simpleMessage(
      "Nothing is charged during the free trial. Cancel at least 24 hours before it ends and you pay nothing; otherwise the subscription starts when the trial ends.",
    ),
    "proManage": MessageLookupByLibrary.simpleMessage("Manage subscription"),
    "proManageOnWeb": MessageLookupByLibrary.simpleMessage(
      "Manage on safini.fun",
    ),
    "proMonthly": MessageLookupByLibrary.simpleMessage("Monthly"),
    "proNothingToRestore": MessageLookupByLibrary.simpleMessage(
      "No Safini Pro subscription on this Apple ID.",
    ),
    "proPaidByOtherParent": MessageLookupByLibrary.simpleMessage(
      "Another parent in your family pays for Safini Pro. Only they can change or cancel it.",
    ),
    "proPaymentIssue": MessageLookupByLibrary.simpleMessage(
      "Apple couldn\'t charge your card. Update it to keep Pro.",
    ),
    "proPending": MessageLookupByLibrary.simpleMessage(
      "Waiting for approval. Pro turns on once it\'s approved.",
    ),
    "proPerMonth": m181,
    "proPerYear": m182,
    "proRenewsOn": m183,
    "proRestore": MessageLookupByLibrary.simpleMessage("Restore purchases"),
    "proRestored": MessageLookupByLibrary.simpleMessage(
      "Safini Pro is restored.",
    ),
    "proSave": m184,
    "proSettingsFree": MessageLookupByLibrary.simpleMessage("Free plan"),
    "proStartTrial": MessageLookupByLibrary.simpleMessage("Start free trial"),
    "proStoreUnavailable": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t reach the App Store.",
    ),
    "proSubscribe": MessageLookupByLibrary.simpleMessage("Subscribe"),
    "proTerms": MessageLookupByLibrary.simpleMessage("Terms of Use"),
    "proTitle": MessageLookupByLibrary.simpleMessage("Safini Pro"),
    "proTrialDays": m185,
    "proTrialMonths": m186,
    "proTrialThen": m187,
    "proTrialUntil": m188,
    "proTrialWeeks": m189,
    "proTrialYears": m190,
    "proWebFailed": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t open safini.fun. Try again.",
    ),
    "proWebLede": MessageLookupByLibrary.simpleMessage(
      "Your plan and payments are managed in your Safini account. You stay signed in. Have a promo code? Enter it below.",
    ),
    "proWelcome": MessageLookupByLibrary.simpleMessage(
      "Welcome to Safini Pro!",
    ),
    "proYearly": MessageLookupByLibrary.simpleMessage("Yearly"),
    "profile": MessageLookupByLibrary.simpleMessage("Profile"),
    "profileUpdated": MessageLookupByLibrary.simpleMessage("Saved"),
    "promoAlreadyPro": MessageLookupByLibrary.simpleMessage(
      "Your family already has Safini Pro.",
    ),
    "promoAlreadyUsed": MessageLookupByLibrary.simpleMessage(
      "Your family already used this promo code.",
    ),
    "promoApplied": MessageLookupByLibrary.simpleMessage(
      "Promo code applied. Your family has Safini Pro.",
    ),
    "promoApply": MessageLookupByLibrary.simpleMessage("Apply"),
    "promoFailed": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t check the code. Try again.",
    ),
    "promoHint": MessageLookupByLibrary.simpleMessage("Enter code"),
    "promoInvalid": MessageLookupByLibrary.simpleMessage(
      "This promo code isn\'t valid.",
    ),
    "promoTitle": MessageLookupByLibrary.simpleMessage("Promo code"),
    "promoTooMany": MessageLookupByLibrary.simpleMessage(
      "Too many tries. Wait a few minutes and try again.",
    ),
    "promoUsedUp": MessageLookupByLibrary.simpleMessage(
      "This promo code has been used up.",
    ),
    "proofPhotoFailed": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t load the photo",
    ),
    "pwAll": MessageLookupByLibrary.simpleMessage("All"),
    "pwChangesTitle": m191,
    "pwChargeMonth": m192,
    "pwChargeYear": m193,
    "pwClose": MessageLookupByLibrary.simpleMessage("Close"),
    "pwCompareTitle": MessageLookupByLibrary.simpleMessage(
      "Free vs Safini Pro",
    ),
    "pwDays": m194,
    "pwEyebrowPlan": m195,
    "pwFaqCancelA": MessageLookupByLibrary.simpleMessage(
      "In iPhone Settings, under your name and Subscriptions, in two taps. Cancel before the trial ends and you are never charged.",
    ),
    "pwFaqCancelQ": MessageLookupByLibrary.simpleMessage("How do I cancel?"),
    "pwFaqKnowA": MessageLookupByLibrary.simpleMessage(
      "Yes. They see the daily budget and earn extra time with tasks, so it feels fair, not secret.",
    ),
    "pwFaqKnowQ": MessageLookupByLibrary.simpleMessage(
      "Will my child see the limits?",
    ),
    "pwFaqPartnerA": MessageLookupByLibrary.simpleMessage(
      "No. Both parents and every child share one Safini Pro.",
    ),
    "pwFaqPartnerQ": MessageLookupByLibrary.simpleMessage(
      "Does the other parent need to pay too?",
    ),
    "pwFaqStopA": MessageLookupByLibrary.simpleMessage(
      "Safini goes back to the free plan. Your limits and tasks keep working, Fini stops stepping the plan down.",
    ),
    "pwFaqStopQ": MessageLookupByLibrary.simpleMessage(
      "What if I stop paying?",
    ),
    "pwFaqTitle": MessageLookupByLibrary.simpleMessage("Questions parents ask"),
    "pwFree": MessageLookupByLibrary.simpleMessage("Free"),
    "pwFreeFlag": m196,
    "pwMonths": m197,
    "pwNoTrial": MessageLookupByLibrary.simpleMessage("No free trial"),
    "pwNoTrialMonthly": MessageLookupByLibrary.simpleMessage(
      "No free trial, billed monthly",
    ),
    "pwNowCard": MessageLookupByLibrary.simpleMessage(
      "a day now, by your guess",
    ),
    "pwPerMonth": m198,
    "pwPerWeek": m199,
    "pwRemindBody": MessageLookupByLibrary.simpleMessage(
      "We remind you before the trial ends.",
    ),
    "pwRowApps": MessageLookupByLibrary.simpleMessage("Apps with limits"),
    "pwRowChildren": MessageLookupByLibrary.simpleMessage("Children"),
    "pwRowFini": MessageLookupByLibrary.simpleMessage("Fini\'s weekly plan"),
    "pwRowParent": MessageLookupByLibrary.simpleMessage("Second parent"),
    "pwRowReport": MessageLookupByLibrary.simpleMessage("Sunday report"),
    "pwRowTasks": MessageLookupByLibrary.simpleMessage("Repeating tasks"),
    "pwSecured": MessageLookupByLibrary.simpleMessage("Secured by Apple"),
    "pwShortTitle": m200,
    "pwTargetCard": MessageLookupByLibrary.simpleMessage(
      "a day, extra time earned with tasks",
    ),
    "pwTitlePlanTrial": m201,
    "pwTitleTrial": m202,
    "pwToday": m203,
    "pwTodayBody": MessageLookupByLibrary.simpleMessage(
      "Every Pro feature unlocks. Fini starts the plan.",
    ),
    "pwUnderMonth": m204,
    "pwUnderTrialYear": m205,
    "pwUnderYear": m206,
    "questsDone": MessageLookupByLibrary.simpleMessage("Quests Done"),
    "questsText": MessageLookupByLibrary.simpleMessage("Quests"),
    "readFor20Mins": MessageLookupByLibrary.simpleMessage("Read for 20 mins"),
    "readyToSpend": MessageLookupByLibrary.simpleMessage(
      "Ready to spend your coins?",
    ),
    "readyWhenYouAre": MessageLookupByLibrary.simpleMessage(
      "Ready when you are",
    ),
    "realWorldTasks": MessageLookupByLibrary.simpleMessage("Real-world Tasks"),
    "reconnectCodeValid": MessageLookupByLibrary.simpleMessage(
      "Re-connect code · valid 24 hours",
    ),
    "reconnectMovesProfile": m207,
    "reconnectWithCode": MessageLookupByLibrary.simpleMessage(
      "Re-connect with a code",
    ),
    "recordVoiceInstruction": MessageLookupByLibrary.simpleMessage(
      "Record a voice instruction",
    ),
    "recordingVoice": MessageLookupByLibrary.simpleMessage("Recording"),
    "redeemExplainer": m208,
    "redoNoteHint": MessageLookupByLibrary.simpleMessage(
      "What should they fix? Optional.",
    ),
    "reject": MessageLookupByLibrary.simpleMessage("Reject"),
    "remaining": MessageLookupByLibrary.simpleMessage("Remaining"),
    "remainingTime": m209,
    "removeChild": MessageLookupByLibrary.simpleMessage("Remove child account"),
    "removeChildConfirmBody": m210,
    "removeChildConfirmTitle": m211,
    "removeChildDeletedSuccess": m212,
    "removeChildError": MessageLookupByLibrary.simpleMessage(
      "Could not delete this child account. Please try again.",
    ),
    "removeChildForbidden": MessageLookupByLibrary.simpleMessage(
      "You do not have permission to delete this child account.",
    ),
    "removeChildInProgress": MessageLookupByLibrary.simpleMessage(
      "Removing child account…",
    ),
    "removeChildNetworkError": MessageLookupByLibrary.simpleMessage(
      "Could not connect. Check your internet connection and try again.",
    ),
    "removeChildNotFound": MessageLookupByLibrary.simpleMessage(
      "This child is no longer in your family. The family list has been updated.",
    ),
    "removeChildRefreshError": MessageLookupByLibrary.simpleMessage(
      "The child account was deleted, but the family list could not be refreshed. Please refresh it again.",
    ),
    "removeChildUnauthorized": MessageLookupByLibrary.simpleMessage(
      "Your session has expired. Please sign in again to delete this child account.",
    ),
    "removeFromFamily": MessageLookupByLibrary.simpleMessage(
      "Remove from family",
    ),
    "removeLimit": MessageLookupByLibrary.simpleMessage("Remove limit"),
    "removeParent": MessageLookupByLibrary.simpleMessage("Remove from Family"),
    "removeParentConfirmBody": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to remove this parent from the family?",
    ),
    "removeParentConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "Remove Parent?",
    ),
    "removePrize": MessageLookupByLibrary.simpleMessage("Remove gift"),
    "removeVoice": MessageLookupByLibrary.simpleMessage("Remove"),
    "repeatDaily": MessageLookupByLibrary.simpleMessage("Every day"),
    "repeatDailyShort": MessageLookupByLibrary.simpleMessage("Daily"),
    "repeatLabel": MessageLookupByLibrary.simpleMessage("Repeat"),
    "repeatOnce": MessageLookupByLibrary.simpleMessage("Once"),
    "repeatWeekly": MessageLookupByLibrary.simpleMessage("Some days"),
    "repeatWeeklyShort": MessageLookupByLibrary.simpleMessage("Weekly"),
    "rerecordVoice": MessageLookupByLibrary.simpleMessage("Re-record"),
    "retakePhoto": MessageLookupByLibrary.simpleMessage("Retake"),
    "retry": MessageLookupByLibrary.simpleMessage("Retry"),
    "reviewNoteHint": MessageLookupByLibrary.simpleMessage("Optional"),
    "reviewTaskSheetTitle": MessageLookupByLibrary.simpleMessage("Review Task"),
    "rewardBlurbAppTime": MessageLookupByLibrary.simpleMessage(
      "Added straight away. Use it today, it expires at midnight.",
    ),
    "rewardBlurbAvatar": MessageLookupByLibrary.simpleMessage(
      "Wear it on your avatar. Yours to keep.",
    ),
    "rewardFieldLabel": MessageLookupByLibrary.simpleMessage("Reward"),
    "rewardStore": MessageLookupByLibrary.simpleMessage("Reward Store"),
    "rewardsForYou": MessageLookupByLibrary.simpleMessage("Rewards for you"),
    "roleLabel": MessageLookupByLibrary.simpleMessage("Role"),
    "roleOwner": MessageLookupByLibrary.simpleMessage("Owner"),
    "roleParent": MessageLookupByLibrary.simpleMessage("Parent"),
    "roleSelectionSubtitle": MessageLookupByLibrary.simpleMessage(
      "How will you use Safini?",
    ),
    "russian": MessageLookupByLibrary.simpleMessage("Russian"),
    "sat": MessageLookupByLibrary.simpleMessage("SAT"),
    "save": MessageLookupByLibrary.simpleMessage("Save"),
    "saveChanges": MessageLookupByLibrary.simpleMessage("Save Changes"),
    "saveForName": m213,
    "saveMyLook": MessageLookupByLibrary.simpleMessage("Save My Look!"),
    "savedForName": m214,
    "scopeEveryone": MessageLookupByLibrary.simpleMessage("Everyone"),
    "screenTime": MessageLookupByLibrary.simpleMessage("Screen time"),
    "screenTimeCap": MessageLookupByLibrary.simpleMessage("Daily screen time"),
    "screenTimeCapHint": MessageLookupByLibrary.simpleMessage(
      "Across every controlled app. Off means per-app limits only.",
    ),
    "sectionAccount": MessageLookupByLibrary.simpleMessage("Account"),
    "sectionAlerts": MessageLookupByLibrary.simpleMessage("Alerts"),
    "sectionApp": MessageLookupByLibrary.simpleMessage("App"),
    "seeAllApps": MessageLookupByLibrary.simpleMessage(
      "See all apps on this phone",
    ),
    "seeAllRewards": MessageLookupByLibrary.simpleMessage("See all"),
    "selectLanguage": MessageLookupByLibrary.simpleMessage("Select Language"),
    "sendWish": MessageLookupByLibrary.simpleMessage("Send wish"),
    "sentForApproval": MessageLookupByLibrary.simpleMessage(
      "Sent for approval",
    ),
    "setUpANewProfile": MessageLookupByLibrary.simpleMessage(
      "Set up a new profile",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("Settings"),
    "setupStepAppLock": MessageLookupByLibrary.simpleMessage(
      "Set an app lock PIN",
    ),
    "setupStepChild": MessageLookupByLibrary.simpleMessage("Add your child"),
    "setupStepLimit": MessageLookupByLibrary.simpleMessage("Set a daily limit"),
    "setupStepPhone": MessageLookupByLibrary.simpleMessage(
      "Connect their phone",
    ),
    "setupStepPrize": MessageLookupByLibrary.simpleMessage("Add a gift"),
    "setupStepTask": MessageLookupByLibrary.simpleMessage("Create a task"),
    "setupYourFamily": MessageLookupByLibrary.simpleMessage(
      "Set Up Your Family",
    ),
    "showAllAppsCount": m215,
    "showFewerApps": MessageLookupByLibrary.simpleMessage("Show fewer"),
    "signInAction": MessageLookupByLibrary.simpleMessage("Sign in"),
    "signInError": MessageLookupByLibrary.simpleMessage(
      "Sign in failed. Please try again.",
    ),
    "signedInSuccess": MessageLookupByLibrary.simpleMessage(
      "Signed in successfully",
    ),
    "signingIn": MessageLookupByLibrary.simpleMessage("Signing in..."),
    "signoutAllow": MessageLookupByLibrary.simpleMessage("Allow"),
    "signoutAskAgain": MessageLookupByLibrary.simpleMessage("Ask again"),
    "signoutAskBody": MessageLookupByLibrary.simpleMessage(
      "Signing out turns your app limits off, so a parent has to say yes. We sent them a request.",
    ),
    "signoutAskTitle": MessageLookupByLibrary.simpleMessage(
      "Ask a parent to sign out",
    ),
    "signoutDenied": MessageLookupByLibrary.simpleMessage(
      "Your parent said no, so you stay signed in.",
    ),
    "signoutEnded": MessageLookupByLibrary.simpleMessage(
      "This request has ended. Ask again if you still need to sign out.",
    ),
    "signoutKeep": MessageLookupByLibrary.simpleMessage("Keep signed in"),
    "signoutReviewMeta": m216,
    "signoutReviewTitle": m217,
    "signoutTypeCode": MessageLookupByLibrary.simpleMessage(
      "Or type the code your parent tells you",
    ),
    "signoutWaiting": MessageLookupByLibrary.simpleMessage(
      "Waiting for an answer…",
    ),
    "signoutWrongCode": m218,
    "spendYourTimeCoins": MessageLookupByLibrary.simpleMessage(
      "Spend your Time Coins",
    ),
    "statCoins": MessageLookupByLibrary.simpleMessage("Coins"),
    "statDayStreak": MessageLookupByLibrary.simpleMessage("Day streak"),
    "statTasksDone": MessageLookupByLibrary.simpleMessage("Tasks done"),
    "statusActive": MessageLookupByLibrary.simpleMessage("ACTIVE"),
    "statusDone": MessageLookupByLibrary.simpleMessage("DONE"),
    "statusPending": MessageLookupByLibrary.simpleMessage("PENDING"),
    "step1of2": MessageLookupByLibrary.simpleMessage(
      "Step 1 of 2 - you can add more kids later.",
    ),
    "step2of2": MessageLookupByLibrary.simpleMessage(
      "Step 2 of 2 - the code works for 24 hours.",
    ),
    "steps": MessageLookupByLibrary.simpleMessage("Steps"),
    "stepsChangeText": MessageLookupByLibrary.simpleMessage(
      "+12% vs yesterday",
    ),
    "stepsToday": MessageLookupByLibrary.simpleMessage("Steps Today"),
    "stopRecording": MessageLookupByLibrary.simpleMessage("Stop"),
    "store": MessageLookupByLibrary.simpleMessage("Store"),
    "storeAppTimeTab": MessageLookupByLibrary.simpleMessage("App time"),
    "storeAvatarTab": MessageLookupByLibrary.simpleMessage("Avatar"),
    "storeSubtitle": MessageLookupByLibrary.simpleMessage(
      "Your coins, your choice",
    ),
    "streakText": MessageLookupByLibrary.simpleMessage("Streak"),
    "sun": MessageLookupByLibrary.simpleMessage("SUN"),
    "supabaseConfigMissing": MessageLookupByLibrary.simpleMessage(
      "Supabase URL or anon key is missing. Set SUPABASE_URL and SUPABASE_ANON_KEY when running the app.",
    ),
    "surname": MessageLookupByLibrary.simpleMessage("Surname"),
    "switchToKidMode": MessageLookupByLibrary.simpleMessage(
      "Switch to Kid Mode / Logout",
    ),
    "tabFamily": MessageLookupByLibrary.simpleMessage("Family"),
    "tabFini": MessageLookupByLibrary.simpleMessage("Fini"),
    "tabLimits": MessageLookupByLibrary.simpleMessage("Limits"),
    "tabMe": MessageLookupByLibrary.simpleMessage("Me"),
    "tabStore": MessageLookupByLibrary.simpleMessage("Store"),
    "tabTasks": MessageLookupByLibrary.simpleMessage("Tasks"),
    "tabToday": MessageLookupByLibrary.simpleMessage("Today"),
    "tagline": MessageLookupByLibrary.simpleMessage("Learn. Earn. Play."),
    "takePhoto": MessageLookupByLibrary.simpleMessage("Take a photo"),
    "taskApprovedMessage": MessageLookupByLibrary.simpleMessage(
      "Task approved!",
    ),
    "taskChessSub": MessageLookupByLibrary.simpleMessage("Master the board"),
    "taskChessTitle": MessageLookupByLibrary.simpleMessage("Chess Lesson"),
    "taskCount": m219,
    "taskCreatedMessage": MessageLookupByLibrary.simpleMessage("Task created!"),
    "taskDeletedMessage": MessageLookupByLibrary.simpleMessage("Task deleted."),
    "taskDetailsHint": MessageLookupByLibrary.simpleMessage(
      "What counts as done? Optional.",
    ),
    "taskDuolingoSub": MessageLookupByLibrary.simpleMessage(
      "Daily streak bonus!",
    ),
    "taskDuolingoTitle": MessageLookupByLibrary.simpleMessage(
      "Complete Duolingo",
    ),
    "taskFieldLabel": MessageLookupByLibrary.simpleMessage("Task"),
    "taskFiniApproved": MessageLookupByLibrary.simpleMessage(
      "Approved by Fini",
    ),
    "taskFiniCheck": MessageLookupByLibrary.simpleMessage("Let Fini check"),
    "taskFiniCheckSub": MessageLookupByLibrary.simpleMessage(
      "Fini reads the task with today\'s app time and the photo, if there is one, and approves only when it\'s clear. You can undo it for 24 h.",
    ),
    "taskFiniCheckingTask": MessageLookupByLibrary.simpleMessage(
      "Fini is checking",
    ),
    "taskFiniNoSignals": MessageLookupByLibrary.simpleMessage(
      "Fini: no app time or photo to check today",
    ),
    "taskFiniSawApp": m220,
    "taskFiniSawPhoto": m221,
    "taskFiniUndo": MessageLookupByLibrary.simpleMessage("Undo"),
    "taskGroupSummary": m222,
    "taskIdeaBrushTeethDetails": MessageLookupByLibrary.simpleMessage(
      "Brush for two minutes after you wake up, then send a photo.",
    ),
    "taskIdeaBrushTeethTitle": MessageLookupByLibrary.simpleMessage(
      "Brush teeth in the morning",
    ),
    "taskIdeaDuolingoDetails": MessageLookupByLibrary.simpleMessage(
      "Finish at least one lesson in Duolingo today.",
    ),
    "taskIdeaDuolingoTitle": MessageLookupByLibrary.simpleMessage(
      "Complete a Duolingo lesson",
    ),
    "taskIdeaExerciseDetails": MessageLookupByLibrary.simpleMessage(
      "Move actively for at least 20 minutes indoors or outside.",
    ),
    "taskIdeaExerciseTitle": MessageLookupByLibrary.simpleMessage(
      "Exercise for 20 minutes",
    ),
    "taskIdeaFeedPetDetails": MessageLookupByLibrary.simpleMessage(
      "Give the pet the right food and fresh water.",
    ),
    "taskIdeaFeedPetTitle": MessageLookupByLibrary.simpleMessage(
      "Feed the pet",
    ),
    "taskIdeaHomeworkDetails": MessageLookupByLibrary.simpleMessage(
      "Complete the homework due for the next school day.",
    ),
    "taskIdeaHomeworkTitle": MessageLookupByLibrary.simpleMessage(
      "Finish your homework",
    ),
    "taskIdeaMakeBedDetails": MessageLookupByLibrary.simpleMessage(
      "Make your bed neatly after getting up and send a photo.",
    ),
    "taskIdeaMakeBedTitle": MessageLookupByLibrary.simpleMessage(
      "Make the bed",
    ),
    "taskIdeaPackSchoolBagDetails": MessageLookupByLibrary.simpleMessage(
      "Pack the books and supplies needed for the next school day.",
    ),
    "taskIdeaPackSchoolBagTitle": MessageLookupByLibrary.simpleMessage(
      "Pack your school bag",
    ),
    "taskIdeaPracticeInstrumentDetails": MessageLookupByLibrary.simpleMessage(
      "Practice your instrument with focus for at least 20 minutes.",
    ),
    "taskIdeaPracticeInstrumentTitle": MessageLookupByLibrary.simpleMessage(
      "Practice an instrument",
    ),
    "taskIdeaPutAwayLaundryDetails": MessageLookupByLibrary.simpleMessage(
      "Fold your clean clothes and put them in the right drawers.",
    ),
    "taskIdeaPutAwayLaundryTitle": MessageLookupByLibrary.simpleMessage(
      "Put away clean laundry",
    ),
    "taskIdeaPutAwayToysDetails": MessageLookupByLibrary.simpleMessage(
      "Put every toy back in its box or on its shelf.",
    ),
    "taskIdeaPutAwayToysTitle": MessageLookupByLibrary.simpleMessage(
      "Put away your toys",
    ),
    "taskIdeaRead20Details": MessageLookupByLibrary.simpleMessage(
      "Read a book for at least 20 minutes without using another app.",
    ),
    "taskIdeaRead20Title": MessageLookupByLibrary.simpleMessage(
      "Read for 20 minutes",
    ),
    "taskIdeaSetTableDetails": MessageLookupByLibrary.simpleMessage(
      "Put out the plates, cups, and cutlery for the family meal.",
    ),
    "taskIdeaSetTableTitle": MessageLookupByLibrary.simpleMessage(
      "Set the table",
    ),
    "taskIdeaSolvePuzzleDetails": MessageLookupByLibrary.simpleMessage(
      "Finish one age-appropriate puzzle, riddle, or chess exercise.",
    ),
    "taskIdeaSolvePuzzleTitle": MessageLookupByLibrary.simpleMessage(
      "Solve a puzzle",
    ),
    "taskIdeaTidyRoomDetails": MessageLookupByLibrary.simpleMessage(
      "Put things back in their places and leave the floor clear.",
    ),
    "taskIdeaTidyRoomTitle": MessageLookupByLibrary.simpleMessage(
      "Tidy your room",
    ),
    "taskIdeaWaterPlantsDetails": MessageLookupByLibrary.simpleMessage(
      "Check the plants and water the ones that need it.",
    ),
    "taskIdeaWaterPlantsTitle": MessageLookupByLibrary.simpleMessage(
      "Water the plants",
    ),
    "taskIdeasEmptyTitle": MessageLookupByLibrary.simpleMessage("No tasks yet"),
    "taskIdeasHint": MessageLookupByLibrary.simpleMessage(
      "Tap an idea to check the details, then add it.",
    ),
    "taskIdeasMoreTitle": MessageLookupByLibrary.simpleMessage("More ideas"),
    "taskPuzzleSub": MessageLookupByLibrary.simpleMessage("Brain power boost"),
    "taskPuzzleTitle": MessageLookupByLibrary.simpleMessage("Logical Puzzle"),
    "taskReadingSub": MessageLookupByLibrary.simpleMessage("Expand your mind"),
    "taskReadingTitle": MessageLookupByLibrary.simpleMessage(
      "Read for 20 mins",
    ),
    "taskRejectedMessage": MessageLookupByLibrary.simpleMessage(
      "Task rejected.",
    ),
    "taskRoomSub": MessageLookupByLibrary.simpleMessage("Daily chore"),
    "taskRoomTitle": MessageLookupByLibrary.simpleMessage("Clean your room"),
    "taskScopeLine": m223,
    "taskStepsSub": MessageLookupByLibrary.simpleMessage("Keep it moving!"),
    "taskStepsTitle": MessageLookupByLibrary.simpleMessage("Walk 5,000 Steps"),
    "taskSubmittedForReview": MessageLookupByLibrary.simpleMessage(
      "Sent to your parent",
    ),
    "taskTemplatesTitle": MessageLookupByLibrary.simpleMessage("Templates"),
    "taskTitleHint": MessageLookupByLibrary.simpleMessage("Water the plants"),
    "taskUpdatedMessage": MessageLookupByLibrary.simpleMessage("Task updated!"),
    "tasks": MessageLookupByLibrary.simpleMessage("Tasks"),
    "tasksAndRewards": MessageLookupByLibrary.simpleMessage("Tasks & Rewards"),
    "tasksLeftCoinsOnTable": m224,
    "theirNote": MessageLookupByLibrary.simpleMessage("Their note"),
    "theyInstallSafini": MessageLookupByLibrary.simpleMessage(
      "They install Safini and sign in, then enter this code.",
    ),
    "thisWeek": MessageLookupByLibrary.simpleMessage("This week"),
    "thu": MessageLookupByLibrary.simpleMessage("THU"),
    "timeCoins": MessageLookupByLibrary.simpleMessage("Time Coins"),
    "timeLeft": m225,
    "timeUsed": m226,
    "tip1": MessageLookupByLibrary.simpleMessage(
      "Set meaningful tasks that teach responsibility",
    ),
    "tip2": MessageLookupByLibrary.simpleMessage(
      "Balance screen time rewards with outdoor activities",
    ),
    "tip3": MessageLookupByLibrary.simpleMessage(
      "Celebrate achievements with your child",
    ),
    "tip4": MessageLookupByLibrary.simpleMessage(
      "Adjust coin values to match effort levels",
    ),
    "tipsForParents": MessageLookupByLibrary.simpleMessage("Tips for Parents"),
    "toGo": m227,
    "todayOffline": MessageLookupByLibrary.simpleMessage("No connection"),
    "todayOfflineBody": MessageLookupByLibrary.simpleMessage(
      "Your tasks show up once you are online. Pull down to try again.",
    ),
    "todaysQuests": MessageLookupByLibrary.simpleMessage("Today\'s Quests"),
    "tourChildFriendsBody": MessageLookupByLibrary.simpleMessage(
      "Add a friend with their 6-digit Safini ID and see how they are doing.",
    ),
    "tourChildFriendsTitle": MessageLookupByLibrary.simpleMessage(
      "Your friends",
    ),
    "tourChildMeBody": MessageLookupByLibrary.simpleMessage(
      "Make your avatar yours and check your progress here.",
    ),
    "tourChildMeTitle": MessageLookupByLibrary.simpleMessage("Your space"),
    "tourChildStoreBody": MessageLookupByLibrary.simpleMessage(
      "Use coins for extra app time, avatar items, or real gifts. Your parent handles gift requests.",
    ),
    "tourChildStoreTitle": MessageLookupByLibrary.simpleMessage(
      "Spend your coins",
    ),
    "tourChildTasksBody": MessageLookupByLibrary.simpleMessage(
      "Finish a task and send it to your parent. Coins arrive after they approve it.",
    ),
    "tourChildTasksTitle": MessageLookupByLibrary.simpleMessage("Your tasks"),
    "tourChildTodayBody": MessageLookupByLibrary.simpleMessage(
      "See your time, coins, streak, and what to do next. Your parent can also see which apps you use.",
    ),
    "tourChildTodayTitle": MessageLookupByLibrary.simpleMessage(
      "Your Today page",
    ),
    "tourDone": MessageLookupByLibrary.simpleMessage("Got it"),
    "tourNext": MessageLookupByLibrary.simpleMessage("Next"),
    "tourParentFamilyBody": MessageLookupByLibrary.simpleMessage(
      "Add children and connect their phones here. Your setup checklist stays on Today until you\'re ready.",
    ),
    "tourParentFamilyTitle": MessageLookupByLibrary.simpleMessage("Family"),
    "tourParentGiftsBody": MessageLookupByLibrary.simpleMessage(
      "Add real gifts your child can save for. When they ask, coins are held until you mark the gift given or decline it.",
    ),
    "tourParentGiftsTitle": MessageLookupByLibrary.simpleMessage("Gifts"),
    "tourParentLimitsBody": MessageLookupByLibrary.simpleMessage(
      "Set a daily screen time budget and app rules. You choose whether coins can buy extra time.",
    ),
    "tourParentLimitsTitle": MessageLookupByLibrary.simpleMessage("Limits"),
    "tourParentReviewBody": MessageLookupByLibrary.simpleMessage(
      "Finished tasks and gift requests land here. Approve a task to pay its coins, or look closer first.",
    ),
    "tourParentReviewTitle": MessageLookupByLibrary.simpleMessage(
      "Needs your review",
    ),
    "tourParentTasksBody": MessageLookupByLibrary.simpleMessage(
      "Create tasks, choose their coin rewards, and review what your child submits.",
    ),
    "tourParentTasksTitle": MessageLookupByLibrary.simpleMessage("Tasks"),
    "tourParentTodayBody": MessageLookupByLibrary.simpleMessage(
      "See today\'s screen time, tasks, streak, and coin balance for each child here.",
    ),
    "tourParentTodayTitle": MessageLookupByLibrary.simpleMessage(
      "Your dashboard",
    ),
    "tourSkip": MessageLookupByLibrary.simpleMessage("Skip tour"),
    "tourStep": m228,
    "trialNoPayment": MessageLookupByLibrary.simpleMessage(
      "No payment due now",
    ),
    "trialRemindBody": m229,
    "trialRemindEnds": MessageLookupByLibrary.simpleMessage("Trial ends soon"),
    "trialRemindEndsSub": m230,
    "trialRemindReport": MessageLookupByLibrary.simpleMessage("Sunday report"),
    "trialRemindReportSub": MessageLookupByLibrary.simpleMessage(
      "The week, goal by goal",
    ),
    "trialRemindTasks": m231,
    "trialRemindTasksSub": MessageLookupByLibrary.simpleMessage(
      "Approve tasks in one tap",
    ),
    "trialRemindTitle": MessageLookupByLibrary.simpleMessage(
      "We\'ll remind you 2 days before the trial ends",
    ),
    "trialThenAllow": MessageLookupByLibrary.simpleMessage("Then tap Allow"),
    "trialTryBody": m232,
    "trialTryTitle": MessageLookupByLibrary.simpleMessage(
      "We want you to try Safini Pro for free",
    ),
    "tryAgain": MessageLookupByLibrary.simpleMessage("Try again"),
    "tue": MessageLookupByLibrary.simpleMessage("TUE"),
    "typeCodeFromOtherParent": MessageLookupByLibrary.simpleMessage(
      "Type the code from the other parent",
    ),
    "typeCodeFromParent": MessageLookupByLibrary.simpleMessage(
      "Type the code from your parent",
    ),
    "typeItOnPhone": m233,
    "unitHour": MessageLookupByLibrary.simpleMessage("h"),
    "unitMinute": MessageLookupByLibrary.simpleMessage("m"),
    "unlockExtraTime": MessageLookupByLibrary.simpleMessage(
      "Unlock Extra Time",
    ),
    "unlockOnceKeepForever": MessageLookupByLibrary.simpleMessage(
      "Unlock once, keep forever",
    ),
    "unlocked": MessageLookupByLibrary.simpleMessage("unlocked"),
    "updateCta": MessageLookupByLibrary.simpleMessage("Update"),
    "updateDismiss": MessageLookupByLibrary.simpleMessage("Not now"),
    "updateHardBody": MessageLookupByLibrary.simpleMessage(
      "This version is no longer supported. Please update to continue.",
    ),
    "updateHardTitle": MessageLookupByLibrary.simpleMessage("Update required"),
    "updateSoftBody": MessageLookupByLibrary.simpleMessage(
      "A newer version is ready.",
    ),
    "updateSoftTitle": MessageLookupByLibrary.simpleMessage("Update available"),
    "usedLimit": m234,
    "usedNoLimit": m235,
    "usedOfLimit": m236,
    "usedOfLimitOver": m237,
    "usedTodayShort": m238,
    "uzbek": MessageLookupByLibrary.simpleMessage("Uzbek"),
    "viewAsKid": MessageLookupByLibrary.simpleMessage("View as Kid"),
    "viewPhoto": MessageLookupByLibrary.simpleMessage("View photo"),
    "voiceAttachFailed": MessageLookupByLibrary.simpleMessage(
      "Could not attach the voice note. Try again.",
    ),
    "voiceInstructionLabel": MessageLookupByLibrary.simpleMessage(
      "Voice instruction",
    ),
    "voicePlaybackFailed": MessageLookupByLibrary.simpleMessage(
      "Could not play the voice note.",
    ),
    "voiceSecondsLeft": m239,
    "waitingCount": m240,
    "waitingForParentCheck": MessageLookupByLibrary.simpleMessage(
      "Waiting for your parent to check it",
    ),
    "waitingForPhone": m241,
    "wearLabel": MessageLookupByLibrary.simpleMessage("Wear"),
    "wed": MessageLookupByLibrary.simpleMessage("WED"),
    "weekdayFri": MessageLookupByLibrary.simpleMessage("Fri"),
    "weekdayMon": MessageLookupByLibrary.simpleMessage("Mon"),
    "weekdaySat": MessageLookupByLibrary.simpleMessage("Sat"),
    "weekdaySun": MessageLookupByLibrary.simpleMessage("Sun"),
    "weekdayThu": MessageLookupByLibrary.simpleMessage("Thu"),
    "weekdayTue": MessageLookupByLibrary.simpleMessage("Tue"),
    "weekdayWed": MessageLookupByLibrary.simpleMessage("Wed"),
    "weeklyScreenTime": MessageLookupByLibrary.simpleMessage(
      "Weekly Screen Time",
    ),
    "whereTheTimeWent": MessageLookupByLibrary.simpleMessage(
      "Where the time went",
    ),
    "whoAreWeSettingUp": MessageLookupByLibrary.simpleMessage(
      "Who are we setting up?",
    ),
    "whoSection": MessageLookupByLibrary.simpleMessage("Who"),
    "wishForSomething": MessageLookupByLibrary.simpleMessage(
      "Wish for something",
    ),
    "wishLabel": MessageLookupByLibrary.simpleMessage("Wish"),
    "wishNameHint": MessageLookupByLibrary.simpleMessage("A football"),
    "wishPriceLabel": MessageLookupByLibrary.simpleMessage("Worth"),
    "wishReviewBody": m242,
    "wishReviewTitle": m243,
    "wishSent": MessageLookupByLibrary.simpleMessage(
      "Wish sent. Your parent will see it.",
    ),
    "wishSheetBody": MessageLookupByLibrary.simpleMessage(
      "Say what it is worth. Your parent can add it to your store.",
    ),
    "wishSheetTitle": MessageLookupByLibrary.simpleMessage(
      "What do you wish for?",
    ),
    "wornLabel": MessageLookupByLibrary.simpleMessage("On"),
    "worthCoins": m244,
    "yearsOld": m245,
    "youNeedMoreCoins": m246,
    "youSuffix": m247,
    "yourAccount": MessageLookupByLibrary.simpleMessage("Your account"),
    "yourAvatar": MessageLookupByLibrary.simpleMessage("Your avatar"),
    "yourChildren": MessageLookupByLibrary.simpleMessage("YOUR CHILDREN"),
    "yourName": MessageLookupByLibrary.simpleMessage("Your name"),
    "yourOwnPrize": MessageLookupByLibrary.simpleMessage("Your own gift"),
    "yoursLabel": MessageLookupByLibrary.simpleMessage("Yours"),
  };
}
