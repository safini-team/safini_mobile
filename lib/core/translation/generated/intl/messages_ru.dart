// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ru locale. All the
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
  String get localeName => 'ru';

  static String m0(name) => "Добавить для ${name}";

  static String m1(name) => "Добавить ${name}";

  static String m2(age, gender) => "Возраст ${age} • ${gender}";

  static String m3(age) => "Возраст: ${age}";

  static String m4(app, minutes) => "${app} · ${minutes} м";

  static String m5(minutes) => "${minutes} м";

  static String m6(coins) => "Одобрить · начислить ${coins}";

  static String m7(name) => "Одобрено · ${name}";

  static String m8(when) => "Одобрено · ${when}";

  static String m9(name) => "На переделку · ${name}";

  static String m10(time) => "В среднем ${time} в день";

  static String m11(count) =>
      "${Intl.plural(count, one: '${count} монета', few: '${count} монеты', many: '${count} монет', other: '${count} монет')}";

  static String m12(count) =>
      "${Intl.plural(count, one: '${count} задание', few: '${count} задания', many: '${count} заданий', other: '${count} заданий')}";

  static String m13(time) => "Приложения заблокированы до ${time}.";

  static String m14(time) => "Обновится: ${time}";

  static String m15(name) => "Прогресс ${name}";

  static String m16(done, total, coins) =>
      "${done} из ${total} сегодня · ${coins} монет ждут";

  static String m17(name) => "Остальное ${name} попросит у вас";

  static String m18(name) => "Что можно ${name}";

  static String m19(time) => "Каждый день по ${time}";

  static String m20(count) =>
      "${Intl.plural(count, zero: 'Пока нет', one: '${count} приложение', few: '${count} приложения', many: '${count} приложений', other: '${count} приложения')}";

  static String m21(name, time) => "${name} просит · ${time} назад";

  static String m22(name) => "${name} просит · сейчас";

  static String m23(app, name) => "${name} просит ${app}";

  static String m24(count) => "Просит открыть · ${count}";

  static String m25(name) => "Как будет работать телефон ${name}?";

  static String m26(name) =>
      "Звонки, мессенджеры и школьные приложения открыты. Остальное только с вашего разрешения: ${name} сам попросит.";

  static String m27(coins, minutes, name, wait) =>
      "Если не ответить за ${wait} мин, ${name} сможет открыть на ${minutes} мин за ${coins}.";

  static String m28(coins, minutes) =>
      "Можно открыть на ${minutes} мин за ${coins}";

  static String m29(wait, name, coins) =>
      "Не ответите ${wait} мин, и ${name} сможет открыть за ${coins}";

  static String m30(wait) => "Если не ответить ${wait} минут";

  static String m31(name) =>
      "Новые игры и приложения на телефоне ${name} будут закрыты, пока вы не разрешите. ${name} сам попросит, а вы ответите одним касанием.";

  static String m32(date) => "Включено с ${date}";

  static String m33(time) => "${time} в день";

  static String m34(name) =>
      "Сегодня у ${name} всё работает как раньше. Расскажите ${name} о новых правилах, например:";

  static String m35(step, total) => "Шаг ${step} из ${total}";

  static String m36(name) =>
      "Открыть все приложения на телефоне ${name} сейчас? Если включить снова, режим начнётся со следующего дня.";

  static String m37(name) =>
      "Чтобы включить, обновите Safini на телефоне ${name}.";

  static String m38(time) => "${time} за неделю";

  static String m39(name) => "Чем ${name} пользовался на неделе";

  static String m40(time) => "Сейчас лимит ${time} в день";

  static String m41(name) => "Код для ${name} готов";

  static String m42(count) =>
      "${Intl.plural(count, one: '${count} монета', few: '${count} монеты', many: '${count} монет', other: '${count} монет')}";

  static String m43(count) =>
      "${Intl.plural(count, one: '${count} монета', few: '${count} монеты', many: '${count} монет', other: '${count} монет')}";

  static String m44(count) =>
      "${Intl.plural(count, one: '${count} монета', few: '${count} монеты', many: '${count} монет', other: '${count} монет')}";

  static String m45(count) =>
      "${Intl.plural(count, one: 'Награда: ${count} монета', few: 'Награда: ${count} монеты', many: 'Награда: ${count} монет', other: 'Награда: ${count} монет')}";

  static String m46(name) => "${name} · дневной лимит";

  static String m47(time) => "Дневной лимит · ${time}";

  static String m48(name) => "Изменить ${name}";

  static String m49(date, time) => "Истекает: ${date}, ${time}";

  static String m50(name) => "Всё, что Fini сделал для ${name}";

  static String m51(name) => "Цель для ${name}";

  static String m52(time) => "Разрешить ${time} в день";

  static String m53(time) =>
      "Fini не понял, что это за приложение. Пока вы не выберете, новые приложения делят ${time} в день.";

  static String m54(time) => "Делит с ними ${time} в день.";

  static String m55(name, minutes) => "${name} просит ещё ${minutes} мин";

  static String m56(app, time) => "Снизить ${app} до ${time} в день?";

  static String m57(app, time) => "Поднять ${app} до ${time} в день?";

  static String m58(goal) => "${goal}: время на сегодня закончилось.";

  static String m59(app) => "Новое приложение: ${app}. Куда его отнести?";

  static String m60(app, category) => "Отнести ${app} к «${category}»?";

  static String m61(app, time) => "${app}: свои ${time} в день";

  static String m62(app) => "Заблокирован ${app}";

  static String m63(minutes) => "Добавлено ${minutes} мин";

  static String m64(app, time) => "${app}: ${time} в день";

  static String m65(name) => "Записка для ${name}";

  static String m66(app, category) => "${app} → ${category}";

  static String m67(app, category) => "${app} теперь в «${category}»";

  static String m68(app) => "Разблокирован ${app}";

  static String m69(minutes) => "Дать ${minutes} мин";

  static String m70(name) => "Теперь подключим телефон. ${name} ждёт!";

  static String m71(name) =>
      "Fini начнёт работу, когда телефон ${name} будет подключён.";

  static String m72(category) => "Не «${category}»";

  static String m73(name) => "Поставить Fini на паузу для ${name}";

  static String m74(child) => "Неделя: ${child}";

  static String m75(name) => "Снова включить Fini для ${name}";

  static String m76(minutes) =>
      "До ${minutes} мин в день, если ребёнок старался";

  static String m77(name) => "Выберите цель для ${name}, дальше я сам.";

  static String m78(name) =>
      "Я занимаюсь планом ${name}. Следующий шаг в понедельник.";

  static String m79(name) =>
      "Я на паузе для ${name}. Все правила остаются как есть.";

  static String m80(count) =>
      "${Intl.plural(count, one: 'Одно дело ждёт вашего решения.', few: '${count} дела ждут вашего решения.', many: '${count} дел ждут вашего решения.', other: '${count} дел ждут вашего решения.')}";

  static String m81(name) =>
      "Я буду предлагать изменения для ${name}, решаете вы.";

  static String m82(on, total) => "Включено ${on} из ${total}";

  static String m83(count) =>
      "${Intl.plural(count, zero: 'Сегодня пока ничего', one: '1 действие сегодня', few: '${count} действия сегодня', many: '${count} действий сегодня', other: '${count} действий сегодня')}";

  static String m84(count) =>
      "${Intl.plural(count, one: 'Пробный период · остался ${count} день', few: 'Пробный период · осталось ${count} дня', many: 'Пробный период · осталось ${count} дней', other: 'Пробный период · осталось ${count} дней')}";

  static String m85(app, used, needed) =>
      "${app}: ${used} сегодня, задание просило ${needed}.";

  static String m86(count) =>
      "${Intl.plural(count, one: '${count} приз', few: '${count} приза', many: '${count} призов', other: '${count} призов')}";

  static String m87(name) => "Удалить ${name}?";

  static String m88(count) =>
      "${Intl.plural(count, one: '${count} задание сегодня', few: '${count} задания сегодня', many: '${count} заданий сегодня', other: '${count} заданий сегодня')}";

  static String m89(done, total) => "${done} из ${total}";

  static String m90(length) =>
      "Safini Pro проще оценить за пару недель дома, чем по цене. Поэтому он ваш бесплатно на ${length}, а потом решите сами.";

  static String m91(length) => "Взять ${length} бесплатно";

  static String m92(target) => "Сразу ${target}";

  static String m93(time) => "${time} в день";

  static String m94(target) => "Цель достигнута: ${target} в день. Держу так.";

  static String m95(target) =>
      "На iPhone я не вижу время в приложениях, поэтому цель действует сразу: ${target} в день, без шагов.";

  static String m96(target) =>
      "С завтрашнего дня ${target}. В первые дни возможны споры.";

  static String m97(current, next, weeks) =>
      "Сегодня лимит ${current}. В следующий понедельник ${next}, цель через ${weeks} нед.";

  static String m98(start, target, weeks) =>
      "Сейчас около ${start} в день. Небольшой шаг каждый понедельник, ${target} через ${weeks} нед.";

  static String m99(name) =>
      "Начну наблюдать, когда подключится телефон: ${name}.";

  static String m100(seen, total, name) =>
      "Наблюдаю: день ${seen} из ${total}. Потом план начнётся с того, сколько ${name} тратит на самом деле.";

  static String m101(from, to) => "Без экранов ${from}-${to}";

  static String m102(n) => "нед ${n}";

  static String m103(from, to) => "${from}-${to}";

  static String m104(name) => "Ограничить ${name}?";

  static String m105(name) => "${name} заблокировано";

  static String m106(count) => "Всего приложений: ${count}";

  static String m107(name) =>
      "Когда ${name} откроет Safini на своём телефоне, установленные приложения появятся здесь.";

  static String m108(name) =>
      "Apple не показывает Safini список приложений на iPhone, которым пользуется ${name}, поэтому выбрать лимиты на этом экране пока нельзя.";

  static String m109(date) => "Синхронизировано: ${date}";

  static String m110(name) => "Все приложения на телефоне ${name}";

  static String m111(name) => "Здравствуйте, ${name}!";

  static String m112(date) => "к ${date}";

  static String m113(date) => "Развлечения к ${date}";

  static String m114(count) =>
      "${Intl.plural(count, one: '${count} цель', few: '${count} цели', many: '${count} целей', other: '${count} цели')}";

  static String m115(band) =>
      "Fini подобрал значения для возраста ${band} лет. Меняйте что угодно одним касанием.";

  static String m116(count, name) =>
      "${Intl.plural(count, one: 'План вернёт около ${count} часа в неделю, и ${name} потратит их на сон, учёбу и друзей.', few: 'План вернёт около ${count} часов в неделю, и ${name} потратит их на сон, учёбу и друзей.', many: 'План вернёт около ${count} часов в неделю, и ${name} потратит их на сон, учёбу и друзей.', other: 'План вернёт около ${count} часа в неделю, и ${name} потратит их на сон, учёбу и друзей.')}";

  static String m117(name) =>
      "«Сейчас» это ваша оценка. После подключения телефона Fini увидит, сколько на самом деле проводит у экрана ${name}.";

  static String m118(name) =>
      "За выполненные задания начисляются монеты. Вы подтверждаете одним касанием, а ${name} тратит их на минуты или подарки.";

  static String m119(name) => "${name} зарабатывает время";

  static String m120(name) =>
      "Установите Safini на телефон, которым пользуется ${name}, и отсканируйте код. План начнёт работать сразу.";

  static String m121(name) => "${name}: подключаем телефон";

  static String m122(name) => "Каким телефоном пользуется ${name}?";

  static String m123(name) =>
      "Fini понемногу снижает лимит каждый понедельник, и ${name} успевает привыкнуть. Начните мягко, ускориться можно в любую неделю.";

  static String m124(count) =>
      "${Intl.plural(count, one: 'Небольшой шаг каждый понедельник, ${count} неделя', few: 'Небольшой шаг каждый понедельник, ${count} недели', many: 'Небольшой шаг каждый понедельник, ${count} недель', other: 'Небольшой шаг каждый понедельник, ${count} недели')}";

  static String m125(count) =>
      "${Intl.plural(count, one: 'Шаги побольше, ${count} неделя', few: 'Шаги побольше, ${count} недели', many: 'Шаги побольше, ${count} недель', other: 'Шаги побольше, ${count} недели')}";

  static String m126(name) => "План: ${name}";

  static String m127(time, date) => "${time} в день к ${date}";

  static String m128(time) => "${time} в день с завтрашнего дня";

  static String m129(from, to, goals) => "${from} → ${to} в день · ${goals}";

  static String m130(name) => "${name} · сегодня";

  static String m131(name, time) => "${name}: ${time} в день";

  static String m132(band) => "Лимиты для ${band} лет";

  static String m133(from, to) => "Шаги по понедельникам, ${from} → ${to}";

  static String m134(name) =>
      "Можно примерно. Когда телефон подключат, Fini узнает, сколько на самом деле ${name} проводит у экрана.";

  static String m135(name) =>
      "Сколько времени ${name} проводит у экрана в учебный день?";

  static String m136(name) => "Цели для ребёнка: ${name}";

  static String m137(step, total) => "${step} из ${total}";

  static String m138(time, name) => "При ${time} в день ${name} проведёт";

  static String m139(now, age, target, freed) =>
      "По вашему ответу: ${now} в день с ${age} до 18 лет. План на ${target} в день освобождает ${freed} в день, 7 дней в неделю.";

  static String m140(count) =>
      "${Intl.plural(count, one: '${count} неделя', few: '${count} недели', many: '${count} недель', other: '${count} недели')}";

  static String m141(years) => "${years} года";

  static String m142(name) =>
      "Выберите приложение из каталога Safini. Затем ${name} свяжет его с установленным приложением в настройке экранного времени на своём iPhone.";

  static String m143(apps) => "${apps} · на сегодня всё";

  static String m144(minutes) => "Попросить у родителя ${minutes}";

  static String m145(parent, minutes) => "${parent}: да, +${minutes}";

  static String m146(minutes) => "Да: +${minutes}. Задания сделаны.";

  static String m147(limit) => "По семейному плану на игры ${limit} в день.";

  static String m148(limit) => "По семейному плану ${limit} в день.";

  static String m149(limit) => "По семейному плану на ленты ${limit} в день.";

  static String m150(time) => "+${time} за монеты";

  static String m151(name, time) => "${name}: осталось ${time} на сегодня";

  static String m152(time) => "Снова можно в ${time}";

  static String m153(time) => "${time} в день";

  static String m154(time) => "Сегодня осталось ${time}";

  static String m155(step, total) => "${step} из ${total}";

  static String m156(name, time) => "${name} использовал ${time} сегодня";

  static String m157(time) => "Экраны отдыхают до ${time}";

  static String m158(time) => "Ужин до ${time}";

  static String m159(time) => "Уроки до ${time}";

  static String m160(name) => "Приложения ${name}";

  static String m161(level) => "Герой ${level} уровня";

  static String m162(level) => "Уровень ${level}";

  static String m163(name) => "Телефон ${name} · сегодня";

  static String m164(time) => "Здесь с ${time}";

  static String m165(child) => "Сначала подключите телефон ${child} к Safini.";

  static String m166(time) => "Нет связи с ${time}";

  static String m167(child) =>
      "Включите геолокацию, чтобы видеть, где телефон ${child}. ${child} попросят разрешить её, и ${child} всегда будет видеть, что она включена.";

  static String m168(child) => "На телефоне ${child} выключена геолокация.";

  static String m169(child) =>
      "Ждём, когда ${child} разрешит геолокацию на телефоне.";

  static String m170(name) => "Удалить «${name}»?";

  static String m171(meters) => "Радиус: ${meters} м";

  static String m172(child) =>
      "Вы получите уведомление, когда ${child} придёт туда или уйдёт.";

  static String m173(count) =>
      "${Intl.plural(count, one: '${count} минута', few: '${count} минуты', many: '${count} минут', other: '${count} минут')}";

  static String m174(minutes) => "${minutes} м осталось";

  static String m175(minutes) => "Осталось ${minutes} м сегодня";

  static String m176(minutes) =>
      "${Intl.plural(minutes, one: 'Осталась ${minutes} минута', few: 'Осталось ${minutes} минуты', many: 'Осталось ${minutes} минут', other: 'Осталось ${minutes} минут')}";

  static String m177(count) =>
      "${Intl.plural(count, one: 'Нужна ещё ${count} монета', few: 'Нужно ещё ${count} монеты', many: 'Нужно ещё ${count} монет', other: 'Нужно ещё ${count} монет')}";

  static String m178(app) => "Больше всего - в ${app}";

  static String m179(count) =>
      "${Intl.plural(count, one: '${count} день подряд', few: '${count} дня подряд', many: '${count} дней подряд', other: '${count} дней подряд')}";

  static String m180(name) => "Что вы хотите изменить для ${name}?";

  static String m181(from, to) => "С ${from} до ${to} приложения закрыты.";

  static String m182(name) =>
      "Когда телефон ${name} подключится, я изучу обычный день. Пока ничего не меняется.";

  static String m183(age) =>
      "Не уверены? Это наши рекомендации для возраста ${age}. Их можно изменить в любой момент.";

  static String m184(day) => "День ${day}";

  static String m185(name) =>
      "К чему вы хотите прийти. Fini приведёт ${name} к этому шаг за шагом.";

  static String m186(total) => "из ${total}";

  static String m187(name, coins) => "${name} · выплачено ${coins}";

  static String m188(name) => "Установите Safini на телефон ${name}";

  static String m189(link, code) =>
      "Открой эту ссылку на своём телефоне, чтобы подключить его к Safini: ${link}\nЕсли попросит код, выбери «Я ребёнок» и введи ${code}.";

  static String m190(link, code) =>
      "Присоединяйся к нашей семье в Safini: ${link}\nЕсли попросит код, введи ${code}. Приглашение действует 24 часа.";

  static String m191(name) =>
      "${name}: приложения закрыты. Звонки и сообщения работают.";

  static String m192(name) => "${name}: пауза на сколько?";

  static String m193(time) => "Пауза до ${time}";

  static String m194(percent) => "${percent}% до следующего уровня";

  static String m195(name) => "Телефон подключён! ${name} на связи.";

  static String m196(child) =>
      "Отметьте школу на карте. Вы получите уведомление, когда ${child} придёт туда или уйдёт.";

  static String m197(child) => "Узнавайте, что ${child} уже в школе";

  static String m198(to) => "Цель действует сразу: ${to} в день.";

  static String m199(from, to) =>
      "На прошлой неделе ${from} заканчивались каждый день. Ослабить до ${to} на неделю?";

  static String m200(to) =>
      "На прошлой неделе лимит ни разу не закончился. Перейти сразу на ${to} в день?";

  static String m201(to) => "Сразу перешли к цели: ${to} в день.";

  static String m202(to) => "План начался с ${to} в день после наблюдения.";

  static String m203(from, to, target) =>
      "Шаг понедельника: с ${from} до ${to} в день, цель ${target}.";

  static String m204(used, limit) => "${used} из ${limit} сегодня";

  static String m205(limit) => "${limit} на сегодня израсходовано";

  static String m206(coins) =>
      "Отложено: ${coins}. Отметьте «Вручено», когда отдадите.";

  static String m207(name, prize) => "${name} просит: ${prize}";

  static String m208(name) =>
      "Когда ${name} просит подарок, монеты откладываются. Отметьте «Вручено», когда отдадите, или откажите - монеты вернутся.";

  static String m209(name) => "${name} просит этот подарок";

  static String m210(name) =>
      "Настоящие подарки, на которые ${name} может копить монеты. Вручаете вы.";

  static String m211(name) => "Подарки: ${name}";

  static String m212(date) => "Активен до ${date}";

  static String m213(name) =>
      "Safini Pro закончился. Бесплатный план работает для одного ребёнка, поэтому лимиты приложений, дневное время и повторяющиеся задания ${name} на паузе. Ничего не удалено: с Pro всё вернётся как было.";

  static String m214(name) => "${name}: ограничения на паузе";

  static String m215(price) => "${price} в месяц";

  static String m216(price) => "${price} в год";

  static String m217(date) => "Продлится ${date}";

  static String m218(percent) => "Выгода ${percent}%";

  static String m219(count) =>
      "${Intl.plural(count, one: '${count} день бесплатно', few: '${count} дня бесплатно', many: '${count} дней бесплатно', other: '${count} дня бесплатно')}";

  static String m220(count) =>
      "${Intl.plural(count, one: '${count} месяц бесплатно', few: '${count} месяца бесплатно', many: '${count} месяцев бесплатно', other: '${count} месяца бесплатно')}";

  static String m221(trial, price) => "${trial}, затем ${price}";

  static String m222(date) => "Бесплатный период до ${date}";

  static String m223(count) =>
      "${Intl.plural(count, one: '${count} неделя бесплатно', few: '${count} недели бесплатно', many: '${count} недель бесплатно', other: '${count} недели бесплатно')}";

  static String m224(count) =>
      "${Intl.plural(count, one: '${count} год бесплатно', few: '${count} года бесплатно', many: '${count} лет бесплатно', other: '${count} года бесплатно')}";

  static String m225(name) => "Что изменится: ${name}";

  static String m226(price) =>
      "${price} за месяц. Отмените до этого дня, и вы ничего не заплатите.";

  static String m227(price) =>
      "${price} за год. Отмените до этого дня, и вы ничего не заплатите.";

  static String m228(code) => "Код ${code} применён";

  static String m229(count) =>
      "${Intl.plural(count, one: '${count} день', few: '${count} дня', many: '${count} дней', other: '${count} дня')}";

  static String m230(name, target, date) =>
      "План: ${name} · ${target} в день к ${date}";

  static String m231(length) => "${length} бесплатно";

  static String m232(length) => "Скидка на ${length}";

  static String m233(count) =>
      "${Intl.plural(count, one: '${count} месяц', few: '${count} месяца', many: '${count} месяцев', other: '${count} месяца')}";

  static String m234(price) => "${price} в месяц";

  static String m235(price) => "Всего ${price} в неделю";

  static String m236(price) => "${price} в год";

  static String m237(length) => "Спокойные вечера, бесплатно на ${length}";

  static String m238(length) => "Запустите план бесплатно на ${length}";

  static String m239(length) => "Safini Pro бесплатно на ${length}";

  static String m240(date) => "Сегодня, ${date}";

  static String m241(first, length, price) =>
      "${first} на ${length}, затем ${price} в месяц. Отмена в любой момент.";

  static String m242(first, length, price) =>
      "${first} на ${length}, затем ${price} в год. Отмена в любой момент.";

  static String m243(price) => "${price} в месяц. Отмена в любой момент.";

  static String m244(length, price) =>
      "${length} бесплатно, затем ${price} в год. Отмена в любой момент.";

  static String m245(price) => "${price} в год. Отмена в любой момент.";

  static String m246(count) =>
      "${Intl.plural(count, one: '${count} год', few: '${count} года', many: '${count} лет', other: '${count} года')}";

  static String m247(name) => "Пропала связь с телефоном ${name}";

  static String m248(name) => "Safini не видит время на телефоне ${name}";

  static String m249(name) => "Телефон ${name} не подключён к Safini";

  static String m250(name) => "Сегодня ${name} ещё не пользовался телефоном";

  static String m251(name) => "Сегодня ${name} ещё не пользовалась телефоном";

  static String m252(name) => "На телефоне ${name} вышли из Safini";

  static String m253(name) =>
      "Введите его на новом телефоне ${name} в разделе «Я ребёнок». Монеты, задания и история перейдут туда, а на старом телефоне лимиты перестанут работать.";

  static String m254(cost, time) =>
      "Ребёнок может потратить ${cost} монет, чтобы открыть ${time} сверх дневного лимита.";

  static String m255(minutes) => "осталось ${minutes}м";

  static String m256(name) =>
      "Это навсегда удалит аккаунт ребёнка «${name}» и все связанные данные: задания, монеты и настройки приложений. Отменить это нельзя.";

  static String m257(name) => "Удалить аккаунт ребёнка «${name}»?";

  static String m258(name) => "Аккаунт ребёнка «${name}» навсегда удалён.";

  static String m259(name) => "Сохранить для ${name}";

  static String m260(name) => "Сохранено для ${name}";

  static String m261(name) => "Отправить на телефон ${name}";

  static String m262(time) => "Сегодня там провели около ${time}";

  static String m263(count) => "Показать все приложения (${count})";

  static String m264(code) => "Код ${code} · лимиты отключатся";

  static String m265(name) => "${name} хочет выйти";

  static String m266(count) =>
      "${Intl.plural(count, one: 'Неверный код. Осталась ${count} попытка.', few: 'Неверный код. Осталось ${count} попытки.', many: 'Неверный код. Осталось ${count} попыток.', other: 'Неверный код. Осталось ${count} попыток.')}";

  static String m267(count) =>
      "${Intl.plural(count, one: '${count} задание', few: '${count} задания', many: '${count} заданий', other: '${count} заданий')}";

  static String m268(app, used, needed) =>
      "Fini: ${app}, ${used} из ${needed} сегодня";

  static String m269(note) => "Fini: ${note}";

  static String m270(tasks, coins) => "${tasks} · ${coins}";

  static String m271(scope, tasks) => "${scope} · ${tasks}";

  static String m272(tasks, coins) => "${tasks} · ${coins}";

  static String m273(time) => "${time} осталось";

  static String m274(time) => "${time} использовано";

  static String m275(count) => "ещё ${count}";

  static String m276(step, total) => "${step} из ${total}";

  static String m277(name) =>
      "Никаких неожиданных списаний. Включите уведомления, чтобы получить напоминание и запросы: ${name} просит время за задания.";

  static String m278(date) => "${date}, за 2 дня";

  static String m279(name) => "${name} просит время";

  static String m280(name, length) =>
      "Fini бесплатно ведёт план ${length}: ${name} видит свои лимиты, вы видите прогресс. Если дома не станет легче, вы ничего не платите.";

  static String m281(name) =>
      "Введите его на телефоне ${name} в разделе «Я ребёнок».";

  static String m282(used, limit) => "${used} исп. / ${limit} лимит";

  static String m283(used) => "${used} · без лимита";

  static String m284(used, limit) => "${used} из ${limit}";

  static String m285(used, limit) => "${used} из ${limit} · превышен";

  static String m286(time) => "${time} сегодня";

  static String m287(seconds) => "Осталось ${seconds} с";

  static String m288(count) =>
      "${Intl.plural(count, one: '${count} ожидает', few: '${count} ожидают', many: '${count} ожидают', other: '${count} ожидают')}";

  static String m289(name) => "Ждём телефон ${name}…";

  static String m290(count) =>
      "${Intl.plural(count, one: 'день подряд', few: 'дня подряд', many: 'дней подряд', other: 'дня подряд')}";

  static String m291(coins) =>
      "${Intl.plural(coins, one: 'Заработана ${coins} монета', few: 'Заработано ${coins} монеты', many: 'Заработано ${coins} монет', other: 'Заработано ${coins} монеты')}";

  static String m292(count) =>
      "${Intl.plural(count, one: 'задание за неделю', few: 'задания за неделю', many: 'заданий за неделю', other: 'задания за неделю')}";

  static String m293(name) =>
      "Назначьте цену, и это появится в магазине: ${name}.";

  static String m294(name, prize) => "${name} мечтает: ${prize}";

  static String m295(name, coins) => "${name} · ${coins}";

  static String m296(age) =>
      "${Intl.plural(age, one: '${age} год', few: '${age} года', many: '${age} лет', other: '${age} лет')}";

  static String m297(count) =>
      "${Intl.plural(count, one: 'Нужна ещё ${count} монета.', few: 'Нужно ещё ${count} монеты.', many: 'Нужно ещё ${count} монет.', other: 'Нужно ещё ${count} монет.')}";

  static String m298(name) => "${name} (вы)";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "achievements": MessageLookupByLibrary.simpleMessage("Достижения"),
    "activeTasks": MessageLookupByLibrary.simpleMessage("Активные задания"),
    "addAChild": MessageLookupByLibrary.simpleMessage("Добавить ребёнка"),
    "addAPrize": MessageLookupByLibrary.simpleMessage("Добавить подарок"),
    "addAnApp": MessageLookupByLibrary.simpleMessage("Добавить приложение"),
    "addAnAppLimit": MessageLookupByLibrary.simpleMessage(
      "Добавить лимит приложения",
    ),
    "addAnotherApp": MessageLookupByLibrary.simpleMessage(
      "Добавить приложение",
    ),
    "addAnotherChild": MessageLookupByLibrary.simpleMessage("Добавить ребенка"),
    "addAppAction": MessageLookupByLibrary.simpleMessage("Добавить"),
    "addChild": MessageLookupByLibrary.simpleMessage("Добавить ребенка"),
    "addLimitAction": MessageLookupByLibrary.simpleMessage("Добавить лимит"),
    "addPhoto": MessageLookupByLibrary.simpleMessage("Добавить фото"),
    "addPrizeFor": m0,
    "addShort": MessageLookupByLibrary.simpleMessage("Добавить"),
    "addToEveryonesList": MessageLookupByLibrary.simpleMessage("Добавить всем"),
    "addToList": m1,
    "addToStore": MessageLookupByLibrary.simpleMessage("В магазин"),
    "admin": MessageLookupByLibrary.simpleMessage("Админ"),
    "ageAndGender": m2,
    "ageFieldLabel": MessageLookupByLibrary.simpleMessage("Возраст"),
    "ageLabel": m3,
    "ageMustBeInteger": MessageLookupByLibrary.simpleMessage(
      "Возраст должен быть числом.",
    ),
    "ageRange": MessageLookupByLibrary.simpleMessage(
      "Возраст должен быть от 0 до 18.",
    ),
    "ageRequired": MessageLookupByLibrary.simpleMessage("Укажите возраст."),
    "alertDigestSubtitle": MessageLookupByLibrary.simpleMessage(
      "Каждый вечер, а в воскресенье за всю неделю",
    ),
    "alertDigestTitle": MessageLookupByLibrary.simpleMessage(
      "Итоги дня и недели",
    ),
    "alertLimitsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Когда у ребёнка закончилось время",
    ),
    "alertLimitsTitle": MessageLookupByLibrary.simpleMessage("Лимит исчерпан"),
    "alertSaveFailed": MessageLookupByLibrary.simpleMessage(
      "Не удалось сохранить. Проверьте интернет и попробуйте ещё раз.",
    ),
    "alertSubmissionsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Сразу, как ребёнок отправил задание",
    ),
    "alertSubmissionsTitle": MessageLookupByLibrary.simpleMessage(
      "Задания на проверку",
    ),
    "alertsAlwaysOn": MessageLookupByLibrary.simpleMessage(
      "Оповещения о защите на телефоне ребёнка приходят всегда.",
    ),
    "allAppsButton": MessageLookupByLibrary.simpleMessage("Все приложения"),
    "allCaughtUp": MessageLookupByLibrary.simpleMessage("Всё проверено"),
    "allDoneToday": MessageLookupByLibrary.simpleMessage(
      "На сегодня всё сделано",
    ),
    "allDoneTodayBody": MessageLookupByLibrary.simpleMessage(
      "Все задания одобрены, монеты уже в кошельке.",
    ),
    "allTasks": MessageLookupByLibrary.simpleMessage("Все задания"),
    "alwaysAllowedNoRedemption": MessageLookupByLibrary.simpleMessage(
      "Всегда доступно · без обмена",
    ),
    "appLimits": MessageLookupByLibrary.simpleMessage("Лимиты приложений"),
    "appLimitsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Установите дневные лимиты экранного времени",
    ),
    "appLock": MessageLookupByLibrary.simpleMessage("Блокировка приложения"),
    "appLockChange": MessageLookupByLibrary.simpleMessage("Сменить PIN"),
    "appLockChanged": MessageLookupByLibrary.simpleMessage("PIN обновлён"),
    "appLockConfirmNewPin": MessageLookupByLibrary.simpleMessage(
      "Повторите новый PIN",
    ),
    "appLockConfirmPin": MessageLookupByLibrary.simpleMessage("Повторите PIN"),
    "appLockCreatePin": MessageLookupByLibrary.simpleMessage(
      "Придумайте 4-значный PIN",
    ),
    "appLockCurrentPin": MessageLookupByLibrary.simpleMessage(
      "Введите текущий PIN",
    ),
    "appLockDisabled": MessageLookupByLibrary.simpleMessage(
      "Блокировка выключена",
    ),
    "appLockEnabled": MessageLookupByLibrary.simpleMessage(
      "Блокировка включена",
    ),
    "appLockEnterPin": MessageLookupByLibrary.simpleMessage("Введите PIN-код"),
    "appLockForgot": MessageLookupByLibrary.simpleMessage(
      "Выйдите из аккаунта и войдите снова. PIN на этом телефоне сбросится.",
    ),
    "appLockForgotAction": MessageLookupByLibrary.simpleMessage(
      "Забыли пароль?",
    ),
    "appLockInvalidPin": MessageLookupByLibrary.simpleMessage("Нужны 4 цифры"),
    "appLockLockout": MessageLookupByLibrary.simpleMessage(
      "Слишком много попыток. Подождите немного.",
    ),
    "appLockMismatch": MessageLookupByLibrary.simpleMessage(
      "PIN-коды не совпали. Попробуйте ещё раз.",
    ),
    "appLockNewPin": MessageLookupByLibrary.simpleMessage("Новый PIN-код"),
    "appLockOff": MessageLookupByLibrary.simpleMessage("Выкл."),
    "appLockOffHint": MessageLookupByLibrary.simpleMessage(
      "4-значный PIN хранится только на этом телефоне. Выйдите из аккаунта, чтобы сбросить его.",
    ),
    "appLockOn": MessageLookupByLibrary.simpleMessage("Вкл."),
    "appLockSignOut": MessageLookupByLibrary.simpleMessage("Выйти"),
    "appLockSignOutFailed": MessageLookupByLibrary.simpleMessage(
      "Не удалось выйти. Попробуйте ещё раз.",
    ),
    "appLockStorageError": MessageLookupByLibrary.simpleMessage(
      "Не удалось сохранить PIN на этом телефоне.",
    ),
    "appLockSubtitle": MessageLookupByLibrary.simpleMessage(
      "Спрашивать PIN при открытии Safini",
    ),
    "appLockWrongPin": MessageLookupByLibrary.simpleMessage("Неверный PIN"),
    "appName": MessageLookupByLibrary.simpleMessage("SAFINI"),
    "appRuleChildChanged": MessageLookupByLibrary.simpleMessage(
      "Выбран другой ребёнок. Закройте правило и откройте его снова.",
    ),
    "appTimeItem": m4,
    "appTimeMinutes": m5,
    "appTimeTab": MessageLookupByLibrary.simpleMessage("Приложения"),
    "approve": MessageLookupByLibrary.simpleMessage("Одобрить"),
    "approvePayCoins": m6,
    "approvedBy": m7,
    "approvedLabel": MessageLookupByLibrary.simpleMessage("Одобрено"),
    "approvedTaskConflict": MessageLookupByLibrary.simpleMessage(
      "Одобренные задания нельзя изменить или удалить.",
    ),
    "approvedWhen": m8,
    "apps": MessageLookupByLibrary.simpleMessage("Приложения"),
    "arabic": MessageLookupByLibrary.simpleMessage("Арабский"),
    "askForPrize": MessageLookupByLibrary.simpleMessage("Попросить"),
    "askForSomethingNew": MessageLookupByLibrary.simpleMessage(
      "Попроси что-то новое - родитель добавит это в магазин.",
    ),
    "askForThis": MessageLookupByLibrary.simpleMessage("Открыть"),
    "askParentToDeleteAccount": MessageLookupByLibrary.simpleMessage(
      "Удалить аккаунт можно через родителя.",
    ),
    "askToRedo": MessageLookupByLibrary.simpleMessage("Переделать"),
    "askedToRedoBy": m9,
    "askedToRedoLabel": MessageLookupByLibrary.simpleMessage("На переделку"),
    "avatarItem": MessageLookupByLibrary.simpleMessage("Предмет аватара"),
    "avatarItemsTab": MessageLookupByLibrary.simpleMessage("Предметы"),
    "avatarTabAccessories": MessageLookupByLibrary.simpleMessage("Аксессуары"),
    "avatarTabCharacters": MessageLookupByLibrary.simpleMessage("Персонажи"),
    "avatarTabHead": MessageLookupByLibrary.simpleMessage("Голова"),
    "avatarTabVehicles": MessageLookupByLibrary.simpleMessage("Транспорт"),
    "averagePerDay": m10,
    "backToSignIn": MessageLookupByLibrary.simpleMessage("Вернуться ко входу"),
    "badgeCoins": m11,
    "badgeTasksDone": m12,
    "badges": MessageLookupByLibrary.simpleMessage("Значки"),
    "blockCompletely": MessageLookupByLibrary.simpleMessage(
      "Заблокировать полностью",
    ),
    "blockSegment": MessageLookupByLibrary.simpleMessage("Блокировка"),
    "bothParentsSee": MessageLookupByLibrary.simpleMessage(
      "Все приглашённые взрослые видят одни и те же задания и могут их одобрять.",
    ),
    "budgetCardHint": MessageLookupByLibrary.simpleMessage(
      "На все приложения с лимитом вместе",
    ),
    "budgetCardTitle": MessageLookupByLibrary.simpleMessage("Время в день"),
    "budgetEnabled": MessageLookupByLibrary.simpleMessage("Включён"),
    "budgetExplanation": MessageLookupByLibrary.simpleMessage(
      "Когда общий лимит закончится, приложения под управлением Safini будут заблокированы. Отдельные лимиты приложений тоже действуют. Телефон, Сообщения и приложения без правил Safini останутся доступны.",
    ),
    "budgetMinutesError": MessageLookupByLibrary.simpleMessage(
      "Введите целое число от 0 до 1440.",
    ),
    "budgetMinutesHint": MessageLookupByLibrary.simpleMessage(
      "0 минут блокирует приложения под управлением Safini.",
    ),
    "budgetNoFreeTime": MessageLookupByLibrary.simpleMessage(
      "Нет бесплатного времени",
    ),
    "budgetOffExplanation": MessageLookupByLibrary.simpleMessage(
      "Действуют только лимиты отдельных приложений. Использованное сегодня время сохраняется.",
    ),
    "budgetPaused": MessageLookupByLibrary.simpleMessage(
      "Приложения заблокированы до обновления дневного лимита.",
    ),
    "budgetPausedUntil": m13,
    "budgetRemaining": MessageLookupByLibrary.simpleMessage("Осталось"),
    "budgetResetAt": m14,
    "budgetScope": MessageLookupByLibrary.simpleMessage(
      "Для приложений под управлением Safini",
    ),
    "budgetUnavailable": MessageLookupByLibrary.simpleMessage(
      "Данные об общем лимите недоступны. Потяните вниз, чтобы обновить.",
    ),
    "budgetUsageUnknown": MessageLookupByLibrary.simpleMessage(
      "Отчёты об использовании для iPhone скоро появятся.",
    ),
    "budgetUsedToday": MessageLookupByLibrary.simpleMessage(
      "Использовано сегодня",
    ),
    "buyIt": MessageLookupByLibrary.simpleMessage("Купить!"),
    "buyMoreTime": MessageLookupByLibrary.simpleMessage("Купить ещё время"),
    "buysLabel": MessageLookupByLibrary.simpleMessage("Даёт"),
    "canBuyExtraTime": MessageLookupByLibrary.simpleMessage(
      "Можно купить время",
    ),
    "canBuyExtraTimeHint": MessageLookupByLibrary.simpleMessage(
      "Если выключено, дневной лимит окончательный",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Отмена"),
    "catAll": MessageLookupByLibrary.simpleMessage("Все"),
    "catFitness": MessageLookupByLibrary.simpleMessage("Спорт"),
    "catHealth": MessageLookupByLibrary.simpleMessage("Здоровье"),
    "catHome": MessageLookupByLibrary.simpleMessage("Дом"),
    "catLearn": MessageLookupByLibrary.simpleMessage("Учёба"),
    "catLogic": MessageLookupByLibrary.simpleMessage("Логика"),
    "catOther": MessageLookupByLibrary.simpleMessage("Другое"),
    "catOutdoor": MessageLookupByLibrary.simpleMessage("Улица"),
    "catSchool": MessageLookupByLibrary.simpleMessage("Школа"),
    "categoryAll": MessageLookupByLibrary.simpleMessage("Все"),
    "categoryFitness": MessageLookupByLibrary.simpleMessage("Спорт"),
    "categoryLearn": MessageLookupByLibrary.simpleMessage("Учеба"),
    "categoryLogic": MessageLookupByLibrary.simpleMessage("Логика"),
    "changeAvatar": MessageLookupByLibrary.simpleMessage("Сменить аватар"),
    "changeLanguage": MessageLookupByLibrary.simpleMessage("Сменить язык"),
    "changeOutfit": MessageLookupByLibrary.simpleMessage(
      "Сменить одежду, прическу и др.",
    ),
    "childCodeSub": MessageLookupByLibrary.simpleMessage(
      "Он на их телефоне в Safini",
    ),
    "childCodeTitle": MessageLookupByLibrary.simpleMessage(
      "Введи код от родителей",
    ),
    "childInviteCodeTitle": MessageLookupByLibrary.simpleMessage(
      "Код приглашения ребенка",
    ),
    "childProgressTitle": m15,
    "childTasksSubtitle": m16,
    "childUpdatedSuccess": MessageLookupByLibrary.simpleMessage(
      "Профиль ребёнка обновлён.",
    ),
    "chooseFromLibrary": MessageLookupByLibrary.simpleMessage(
      "Выбрать из галереи",
    ),
    "chooseTaskBody": MessageLookupByLibrary.simpleMessage(
      "Выберите готовое задание или создайте своё.",
    ),
    "chooseTaskTitle": MessageLookupByLibrary.simpleMessage("Создать задание"),
    "chooseYourRole": MessageLookupByLibrary.simpleMessage("Выберите роль"),
    "cleanTheRoom": MessageLookupByLibrary.simpleMessage("Убраться в комнате"),
    "close": MessageLookupByLibrary.simpleMessage("Закрыть"),
    "closedModeAccept": MessageLookupByLibrary.simpleMessage("Принять"),
    "closedModeAllow": MessageLookupByLibrary.simpleMessage("Можно"),
    "closedModeAllowedNote": m17,
    "closedModeAllowedTitle": m18,
    "closedModeAlways": m19,
    "closedModeAlwaysOpen": MessageLookupByLibrary.simpleMessage(
      "Всегда открыто",
    ),
    "closedModeAnswers": MessageLookupByLibrary.simpleMessage(
      "Разрешённые приложения",
    ),
    "closedModeAppCount": m20,
    "closedModeAskedAgo": m21,
    "closedModeAskedNow": m22,
    "closedModeAsksFor": m23,
    "closedModeAsksSection": m24,
    "closedModeAsksTitle": MessageLookupByLibrary.simpleMessage("Ждёт ответа"),
    "closedModeBlock": MessageLookupByLibrary.simpleMessage("Закрыто"),
    "closedModeChangeLater": MessageLookupByLibrary.simpleMessage(
      "Это можно поменять в любой момент в «Лимитах».",
    ),
    "closedModeChildMessage": MessageLookupByLibrary.simpleMessage(
      "«С завтрашнего дня игры и приложения только по договорённости с нами. Если что-то нужно, нажми „Попросить“.»",
    ),
    "closedModeChoiceTitle": m25,
    "closedModeClosedBody": m26,
    "closedModeClosedTitle": MessageLookupByLibrary.simpleMessage(
      "По разрешению",
    ),
    "closedModeDone": MessageLookupByLibrary.simpleMessage("Готово"),
    "closedModeEssentialsNote": MessageLookupByLibrary.simpleMessage(
      "Цветные остаются открытыми. Нажмите, чтобы закрыть. Звонки и сообщения работают всегда.",
    ),
    "closedModeEssentialsTitle": MessageLookupByLibrary.simpleMessage(
      "Что оставить открытым?",
    ),
    "closedModeFallbackNote": m27,
    "closedModeFallbackOff": MessageLookupByLibrary.simpleMessage(
      "Ждёт вашего ответа",
    ),
    "closedModeFallbackOn": m28,
    "closedModeFallbackShort": m29,
    "closedModeFallbackTitle": m30,
    "closedModeFilterAll": MessageLookupByLibrary.simpleMessage("Все"),
    "closedModeFilterLimit": MessageLookupByLibrary.simpleMessage("Лимит"),
    "closedModeFiniGames": MessageLookupByLibrary.simpleMessage(
      "Игры: 1 ч в день на все вместе",
    ),
    "closedModeFiniSuggests": MessageLookupByLibrary.simpleMessage(
      "Fini предлагает",
    ),
    "closedModeForToday": MessageLookupByLibrary.simpleMessage("Весь день"),
    "closedModeGotIt": MessageLookupByLibrary.simpleMessage("Понятно"),
    "closedModeNewBadge": MessageLookupByLibrary.simpleMessage("Новое"),
    "closedModeNewBody": m31,
    "closedModeNewPoints": MessageLookupByLibrary.simpleMessage(
      "Звонки и мессенджеры всегда открыты\nРазберёте приложения за 2 минуты\nМожно выключить в любой момент",
    ),
    "closedModeNext": MessageLookupByLibrary.simpleMessage("Дальше"),
    "closedModeNo": MessageLookupByLibrary.simpleMessage("Нет"),
    "closedModeNotNow": MessageLookupByLibrary.simpleMessage("Не сейчас"),
    "closedModeOff": MessageLookupByLibrary.simpleMessage("Выключено"),
    "closedModeOnRequest": MessageLookupByLibrary.simpleMessage("По запросу"),
    "closedModeOnSince": m32,
    "closedModeOpenBody": MessageLookupByLibrary.simpleMessage(
      "Приложения работают, а игры и соцсети получают дневной лимит.",
    ),
    "closedModeOpenTitle": MessageLookupByLibrary.simpleMessage(
      "Всё открыто, Fini ограничит",
    ),
    "closedModeOtherApps": MessageLookupByLibrary.simpleMessage(
      "Другие приложения",
    ),
    "closedModePerDay": m33,
    "closedModeRecommended": MessageLookupByLibrary.simpleMessage(
      "Рекомендуем до 12 лет",
    ),
    "closedModeSave": MessageLookupByLibrary.simpleMessage("Сохранить"),
    "closedModeSaveFailed": MessageLookupByLibrary.simpleMessage(
      "Не удалось сохранить. Проверьте интернет и попробуйте снова.",
    ),
    "closedModeStartsBody": m34,
    "closedModeStartsTitle": MessageLookupByLibrary.simpleMessage(
      "Начнём с завтрашнего дня",
    ),
    "closedModeStepOf": m35,
    "closedModeSubtitle": MessageLookupByLibrary.simpleMessage(
      "Нужное открыто, остальное по просьбе",
    ),
    "closedModeTileAllowed": MessageLookupByLibrary.simpleMessage("разрешены"),
    "closedModeTileNoAnswer": MessageLookupByLibrary.simpleMessage(
      "без ответа",
    ),
    "closedModeTileOpen": MessageLookupByLibrary.simpleMessage("открыты"),
    "closedModeTry": MessageLookupByLibrary.simpleMessage("Попробовать"),
    "closedModeTurnOff": MessageLookupByLibrary.simpleMessage("Выключить"),
    "closedModeTurnOffAsk": m36,
    "closedModeUpdateChild": m37,
    "closedModeUsuallyNeeded": MessageLookupByLibrary.simpleMessage(
      "Обычно нужны",
    ),
    "closedModeWeekEmpty": MessageLookupByLibrary.simpleMessage(
      "Пока ничего не использовалось. Разобрать приложения можно позже в «Лимитах».",
    ),
    "closedModeWeekTime": m38,
    "closedModeWeekTitle": m39,
    "closedModeWeekWasLimit": m40,
    "closedModeWeekWasPaused": MessageLookupByLibrary.simpleMessage(
      "Сейчас на паузе",
    ),
    "codeCopied": MessageLookupByLibrary.simpleMessage("Код скопирован"),
    "codeIsReady": m41,
    "coinCount": m42,
    "coinCountShort": m43,
    "coins": MessageLookupByLibrary.simpleMessage("Монеты"),
    "coinsCount": m44,
    "coinsPaidAfterApproval": MessageLookupByLibrary.simpleMessage(
      "Монеты начисляются только после вашего одобрения. Повторяющиеся задания появятся снова на следующий день.",
    ),
    "coinsReward": m45,
    "coinsText": MessageLookupByLibrary.simpleMessage("Монеты"),
    "comingSoon": MessageLookupByLibrary.simpleMessage("Скоро будет!"),
    "comingSoonSubtitle": MessageLookupByLibrary.simpleMessage(
      "Мы добавляем больше интересного. Загляни позже!",
    ),
    "completeDailyQuests": MessageLookupByLibrary.simpleMessage(
      "Выполняйте ежедневные квесты, чтобы заработать больше монет!",
    ),
    "completed": MessageLookupByLibrary.simpleMessage("Выполнено"),
    "continueAction": MessageLookupByLibrary.simpleMessage("Продолжить"),
    "copy": MessageLookupByLibrary.simpleMessage("Копировать"),
    "copyCode": MessageLookupByLibrary.simpleMessage("Скопировать код"),
    "costsLabel": MessageLookupByLibrary.simpleMessage("Стоит"),
    "createAnInviteCode": MessageLookupByLibrary.simpleMessage(
      "Создать код приглашения",
    ),
    "createChildButton": MessageLookupByLibrary.simpleMessage(
      "Создать ребёнка",
    ),
    "createChildInviteCode": MessageLookupByLibrary.simpleMessage(
      "Создать код для ребенка",
    ),
    "createChildProfileSubtitle": MessageLookupByLibrary.simpleMessage(
      "Заполните данные ниже, чтобы добавить ребёнка в семью.",
    ),
    "createChildProfileTitle": MessageLookupByLibrary.simpleMessage(
      "Создать профиль ребёнка",
    ),
    "createFamilyAction": MessageLookupByLibrary.simpleMessage("Создать семью"),
    "createFamilySubtitle": MessageLookupByLibrary.simpleMessage(
      "Создайте пространство семьи и пригласите остальных",
    ),
    "createOrJoinFamily": MessageLookupByLibrary.simpleMessage(
      "Создайте семью или присоединитесь по коду.",
    ),
    "createParentInviteCode": MessageLookupByLibrary.simpleMessage(
      "Создать код для родителя",
    ),
    "createTaskAddButton": MessageLookupByLibrary.simpleMessage(
      "Добавить задание",
    ),
    "createTaskCategoryDailyChore": MessageLookupByLibrary.simpleMessage(
      "Дело по дому",
    ),
    "createTaskCategoryEducational": MessageLookupByLibrary.simpleMessage(
      "Обучение",
    ),
    "createTaskCategoryHobby": MessageLookupByLibrary.simpleMessage("Хобби"),
    "createTaskCategoryOther": MessageLookupByLibrary.simpleMessage("Другое"),
    "createTaskCategoryTitle": MessageLookupByLibrary.simpleMessage(
      "Категория",
    ),
    "createTaskNameHint": MessageLookupByLibrary.simpleMessage(
      "напр. Убраться в комнате",
    ),
    "createTaskNameLabel": MessageLookupByLibrary.simpleMessage("Название"),
    "createTaskPickEmojiLabel": MessageLookupByLibrary.simpleMessage(
      "Выберите эмодзи",
    ),
    "createTaskRewardLabel": MessageLookupByLibrary.simpleMessage(
      "Награда (Монеты времени)",
    ),
    "createTaskSaveButton": MessageLookupByLibrary.simpleMessage("Сохранить"),
    "createTaskSheetTitle": MessageLookupByLibrary.simpleMessage(
      "Новое задание",
    ),
    "customizeAvatar": MessageLookupByLibrary.simpleMessage("Настроить аватар"),
    "dailyAllowanceFor": m46,
    "dailyChore": MessageLookupByLibrary.simpleMessage("Ежедневное дело"),
    "dailyLimit": MessageLookupByLibrary.simpleMessage("Дневной лимит"),
    "dailyLimitAppRuleMeaning": MessageLookupByLibrary.simpleMessage(
      "Собственный лимит приложения может заблокировать его раньше.",
    ),
    "dailyLimitAvailableMeaning": MessageLookupByLibrary.simpleMessage(
      "Телефон, Сообщения и приложения без правил Safini остаются доступны.",
    ),
    "dailyLimitSharedMeaning": MessageLookupByLibrary.simpleMessage(
      "Один общий лимит действует для всех приложений под управлением Safini.",
    ),
    "dailyLimitValue": m47,
    "dateToday": MessageLookupByLibrary.simpleMessage("Сегодня"),
    "dateTomorrow": MessageLookupByLibrary.simpleMessage("Завтра"),
    "dateYesterday": MessageLookupByLibrary.simpleMessage("Вчера"),
    "dayStreak": MessageLookupByLibrary.simpleMessage("Дней подряд"),
    "deleteAccount": MessageLookupByLibrary.simpleMessage("Удалить аккаунт"),
    "deleteAccountConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "Удалить аккаунт?",
    ),
    "deleteAccountFailed": MessageLookupByLibrary.simpleMessage(
      "Сессия недействительна. Войдите снова, прежде чем удалять аккаунт.",
    ),
    "deleteAccountParentConfirmBody": MessageLookupByLibrary.simpleMessage(
      "Ваш аккаунт и персональные данные будут удалены навсегда. Если вы единственный родитель, семья и вся активность детей также будут удалены. Это действие нельзя отменить.",
    ),
    "deleteAccountRetry": MessageLookupByLibrary.simpleMessage(
      "Удаление аккаунта временно недоступно. Попробуйте ещё раз.",
    ),
    "deleteTaskBody": MessageLookupByLibrary.simpleMessage(
      "Это нельзя отменить.",
    ),
    "deleteTaskButton": MessageLookupByLibrary.simpleMessage("Удалить"),
    "deleteTaskTitle": MessageLookupByLibrary.simpleMessage("Удалить задание?"),
    "deletingAccount": MessageLookupByLibrary.simpleMessage("Удаляем аккаунт…"),
    "detailsFieldLabel": MessageLookupByLibrary.simpleMessage("Детали"),
    "detailsSection": MessageLookupByLibrary.simpleMessage("Данные"),
    "displayNameFallback": MessageLookupByLibrary.simpleMessage("Родитель"),
    "doHomework": MessageLookupByLibrary.simpleMessage("Сделать уроки"),
    "doThisNext": MessageLookupByLibrary.simpleMessage("Следующее"),
    "doneAction": MessageLookupByLibrary.simpleMessage("Готово"),
    "doneTaskSheetTitle": MessageLookupByLibrary.simpleMessage(
      "Выполненное задание",
    ),
    "doneToday": MessageLookupByLibrary.simpleMessage("Сделано"),
    "earnMoreCoins": MessageLookupByLibrary.simpleMessage(
      "Заработать больше монет",
    ),
    "earnedToday": MessageLookupByLibrary.simpleMessage("Заработано"),
    "edit": MessageLookupByLibrary.simpleMessage("Изменить"),
    "editChild": MessageLookupByLibrary.simpleMessage("Редактировать ребенка"),
    "editMyProfile": MessageLookupByLibrary.simpleMessage(
      "Изменить мой профиль",
    ),
    "editName": m48,
    "editPrize": MessageLookupByLibrary.simpleMessage("Изменить подарок"),
    "editProfile": MessageLookupByLibrary.simpleMessage(
      "Редактировать профиль",
    ),
    "editProfileSubtitle": MessageLookupByLibrary.simpleMessage(
      "Обновите данные ребёнка ниже.",
    ),
    "editTaskSheetTitle": MessageLookupByLibrary.simpleMessage(
      "Изменить задание",
    ),
    "educational": MessageLookupByLibrary.simpleMessage("Образование"),
    "emailHint": MessageLookupByLibrary.simpleMessage("imya@primer.ru"),
    "emailLabel": MessageLookupByLibrary.simpleMessage("Эл. почта"),
    "emailRequired": MessageLookupByLibrary.simpleMessage(
      "Введите корректный email",
    ),
    "emailSignInDescription": MessageLookupByLibrary.simpleMessage(
      "Введите email и пароль существующего аккаунта Safini.",
    ),
    "emailSignInTitle": MessageLookupByLibrary.simpleMessage("Вход по email"),
    "emptyActiveBody": MessageLookupByLibrary.simpleMessage(
      "Добавьте кнопкой ниже.",
    ),
    "emptyDoneBody": MessageLookupByLibrary.simpleMessage(
      "Одобренные задания появятся здесь.",
    ),
    "emptyNoActiveTasks": MessageLookupByLibrary.simpleMessage(
      "Нет активных заданий",
    ),
    "emptyNothingPaidYet": MessageLookupByLibrary.simpleMessage(
      "Пока ничего не оплачено",
    ),
    "emptyNothingToReview": MessageLookupByLibrary.simpleMessage(
      "Нечего проверять",
    ),
    "emptyReviewBody": MessageLookupByLibrary.simpleMessage(
      "Новые заявки появятся здесь.",
    ),
    "enforcementActive": MessageLookupByLibrary.simpleMessage(
      "Лимиты приложений работают",
    ),
    "enforcementAttention": MessageLookupByLibrary.simpleMessage(
      "Лимиты требуют внимания на телефоне ребёнка.",
    ),
    "enforcementNotConfigured": MessageLookupByLibrary.simpleMessage(
      "Настройте лимиты на телефоне ребёнка.",
    ),
    "enforcementOffline": MessageLookupByLibrary.simpleMessage(
      "Устройство ребёнка не в сети или перестало отправлять данные. Проверьте телефон.",
    ),
    "enforcementSignedOut": MessageLookupByLibrary.simpleMessage(
      "Ребёнок вышел из Safini на своём телефоне. Лимиты приложений не работают, пока он снова не войдёт.",
    ),
    "enforcementUnknown": MessageLookupByLibrary.simpleMessage(
      "Не удалось проверить защиту. Нажмите, чтобы повторить.",
    ),
    "english": MessageLookupByLibrary.simpleMessage("Английский"),
    "equipped": MessageLookupByLibrary.simpleMessage("НАДЕТО"),
    "everyAppSetUp": MessageLookupByLibrary.simpleMessage(
      "Все приложения уже настроены",
    ),
    "everythingIsWithParent": MessageLookupByLibrary.simpleMessage(
      "Всё у родителя",
    ),
    "everythingSent": MessageLookupByLibrary.simpleMessage("Всё отправлено"),
    "expiresLabel": m49,
    "expiresTonight": MessageLookupByLibrary.simpleMessage(
      "Используй сегодня, в полночь сгорит.",
    ),
    "extraAccessory": MessageLookupByLibrary.simpleMessage("Аксессуар"),
    "extraBackpack": MessageLookupByLibrary.simpleMessage("Рюкзак"),
    "extraHair": MessageLookupByLibrary.simpleMessage("Причёска"),
    "extraHead": MessageLookupByLibrary.simpleMessage("Голова"),
    "extraOutfit": MessageLookupByLibrary.simpleMessage("Одежда"),
    "extraVehicle": MessageLookupByLibrary.simpleMessage("Транспорт"),
    "extrasFootnote": MessageLookupByLibrary.simpleMessage(
      "Дополнения покупаются один раз. На задания это не влияет.",
    ),
    "extrasSection": MessageLookupByLibrary.simpleMessage("Дополнения"),
    "faceSection": MessageLookupByLibrary.simpleMessage("Лицо"),
    "family": MessageLookupByLibrary.simpleMessage("Семья"),
    "familyAdmin": MessageLookupByLibrary.simpleMessage("Админ семьи"),
    "familyDecisionSubtitle": MessageLookupByLibrary.simpleMessage(
      "Создайте семейное пространство и пригласите детей зарабатывать экранное время.",
    ),
    "familyLabel": MessageLookupByLibrary.simpleMessage("Семья"),
    "finiActAlone": MessageLookupByLibrary.simpleMessage("Fini действует сам"),
    "finiActAloneSub": MessageLookupByLibrary.simpleMessage(
      "Если выключить, Fini будет спрашивать вас о каждом шаге",
    ),
    "finiActivity": MessageLookupByLibrary.simpleMessage("Активность"),
    "finiActivityEmpty": MessageLookupByLibrary.simpleMessage(
      "Пока пусто. Здесь появятся действия Fini с кнопкой «Отменить».",
    ),
    "finiActivitySub": m50,
    "finiAddGoal": MessageLookupByLibrary.simpleMessage("Добавить цель"),
    "finiAddGoalFor": m51,
    "finiAllSet": MessageLookupByLibrary.simpleMessage(
      "Готово! Отличное начало.",
    ),
    "finiAllowApp": m52,
    "finiAlwaysAsks": MessageLookupByLibrary.simpleMessage(
      "Всегда спрашивает вас",
    ),
    "finiAppCantSort": m53,
    "finiAppCategoryEducation": MessageLookupByLibrary.simpleMessage("Учёба"),
    "finiAppCategoryGames": MessageLookupByLibrary.simpleMessage("Игры"),
    "finiAppCategoryOther": MessageLookupByLibrary.simpleMessage("Без лимита"),
    "finiAppCategoryShortVideo": MessageLookupByLibrary.simpleMessage(
      "Короткие видео",
    ),
    "finiAppCategorySocial": MessageLookupByLibrary.simpleMessage("Соцсети"),
    "finiAppCategoryVideo": MessageLookupByLibrary.simpleMessage("Видео"),
    "finiAppSortedBlocked": MessageLookupByLibrary.simpleMessage(
      "Это время сейчас закрыто, значит и приложение тоже.",
    ),
    "finiAppSortedShares": m54,
    "finiApprove": MessageLookupByLibrary.simpleMessage("Одобрить"),
    "finiAskApprove": MessageLookupByLibrary.simpleMessage("Одобрить задание?"),
    "finiAskCoins": MessageLookupByLibrary.simpleMessage(
      "Монеты сверх награды за задание",
    ),
    "finiAskGeneric": MessageLookupByLibrary.simpleMessage(
      "У Fini есть предложение",
    ),
    "finiAskGrant": m55,
    "finiAskLimit": m56,
    "finiAskRaise": MessageLookupByLibrary.simpleMessage(
      "Повышение любого лимита",
    ),
    "finiAskRaiseLimit": m57,
    "finiAskReason": m58,
    "finiAskReject": MessageLookupByLibrary.simpleMessage("Отказ по заданию"),
    "finiAskSortApp": m59,
    "finiAskSortedApp": m60,
    "finiAskUnblock": MessageLookupByLibrary.simpleMessage(
      "Разблокировка приложения",
    ),
    "finiDayEarlier": MessageLookupByLibrary.simpleMessage("Ранее"),
    "finiDayToday": MessageLookupByLibrary.simpleMessage("Сегодня"),
    "finiDidAllowApp": m61,
    "finiDidApprove": MessageLookupByLibrary.simpleMessage("Задание одобрено"),
    "finiDidBlock": m62,
    "finiDidGoal": MessageLookupByLibrary.simpleMessage("Подготовлена цель"),
    "finiDidGrant": m63,
    "finiDidLimit": m64,
    "finiDidMessage": m65,
    "finiDidMoveApp": m66,
    "finiDidReject": MessageLookupByLibrary.simpleMessage("Задание возвращено"),
    "finiDidSortApp": m67,
    "finiDidTasks": MessageLookupByLibrary.simpleMessage("Предложены задания"),
    "finiDidUnblock": m68,
    "finiDone": MessageLookupByLibrary.simpleMessage("Готово"),
    "finiGive": m69,
    "finiGoalsHeader": MessageLookupByLibrary.simpleMessage("Цели"),
    "finiIosNote": MessageLookupByLibrary.simpleMessage(
      "Лимиты работают; пошаговые планы пока только на Android.",
    ),
    "finiIosSoonBody": MessageLookupByLibrary.simpleMessage(
      "Недельных планов с Fini на iPhone пока нет. А дневные лимиты приложений и задания уже работают.",
    ),
    "finiIosSoonTitle": MessageLookupByLibrary.simpleMessage(
      "Fini скоро появится в детском режиме на iPhone",
    ),
    "finiKeepWithPro": MessageLookupByLibrary.simpleMessage(
      "Продолжить с Fini Pro",
    ),
    "finiNeedsProBody": MessageLookupByLibrary.simpleMessage(
      "Лимиты и задания уже работают. Начните пробный период, и Fini будет снижать лимиты каждый понедельник.",
    ),
    "finiNeedsProTitle": MessageLookupByLibrary.simpleMessage(
      "Fini ведёт план с Safini Pro",
    ),
    "finiNeedsYou": MessageLookupByLibrary.simpleMessage("Нужно ваше решение"),
    "finiNeverNames": MessageLookupByLibrary.simpleMessage(
      "Без имени и фото ребёнка",
    ),
    "finiNewApp": MessageLookupByLibrary.simpleMessage("Новое приложение"),
    "finiNextAppLock": MessageLookupByLibrary.simpleMessage(
      "Поставьте PIN, чтобы Safini открывали только вы.",
    ),
    "finiNextChild": MessageLookupByLibrary.simpleMessage(
      "Сначала добавим ребёнка.",
    ),
    "finiNextLimit": MessageLookupByLibrary.simpleMessage(
      "Сколько экранного времени в день достаточно?",
    ),
    "finiNextPhone": m70,
    "finiNextPrize": MessageLookupByLibrary.simpleMessage(
      "Добавьте подарок, ради которого стоит копить.",
    ),
    "finiNextTask": MessageLookupByLibrary.simpleMessage(
      "Добавьте первое задание. За задания дают монеты.",
    ),
    "finiNoChild": MessageLookupByLibrary.simpleMessage(
      "Добавьте ребёнка, чтобы познакомиться с Fini.",
    ),
    "finiNotAGame": MessageLookupByLibrary.simpleMessage("Это не игра"),
    "finiNotConnected": m71,
    "finiNotInCategory": m72,
    "finiNotNow": MessageLookupByLibrary.simpleMessage("Не сейчас"),
    "finiNotToday": MessageLookupByLibrary.simpleMessage("Не сегодня"),
    "finiOnItsOwn": MessageLookupByLibrary.simpleMessage("Сам"),
    "finiPauseFor": m73,
    "finiPauseNote": MessageLookupByLibrary.simpleMessage(
      "Пауза оставляет все правила как есть.",
    ),
    "finiPausedBody": MessageLookupByLibrary.simpleMessage(
      "Бесплатный период закончился. Все лимиты остаются как есть.",
    ),
    "finiPausedTitle": MessageLookupByLibrary.simpleMessage(
      "Fini отдыхает. Ваши правила работают.",
    ),
    "finiPickGoal": MessageLookupByLibrary.simpleMessage("Выберите цель"),
    "finiPromise": MessageLookupByLibrary.simpleMessage(
      "Без вашего согласия лимит не ослаблю.",
    ),
    "finiReportOverline": MessageLookupByLibrary.simpleMessage(
      "Отчёт за неделю",
    ),
    "finiReportTitle": m74,
    "finiResultAccepted": MessageLookupByLibrary.simpleMessage("Вы одобрили"),
    "finiResultDismissed": MessageLookupByLibrary.simpleMessage("Вы отказали"),
    "finiResultRefused": MessageLookupByLibrary.simpleMessage(
      "Не разрешено, не выполнено",
    ),
    "finiResultUndone": MessageLookupByLibrary.simpleMessage("Отменено"),
    "finiResumeFor": m75,
    "finiRuleLower": MessageLookupByLibrary.simpleMessage(
      "Понемногу снижать лимит",
    ),
    "finiRuleLowerSub": MessageLookupByLibrary.simpleMessage(
      "Каждый понедельник, как в плане",
    ),
    "finiRulePhoto": MessageLookupByLibrary.simpleMessage(
      "Проверять фото заданий",
    ),
    "finiRulePhotoSub": MessageLookupByLibrary.simpleMessage(
      "Чёткое фото одобрит сам, иначе спросит вас",
    ),
    "finiRuleSort": MessageLookupByLibrary.simpleMessage(
      "Сортировать новые приложения",
    ),
    "finiRuleSortSub": MessageLookupByLibrary.simpleMessage(
      "Новая игра сразу попадёт под лимит игр",
    ),
    "finiRuleTime": MessageLookupByLibrary.simpleMessage(
      "Дарить бонусное время",
    ),
    "finiRuleTimeSub": m76,
    "finiRuleUsage": MessageLookupByLibrary.simpleMessage(
      "Сам проверять задания в приложениях",
    ),
    "finiRuleUsageSub": MessageLookupByLibrary.simpleMessage(
      "10 минут в Duolingo, и монеты придут сами",
    ),
    "finiStatusNoGoals": m77,
    "finiStatusOnTrack": m78,
    "finiStatusPaused": m79,
    "finiStatusPending": m80,
    "finiStatusSuggest": m81,
    "finiSwitchesOn": m82,
    "finiThingsToday": m83,
    "finiTrialPill": m84,
    "finiTryPro": MessageLookupByLibrary.simpleMessage(
      "Попробовать Safini Pro бесплатно",
    ),
    "finiUndo": MessageLookupByLibrary.simpleMessage("Отменить"),
    "finiUsageProof": m85,
    "finiWhatItCanDo": MessageLookupByLibrary.simpleMessage("Что умеет Fini"),
    "finiWhatItLookedAt": MessageLookupByLibrary.simpleMessage(
      "На что смотрел Fini",
    ),
    "finiWhyAdmin": MessageLookupByLibrary.simpleMessage(
      "Так Safini не удалить. Если его выключат, родители узнают.",
    ),
    "finiWhyAutostart": MessageLookupByLibrary.simpleMessage(
      "Телефон сам закрывает приложения. Автозапуск даёт Safini вернуться.",
    ),
    "finiWhyBackgroundLocation": MessageLookupByLibrary.simpleMessage(
      "Safini получает геолокацию в фоне, даже когда закрыт или не используется, чтобы родитель всегда видел, где ты.",
    ),
    "finiWhyBattery": MessageLookupByLibrary.simpleMessage(
      "Телефон усыпляет приложения. Без этого лимиты перестанут работать.",
    ),
    "finiWhyLocation": MessageLookupByLibrary.simpleMessage(
      "Safini собирает геолокацию этого телефона и передаёт её родителю. Так родитель видит, где ты, даже когда Safini закрыт или не используется.",
    ),
    "finiWhyLocationOn": MessageLookupByLibrary.simpleMessage(
      "На телефоне выключена геолокация, и родитель не видит, где ты.",
    ),
    "finiWhyOverlay": MessageLookupByLibrary.simpleMessage(
      "Так я смогу поставить приложение на паузу, когда время выйдет.",
    ),
    "finiWhyUsage": MessageLookupByLibrary.simpleMessage(
      "Так я вижу, какое приложение открыто, и считаю время.",
    ),
    "footerText": MessageLookupByLibrary.simpleMessage(
      "Безопасное экранное время для умных детей",
    ),
    "free": MessageLookupByLibrary.simpleMessage("БЕСПЛАТНО"),
    "freeLimitApps": MessageLookupByLibrary.simpleMessage(
      "В бесплатном плане можно ограничить пять приложений на ребёнка. С Safini Pro можно ограничить все приложения.",
    ),
    "freeLimitChildren": MessageLookupByLibrary.simpleMessage(
      "В бесплатном плане один ребёнок. С Safini Pro можно добавить всех детей в семье.",
    ),
    "freeLimitParents": MessageLookupByLibrary.simpleMessage(
      "В бесплатном плане один родитель. С Safini Pro к семье может присоединиться второй родитель.",
    ),
    "freeLimitPlaces": MessageLookupByLibrary.simpleMessage(
      "В бесплатном плане одно место на ребёнка. С Safini Pro можно добавить до 10.",
    ),
    "freeLimitSeePro": MessageLookupByLibrary.simpleMessage(
      "Подробнее о Safini Pro",
    ),
    "freeLimitTasks": MessageLookupByLibrary.simpleMessage(
      "В бесплатном плане повторяются пять заданий на ребёнка. С Safini Pro повторять можно все задания.",
    ),
    "freeLimitTitle": MessageLookupByLibrary.simpleMessage(
      "Это предел бесплатного плана",
    ),
    "freeLimitWeb": MessageLookupByLibrary.simpleMessage(
      "Планы управляются в вашем аккаунте Safini.",
    ),
    "french": MessageLookupByLibrary.simpleMessage("Французский"),
    "fri": MessageLookupByLibrary.simpleMessage("ПТ"),
    "friends": MessageLookupByLibrary.simpleMessage("Друзья"),
    "friendsAdd": MessageLookupByLibrary.simpleMessage("Добавить друга"),
    "friendsAddHint": MessageLookupByLibrary.simpleMessage(
      "Введи 6-значный ID Safini.",
    ),
    "friendsAddTitle": MessageLookupByLibrary.simpleMessage("Добавить друга"),
    "friendsAlready": MessageLookupByLibrary.simpleMessage("Вы уже друзья."),
    "friendsCopied": MessageLookupByLibrary.simpleMessage("ID скопирован"),
    "friendsCopy": MessageLookupByLibrary.simpleMessage("Копировать"),
    "friendsEmptyBody": MessageLookupByLibrary.simpleMessage(
      "Попроси у друга его ID Safini и добавь его здесь.",
    ),
    "friendsEmptyTitle": MessageLookupByLibrary.simpleMessage(
      "Пока нет друзей",
    ),
    "friendsError": MessageLookupByLibrary.simpleMessage(
      "Не получилось загрузить друзей. Потяни вниз, чтобы повторить.",
    ),
    "friendsInvalid": MessageLookupByLibrary.simpleMessage("Введи все 6 цифр."),
    "friendsNotFound": MessageLookupByLibrary.simpleMessage("Такого ID нет."),
    "friendsPrizes": m86,
    "friendsRemove": MessageLookupByLibrary.simpleMessage("Удалить"),
    "friendsRemoveBody": MessageLookupByLibrary.simpleMessage(
      "Их можно добавить снова по ID.",
    ),
    "friendsRemoveTitle": m87,
    "friendsRowSubtitle": MessageLookupByLibrary.simpleMessage(
      "Смотри, как дела у друзей",
    ),
    "friendsSortLevel": MessageLookupByLibrary.simpleMessage("По уровню"),
    "friendsSortRecent": MessageLookupByLibrary.simpleMessage("Недавние"),
    "friendsTasksToday": m88,
    "friendsYourId": MessageLookupByLibrary.simpleMessage("Твой ID Safini"),
    "friendsYourIdHint": MessageLookupByLibrary.simpleMessage(
      "Друг вводит его, чтобы добавить тебя.",
    ),
    "friendsYourself": MessageLookupByLibrary.simpleMessage("Это твой ID."),
    "genderBoy": MessageLookupByLibrary.simpleMessage("Мальчик"),
    "genderGirl": MessageLookupByLibrary.simpleMessage("Девочка"),
    "genderOptional": MessageLookupByLibrary.simpleMessage(
      "Пол (необязательно)",
    ),
    "genericErrorRetry": MessageLookupByLibrary.simpleMessage(
      "Что-то пошло не так. Попробуйте ещё раз.",
    ),
    "german": MessageLookupByLibrary.simpleMessage("Немецкий"),
    "gettingStartedCount": m89,
    "gettingStartedHide": MessageLookupByLibrary.simpleMessage("Скрыть"),
    "gettingStartedTitle": MessageLookupByLibrary.simpleMessage("Первые шаги"),
    "giftApplied": MessageLookupByLibrary.simpleMessage(
      "Safini Pro включён. Пользуйтесь!",
    ),
    "giftBody": m90,
    "giftNoThanks": MessageLookupByLibrary.simpleMessage("Нет, спасибо"),
    "giftRemind": MessageLookupByLibrary.simpleMessage(
      "Напомним за 2 дня до конца",
    ),
    "giftRowAll": MessageLookupByLibrary.simpleMessage(
      "Все дети, все приложения",
    ),
    "giftRowAllSub": MessageLookupByLibrary.simpleMessage(
      "Без бесплатных лимитов, пока пробуете",
    ),
    "giftRowFree": MessageLookupByLibrary.simpleMessage("Платить не нужно"),
    "giftRowFreeSub": MessageLookupByLibrary.simpleMessage(
      "Без карты. Просто закончится, ничего не продлится",
    ),
    "giftRowPlan": MessageLookupByLibrary.simpleMessage(
      "Fini ведёт недельный план",
    ),
    "giftRowPlanSub": MessageLookupByLibrary.simpleMessage(
      "Задания, награды и экранное время настроит за вас",
    ),
    "giftTake": m91,
    "giftTitle": MessageLookupByLibrary.simpleMessage(
      "Подождите, у нас подарок",
    ),
    "goToMyFamily": MessageLookupByLibrary.simpleMessage("К моей семье"),
    "goToTasks": MessageLookupByLibrary.simpleMessage("Перейти к заданиям"),
    "goalADayTogether": MessageLookupByLibrary.simpleMessage(
      "в день, всё вместе",
    ),
    "goalAdded": MessageLookupByLibrary.simpleMessage("Добавлено"),
    "goalBedtime": MessageLookupByLibrary.simpleMessage("Отбой"),
    "goalDinner": MessageLookupByLibrary.simpleMessage("Ужин без экранов"),
    "goalFrom": MessageLookupByLibrary.simpleMessage("С"),
    "goalGames": MessageLookupByLibrary.simpleMessage("Меньше игр"),
    "goalGamesSub": MessageLookupByLibrary.simpleMessage(
      "Roblox, Minecraft, Brawl Stars…",
    ),
    "goalHomework": MessageLookupByLibrary.simpleMessage("Сначала уроки"),
    "goalHomeworkDetail": MessageLookupByLibrary.simpleMessage(
      "Игры закрыты, пока не одобрено учебное задание.",
    ),
    "goalHomeworkSub": MessageLookupByLibrary.simpleMessage(
      "Игры открываются после уроков",
    ),
    "goalJumpNote": MessageLookupByLibrary.simpleMessage(
      "Пропускает оставшиеся шаги. В первые дни возможны споры.",
    ),
    "goalJumpNow": m92,
    "goalLearning": MessageLookupByLibrary.simpleMessage("Учёба не считается"),
    "goalLearningDetail": MessageLookupByLibrary.simpleMessage(
      "Учебные приложения не считаются в лимит.",
    ),
    "goalLearningSub": MessageLookupByLibrary.simpleMessage(
      "Duolingo не считается",
    ),
    "goalMinutesADay": m93,
    "goalNoMoreThan": MessageLookupByLibrary.simpleMessage("Не больше"),
    "goalPlanAtTarget": m94,
    "goalPlanIphone": m95,
    "goalPlanNow": m96,
    "goalPlanStepping": m97,
    "goalPlanText": m98,
    "goalPlanWaitingPhone": m99,
    "goalPlanWatching": MessageLookupByLibrary.simpleMessage(
      "Сначала 3 дня наблюдаю, потом планирую шаги.",
    ),
    "goalPlanWatchingDays": m100,
    "goalPoolNote": MessageLookupByLibrary.simpleMessage(
      "Fini добавляет сюда приложения по мере знакомства с ними.",
    ),
    "goalRemove": MessageLookupByLibrary.simpleMessage("Удалить цель"),
    "goalRemoveNote": MessageLookupByLibrary.simpleMessage(
      "Уже заданные лимиты останутся.",
    ),
    "goalSchool": MessageLookupByLibrary.simpleMessage("Школьные часы"),
    "goalScreensOff": m101,
    "goalScrolling": MessageLookupByLibrary.simpleMessage("Меньше ленты"),
    "goalScrollingSub": MessageLookupByLibrary.simpleMessage(
      "TikTok, Shorts, Reels",
    ),
    "goalThePlan": MessageLookupByLibrary.simpleMessage("План"),
    "goalUntil": MessageLookupByLibrary.simpleMessage("До"),
    "goalVideo": MessageLookupByLibrary.simpleMessage("Меньше видео"),
    "goalVideoSub": MessageLookupByLibrary.simpleMessage(
      "YouTube, без Shorts · скоро",
    ),
    "goalWeekN": m102,
    "goalWeekNow": MessageLookupByLibrary.simpleMessage("сейчас"),
    "goalWeekendExtra": MessageLookupByLibrary.simpleMessage(
      "Больше в выходные",
    ),
    "goalWeekendExtraSub": MessageLookupByLibrary.simpleMessage(
      "+30 мин в субботу и воскресенье",
    ),
    "goalWindow": m103,
    "goalWindowDays": MessageLookupByLibrary.simpleMessage("Дни"),
    "goodAfternoon": MessageLookupByLibrary.simpleMessage("Добрый день"),
    "goodEvening": MessageLookupByLibrary.simpleMessage("Добрый вечер"),
    "goodMorning": MessageLookupByLibrary.simpleMessage("Доброе утро"),
    "goodNight": MessageLookupByLibrary.simpleMessage("Доброй ночи"),
    "googleClientIdMissing": MessageLookupByLibrary.simpleMessage(
      "Не задан Google Web Client ID. Укажите GOOGLE_WEB_CLIENT_ID (OAuth Web в Google Cloud).",
    ),
    "gotIt": MessageLookupByLibrary.simpleMessage("Понятно"),
    "holdToMarkDone": MessageLookupByLibrary.simpleMessage(
      "Удерживай, чтобы отметить",
    ),
    "home": MessageLookupByLibrary.simpleMessage("Главная"),
    "howDailyLimitWorks": MessageLookupByLibrary.simpleMessage(
      "Как работает дневной лимит",
    ),
    "iconSection": MessageLookupByLibrary.simpleMessage("Значок"),
    "imAKid": MessageLookupByLibrary.simpleMessage("Я ребенок!"),
    "imAParent": MessageLookupByLibrary.simpleMessage("Я родитель"),
    "inTheFamilySince": MessageLookupByLibrary.simpleMessage("В семье с"),
    "indonesian": MessageLookupByLibrary.simpleMessage("Индонезийский"),
    "installedAppsAddBody": MessageLookupByLibrary.simpleMessage(
      "Добавьте его в лимиты этого телефона. Дневной лимит можно настроить дальше.",
    ),
    "installedAppsAddTitle": m104,
    "installedAppsAlwaysAllowed": MessageLookupByLibrary.simpleMessage(
      "Всегда разрешено",
    ),
    "installedAppsAlwaysAllowedInfo": MessageLookupByLibrary.simpleMessage(
      "Телефон, сообщения и настройки всегда разрешены, чтобы ребёнок всегда мог связаться с вами.",
    ),
    "installedAppsBlockCompletely": MessageLookupByLibrary.simpleMessage(
      "Полностью заблокировать",
    ),
    "installedAppsBlockedSnack": m105,
    "installedAppsCount": m106,
    "installedAppsEmptyBody": m107,
    "installedAppsEmptyTitle": MessageLookupByLibrary.simpleMessage(
      "Приложения ещё не синхронизированы",
    ),
    "installedAppsIosBody": m108,
    "installedAppsIosTitle": MessageLookupByLibrary.simpleMessage(
      "Приложения iPhone здесь не показываются",
    ),
    "installedAppsLastSynced": m109,
    "installedAppsLimited": MessageLookupByLibrary.simpleMessage("Есть лимит"),
    "installedAppsNoMatch": MessageLookupByLibrary.simpleMessage(
      "По вашему запросу приложений не найдено.",
    ),
    "installedAppsNotControllable": MessageLookupByLibrary.simpleMessage(
      "Safini пока не может ограничить это приложение.",
    ),
    "installedAppsSearchHint": MessageLookupByLibrary.simpleMessage(
      "Найти приложение",
    ),
    "installedAppsSetLimit": MessageLookupByLibrary.simpleMessage(
      "Задать дневной лимит",
    ),
    "installedAppsSubtitle": m110,
    "installedAppsTapHint": MessageLookupByLibrary.simpleMessage(
      "Нажмите на знакомое приложение, чтобы задать лимит или заблокировать.",
    ),
    "installedAppsTitle": MessageLookupByLibrary.simpleMessage(
      "Установленные приложения",
    ),
    "interviewBadNumber": MessageLookupByLibrary.simpleMessage(
      "Введите номер с кодом страны, например +996 555 123 456.",
    ),
    "interviewBodyFree": MessageLookupByLibrary.simpleMessage(
      "Поделитесь опытом использования Safini в 5-минутном звонке. Оставьте WhatsApp, и мы с вами свяжемся. В благодарность: месяц Safini Pro бесплатно.",
    ),
    "interviewBodyPro": MessageLookupByLibrary.simpleMessage(
      "Поделитесь опытом использования Safini в 5-минутном звонке. Оставьте WhatsApp, и мы с вами свяжемся. В благодарность добавим месяц к вашему Safini Pro.",
    ),
    "interviewHi": m111,
    "interviewHiNoName": MessageLookupByLibrary.simpleMessage("Здравствуйте!"),
    "interviewNotNow": MessageLookupByLibrary.simpleMessage("Не сейчас"),
    "interviewSend": MessageLookupByLibrary.simpleMessage("Отправить"),
    "interviewThanksBody": MessageLookupByLibrary.simpleMessage(
      "Скоро напишем вам в WhatsApp. Месяц Pro начислим сразу после звонка.",
    ),
    "interviewThanksTitle": MessageLookupByLibrary.simpleMessage("Спасибо!"),
    "introAge": MessageLookupByLibrary.simpleMessage("Возраст"),
    "introBadgeBold": MessageLookupByLibrary.simpleMessage("Смело"),
    "introBadgeGentle": MessageLookupByLibrary.simpleMessage("Мягко"),
    "introBadgeRecommended": MessageLookupByLibrary.simpleMessage(
      "Рекомендуем",
    ),
    "introBuildMyPlan": MessageLookupByLibrary.simpleMessage("Составить план"),
    "introBuildPlanFor": MessageLookupByLibrary.simpleMessage("Составить план"),
    "introBuilding": MessageLookupByLibrary.simpleMessage(
      "Fini составляет план",
    ),
    "introByDate": m112,
    "introEarnHow": MessageLookupByLibrary.simpleMessage(
      "Задания приносят монеты, монеты превращаются в минуты.",
    ),
    "introEarnRule": MessageLookupByLibrary.simpleMessage("До 30 минут в день"),
    "introEarnTitle": MessageLookupByLibrary.simpleMessage(
      "Дополнительное время",
    ),
    "introEnterAsChild": MessageLookupByLibrary.simpleMessage(
      "Войти как ребёнок",
    ),
    "introFiniHello": MessageLookupByLibrary.simpleMessage(
      "Привет, я Fini. Три коротких вопроса, и я составлю план для вашей семьи.",
    ),
    "introFourToSix": MessageLookupByLibrary.simpleMessage("От 4 до 6 часов"),
    "introFromTomorrow": MessageLookupByLibrary.simpleMessage(
      "с завтрашнего дня",
    ),
    "introFunAppsBy": m113,
    "introFunAppsNow": MessageLookupByLibrary.simpleMessage(
      "Развлечения с завтрашнего дня",
    ),
    "introGoalCount": m114,
    "introGoalsSub": m115,
    "introGoodNews": MessageLookupByLibrary.simpleMessage("ХОРОШАЯ НОВОСТЬ"),
    "introGoodNewsBody": m116,
    "introGuessNote": m117,
    "introHaveAccount": MessageLookupByLibrary.simpleMessage(
      "У меня уже есть аккаунт",
    ),
    "introHonest": MessageLookupByLibrary.simpleMessage("Давайте честно"),
    "introHowDailyBody": m118,
    "introHowDailyTitle": m119,
    "introHowDailyWhen": MessageLookupByLibrary.simpleMessage("КАЖДЫЙ ДЕНЬ"),
    "introHowMondayBody": MessageLookupByLibrary.simpleMessage(
      "Лимиты понемногу снижаются каждую неделю. По воскресеньям приходит короткий отчёт.",
    ),
    "introHowMondayTitle": MessageLookupByLibrary.simpleMessage(
      "Fini делает небольшой шаг",
    ),
    "introHowMondayWhen": MessageLookupByLibrary.simpleMessage(
      "КАЖДЫЙ ПОНЕДЕЛЬНИК",
    ),
    "introHowSub": MessageLookupByLibrary.simpleMessage(
      "Вы настраиваете один раз. Дальше это около минуты в день.",
    ),
    "introHowTitle": MessageLookupByLibrary.simpleMessage("Как работает план"),
    "introHowTodayBody": m120,
    "introHowTodayTitle": m121,
    "introHowTodayWhen": MessageLookupByLibrary.simpleMessage(
      "СЕГОДНЯ · 2 МИНУТЫ",
    ),
    "introImAChild": MessageLookupByLibrary.simpleMessage("Я ребёнок"),
    "introImParent": MessageLookupByLibrary.simpleMessage("Я родитель"),
    "introInCharge": MessageLookupByLibrary.simpleMessage(
      "Решаете всегда вы. Изменить лимит или дать дополнительное время можно одним касанием.",
    ),
    "introIphoneBetaBadge": MessageLookupByLibrary.simpleMessage("Бета"),
    "introIphoneBetaBody": MessageLookupByLibrary.simpleMessage(
      "Задания и лимиты приложений уже работают на iPhone, так что Safini можно попробовать прямо сейчас. Некоторых функций пока может не хватать.",
    ),
    "introIphoneBetaPro": MessageLookupByLibrary.simpleMessage(
      "Safini Pro для iPhone скоро появится.",
    ),
    "introIphoneBetaStayTuned": MessageLookupByLibrary.simpleMessage(
      "Следите за новостями: мы сообщим, когда всё будет готово.",
    ),
    "introIphoneBetaTitle": MessageLookupByLibrary.simpleMessage(
      "Детский режим на iPhone в бете",
    ),
    "introKidPhoneBody": MessageLookupByLibrary.simpleMessage(
      "Мы настроим детский режим под этот телефон.",
    ),
    "introKidPhoneNotYours": MessageLookupByLibrary.simpleMessage(
      "Выберите телефон ребёнка, а не свой",
    ),
    "introKidPhoneTitle": m122,
    "introKidPhoneTitleNoName": MessageLookupByLibrary.simpleMessage(
      "Каким телефоном пользуется ваш ребёнок?",
    ),
    "introMakePlan": MessageLookupByLibrary.simpleMessage(
      "Составить план для ребёнка",
    ),
    "introNeverCount": MessageLookupByLibrary.simpleMessage(
      "Звонки, сообщения, карты и учебные приложения вроде Duolingo никогда не считаются.",
    ),
    "introNow": MessageLookupByLibrary.simpleMessage("Сейчас"),
    "introOverSix": MessageLookupByLibrary.simpleMessage("Больше 6 часов"),
    "introPaceBody": m123,
    "introPaceGentle": MessageLookupByLibrary.simpleMessage("Мягко"),
    "introPaceGentleSub": m124,
    "introPaceNow": MessageLookupByLibrary.simpleMessage("Сразу"),
    "introPaceNowSub": MessageLookupByLibrary.simpleMessage(
      "С завтрашнего дня. Первая неделя будет непростой",
    ),
    "introPaceSteady": MessageLookupByLibrary.simpleMessage("Ровно"),
    "introPaceSteadySub": m125,
    "introPaceTitle": MessageLookupByLibrary.simpleMessage(
      "Как быстро двигаться?",
    ),
    "introPainHint": MessageLookupByLibrary.simpleMessage(
      "Выберите всё, что подходит",
    ),
    "introPainSub": MessageLookupByLibrary.simpleMessage(
      "Выберите всё, что подходит. Каждый пункт станет целью, которую ведёт Fini.",
    ),
    "introPainTitle": MessageLookupByLibrary.simpleMessage(
      "Что сейчас даётся тяжелее всего?",
    ),
    "introPlanCardTitle": m126,
    "introPlanHeadline": m127,
    "introPlanHeadlineNow": m128,
    "introPlanReady": MessageLookupByLibrary.simpleMessage("План готов"),
    "introPlanSub": MessageLookupByLibrary.simpleMessage(
      "Один небольшой шаг каждый понедельник. Вот что делает каждая цель.",
    ),
    "introPlanSummary": m129,
    "introPreviewCoins": MessageLookupByLibrary.simpleMessage("+15 монет"),
    "introPreviewHomework": MessageLookupByLibrary.simpleMessage(
      "Уроки сделаны ✓",
    ),
    "introPreviewToday": m130,
    "introPreviewUsed": MessageLookupByLibrary.simpleMessage(
      "1 ч 15 мин из 2 ч",
    ),
    "introReaches": m131,
    "introRowAge": m132,
    "introRowAgeNote": MessageLookupByLibrary.simpleMessage("готово"),
    "introRowAnswers": MessageLookupByLibrary.simpleMessage(
      "Читаю ваши ответы",
    ),
    "introRowSort": MessageLookupByLibrary.simpleMessage(
      "Раскладываю приложения по целям",
    ),
    "introRowSteps": m133,
    "introSaveBody": MessageLookupByLibrary.simpleMessage(
      "Мы создадим из него вашу семью, ничего не придётся заполнять заново.",
    ),
    "introSavePlan": MessageLookupByLibrary.simpleMessage("Сохранить план"),
    "introSaveTitle": MessageLookupByLibrary.simpleMessage(
      "Сохраните план в аккаунте",
    ),
    "introScreenTimeBody": m134,
    "introScreenTimeHint": MessageLookupByLibrary.simpleMessage(
      "Можно примерно. Потом Fini увидит точно.",
    ),
    "introScreenTimeTitle": m135,
    "introSeePlan": MessageLookupByLibrary.simpleMessage("Посмотреть план"),
    "introSetGoals": m136,
    "introSettingUp": MessageLookupByLibrary.simpleMessage("Настраиваем план…"),
    "introSetupFailed": MessageLookupByLibrary.simpleMessage(
      "План сохранён на телефоне. Проверьте подключение и попробуйте ещё раз.",
    ),
    "introStepOf": m137,
    "introTruthLead": m138,
    "introTruthMath": m139,
    "introTruthTail": MessageLookupByLibrary.simpleMessage(
      "у экрана, круглые сутки, до 18 лет.",
    ),
    "introTwoToFour": MessageLookupByLibrary.simpleMessage("От 2 до 4 часов"),
    "introUnderTwo": MessageLookupByLibrary.simpleMessage("Меньше 2 часов"),
    "introWeekCount": m140,
    "introWelcomeBody": MessageLookupByLibrary.simpleMessage(
      "Дети зарабатывают экранное время настоящими заданиями. Вы один раз задаёте правила, Fini следит за ними каждый день.",
    ),
    "introWelcomeTitle": MessageLookupByLibrary.simpleMessage(
      "Экранное время без ссор.",
    ),
    "introWhoTitle": MessageLookupByLibrary.simpleMessage("Для кого план?"),
    "introWhoUsesPhone": MessageLookupByLibrary.simpleMessage(
      "Кто будет пользоваться этим телефоном?",
    ),
    "introWindowHow": MessageLookupByLibrary.simpleMessage(
      "Звонки и сообщения семье работают.",
    ),
    "introYears": m141,
    "inviteAParent": MessageLookupByLibrary.simpleMessage(
      "Пригласить родителя",
    ),
    "inviteAParentBody": MessageLookupByLibrary.simpleMessage(
      "Пусть установят Safini, войдут и введут этот код.",
    ),
    "inviteAlreadyChild": MessageLookupByLibrary.simpleMessage(
      "Этот телефон уже подключён как телефон ребёнка.",
    ),
    "inviteAlreadyParent": MessageLookupByLibrary.simpleMessage(
      "Этот аккаунт уже состоит в семье и не может присоединиться к другой.",
    ),
    "inviteChildBody": MessageLookupByLibrary.simpleMessage(
      "Это будет телефон ребёнка. Родитель задаст для него лимиты экранного времени и задания.",
    ),
    "inviteChildOrRefresh": MessageLookupByLibrary.simpleMessage(
      "Пригласите ребенка или обновите страницу.",
    ),
    "inviteChildTitle": MessageLookupByLibrary.simpleMessage(
      "Подключить этот телефон к семье?",
    ),
    "inviteCodeCaption": MessageLookupByLibrary.simpleMessage(
      "Код приглашения",
    ),
    "inviteCodeCopied": MessageLookupByLibrary.simpleMessage("Код скопирован"),
    "inviteCodeValid": MessageLookupByLibrary.simpleMessage(
      "Код приглашения · 24 часа",
    ),
    "inviteConnectAction": MessageLookupByLibrary.simpleMessage(
      "Подключить этот телефон",
    ),
    "inviteExpired": MessageLookupByLibrary.simpleMessage(
      "Приглашение истекло или уже использовано. Попросите новое.",
    ),
    "inviteFailed": MessageLookupByLibrary.simpleMessage(
      "Не получилось использовать приглашение. Попробуйте чуть позже.",
    ),
    "inviteFamilyFull": MessageLookupByLibrary.simpleMessage(
      "Чтобы добавить ещё одного родителя, этой семье нужен Safini Pro. Напишите тому, кто вас пригласил.",
    ),
    "inviteJoinAction": MessageLookupByLibrary.simpleMessage(
      "Присоединиться к семье",
    ),
    "inviteNotNow": MessageLookupByLibrary.simpleMessage("Не сейчас"),
    "inviteParentBody": MessageLookupByLibrary.simpleMessage(
      "Вы будете видеть детей, их задания и экранное время и сможете менять правила.",
    ),
    "inviteParentOnChildLink": MessageLookupByLibrary.simpleMessage(
      "Это аккаунт родителя. Откройте ссылку на телефоне ребёнка.",
    ),
    "inviteParentTitle": MessageLookupByLibrary.simpleMessage(
      "Присоединиться к семье как родитель?",
    ),
    "inviteSignInAction": MessageLookupByLibrary.simpleMessage(
      "Войти и продолжить",
    ),
    "invited": MessageLookupByLibrary.simpleMessage("Приглашён"),
    "iosAppCatalogBody": m142,
    "iosAppCatalogNoMatch": MessageLookupByLibrary.simpleMessage(
      "По вашему запросу ничего не найдено.",
    ),
    "iosAppCatalogSearchHint": MessageLookupByLibrary.simpleMessage(
      "Поиск по каталогу приложений",
    ),
    "iosInventoryAllow": MessageLookupByLibrary.simpleMessage(
      "Поделиться списком приложений",
    ),
    "iosInventoryCached": MessageLookupByLibrary.simpleMessage(
      "Это последний успешно синхронизированный список. Откройте Safini на iPhone ребёнка, чтобы обновить доступ.",
    ),
    "iosInventoryEmpty": MessageLookupByLibrary.simpleMessage(
      "Этот iPhone сообщил, что установленных приложений нет.",
    ),
    "iosInventoryNotInstalled": MessageLookupByLibrary.simpleMessage(
      "Не установлено на этом iPhone",
    ),
    "iosInventoryPermission": MessageLookupByLibrary.simpleMessage(
      "Разрешите доступ к данным приложений, чтобы поделиться списком с родителем.",
    ),
    "iosInventoryPrivacy": MessageLookupByLibrary.simpleMessage(
      "С вашего разрешения Safini передаёт родителю названия и идентификаторы приложений. Отчёты об использовании остаются на этом iPhone.",
    ),
    "iosInventorySetup": MessageLookupByLibrary.simpleMessage(
      "Настройте передачу списка на iPhone ребёнка, чтобы увидеть все приложения. Каталог ниже не показывает, какие приложения установлены.",
    ),
    "iosInventoryTitle": MessageLookupByLibrary.simpleMessage(
      "Установленные приложения",
    ),
    "iosInventoryUnavailable": MessageLookupByLibrary.simpleMessage(
      "Для передачи списка нужна iOS 26.4 или новее. Для пользователей функция доступна в ЕС с Аккаунтом Apple региона ЕС.",
    ),
    "iosScreenTimeAllow": MessageLookupByLibrary.simpleMessage(
      "Разрешить экранное время",
    ),
    "iosScreenTimeChoose": MessageLookupByLibrary.simpleMessage(
      "Для каждого правила выберите соответствующее приложение в окне Apple. Выберите одно приложение, а не категорию. Чтобы изменить сохранённый выбор, отзовите доступ Safini к Экранному времени в Настройках и разрешите его снова.",
    ),
    "iosScreenTimeDone": MessageLookupByLibrary.simpleMessage("Готово"),
    "iosScreenTimeErrorCanceled": MessageLookupByLibrary.simpleMessage(
      "Запрос доступа к Экранному времени отменён.",
    ),
    "iosScreenTimeErrorGeneric": MessageLookupByLibrary.simpleMessage(
      "Не удалось получить доступ к Экранному времени. Попробуйте ещё раз.",
    ),
    "iosScreenTimeErrorInvalidAccount": MessageLookupByLibrary.simpleMessage(
      "Этот Apple Account не может выдать доступ к Экранному времени. Проверьте Apple Account и настройки Экранного времени на этом устройстве и попробуйте снова.",
    ),
    "iosScreenTimeErrorNetwork": MessageLookupByLibrary.simpleMessage(
      "Не удалось связаться с Apple для подтверждения доступа. Проверьте соединение и повторите попытку.",
    ),
    "iosScreenTimeErrorRestricted": MessageLookupByLibrary.simpleMessage(
      "Экранное время ограничено на этом устройстве. Его отключил родитель или профиль управления устройством.",
    ),
    "iosScreenTimeErrorSelection": MessageLookupByLibrary.simpleMessage(
      "Выберите ровно одно приложение, которое ещё не связано с правилом. Не выбирайте категории и сайты.",
    ),
    "iosScreenTimeErrorUnavailable": MessageLookupByLibrary.simpleMessage(
      "Экранное время недоступно на этом устройстве. Включите Экранное время в Настройках и повторите попытку.",
    ),
    "iosScreenTimeFamily": MessageLookupByLibrary.simpleMessage(
      "Разрешите Экранное время на этом iPhone или iPad и подтвердите запрос Apple. Семейная группа Apple не нужна. Пользователь устройства может отозвать доступ или удалить Safini.",
    ),
    "iosScreenTimeLinked": MessageLookupByLibrary.simpleMessage(
      "Связано на этом устройстве",
    ),
    "iosScreenTimeLocalUsage": MessageLookupByLibrary.simpleMessage(
      "Фактическое использование доступно в разделе «Экранное время» на устройстве ребёнка.",
    ),
    "iosScreenTimeLocalUsageShort": MessageLookupByLibrary.simpleMessage(
      "Использование · на устройстве ребёнка",
    ),
    "iosScreenTimeNoRules": MessageLookupByLibrary.simpleMessage(
      "Родитель может добавить правила в разделе «Лимиты».",
    ),
    "iosScreenTimeNotSetUp": MessageLookupByLibrary.simpleMessage(
      "На iPhone ребёнка не настроено экранное время, поэтому лимиты не работают. Откройте на нём Safini и разрешите экранное время.",
    ),
    "iosScreenTimeOff": MessageLookupByLibrary.simpleMessage(
      "Проверьте настройку",
    ),
    "iosScreenTimeOn": MessageLookupByLibrary.simpleMessage(
      "Контроль настроен",
    ),
    "iosScreenTimeParent": MessageLookupByLibrary.simpleMessage(
      "Экранное время iOS · последний статус",
    ),
    "iosScreenTimePrivacy": MessageLookupByLibrary.simpleMessage(
      "Отчёты об использовании остаются на устройстве. Safini синхронизирует правила и состояние защиты, но не историю использования приложений.",
    ),
    "iosScreenTimeReport": MessageLookupByLibrary.simpleMessage(
      "Посмотреть отчёт",
    ),
    "iosScreenTimeRetry": MessageLookupByLibrary.simpleMessage(
      "Не удалось обновить экранное время. Проверьте интернет и разрешения, затем повторите. Сохранённые лимиты продолжают действовать.",
    ),
    "iosScreenTimeSelect": MessageLookupByLibrary.simpleMessage(
      "Выберите соответствующее приложение",
    ),
    "iosScreenTimeSetup": MessageLookupByLibrary.simpleMessage(
      "Настройка экранного времени",
    ),
    "iosScreenTimeSync": MessageLookupByLibrary.simpleMessage(
      "Синхронизировать правила и статус",
    ),
    "iosScreenTimeSyncHint": MessageLookupByLibrary.simpleMessage(
      "Откройте Safini на этом устройстве для получения новых правил. Сохранённые лимиты действуют и при закрытом приложении. Заработанные минуты истекают в полночь по времени семьи; лимиты действуют на этом устройстве.",
    ),
    "iosScreenTimeWeek": MessageLookupByLibrary.simpleMessage("7 дней"),
    "iosSetAppLimits": MessageLookupByLibrary.simpleMessage("Настроить лимиты"),
    "iosUsageSharingBody": MessageLookupByLibrary.simpleMessage(
      "Родители увидят, сколько примерно ты пользуешься приложениями с лимитами. Можно выключить в любой момент, и всё, чем ты поделился, удалится.",
    ),
    "iosUsageSharingTitle": MessageLookupByLibrary.simpleMessage(
      "Показывать родителям время в приложениях",
    ),
    "iosUsageSoonBody": MessageLookupByLibrary.simpleMessage(
      "Дневные лимиты для приложений уже работают на iPhone, их можно настроить прямо сейчас.",
    ),
    "iosUsageSoonTitle": MessageLookupByLibrary.simpleMessage(
      "Отчёты об использовании iPhone скоро появятся",
    ),
    "joinFamilyAction": MessageLookupByLibrary.simpleMessage("Войти по коду"),
    "joinFamilySubtitle": MessageLookupByLibrary.simpleMessage(
      "Используйте код от второго родителя",
    ),
    "kazakh": MessageLookupByLibrary.simpleMessage("Казахский"),
    "keepHolding": MessageLookupByLibrary.simpleMessage("Держи…"),
    "kidAppBlocked": MessageLookupByLibrary.simpleMessage("Закрыто"),
    "kidAppBlockedBody": MessageLookupByLibrary.simpleMessage(
      "Родитель выключил это приложение",
    ),
    "kidAppTimesUp": MessageLookupByLibrary.simpleMessage("Время вышло"),
    "kidAskAppsUp": m143,
    "kidAskButton": m144,
    "kidAskDeclined": MessageLookupByLibrary.simpleMessage(
      "Не сегодня. Время вернётся завтра.",
    ),
    "kidAskGrantedBy": m145,
    "kidAskGrantedFini": m146,
    "kidAskOnceADay": MessageLookupByLibrary.simpleMessage(
      "Просить можно раз в день.",
    ),
    "kidAskPending": MessageLookupByLibrary.simpleMessage(
      "Просьба отправлена! Родитель скоро ответит.",
    ),
    "kidAskPlanGames": m147,
    "kidAskPlanOther": m148,
    "kidAskPlanScrolling": m149,
    "kidAskTitleGames": MessageLookupByLibrary.simpleMessage(
      "Хочешь ещё поиграть?",
    ),
    "kidAskTitleOther": MessageLookupByLibrary.simpleMessage(
      "Хочешь ещё времени?",
    ),
    "kidAskTitleScrolling": MessageLookupByLibrary.simpleMessage(
      "Хочешь ещё посмотреть ленту?",
    ),
    "kidBonusFromCoins": m150,
    "kidBudgetShared": MessageLookupByLibrary.simpleMessage(
      "Общее для приложений, которые настроил родитель",
    ),
    "kidGetMoreInStore": MessageLookupByLibrary.simpleMessage(
      "Ещё время можно купить в Магазине",
    ),
    "kidHasLeftToday": m151,
    "kidHelloGo": MessageLookupByLibrary.simpleMessage("Поехали"),
    "kidHelloParent": MessageLookupByLibrary.simpleMessage(
      "Родители видят, какими приложениями ты пользуешься",
    ),
    "kidHelloSpend": MessageLookupByLibrary.simpleMessage(
      "Трать монеты на экранное время и подарки",
    ),
    "kidHelloTasks": MessageLookupByLibrary.simpleMessage(
      "Выполняй задания и получай монеты",
    ),
    "kidHelloTitle": MessageLookupByLibrary.simpleMessage("Привет! Я Фини."),
    "kidScreenTimeBackAt": m152,
    "kidScreenTimeDaily": m153,
    "kidScreenTimeLeft": m154,
    "kidScreenTimeUp": MessageLookupByLibrary.simpleMessage(
      "На сегодня время закончилось",
    ),
    "kidSetupAlmost": MessageLookupByLibrary.simpleMessage("Почти готово!"),
    "kidSetupAutostartDone": MessageLookupByLibrary.simpleMessage(
      "Готово, включено",
    ),
    "kidSetupBadge": MessageLookupByLibrary.simpleMessage("Телефон ребёнка"),
    "kidSetupBatteryLink": MessageLookupByLibrary.simpleMessage(
      "Safini закрывается сам?",
    ),
    "kidSetupGo": MessageLookupByLibrary.simpleMessage("Открыть настройки"),
    "kidSetupHintAdmin": MessageLookupByLibrary.simpleMessage(
      "Пролистайте вниз и нажмите «Активировать».",
    ),
    "kidSetupHintAutostart": MessageLookupByLibrary.simpleMessage(
      "Найдите Safini, включите автозапуск и вернитесь сюда.",
    ),
    "kidSetupHintBackgroundLocation": MessageLookupByLibrary.simpleMessage(
      "Откройте «Геолокация» и выберите «Разрешить всегда» или «В любом режиме».",
    ),
    "kidSetupHintBattery": MessageLookupByLibrary.simpleMessage(
      "Нажмите «Разрешить».",
    ),
    "kidSetupHintList": MessageLookupByLibrary.simpleMessage(
      "Найдите Safini в списке и включите.",
    ),
    "kidSetupHintLocation": MessageLookupByLibrary.simpleMessage(
      "Нажмите «Разрешить», когда телефон спросит.",
    ),
    "kidSetupHintLocationOn": MessageLookupByLibrary.simpleMessage(
      "Включите «Геолокация» в настройках.",
    ),
    "kidSetupSkip": MessageLookupByLibrary.simpleMessage("Пропустить пока"),
    "kidSetupStepOf": m155,
    "kidSubtitle": MessageLookupByLibrary.simpleMessage(
      "Зарабатывай монеты и играй",
    ),
    "kidUsedToday": m156,
    "kidWindowBedtime": m157,
    "kidWindowDinner": m158,
    "kidWindowSchool": m159,
    "kidWindowSub": MessageLookupByLibrary.simpleMessage(
      "До этого времени приложения отдыхают. Звонки и сообщения работают.",
    ),
    "kidsApps": m160,
    "kidsEarnTimeCoins": MessageLookupByLibrary.simpleMessage(
      "Дети зарабатывают Монеты Времени, чтобы разблокировать минуты для этих приложений.",
    ),
    "kyrgyz": MessageLookupByLibrary.simpleMessage("Кыргызский"),
    "laneActive": MessageLookupByLibrary.simpleMessage("Активные"),
    "laneDone": MessageLookupByLibrary.simpleMessage("Готово"),
    "laneToReview": MessageLookupByLibrary.simpleMessage("На проверку"),
    "lastSevenDays": MessageLookupByLibrary.simpleMessage("Последние 7 дней"),
    "lessons": MessageLookupByLibrary.simpleMessage("Уроки"),
    "lessonsChangeText": MessageLookupByLibrary.simpleMessage("+1 сегодня"),
    "levelHero": m161,
    "levelShort": MessageLookupByLibrary.simpleMessage("Уровень"),
    "levelValue": m162,
    "limitCounted": MessageLookupByLibrary.simpleMessage("В счёт лимита"),
    "limitThisApp": MessageLookupByLibrary.simpleMessage(
      "Ограничить приложение",
    ),
    "limitsAutostartStep": MessageLookupByLibrary.simpleMessage(
      "Включить автозапуск",
    ),
    "limitsBackgroundLocationStep": MessageLookupByLibrary.simpleMessage(
      "Геолокация всегда",
    ),
    "limitsBattery": MessageLookupByLibrary.simpleMessage("Настройки батареи"),
    "limitsBatteryHint": MessageLookupByLibrary.simpleMessage(
      "На Samsung разрешите работу без ограничений батареи. На Xiaomi также включите автозапуск. Исключите Safini из спящих приложений.",
    ),
    "limitsBatteryStep": MessageLookupByLibrary.simpleMessage(
      "Не давать Safini засыпать",
    ),
    "limitsDeviceAdmin": MessageLookupByLibrary.simpleMessage(
      "Защита от удаления",
    ),
    "limitsDeviceAdminHint": MessageLookupByLibrary.simpleMessage(
      "Не даёт удалить лимиты; родитель узнает, если это отключат.",
    ),
    "limitsFootnote": MessageLookupByLibrary.simpleMessage(
      "Когда дневной лимит закончится, приложение перестанет открываться и покажет экран Safini.",
    ),
    "limitsLocationOnStep": MessageLookupByLibrary.simpleMessage(
      "Включите геолокацию",
    ),
    "limitsLocationStep": MessageLookupByLibrary.simpleMessage("Геолокация"),
    "limitsNotYetEnforced": MessageLookupByLibrary.simpleMessage(
      "Блокировка начнёт работать после настройки Safini на телефоне ребёнка.",
    ),
    "limitsOverlayAccess": MessageLookupByLibrary.simpleMessage(
      "Поверх других приложений",
    ),
    "limitsPools": MessageLookupByLibrary.simpleMessage("Бюджеты Fini"),
    "limitsRetry": MessageLookupByLibrary.simpleMessage(
      "Проверить и подключить",
    ),
    "limitsSetupError": MessageLookupByLibrary.simpleMessage(
      "Не удалось подключить лимиты. Проверьте интернет и повторите.",
    ),
    "limitsSubtitle": m163,
    "limitsUsageAccess": MessageLookupByLibrary.simpleMessage(
      "Доступ к статистике",
    ),
    "lockedLabel": MessageLookupByLibrary.simpleMessage("Закрыто"),
    "loginBack": MessageLookupByLibrary.simpleMessage("Назад"),
    "loginSubtitle": MessageLookupByLibrary.simpleMessage(
      "Войдите, чтобы продолжить",
    ),
    "loginTitle": MessageLookupByLibrary.simpleMessage("Вход"),
    "loginWithApple": MessageLookupByLibrary.simpleMessage(
      "Продолжить с Apple",
    ),
    "loginWithEmail": MessageLookupByLibrary.simpleMessage("Войти по email"),
    "loginWithGoogle": MessageLookupByLibrary.simpleMessage(
      "Продолжить с Google",
    ),
    "logout": MessageLookupByLibrary.simpleMessage("Выйти"),
    "logoutConfirmBody": MessageLookupByLibrary.simpleMessage(
      "Вы уверены, что хотите выйти из аккаунта?",
    ),
    "logoutConfirmTitle": MessageLookupByLibrary.simpleMessage("Выйти?"),
    "lookCloser": MessageLookupByLibrary.simpleMessage("Посмотреть"),
    "manageAll": MessageLookupByLibrary.simpleMessage("Управлять всем"),
    "manualBlockHint": MessageLookupByLibrary.simpleMessage(
      "Приостановить приложение, включая купленное время.",
    ),
    "mapAddPlace": MessageLookupByLibrary.simpleMessage("Добавить место"),
    "mapAddZoneTitle": MessageLookupByLibrary.simpleMessage("Новое место"),
    "mapHereSince": m164,
    "mapLoadFailed": MessageLookupByLibrary.simpleMessage(
      "Не удалось загрузить карту. Проверьте интернет.",
    ),
    "mapMyLocation": MessageLookupByLibrary.simpleMessage("Моё местоположение"),
    "mapMyLocationDenied": MessageLookupByLibrary.simpleMessage(
      "Разрешите Safini доступ к геолокации, чтобы видеть, где вы.",
    ),
    "mapMyLocationOff": MessageLookupByLibrary.simpleMessage(
      "Включите геолокацию на телефоне, чтобы видеть, где вы.",
    ),
    "mapMyLocationUnknown": MessageLookupByLibrary.simpleMessage(
      "Не удалось определить, где вы. Попробуйте через минуту.",
    ),
    "mapNoPhone": m165,
    "mapNoPoints": MessageLookupByLibrary.simpleMessage(
      "За этот день мест пока нет.",
    ),
    "mapOffline": m166,
    "mapPlaceHere": MessageLookupByLibrary.simpleMessage("Выбрать это место"),
    "mapPlaceMove": MessageLookupByLibrary.simpleMessage(
      "Двигайте карту, чтобы значок встал на нужное место.",
    ),
    "mapSaveFailed": MessageLookupByLibrary.simpleMessage(
      "Не удалось сохранить. Проверьте интернет и попробуйте снова.",
    ),
    "mapSharing": MessageLookupByLibrary.simpleMessage("Геолокация"),
    "mapSharingOff": m167,
    "mapTitle": MessageLookupByLibrary.simpleMessage("Карта"),
    "mapToday": MessageLookupByLibrary.simpleMessage("Сегодня"),
    "mapTurnedOff": m168,
    "mapUnavailable": MessageLookupByLibrary.simpleMessage(
      "Карта недоступна в этой версии Safini.",
    ),
    "mapWaiting": m169,
    "mapZoneDelete": MessageLookupByLibrary.simpleMessage("Удалить место"),
    "mapZoneDeleteAsk": m170,
    "mapZoneName": MessageLookupByLibrary.simpleMessage("Название"),
    "mapZoneNameHint": MessageLookupByLibrary.simpleMessage("Дом, Школа…"),
    "mapZoneRadius": m171,
    "mapZones": MessageLookupByLibrary.simpleMessage("Безопасные зоны"),
    "mapZonesFull": MessageLookupByLibrary.simpleMessage(
      "Можно добавить до 10 мест.",
    ),
    "mapZonesHint": m172,
    "markGiven": MessageLookupByLibrary.simpleMessage("Вручено"),
    "markItDone": MessageLookupByLibrary.simpleMessage("Отметить выполненным"),
    "micPermissionDenied": MessageLookupByLibrary.simpleMessage(
      "Микрофон выключен. Включите его в Настройках, чтобы записать голосовую инструкцию.",
    ),
    "minuteCount": m173,
    "minutes": MessageLookupByLibrary.simpleMessage("Минуты"),
    "minutesLeftShort": m174,
    "minutesLeftToday": m175,
    "minutesPerPurchase": MessageLookupByLibrary.simpleMessage(
      "Минут за покупку",
    ),
    "minutesRemainingLong": m176,
    "mon": MessageLookupByLibrary.simpleMessage("ПН"),
    "monitor": MessageLookupByLibrary.simpleMessage("Мониторинг"),
    "moreCoinsNeeded": m177,
    "mostOfItIn": m178,
    "myAvatar": MessageLookupByLibrary.simpleMessage("Мой аватар"),
    "myFamily": MessageLookupByLibrary.simpleMessage("Моя семья"),
    "myProfile": MessageLookupByLibrary.simpleMessage("Мой профиль"),
    "myQuests": MessageLookupByLibrary.simpleMessage("Мои квесты"),
    "myUsageToday": MessageLookupByLibrary.simpleMessage("Моё время сегодня"),
    "nDayStreak": m179,
    "name": MessageLookupByLibrary.simpleMessage("Имя"),
    "nameHintExample": MessageLookupByLibrary.simpleMessage("Амир"),
    "nameYourFamily": MessageLookupByLibrary.simpleMessage(
      "Назовите так, чтобы узнала вся семья. Пригласить участников можно после создания.",
    ),
    "navBack": MessageLookupByLibrary.simpleMessage("Назад"),
    "needsPhotoProof": MessageLookupByLibrary.simpleMessage("Нужно фото"),
    "needsYourReview": MessageLookupByLibrary.simpleMessage("Требует проверки"),
    "networkError": MessageLookupByLibrary.simpleMessage(
      "Ошибка сети. Проверьте подключение.",
    ),
    "newBtn": MessageLookupByLibrary.simpleMessage("Новое"),
    "newCustomTask": MessageLookupByLibrary.simpleMessage("Новое своё задание"),
    "newSubmissionsLandHere": MessageLookupByLibrary.simpleMessage(
      "Новые заявки появятся здесь.",
    ),
    "newTask": MessageLookupByLibrary.simpleMessage("Новое задание"),
    "nicknameLabel": MessageLookupByLibrary.simpleMessage("Имя"),
    "nicknameRequired": MessageLookupByLibrary.simpleMessage("Введите имя."),
    "nicknameTooLong": MessageLookupByLibrary.simpleMessage(
      "Имя не должно превышать 80 символов.",
    ),
    "noChildYetBody": MessageLookupByLibrary.simpleMessage(
      "Добавьте ребёнка - и его день появится здесь.",
    ),
    "noChildrenFoundYet": MessageLookupByLibrary.simpleMessage(
      "Дети пока не добавлены",
    ),
    "noChildrenYet": MessageLookupByLibrary.simpleMessage("Пока нет детей"),
    "noChildrenYetBody": MessageLookupByLibrary.simpleMessage(
      "Добавьте ребёнка - и он получит код для связи.",
    ),
    "noCodeAskParent": MessageLookupByLibrary.simpleMessage(
      "Нет кода? Попросите родителя открыть Safini и раздел «Моя семья».",
    ),
    "noCodeAskThem": MessageLookupByLibrary.simpleMessage(
      "Нет кода? Попросите их открыть Safini и раздел «Моя семья».",
    ),
    "noCosmeticsYet": MessageLookupByLibrary.simpleMessage(
      "Пока нет предметов",
    ),
    "noDailyLimit": MessageLookupByLibrary.simpleMessage("Без дневного лимита"),
    "noFamilySetupYet": MessageLookupByLibrary.simpleMessage(
      "Семья еще не настроена",
    ),
    "noFreeTime": MessageLookupByLibrary.simpleMessage(
      "Без бесплатного времени",
    ),
    "noLimitLabel": MessageLookupByLibrary.simpleMessage("Без лимита"),
    "noLimitsSet": MessageLookupByLibrary.simpleMessage("Лимиты не заданы"),
    "noOverallDailyBudget": MessageLookupByLibrary.simpleMessage("Выключен"),
    "noPrizesYet": MessageLookupByLibrary.simpleMessage(
      "Подарков пока нет. Загадай желание - родитель может его добавить.",
    ),
    "noQuestsInCategory": MessageLookupByLibrary.simpleMessage(
      "Нет квестов в этой категории",
    ),
    "noScreenTimeCap": MessageLookupByLibrary.simpleMessage(
      "Без общего лимита",
    ),
    "noTasksYet": MessageLookupByLibrary.simpleMessage(
      "На этот день заданий пока нет.",
    ),
    "notEnoughCoins": MessageLookupByLibrary.simpleMessage(
      "Недостаточно монет!",
    ),
    "notPairedYet": MessageLookupByLibrary.simpleMessage("Ещё не связан"),
    "notRecorded": MessageLookupByLibrary.simpleMessage("Не указано"),
    "notSet": MessageLookupByLibrary.simpleMessage("Не указано"),
    "notThisTime": MessageLookupByLibrary.simpleMessage("Не сейчас"),
    "notUsedLastSevenDays": MessageLookupByLibrary.simpleMessage(
      "За последние 7 дней не использовалось",
    ),
    "notYet": MessageLookupByLibrary.simpleMessage("Не сейчас"),
    "noteForParent": MessageLookupByLibrary.simpleMessage("Заметка"),
    "noteFromParent": MessageLookupByLibrary.simpleMessage(
      "Заметка от родителя",
    ),
    "nothingForToday": MessageLookupByLibrary.simpleMessage(
      "На сегодня заданий нет",
    ),
    "nothingForTodayBody": MessageLookupByLibrary.simpleMessage(
      "Заданий пока нет. Отдыхай.",
    ),
    "nothingHereYet": MessageLookupByLibrary.simpleMessage("Здесь пока пусто"),
    "nothingInStore": MessageLookupByLibrary.simpleMessage(
      "В магазине пока пусто.",
    ),
    "nothingLeft": MessageLookupByLibrary.simpleMessage("Ничего не осталось"),
    "nothingSentWithTask": MessageLookupByLibrary.simpleMessage(
      "К заданию ничего не приложено",
    ),
    "notificationsEmpty": MessageLookupByLibrary.simpleMessage(
      "Пока ничего нет. Здесь будет всё, что присылает Safini.",
    ),
    "notificationsOffBody": MessageLookupByLibrary.simpleMessage(
      "Включите их в настройках телефона, чтобы получать эти оповещения.",
    ),
    "notificationsOffTitle": MessageLookupByLibrary.simpleMessage(
      "Уведомления Safini выключены",
    ),
    "notificationsReadAll": MessageLookupByLibrary.simpleMessage(
      "Отметить все прочитанными",
    ),
    "notificationsTitle": MessageLookupByLibrary.simpleMessage("Уведомления"),
    "obADayAtMost": MessageLookupByLibrary.simpleMessage("в день, не больше"),
    "obAge16Plus": MessageLookupByLibrary.simpleMessage("16+"),
    "obAndroid": MessageLookupByLibrary.simpleMessage("Android"),
    "obAnyStudyTask": MessageLookupByLibrary.simpleMessage(
      "Любое учебное задание, которое вы одобрите",
    ),
    "obChangeLimits": MessageLookupByLibrary.simpleMessage("Изменить лимиты"),
    "obChildName": MessageLookupByLibrary.simpleMessage("Имя ребёнка"),
    "obGoalsSub": MessageLookupByLibrary.simpleMessage(
      "Выберите сколько угодно.",
    ),
    "obGoalsTitle": m180,
    "obHiWho": MessageLookupByLibrary.simpleMessage(
      "Привет, я Fini! Кому помогаем?",
    ),
    "obHomeworkGate": MessageLookupByLibrary.simpleMessage(
      "Игры открываются после задания",
    ),
    "obInCharge": MessageLookupByLibrary.simpleMessage(
      "Решаете вы. Я никогда не ослабляю лимит и не открываю приложение без вашего согласия.",
    ),
    "obIphone": MessageLookupByLibrary.simpleMessage("iPhone"),
    "obPlanHomeworkBody": MessageLookupByLibrary.simpleMessage(
      "Игры закрыты, пока вы не одобрите учебное задание.",
    ),
    "obPlanHomeworkTitle": MessageLookupByLibrary.simpleMessage(
      "Каждый день: сначала уроки",
    ),
    "obPlanMondayBody": MessageLookupByLibrary.simpleMessage(
      "Примерно на четверть меньше каждую неделю, пока лимиты не дойдут до заданных.",
    ),
    "obPlanMondayTitle": MessageLookupByLibrary.simpleMessage(
      "Каждый понедельник: маленький шаг",
    ),
    "obPlanNightBody": m181,
    "obPlanNightTitle": MessageLookupByLibrary.simpleMessage(
      "Каждый вечер: экраны выключены",
    ),
    "obPlanTitle": MessageLookupByLibrary.simpleMessage(
      "Вот мой план. Без резких запретов, значит меньше ссор.",
    ),
    "obPlanWatchBody": m182,
    "obPlanWatchTitle": MessageLookupByLibrary.simpleMessage(
      "Первые 3 дня: я наблюдаю",
    ),
    "obScreensOff": MessageLookupByLibrary.simpleMessage("Экраны выключены"),
    "obSkip": MessageLookupByLibrary.simpleMessage("Пропустить"),
    "obSoundsGood": MessageLookupByLibrary.simpleMessage("Отлично"),
    "obStartTrial": MessageLookupByLibrary.simpleMessage(
      "Начать 7 дней бесплатно",
    ),
    "obSuggested": m183,
    "obTheirPhone": MessageLookupByLibrary.simpleMessage("Телефон ребёнка"),
    "obTrialDay": m184,
    "obTrialDay12Body": MessageLookupByLibrary.simpleMessage(
      "Напомним до конца пробного периода",
    ),
    "obTrialDay14Body": MessageLookupByLibrary.simpleMessage(
      "Оставьте с Safini Pro. Или Fini встанет на паузу, а ваши правила останутся как есть.",
    ),
    "obTrialLead": MessageLookupByLibrary.simpleMessage("Мы дарим вам"),
    "obTrialSub": MessageLookupByLibrary.simpleMessage(
      "Карта не нужна. Fini ведёт план, вы просто заглядываете.",
    ),
    "obTrialTitle": MessageLookupByLibrary.simpleMessage(
      "7 дней Fini бесплатно",
    ),
    "obTrialTodayBody": MessageLookupByLibrary.simpleMessage(
      "Все возможности Fini для всех детей",
    ),
    "obTuneSub": m185,
    "obTuneTitle": MessageLookupByLibrary.simpleMessage(
      "Задайте нужные лимиты",
    ),
    "ofTotal": m186,
    "offMeansAlwaysAllowed": MessageLookupByLibrary.simpleMessage(
      "Выключено - доступно всегда",
    ),
    "ok": MessageLookupByLibrary.simpleMessage("ОК"),
    "on": MessageLookupByLibrary.simpleMessage("ВКЛ"),
    "openOneFromList": MessageLookupByLibrary.simpleMessage(
      "Откройте приложение из списка, чтобы изменить лимит.",
    ),
    "outfitsAndItems": MessageLookupByLibrary.simpleMessage(
      "Одежда и предметы",
    ),
    "overallDailyBudget": MessageLookupByLibrary.simpleMessage(
      "Общий дневной лимит",
    ),
    "paceGentle": MessageLookupByLibrary.simpleMessage("Мягко"),
    "paceNow": MessageLookupByLibrary.simpleMessage("Сразу"),
    "paceSteady": MessageLookupByLibrary.simpleMessage("Ровно"),
    "paidCoinsTo": m187,
    "paidOutNice": MessageLookupByLibrary.simpleMessage("Оплачено. Отлично."),
    "pairOrTypeCode": MessageLookupByLibrary.simpleMessage("или введите код"),
    "pairScanWithCamera": MessageLookupByLibrary.simpleMessage(
      "Откройте камеру на телефоне ребёнка и наведите на код",
    ),
    "pairStepAllow": MessageLookupByLibrary.simpleMessage(
      "Разрешите доступ к экранному времени",
    ),
    "pairStepInstall": m188,
    "pairStepTap": MessageLookupByLibrary.simpleMessage(
      "Нажмите «Я ребёнок» и введите код",
    ),
    "paired": MessageLookupByLibrary.simpleMessage("Связан"),
    "pairingCodeCaption": MessageLookupByLibrary.simpleMessage("Код связи"),
    "pairingShareText": m189,
    "parentAccount": MessageLookupByLibrary.simpleMessage("АККАУНТ РОДИТЕЛЯ"),
    "parentHomeScreen": MessageLookupByLibrary.simpleMessage(
      "Главный экран родителя",
    ),
    "parentInviteCodeTitle": MessageLookupByLibrary.simpleMessage(
      "Код приглашения родителя",
    ),
    "parentInviteShareText": m190,
    "parentName": MessageLookupByLibrary.simpleMessage("Родитель Safini"),
    "parentReviewsNext": MessageLookupByLibrary.simpleMessage(
      "Родитель проверит их дальше. Монеты придут после этого.",
    ),
    "parentSubtitle": MessageLookupByLibrary.simpleMessage(
      "Контролируй и награждай",
    ),
    "parentVoiceInstruction": MessageLookupByLibrary.simpleMessage(
      "Голос родителя",
    ),
    "parents": MessageLookupByLibrary.simpleMessage("Родители"),
    "parentsNote": MessageLookupByLibrary.simpleMessage("Заметка родителя"),
    "passwordHint": MessageLookupByLibrary.simpleMessage("Введите пароль"),
    "passwordLabel": MessageLookupByLibrary.simpleMessage("Пароль"),
    "passwordRequired": MessageLookupByLibrary.simpleMessage("Введите пароль"),
    "pause120": MessageLookupByLibrary.simpleMessage("2 часа"),
    "pause30": MessageLookupByLibrary.simpleMessage("30 минут"),
    "pause60": MessageLookupByLibrary.simpleMessage("1 час"),
    "pauseEnd": MessageLookupByLibrary.simpleMessage("Снять паузу"),
    "pauseOnBody": m191,
    "pauseSheetBody": MessageLookupByLibrary.simpleMessage(
      "Все приложения закроются сразу. Звонки и сообщения останутся.",
    ),
    "pauseSheetTitle": m192,
    "pauseShort": MessageLookupByLibrary.simpleMessage("Пауза"),
    "pauseUntil": m193,
    "pauseVoice": MessageLookupByLibrary.simpleMessage("Пауза"),
    "pendingApproval": MessageLookupByLibrary.simpleMessage("Ожидают проверки"),
    "percentToNextLevel": m194,
    "phoneConnectedBody": MessageLookupByLibrary.simpleMessage(
      "Теперь задания и лимиты работают на нём.",
    ),
    "phoneConnectedTitle": m195,
    "photoProofAsked": MessageLookupByLibrary.simpleMessage(
      "Запрошено фото-подтверждение",
    ),
    "photoRequired": MessageLookupByLibrary.simpleMessage(
      "Для этого задания нужно фото.",
    ),
    "photoUploadFailed": MessageLookupByLibrary.simpleMessage(
      "Не удалось загрузить фото. Попробуйте ещё раз.",
    ),
    "pickAtLeastOneDay": MessageLookupByLibrary.simpleMessage(
      "Выберите хотя бы один день.",
    ),
    "pillCheck": MessageLookupByLibrary.simpleMessage("Проверить"),
    "pillPaid": MessageLookupByLibrary.simpleMessage("Оплачено"),
    "pillWaiting": MessageLookupByLibrary.simpleMessage("Ждёт"),
    "placesCardAction": MessageLookupByLibrary.simpleMessage("Отметить школу"),
    "placesCardBody": m196,
    "placesCardTitle": m197,
    "planAccountTitle": MessageLookupByLibrary.simpleMessage("План и аккаунт"),
    "planLineAtTarget": m198,
    "planLineEase": m199,
    "planLineJump": m200,
    "planLineJumped": m201,
    "planLineStart": m202,
    "planLineStep": m203,
    "playVoice": MessageLookupByLibrary.simpleMessage("Слушать"),
    "poolUsedOf": m204,
    "poolUsedUp": m205,
    "portuguese": MessageLookupByLibrary.simpleMessage("Португальский"),
    "priceLabel": MessageLookupByLibrary.simpleMessage("Цена"),
    "privacyPolicy": MessageLookupByLibrary.simpleMessage(
      "Политика конфиденциальности",
    ),
    "privacyPolicyOpenFailed": MessageLookupByLibrary.simpleMessage(
      "Не удалось открыть политику конфиденциальности.",
    ),
    "privacyPolicySubtitle": MessageLookupByLibrary.simpleMessage(
      "Как Safini обрабатывает данные семьи",
    ),
    "prizeAskReviewBody": m206,
    "prizeAskReviewTitle": m207,
    "prizeAsked": MessageLookupByLibrary.simpleMessage(
      "Готово! Родитель увидит просьбу.",
    ),
    "prizeBlurb": MessageLookupByLibrary.simpleMessage(
      "Подарок вручит родитель. До этого монеты отложены.",
    ),
    "prizeHoldExplainer": m208,
    "prizeIdeaBackpack": MessageLookupByLibrary.simpleMessage("Новый рюкзак"),
    "prizeIdeaBike": MessageLookupByLibrary.simpleMessage("Новый велосипед"),
    "prizeIdeaBook": MessageLookupByLibrary.simpleMessage("Новая книга"),
    "prizeIdeaCinema": MessageLookupByLibrary.simpleMessage("Поход в кино"),
    "prizeIdeaIceCream": MessageLookupByLibrary.simpleMessage("Мороженое"),
    "prizeIdeaLego": MessageLookupByLibrary.simpleMessage("Набор Lego"),
    "prizeIdeaNewToy": MessageLookupByLibrary.simpleMessage("Новая игрушка"),
    "prizeIdeaPet": MessageLookupByLibrary.simpleMessage("Домашний питомец"),
    "prizeIdeaPizzaNight": MessageLookupByLibrary.simpleMessage("Вечер пиццы"),
    "prizeIdeaVideoGame": MessageLookupByLibrary.simpleMessage(
      "Новая видеоигра",
    ),
    "prizeIdeasTitle": MessageLookupByLibrary.simpleMessage("Идеи"),
    "prizeLabel": MessageLookupByLibrary.simpleMessage("Подарок"),
    "prizeNameHint": MessageLookupByLibrary.simpleMessage("Мороженое"),
    "prizeNameLabel": MessageLookupByLibrary.simpleMessage("Название"),
    "prizeNoteHint": MessageLookupByLibrary.simpleMessage("Только по выходным"),
    "prizeNoteLabel": MessageLookupByLibrary.simpleMessage("Заметка"),
    "prizePriceLabel": MessageLookupByLibrary.simpleMessage("Цена"),
    "prizeWaiting": MessageLookupByLibrary.simpleMessage("Ждёт"),
    "prizeWaitingBody": MessageLookupByLibrary.simpleMessage(
      "Родитель увидит. Монеты отложены, пока он не ответит.",
    ),
    "prizeWaitingForYou": m209,
    "prizesBody": m210,
    "prizesFootnote": MessageLookupByLibrary.simpleMessage(
      "Настоящие подарки от родителя. Копи, проси - и родитель вручит.",
    ),
    "prizesFor": m211,
    "prizesTab": MessageLookupByLibrary.simpleMessage("Подарки"),
    "proActivating": MessageLookupByLibrary.simpleMessage(
      "Оплата прошла. Pro включится через минуту.",
    ),
    "proActiveTitle": MessageLookupByLibrary.simpleMessage(
      "У вашей семьи Safini Pro",
    ),
    "proActiveUntil": m212,
    "proBuyOnWeb": MessageLookupByLibrary.simpleMessage("Управлять аккаунтом"),
    "proFailed": MessageLookupByLibrary.simpleMessage(
      "Покупка не прошла. Попробуйте ещё раз.",
    ),
    "proFeatureApps": MessageLookupByLibrary.simpleMessage(
      "Лимиты на все приложения, а не только на пять",
    ),
    "proFeatureChildren": MessageLookupByLibrary.simpleMessage(
      "Все дети, а не только один",
    ),
    "proFeatureFini": MessageLookupByLibrary.simpleMessage(
      "Fini ведёт ваш план шаг за шагом",
    ),
    "proFeatureParents": MessageLookupByLibrary.simpleMessage(
      "Второй родитель в семье",
    ),
    "proFeaturePlaces": MessageLookupByLibrary.simpleMessage(
      "До 10 мест на карте, а не одно",
    ),
    "proFeatureTasks": MessageLookupByLibrary.simpleMessage(
      "Неограниченные повторяющиеся задания",
    ),
    "proHeadline": MessageLookupByLibrary.simpleMessage(
      "Один план на всю семью",
    ),
    "proLede": MessageLookupByLibrary.simpleMessage(
      "Действует для обоих родителей и всех детей. Отменить можно в любой момент.",
    ),
    "proLegal": MessageLookupByLibrary.simpleMessage(
      "Оплата списывается с вашего Apple ID. Подписка продлевается автоматически по той же цене, если не отменить её минимум за 24 часа до конца периода. Управлять подпиской и отменить её можно в настройках App Store.",
    ),
    "proLegalTrial": MessageLookupByLibrary.simpleMessage(
      "Во время бесплатного периода ничего не списывается. Отмените минимум за 24 часа до его конца, и вы ничего не заплатите; иначе подписка начнётся, когда он закончится.",
    ),
    "proLegalWeb": MessageLookupByLibrary.simpleMessage(
      "Оплата проходит на safini.fun через нашего реселлера Paddle. Подписка продлевается автоматически по той же цене, пока вы её не отмените. Управлять подпиской и отменить её можно в аккаунте Safini на safini.fun.",
    ),
    "proLockedBody": m213,
    "proLockedTitle": m214,
    "proManage": MessageLookupByLibrary.simpleMessage("Управлять подпиской"),
    "proManageOnWeb": MessageLookupByLibrary.simpleMessage(
      "Управлять на safini.fun",
    ),
    "proMonthly": MessageLookupByLibrary.simpleMessage("Помесячно"),
    "proNothingToRestore": MessageLookupByLibrary.simpleMessage(
      "На этом Apple ID нет подписки Safini Pro.",
    ),
    "proPaidByOtherParent": MessageLookupByLibrary.simpleMessage(
      "Safini Pro оплачивает другой родитель в вашей семье. Изменить или отменить подписку может только он.",
    ),
    "proPaymentIssue": MessageLookupByLibrary.simpleMessage(
      "Apple не смог списать оплату. Обновите карту, чтобы сохранить Pro.",
    ),
    "proPending": MessageLookupByLibrary.simpleMessage(
      "Ждём подтверждения. Pro включится сразу после него.",
    ),
    "proPerMonth": m215,
    "proPerYear": m216,
    "proRenewsOn": m217,
    "proRestore": MessageLookupByLibrary.simpleMessage("Восстановить покупки"),
    "proRestored": MessageLookupByLibrary.simpleMessage(
      "Safini Pro восстановлен.",
    ),
    "proSave": m218,
    "proSettingsFree": MessageLookupByLibrary.simpleMessage("Бесплатный план"),
    "proStartTrial": MessageLookupByLibrary.simpleMessage(
      "Начать бесплатный период",
    ),
    "proStoreUnavailable": MessageLookupByLibrary.simpleMessage(
      "Не удалось связаться с App Store.",
    ),
    "proSubscribe": MessageLookupByLibrary.simpleMessage("Оформить подписку"),
    "proTerms": MessageLookupByLibrary.simpleMessage("Условия использования"),
    "proTitle": MessageLookupByLibrary.simpleMessage("Safini Pro"),
    "proTrialDays": m219,
    "proTrialMonths": m220,
    "proTrialThen": m221,
    "proTrialUntil": m222,
    "proTrialWeeks": m223,
    "proTrialYears": m224,
    "proWebFailed": MessageLookupByLibrary.simpleMessage(
      "Не удалось открыть safini.fun. Попробуйте ещё раз.",
    ),
    "proWebLede": MessageLookupByLibrary.simpleMessage(
      "План и оплата управляются в вашем аккаунте Safini. Входить заново не нужно. Есть промокод? Введите его ниже.",
    ),
    "proWelcome": MessageLookupByLibrary.simpleMessage(
      "Добро пожаловать в Safini Pro!",
    ),
    "proYearly": MessageLookupByLibrary.simpleMessage("На год"),
    "profile": MessageLookupByLibrary.simpleMessage("Профиль"),
    "profileUpdated": MessageLookupByLibrary.simpleMessage("Сохранено"),
    "promoAlreadyPro": MessageLookupByLibrary.simpleMessage(
      "У вашей семьи уже есть Safini Pro.",
    ),
    "promoAlreadyUsed": MessageLookupByLibrary.simpleMessage(
      "Ваша семья уже использовала этот промокод.",
    ),
    "promoApplied": MessageLookupByLibrary.simpleMessage(
      "Промокод применён. У вашей семьи Safini Pro.",
    ),
    "promoApply": MessageLookupByLibrary.simpleMessage("Применить"),
    "promoDiscountApplied": MessageLookupByLibrary.simpleMessage(
      "Скидка применена. Новая цена уже в тарифах.",
    ),
    "promoFailed": MessageLookupByLibrary.simpleMessage(
      "Не удалось проверить код. Попробуйте ещё раз.",
    ),
    "promoHint": MessageLookupByLibrary.simpleMessage("Введите код"),
    "promoInvalid": MessageLookupByLibrary.simpleMessage(
      "Этот промокод недействителен.",
    ),
    "promoRedeemAppStore": MessageLookupByLibrary.simpleMessage(
      "Активировать код App Store",
    ),
    "promoTitle": MessageLookupByLibrary.simpleMessage("Промокод"),
    "promoTooMany": MessageLookupByLibrary.simpleMessage(
      "Слишком много попыток. Подождите несколько минут и попробуйте снова.",
    ),
    "promoUsedUp": MessageLookupByLibrary.simpleMessage(
      "Этот промокод уже закончился.",
    ),
    "proofPhotoFailed": MessageLookupByLibrary.simpleMessage(
      "Не удалось загрузить фото",
    ),
    "pwAll": MessageLookupByLibrary.simpleMessage("Все"),
    "pwChangesTitle": m225,
    "pwChargeMonth": m226,
    "pwChargeYear": m227,
    "pwClose": MessageLookupByLibrary.simpleMessage("Закрыть"),
    "pwCodeApplied": m228,
    "pwCompareTitle": MessageLookupByLibrary.simpleMessage(
      "Бесплатно и Safini Pro",
    ),
    "pwDays": m229,
    "pwEyebrowPlan": m230,
    "pwFaqCancelA": MessageLookupByLibrary.simpleMessage(
      "В настройках iPhone, в разделе с вашим именем и «Подписки», в два касания. Отмените до конца пробного периода, и списаний не будет.",
    ),
    "pwFaqCancelQ": MessageLookupByLibrary.simpleMessage("Как отменить?"),
    "pwFaqCancelWebA": MessageLookupByLibrary.simpleMessage(
      "В аккаунте Safini на safini.fun, в два касания. Safini Pro работает до конца оплаченного периода.",
    ),
    "pwFaqKnowA": MessageLookupByLibrary.simpleMessage(
      "Да. Ребёнок видит дневной лимит и зарабатывает время заданиями, поэтому всё честно и без секретов.",
    ),
    "pwFaqKnowQ": MessageLookupByLibrary.simpleMessage(
      "Ребёнок увидит лимиты?",
    ),
    "pwFaqPartnerA": MessageLookupByLibrary.simpleMessage(
      "Нет. Оба родителя и все дети пользуются одной подпиской Safini Pro.",
    ),
    "pwFaqPartnerQ": MessageLookupByLibrary.simpleMessage(
      "Второму родителю тоже платить?",
    ),
    "pwFaqStopA": MessageLookupByLibrary.simpleMessage(
      "Safini вернётся к бесплатному тарифу. Лимиты и задания продолжат работать, Fini перестанет снижать лимиты по плану.",
    ),
    "pwFaqStopQ": MessageLookupByLibrary.simpleMessage(
      "Что будет, если перестать платить?",
    ),
    "pwFaqTitle": MessageLookupByLibrary.simpleMessage("Частые вопросы"),
    "pwFree": MessageLookupByLibrary.simpleMessage("Бесплатно"),
    "pwFreeFlag": m231,
    "pwIntroFor": m232,
    "pwMonths": m233,
    "pwNoTrial": MessageLookupByLibrary.simpleMessage("Без пробного периода"),
    "pwNoTrialMonthly": MessageLookupByLibrary.simpleMessage(
      "Без пробного периода, оплата раз в месяц",
    ),
    "pwNowCard": MessageLookupByLibrary.simpleMessage(
      "в день сейчас, по вашей оценке",
    ),
    "pwPerMonth": m234,
    "pwPerWeek": m235,
    "pwPerYear": m236,
    "pwRemindBody": MessageLookupByLibrary.simpleMessage(
      "Напомним до конца пробного периода.",
    ),
    "pwRowApps": MessageLookupByLibrary.simpleMessage("Приложения с лимитами"),
    "pwRowChildren": MessageLookupByLibrary.simpleMessage("Дети"),
    "pwRowFini": MessageLookupByLibrary.simpleMessage("Недельный план Fini"),
    "pwRowParent": MessageLookupByLibrary.simpleMessage("Второй родитель"),
    "pwRowReport": MessageLookupByLibrary.simpleMessage("Отчёт в воскресенье"),
    "pwRowTasks": MessageLookupByLibrary.simpleMessage("Повторяющиеся задания"),
    "pwSecured": MessageLookupByLibrary.simpleMessage("Оплата через Apple"),
    "pwSecuredWeb": MessageLookupByLibrary.simpleMessage(
      "Безопасная оплата через Paddle",
    ),
    "pwShortTitle": m237,
    "pwTargetCard": MessageLookupByLibrary.simpleMessage(
      "в день, плюс время за задания",
    ),
    "pwTitlePlanTrial": m238,
    "pwTitleTrial": m239,
    "pwToday": m240,
    "pwTodayBody": MessageLookupByLibrary.simpleMessage(
      "Открываются все функции Pro. Fini запускает план.",
    ),
    "pwUnderIntroMonth": m241,
    "pwUnderIntroYear": m242,
    "pwUnderMonth": m243,
    "pwUnderTrialYear": m244,
    "pwUnderYear": m245,
    "pwYears": m246,
    "questsDone": MessageLookupByLibrary.simpleMessage("Заданий выполнено"),
    "questsText": MessageLookupByLibrary.simpleMessage("Задания"),
    "quietLost": m247,
    "quietLostBody": MessageLookupByLibrary.simpleMessage(
      "Проверьте, что телефон включён и на нём есть интернет.",
    ),
    "quietNoAccess": m248,
    "quietNoAccessBody": MessageLookupByLibrary.simpleMessage(
      "Откройте Safini на телефоне ребёнка и включите доступ, о котором она попросит.",
    ),
    "quietNotConnected": m249,
    "quietNotConnectedBody": MessageLookupByLibrary.simpleMessage(
      "Откройте «Семья», чтобы подключить его.",
    ),
    "quietNotUsed": m250,
    "quietNotUsedGirl": m251,
    "quietSignedOut": m252,
    "quietSignedOutBody": MessageLookupByLibrary.simpleMessage(
      "Лимиты не работают, пока на нём снова не войдут.",
    ),
    "rateApp": MessageLookupByLibrary.simpleMessage("Оценить Safini"),
    "readFor20Mins": MessageLookupByLibrary.simpleMessage("Читать 20 м"),
    "readyToSpend": MessageLookupByLibrary.simpleMessage(
      "Готовы потратить монеты?",
    ),
    "readyWhenYouAre": MessageLookupByLibrary.simpleMessage("Можно начинать"),
    "realWorldTasks": MessageLookupByLibrary.simpleMessage("Задания в жизни"),
    "reconnectCodeValid": MessageLookupByLibrary.simpleMessage(
      "Код повторной связи · 24 часа",
    ),
    "reconnectMovesProfile": m253,
    "reconnectWithCode": MessageLookupByLibrary.simpleMessage(
      "Связать заново по коду",
    ),
    "recordVoiceInstruction": MessageLookupByLibrary.simpleMessage(
      "Записать голосовую инструкцию",
    ),
    "recordingVoice": MessageLookupByLibrary.simpleMessage("Запись"),
    "redeemExplainer": m254,
    "redoNoteHint": MessageLookupByLibrary.simpleMessage(
      "Что исправить? Необязательно.",
    ),
    "reject": MessageLookupByLibrary.simpleMessage("Отклонить"),
    "remaining": MessageLookupByLibrary.simpleMessage("Осталось"),
    "remainingTime": m255,
    "removeChild": MessageLookupByLibrary.simpleMessage(
      "Удалить аккаунт ребёнка",
    ),
    "removeChildConfirmBody": m256,
    "removeChildConfirmTitle": m257,
    "removeChildDeletedSuccess": m258,
    "removeChildError": MessageLookupByLibrary.simpleMessage(
      "Не удалось удалить аккаунт ребёнка. Попробуйте снова.",
    ),
    "removeChildForbidden": MessageLookupByLibrary.simpleMessage(
      "У вас нет прав на удаление этого аккаунта.",
    ),
    "removeChildInProgress": MessageLookupByLibrary.simpleMessage(
      "Удаляем аккаунт ребёнка…",
    ),
    "removeChildNetworkError": MessageLookupByLibrary.simpleMessage(
      "Не удалось подключиться. Проверьте интернет и попробуйте снова.",
    ),
    "removeChildNotFound": MessageLookupByLibrary.simpleMessage(
      "Этого ребёнка больше нет в вашей семье. Список семьи обновлён.",
    ),
    "removeChildRefreshError": MessageLookupByLibrary.simpleMessage(
      "Аккаунт ребёнка удалён, но не удалось обновить список семьи. Попробуйте обновить его ещё раз.",
    ),
    "removeChildUnauthorized": MessageLookupByLibrary.simpleMessage(
      "Сессия истекла. Войдите снова, чтобы удалить аккаунт ребёнка.",
    ),
    "removeFromFamily": MessageLookupByLibrary.simpleMessage("Убрать из семьи"),
    "removeLimit": MessageLookupByLibrary.simpleMessage("Убрать лимит"),
    "removeParent": MessageLookupByLibrary.simpleMessage("Удалить из семьи"),
    "removeParentConfirmBody": MessageLookupByLibrary.simpleMessage(
      "Вы уверены, что хотите удалить этого родителя из семьи?",
    ),
    "removeParentConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "Удалить родителя?",
    ),
    "removePrize": MessageLookupByLibrary.simpleMessage("Удалить подарок"),
    "removeVoice": MessageLookupByLibrary.simpleMessage("Удалить"),
    "repeatDaily": MessageLookupByLibrary.simpleMessage("Каждый день"),
    "repeatDailyShort": MessageLookupByLibrary.simpleMessage("Ежедневно"),
    "repeatLabel": MessageLookupByLibrary.simpleMessage("Повтор"),
    "repeatOnce": MessageLookupByLibrary.simpleMessage("Один раз"),
    "repeatWeekly": MessageLookupByLibrary.simpleMessage("По дням"),
    "repeatWeeklyShort": MessageLookupByLibrary.simpleMessage("Еженедельно"),
    "rerecordVoice": MessageLookupByLibrary.simpleMessage("Записать заново"),
    "retakePhoto": MessageLookupByLibrary.simpleMessage("Переснять"),
    "retry": MessageLookupByLibrary.simpleMessage("Повторить"),
    "reviewNoteHint": MessageLookupByLibrary.simpleMessage("Необязательно"),
    "reviewTaskSheetTitle": MessageLookupByLibrary.simpleMessage(
      "Проверить задание",
    ),
    "rewardBlurbAppTime": MessageLookupByLibrary.simpleMessage(
      "Добавится сразу. Используй сегодня, в полночь сгорит.",
    ),
    "rewardBlurbAvatar": MessageLookupByLibrary.simpleMessage(
      "Надень на аватар. Останется у тебя.",
    ),
    "rewardFieldLabel": MessageLookupByLibrary.simpleMessage("Награда"),
    "rewardStore": MessageLookupByLibrary.simpleMessage("Магазин наград"),
    "rewardsForYou": MessageLookupByLibrary.simpleMessage("Награды для тебя"),
    "roleLabel": MessageLookupByLibrary.simpleMessage("Роль"),
    "roleOwner": MessageLookupByLibrary.simpleMessage("Владелец"),
    "roleParent": MessageLookupByLibrary.simpleMessage("Родитель"),
    "roleSelectionSubtitle": MessageLookupByLibrary.simpleMessage(
      "Как вы будете использовать Safini?",
    ),
    "russian": MessageLookupByLibrary.simpleMessage("Русский"),
    "sat": MessageLookupByLibrary.simpleMessage("СБ"),
    "save": MessageLookupByLibrary.simpleMessage("Сохранить"),
    "saveChanges": MessageLookupByLibrary.simpleMessage("Сохранить изменения"),
    "saveForName": m259,
    "saveMyLook": MessageLookupByLibrary.simpleMessage("Сохранить вид!"),
    "savedForName": m260,
    "scopeEveryone": MessageLookupByLibrary.simpleMessage("Все"),
    "screenTime": MessageLookupByLibrary.simpleMessage("Экранное время"),
    "screenTimeAllApps": MessageLookupByLibrary.simpleMessage(
      "Сегодня во всех приложениях",
    ),
    "screenTimeCap": MessageLookupByLibrary.simpleMessage(
      "Экранное время в день",
    ),
    "screenTimeCapHint": MessageLookupByLibrary.simpleMessage(
      "На все приложения вместе. Если выключено, только лимиты приложений.",
    ),
    "sectionAccount": MessageLookupByLibrary.simpleMessage("Аккаунт"),
    "sectionAlerts": MessageLookupByLibrary.simpleMessage("Оповещения"),
    "sectionApp": MessageLookupByLibrary.simpleMessage("Приложение"),
    "seeAllApps": MessageLookupByLibrary.simpleMessage(
      "Все приложения на телефоне",
    ),
    "seeAllRewards": MessageLookupByLibrary.simpleMessage("Все"),
    "selectLanguage": MessageLookupByLibrary.simpleMessage("Выберите язык"),
    "sendCodeToPhone": m261,
    "sendWish": MessageLookupByLibrary.simpleMessage("Отправить"),
    "sentForApproval": MessageLookupByLibrary.simpleMessage(
      "Отправлено на проверку",
    ),
    "separateSpaceBody": MessageLookupByLibrary.simpleMessage(
      "На телефоне ребёнка есть защищённая папка, личное пространство, рабочий профиль или клоны приложений. Там Safini не видит приложения и не может их ограничить.",
    ),
    "separateSpaceTime": m262,
    "separateSpaceTitle": MessageLookupByLibrary.simpleMessage(
      "Приложения в отдельном пространстве не ограничены",
    ),
    "setUpANewProfile": MessageLookupByLibrary.simpleMessage(
      "Создать новый профиль",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("Настройки"),
    "setupStepAppLock": MessageLookupByLibrary.simpleMessage(
      "Поставить PIN-код",
    ),
    "setupStepChild": MessageLookupByLibrary.simpleMessage("Добавить ребёнка"),
    "setupStepLimit": MessageLookupByLibrary.simpleMessage(
      "Задать дневной лимит",
    ),
    "setupStepPhone": MessageLookupByLibrary.simpleMessage(
      "Подключить телефон",
    ),
    "setupStepPrize": MessageLookupByLibrary.simpleMessage("Добавить подарок"),
    "setupStepTask": MessageLookupByLibrary.simpleMessage("Создать задание"),
    "setupYourFamily": MessageLookupByLibrary.simpleMessage("Настройте семью"),
    "shareApp": MessageLookupByLibrary.simpleMessage("Поделиться Safini"),
    "shareAppFailed": MessageLookupByLibrary.simpleMessage(
      "Не удалось открыть меню «Поделиться».",
    ),
    "shareAppMessage": MessageLookupByLibrary.simpleMessage(
      "Посмотри Safini. Дети зарабатывают экранное время, выполняя задания!",
    ),
    "shareAppSubtitle": MessageLookupByLibrary.simpleMessage(
      "Пригласите друзей",
    ),
    "shareInviteLink": MessageLookupByLibrary.simpleMessage(
      "Отправить ссылку-приглашение",
    ),
    "showAllAppsCount": m263,
    "showFewerApps": MessageLookupByLibrary.simpleMessage("Свернуть"),
    "signInAction": MessageLookupByLibrary.simpleMessage("Войти"),
    "signInError": MessageLookupByLibrary.simpleMessage(
      "Не удалось войти. Попробуйте ещё раз.",
    ),
    "signedInSuccess": MessageLookupByLibrary.simpleMessage("Вход выполнен"),
    "signingIn": MessageLookupByLibrary.simpleMessage("Вход..."),
    "signoutAllow": MessageLookupByLibrary.simpleMessage("Разрешить"),
    "signoutAskAgain": MessageLookupByLibrary.simpleMessage(
      "Попросить ещё раз",
    ),
    "signoutAskBody": MessageLookupByLibrary.simpleMessage(
      "После выхода лимиты приложений отключатся, поэтому нужно согласие родителя. Мы отправили ему запрос.",
    ),
    "signoutAskTitle": MessageLookupByLibrary.simpleMessage(
      "Попроси родителя разрешить выход",
    ),
    "signoutDenied": MessageLookupByLibrary.simpleMessage(
      "Родитель не разрешил, поэтому ты остаёшься в аккаунте.",
    ),
    "signoutEnded": MessageLookupByLibrary.simpleMessage(
      "Запрос больше не действует. Попроси ещё раз, если всё ещё нужно выйти.",
    ),
    "signoutKeep": MessageLookupByLibrary.simpleMessage("Не выходить"),
    "signoutReviewMeta": m264,
    "signoutReviewTitle": m265,
    "signoutTypeCode": MessageLookupByLibrary.simpleMessage(
      "Или введи код, который назовёт родитель",
    ),
    "signoutWaiting": MessageLookupByLibrary.simpleMessage("Ждём ответа…"),
    "signoutWrongCode": m266,
    "snowAwayBody": MessageLookupByLibrary.simpleMessage("Fini замело снегом"),
    "snowAwayTitle": MessageLookupByLibrary.simpleMessage("Давно тебя не было"),
    "snowBackBody": MessageLookupByLibrary.simpleMessage(
      "Fini проснулся и ждёт тебя",
    ),
    "snowBackTitle": MessageLookupByLibrary.simpleMessage("Ура, ты снова тут!"),
    "snowWipeBody": MessageLookupByLibrary.simpleMessage(
      "Проведи пальцем по экрану",
    ),
    "snowWipeTitle": MessageLookupByLibrary.simpleMessage("Сотри снег"),
    "spanish": MessageLookupByLibrary.simpleMessage("Испанский"),
    "spendYourTimeCoins": MessageLookupByLibrary.simpleMessage(
      "Потратьте свои монеты времени",
    ),
    "splashGoodNight": MessageLookupByLibrary.simpleMessage("Спокойной ночи"),
    "splashTagline": MessageLookupByLibrary.simpleMessage(
      "Экранное время без ссор",
    ),
    "statCoins": MessageLookupByLibrary.simpleMessage("Монет"),
    "statDayStreak": MessageLookupByLibrary.simpleMessage("Дней подряд"),
    "statTasksDone": MessageLookupByLibrary.simpleMessage("Заданий"),
    "statusActive": MessageLookupByLibrary.simpleMessage("АКТИВНО"),
    "statusDone": MessageLookupByLibrary.simpleMessage("ГОТОВО"),
    "statusPending": MessageLookupByLibrary.simpleMessage("ОЖИДАЕТ"),
    "step1of2": MessageLookupByLibrary.simpleMessage(
      "Шаг 1 из 2 - других детей можно добавить позже.",
    ),
    "step2of2": MessageLookupByLibrary.simpleMessage(
      "Шаг 2 из 2 - код действует 24 часа.",
    ),
    "steps": MessageLookupByLibrary.simpleMessage("Шаги"),
    "stepsChangeText": MessageLookupByLibrary.simpleMessage(
      "+12% по сравнению со вчера",
    ),
    "stepsToday": MessageLookupByLibrary.simpleMessage("Шагов сегодня"),
    "stopRecording": MessageLookupByLibrary.simpleMessage("Стоп"),
    "store": MessageLookupByLibrary.simpleMessage("Магазин"),
    "storeAppTimeTab": MessageLookupByLibrary.simpleMessage("Время"),
    "storeAvatarTab": MessageLookupByLibrary.simpleMessage("Аватар"),
    "storeEmptyNow": MessageLookupByLibrary.simpleMessage("Пока здесь пусто"),
    "storeSubtitle": MessageLookupByLibrary.simpleMessage(
      "Твои монеты, твой выбор",
    ),
    "streakText": MessageLookupByLibrary.simpleMessage("Подряд"),
    "sun": MessageLookupByLibrary.simpleMessage("ВС"),
    "supabaseConfigMissing": MessageLookupByLibrary.simpleMessage(
      "Не заданы URL или anon-ключ Supabase. Укажите SUPABASE_URL и SUPABASE_ANON_KEY при запуске.",
    ),
    "surname": MessageLookupByLibrary.simpleMessage("Фамилия"),
    "switchToKidMode": MessageLookupByLibrary.simpleMessage(
      "Режим ребенка / Выход",
    ),
    "tabFamily": MessageLookupByLibrary.simpleMessage("Семья"),
    "tabFini": MessageLookupByLibrary.simpleMessage("Fini"),
    "tabLimits": MessageLookupByLibrary.simpleMessage("Лимиты"),
    "tabMe": MessageLookupByLibrary.simpleMessage("Я"),
    "tabStore": MessageLookupByLibrary.simpleMessage("Магазин"),
    "tabTasks": MessageLookupByLibrary.simpleMessage("Задания"),
    "tabToday": MessageLookupByLibrary.simpleMessage("Сегодня"),
    "tagline": MessageLookupByLibrary.simpleMessage(
      "Учись. Зарабатывай. Играй.",
    ),
    "takePhoto": MessageLookupByLibrary.simpleMessage("Сделать фото"),
    "taskApprovedMessage": MessageLookupByLibrary.simpleMessage(
      "Задание одобрено!",
    ),
    "taskChessSub": MessageLookupByLibrary.simpleMessage("Освой доску"),
    "taskChessTitle": MessageLookupByLibrary.simpleMessage("Урок шахмат"),
    "taskCount": m267,
    "taskCreatedMessage": MessageLookupByLibrary.simpleMessage(
      "Задание создано!",
    ),
    "taskDeletedMessage": MessageLookupByLibrary.simpleMessage(
      "Задание удалено.",
    ),
    "taskDetailsHint": MessageLookupByLibrary.simpleMessage(
      "Что считается выполненным? Необязательно.",
    ),
    "taskDuolingoSub": MessageLookupByLibrary.simpleMessage("Бонус за серию!"),
    "taskDuolingoTitle": MessageLookupByLibrary.simpleMessage(
      "Пройти Duolingo",
    ),
    "taskFieldLabel": MessageLookupByLibrary.simpleMessage("Задание"),
    "taskFiniApproved": MessageLookupByLibrary.simpleMessage("Одобрено Fini"),
    "taskFiniCheck": MessageLookupByLibrary.simpleMessage(
      "Пусть Fini проверит",
    ),
    "taskFiniCheckSub": MessageLookupByLibrary.simpleMessage(
      "Fini сверит задание со временем в приложениях за сегодня и фото, если оно есть, и одобрит, только если всё ясно. Отменить можно в течение 24 ч.",
    ),
    "taskFiniCheckingTask": MessageLookupByLibrary.simpleMessage(
      "Fini проверяет",
    ),
    "taskFiniNoSignals": MessageLookupByLibrary.simpleMessage(
      "Fini: сегодня нечего проверить, ни времени в приложениях, ни фото",
    ),
    "taskFiniSawApp": m268,
    "taskFiniSawPhoto": m269,
    "taskFiniUndo": MessageLookupByLibrary.simpleMessage("Отменить"),
    "taskGroupSummary": m270,
    "taskIdeaBrushTeethDetails": MessageLookupByLibrary.simpleMessage(
      "Почисти зубы две минуты после сна и пришли фото.",
    ),
    "taskIdeaBrushTeethTitle": MessageLookupByLibrary.simpleMessage(
      "Почистить зубы утром",
    ),
    "taskIdeaDuolingoDetails": MessageLookupByLibrary.simpleMessage(
      "Пройди сегодня хотя бы один урок в Duolingo.",
    ),
    "taskIdeaDuolingoTitle": MessageLookupByLibrary.simpleMessage(
      "Пройти урок в Duolingo",
    ),
    "taskIdeaExerciseDetails": MessageLookupByLibrary.simpleMessage(
      "Активно подвигайся дома или на улице не меньше 20 минут.",
    ),
    "taskIdeaExerciseTitle": MessageLookupByLibrary.simpleMessage(
      "Позаниматься 20 минут",
    ),
    "taskIdeaFeedPetDetails": MessageLookupByLibrary.simpleMessage(
      "Дай питомцу подходящий корм и свежую воду.",
    ),
    "taskIdeaFeedPetTitle": MessageLookupByLibrary.simpleMessage(
      "Покормить питомца",
    ),
    "taskIdeaHomeworkDetails": MessageLookupByLibrary.simpleMessage(
      "Выполни задания, которые задали на следующий учебный день.",
    ),
    "taskIdeaHomeworkTitle": MessageLookupByLibrary.simpleMessage(
      "Сделать домашнее задание",
    ),
    "taskIdeaMakeBedDetails": MessageLookupByLibrary.simpleMessage(
      "Аккуратно заправь кровать после подъёма и пришли фото.",
    ),
    "taskIdeaMakeBedTitle": MessageLookupByLibrary.simpleMessage(
      "Заправить кровать",
    ),
    "taskIdeaPackSchoolBagDetails": MessageLookupByLibrary.simpleMessage(
      "Собери книги и принадлежности на следующий учебный день.",
    ),
    "taskIdeaPackSchoolBagTitle": MessageLookupByLibrary.simpleMessage(
      "Собрать школьный рюкзак",
    ),
    "taskIdeaPracticeInstrumentDetails": MessageLookupByLibrary.simpleMessage(
      "Позанимайся на музыкальном инструменте не меньше 20 минут.",
    ),
    "taskIdeaPracticeInstrumentTitle": MessageLookupByLibrary.simpleMessage(
      "Позаниматься на инструменте",
    ),
    "taskIdeaPutAwayLaundryDetails": MessageLookupByLibrary.simpleMessage(
      "Сложи чистую одежду и убери её в нужные ящики.",
    ),
    "taskIdeaPutAwayLaundryTitle": MessageLookupByLibrary.simpleMessage(
      "Убрать чистую одежду",
    ),
    "taskIdeaPutAwayToysDetails": MessageLookupByLibrary.simpleMessage(
      "Убери все игрушки в коробки или на полки.",
    ),
    "taskIdeaPutAwayToysTitle": MessageLookupByLibrary.simpleMessage(
      "Убрать игрушки",
    ),
    "taskIdeaRead20Details": MessageLookupByLibrary.simpleMessage(
      "Почитай книгу не меньше 20 минут, не отвлекаясь на приложения.",
    ),
    "taskIdeaRead20Title": MessageLookupByLibrary.simpleMessage(
      "Читать 20 минут",
    ),
    "taskIdeaSetTableDetails": MessageLookupByLibrary.simpleMessage(
      "Поставь тарелки, чашки и приборы для семейной еды.",
    ),
    "taskIdeaSetTableTitle": MessageLookupByLibrary.simpleMessage(
      "Накрыть на стол",
    ),
    "taskIdeaSolvePuzzleDetails": MessageLookupByLibrary.simpleMessage(
      "Реши одну подходящую по возрасту головоломку, загадку или шахматную задачу.",
    ),
    "taskIdeaSolvePuzzleTitle": MessageLookupByLibrary.simpleMessage(
      "Решить головоломку",
    ),
    "taskIdeaTidyRoomDetails": MessageLookupByLibrary.simpleMessage(
      "Разложи вещи по местам и освободи пол.",
    ),
    "taskIdeaTidyRoomTitle": MessageLookupByLibrary.simpleMessage(
      "Убрать в комнате",
    ),
    "taskIdeaWaterPlantsDetails": MessageLookupByLibrary.simpleMessage(
      "Проверь растения и полей те, которым нужна вода.",
    ),
    "taskIdeaWaterPlantsTitle": MessageLookupByLibrary.simpleMessage(
      "Полить растения",
    ),
    "taskIdeasEmptyTitle": MessageLookupByLibrary.simpleMessage(
      "Пока нет заданий",
    ),
    "taskIdeasHint": MessageLookupByLibrary.simpleMessage(
      "Нажмите на идею, проверьте детали и добавьте.",
    ),
    "taskIdeasMoreTitle": MessageLookupByLibrary.simpleMessage("Ещё идеи"),
    "taskPuzzleSub": MessageLookupByLibrary.simpleMessage("Зарядка для ума"),
    "taskPuzzleTitle": MessageLookupByLibrary.simpleMessage(
      "Логическая головоломка",
    ),
    "taskReadingSub": MessageLookupByLibrary.simpleMessage("Расширяй кругозор"),
    "taskReadingTitle": MessageLookupByLibrary.simpleMessage("Читать 20 м"),
    "taskRejectedMessage": MessageLookupByLibrary.simpleMessage(
      "Задание отклонено.",
    ),
    "taskRoomSub": MessageLookupByLibrary.simpleMessage("Ежедневное дело"),
    "taskRoomTitle": MessageLookupByLibrary.simpleMessage("Убраться в комнате"),
    "taskScopeLine": m271,
    "taskStepsSub": MessageLookupByLibrary.simpleMessage("Больше движения!"),
    "taskStepsTitle": MessageLookupByLibrary.simpleMessage(
      "Пройти 5,000 шагов",
    ),
    "taskSubmittedForReview": MessageLookupByLibrary.simpleMessage(
      "Отправлено родителю",
    ),
    "taskTemplatesTitle": MessageLookupByLibrary.simpleMessage("Шаблоны"),
    "taskTitleHint": MessageLookupByLibrary.simpleMessage("Полить цветы"),
    "taskUpdatedMessage": MessageLookupByLibrary.simpleMessage(
      "Задание обновлено!",
    ),
    "tasks": MessageLookupByLibrary.simpleMessage("Задания"),
    "tasksAndRewards": MessageLookupByLibrary.simpleMessage(
      "Задания и награды",
    ),
    "tasksLeftCoinsOnTable": m272,
    "theirNote": MessageLookupByLibrary.simpleMessage("Его заметка"),
    "theyInstallSafini": MessageLookupByLibrary.simpleMessage(
      "Пусть установят Safini, войдут и введут этот код.",
    ),
    "thisWeek": MessageLookupByLibrary.simpleMessage("На этой неделе"),
    "thu": MessageLookupByLibrary.simpleMessage("ЧТ"),
    "timeCoins": MessageLookupByLibrary.simpleMessage("Монеты времени"),
    "timeLeft": m273,
    "timeUsed": m274,
    "tip1": MessageLookupByLibrary.simpleMessage(
      "Ставьте значимые задачи, которые учат ответственности",
    ),
    "tip2": MessageLookupByLibrary.simpleMessage(
      "Балансируйте экранное время с прогулками на улице",
    ),
    "tip3": MessageLookupByLibrary.simpleMessage(
      "Празднуйте достижения вместе с ребенком",
    ),
    "tip4": MessageLookupByLibrary.simpleMessage(
      "Настраивайте стоимость монет в зависимости от усилий",
    ),
    "tipsForParents": MessageLookupByLibrary.simpleMessage("Советы родителям"),
    "toGo": m275,
    "todayOffline": MessageLookupByLibrary.simpleMessage("Нет связи"),
    "todayOfflineBody": MessageLookupByLibrary.simpleMessage(
      "Задания появятся, когда будет интернет. Потяни вниз, чтобы обновить.",
    ),
    "todaysQuests": MessageLookupByLibrary.simpleMessage("Сегодняшние задания"),
    "tourChildFriendsBody": MessageLookupByLibrary.simpleMessage(
      "Добавь друга по его 6-значному ID Safini.",
    ),
    "tourChildFriendsTitle": MessageLookupByLibrary.simpleMessage(
      "Твои друзья",
    ),
    "tourChildMeBody": MessageLookupByLibrary.simpleMessage(
      "Твой аватар, уровень и значки.",
    ),
    "tourChildMeTitle": MessageLookupByLibrary.simpleMessage("Твоя страница"),
    "tourChildStoreBody": MessageLookupByLibrary.simpleMessage(
      "Меняй монеты на время в играх, одежду для аватара или подарки.",
    ),
    "tourChildStoreTitle": MessageLookupByLibrary.simpleMessage("Трать монеты"),
    "tourChildTasksBody": MessageLookupByLibrary.simpleMessage(
      "Сделай задание, удержи кнопку и получи монеты, когда родитель проверит.",
    ),
    "tourChildTasksTitle": MessageLookupByLibrary.simpleMessage("Твои задания"),
    "tourChildTodayBody": MessageLookupByLibrary.simpleMessage(
      "Твоё время, монеты и следующее задание. Родители видят, какими приложениями ты пользуешься.",
    ),
    "tourChildTodayTitle": MessageLookupByLibrary.simpleMessage(
      "Твоя главная страница",
    ),
    "tourDone": MessageLookupByLibrary.simpleMessage("Понятно"),
    "tourNext": MessageLookupByLibrary.simpleMessage("Далее"),
    "tourParentAddBody": MessageLookupByLibrary.simpleMessage(
      "Зелёный «+» добавляет новое задание. Он всегда здесь, внизу справа.",
    ),
    "tourParentAddTitle": MessageLookupByLibrary.simpleMessage("Добавить"),
    "tourParentFamilyBody": MessageLookupByLibrary.simpleMessage(
      "Добавьте ребёнка, подключите его телефон, пригласите второго родителя. Здесь же настройки.",
    ),
    "tourParentFamilyTitle": MessageLookupByLibrary.simpleMessage("Семья"),
    "tourParentFiniBody": MessageLookupByLibrary.simpleMessage(
      "Выберите цель, например меньше игр. Fini понемногу снижает лимит и раз в неделю показывает итог.",
    ),
    "tourParentFiniTitle": MessageLookupByLibrary.simpleMessage("Fini"),
    "tourParentGiftsBody": MessageLookupByLibrary.simpleMessage(
      "Настоящие подарки, на которые ребёнок копит монеты: мороженое, кино, прогулка.",
    ),
    "tourParentGiftsTitle": MessageLookupByLibrary.simpleMessage("Подарки"),
    "tourParentLimitsBody": MessageLookupByLibrary.simpleMessage(
      "Время в день и правила для приложений. Зелёный «+» ставит лимит приложению.",
    ),
    "tourParentLimitsTitle": MessageLookupByLibrary.simpleMessage("Лимиты"),
    "tourParentMapBody": MessageLookupByLibrary.simpleMessage(
      "Где сейчас ребёнок. Добавьте дом или школу, и придёт уведомление, когда он на месте.",
    ),
    "tourParentMapTitle": MessageLookupByLibrary.simpleMessage("Карта"),
    "tourParentReviewBody": MessageLookupByLibrary.simpleMessage(
      "Здесь ждут выполненные задания и просьбы. Примите, и монеты уйдут ребёнку.",
    ),
    "tourParentReviewTitle": MessageLookupByLibrary.simpleMessage("Проверить"),
    "tourParentTasksBody": MessageLookupByLibrary.simpleMessage(
      "Дела и уроки за монеты. Ребёнок отмечает, вы проверяете.",
    ),
    "tourParentTasksTitle": MessageLookupByLibrary.simpleMessage("Задания"),
    "tourParentTodayBody": MessageLookupByLibrary.simpleMessage(
      "Экранное время, задания и монеты ребёнка на одном экране.",
    ),
    "tourParentTodayTitle": MessageLookupByLibrary.simpleMessage("Сегодня"),
    "tourReplay": MessageLookupByLibrary.simpleMessage(
      "Показать подсказки ещё раз",
    ),
    "tourSkip": MessageLookupByLibrary.simpleMessage("Пропустить"),
    "tourStep": m276,
    "trialNoPayment": MessageLookupByLibrary.simpleMessage(
      "Сейчас ничего не списывается",
    ),
    "trialRemindBody": m277,
    "trialRemindEnds": MessageLookupByLibrary.simpleMessage(
      "Скоро конец пробного периода",
    ),
    "trialRemindEndsSub": m278,
    "trialRemindReport": MessageLookupByLibrary.simpleMessage(
      "Отчёт в воскресенье",
    ),
    "trialRemindReportSub": MessageLookupByLibrary.simpleMessage(
      "Неделя по каждой цели",
    ),
    "trialRemindTasks": m279,
    "trialRemindTasksSub": MessageLookupByLibrary.simpleMessage(
      "Подтверждайте задания одним касанием",
    ),
    "trialRemindTitle": MessageLookupByLibrary.simpleMessage(
      "Напомним за 2 дня до конца пробного периода",
    ),
    "trialThenAllow": MessageLookupByLibrary.simpleMessage(
      "Затем нажмите «Разрешить»",
    ),
    "trialTryBody": m280,
    "trialTryTitle": MessageLookupByLibrary.simpleMessage(
      "Попробуйте Safini Pro бесплатно",
    ),
    "tryAgain": MessageLookupByLibrary.simpleMessage("Повторить"),
    "tue": MessageLookupByLibrary.simpleMessage("ВТ"),
    "turkish": MessageLookupByLibrary.simpleMessage("Турецкий"),
    "typeCodeFromOtherParent": MessageLookupByLibrary.simpleMessage(
      "Введите код от второго родителя",
    ),
    "typeCodeFromParent": MessageLookupByLibrary.simpleMessage(
      "Введите код от родителя",
    ),
    "typeItOnPhone": m281,
    "unitHour": MessageLookupByLibrary.simpleMessage("ч"),
    "unitMinute": MessageLookupByLibrary.simpleMessage("м"),
    "unlockExtraTime": MessageLookupByLibrary.simpleMessage(
      "Разблокировать время",
    ),
    "unlockOnceKeepForever": MessageLookupByLibrary.simpleMessage(
      "Открой один раз - останется навсегда",
    ),
    "unlocked": MessageLookupByLibrary.simpleMessage("разблокировано"),
    "updateCta": MessageLookupByLibrary.simpleMessage("Обновить"),
    "updateDismiss": MessageLookupByLibrary.simpleMessage("Позже"),
    "updateHardBody": MessageLookupByLibrary.simpleMessage(
      "Эта версия больше не поддерживается. Обновите приложение, чтобы продолжить.",
    ),
    "updateHardTitle": MessageLookupByLibrary.simpleMessage("Нужно обновить"),
    "updateSoftBody": MessageLookupByLibrary.simpleMessage(
      "Вышла более новая версия.",
    ),
    "updateSoftTitle": MessageLookupByLibrary.simpleMessage(
      "Доступно обновление",
    ),
    "usedLimit": m282,
    "usedNoLimit": m283,
    "usedOfLimit": m284,
    "usedOfLimitOver": m285,
    "usedTodayShort": m286,
    "uzbek": MessageLookupByLibrary.simpleMessage("Узбекский"),
    "viewAsKid": MessageLookupByLibrary.simpleMessage("Войти как ребенок"),
    "viewPhoto": MessageLookupByLibrary.simpleMessage("Открыть фото"),
    "voiceAttachFailed": MessageLookupByLibrary.simpleMessage(
      "Не удалось прикрепить голосовую заметку. Попробуйте ещё раз.",
    ),
    "voiceInstructionLabel": MessageLookupByLibrary.simpleMessage(
      "Голосовая инструкция",
    ),
    "voicePlaybackFailed": MessageLookupByLibrary.simpleMessage(
      "Не удалось воспроизвести голосовую заметку.",
    ),
    "voiceSecondsLeft": m287,
    "waitingCount": m288,
    "waitingForParentCheck": MessageLookupByLibrary.simpleMessage(
      "Ждём проверки родителя",
    ),
    "waitingForPhone": m289,
    "wearLabel": MessageLookupByLibrary.simpleMessage("Надеть"),
    "wed": MessageLookupByLibrary.simpleMessage("СР"),
    "weekdayFri": MessageLookupByLibrary.simpleMessage("Пт"),
    "weekdayMon": MessageLookupByLibrary.simpleMessage("Пн"),
    "weekdaySat": MessageLookupByLibrary.simpleMessage("Сб"),
    "weekdaySun": MessageLookupByLibrary.simpleMessage("Вс"),
    "weekdayThu": MessageLookupByLibrary.simpleMessage("Чт"),
    "weekdayTue": MessageLookupByLibrary.simpleMessage("Вт"),
    "weekdayWed": MessageLookupByLibrary.simpleMessage("Ср"),
    "weeklyScreenTime": MessageLookupByLibrary.simpleMessage(
      "Экранное время за неделю",
    ),
    "whereIsCode": MessageLookupByLibrary.simpleMessage("Где взять код?"),
    "whereIsCodeBody": MessageLookupByLibrary.simpleMessage(
      "Попроси родителя открыть Safini → «Семья» → «Добавить ребенка». Наведи камеру на QR-код или введи код из 4 знаков, например K7PW.",
    ),
    "whereTheTimeWent": MessageLookupByLibrary.simpleMessage("Куда ушло время"),
    "whoAreWeSettingUp": MessageLookupByLibrary.simpleMessage(
      "Кого настраиваем?",
    ),
    "whoSection": MessageLookupByLibrary.simpleMessage("Кому"),
    "winBannerHint": MessageLookupByLibrary.simpleMessage(
      "Поделитесь с близкими",
    ),
    "winFirstNote": MessageLookupByLibrary.simpleMessage(
      "Самое первое! С этого начинается привычка",
    ),
    "winFirstUnit": MessageLookupByLibrary.simpleMessage("задание выполнено"),
    "winShareButton": MessageLookupByLibrary.simpleMessage("Поделиться"),
    "winShareShowName": MessageLookupByLibrary.simpleMessage("Показывать имя"),
    "winShareShowNameHint": MessageLookupByLibrary.simpleMessage(
      "Только имя. Без фото и без места.",
    ),
    "winShareTitle": MessageLookupByLibrary.simpleMessage("Поделиться успехом"),
    "winStreakNote": MessageLookupByLibrary.simpleMessage(
      "Задание выполнено каждый день",
    ),
    "winStreakUnit": m290,
    "winWeekNote": m291,
    "winWeekUnit": m292,
    "wishForSomething": MessageLookupByLibrary.simpleMessage(
      "Загадать желание",
    ),
    "wishLabel": MessageLookupByLibrary.simpleMessage("Желание"),
    "wishNameHint": MessageLookupByLibrary.simpleMessage("Футбольный мяч"),
    "wishPriceLabel": MessageLookupByLibrary.simpleMessage("Цена"),
    "wishReviewBody": m293,
    "wishReviewTitle": m294,
    "wishSent": MessageLookupByLibrary.simpleMessage(
      "Желание отправлено. Родитель увидит его.",
    ),
    "wishSheetBody": MessageLookupByLibrary.simpleMessage(
      "Назови цену. Родитель может добавить это в твой магазин.",
    ),
    "wishSheetTitle": MessageLookupByLibrary.simpleMessage(
      "О чём ты мечтаешь?",
    ),
    "wornLabel": MessageLookupByLibrary.simpleMessage("Надето"),
    "worthCoins": m295,
    "yearsOld": m296,
    "youNeedMoreCoins": m297,
    "youSuffix": m298,
    "yourAccount": MessageLookupByLibrary.simpleMessage("Ваш аккаунт"),
    "yourAvatar": MessageLookupByLibrary.simpleMessage("Твой аватар"),
    "yourChildren": MessageLookupByLibrary.simpleMessage("ВАШИ ДЕТИ"),
    "yourName": MessageLookupByLibrary.simpleMessage("Ваше имя"),
    "yourOwnPrize": MessageLookupByLibrary.simpleMessage("Свой подарок"),
    "yoursLabel": MessageLookupByLibrary.simpleMessage("Твоё"),
  };
}
