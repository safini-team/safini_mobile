// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a fr locale. All the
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
  String get localeName => 'fr';

  static String m0(name) => "Ajouter pour ${name}";

  static String m1(name) => "Ajouter à la liste de ${name}";

  static String m2(age, gender) => "${age} ans • ${gender}";

  static String m3(age) => "Âge : ${age}";

  static String m4(app, minutes) => "${app} · ${minutes} min";

  static String m5(minutes) => "${minutes} min";

  static String m6(coins) => "Valider · payer ${coins}";

  static String m7(name) => "Validée par ${name}";

  static String m8(when) => "Validée · ${when}";

  static String m9(name) => "${name} demande de refaire";

  static String m10(time) => "${time} par jour en moyenne";

  static String m11(count) =>
      "${Intl.plural(count, one: '1 pièce', other: '${count} pièces')}";

  static String m12(count) =>
      "${Intl.plural(count, one: '1 tâche faite', other: '${count} tâches faites')}";

  static String m13(time) => "Les apps gérées sont en pause jusqu\'à ${time}.";

  static String m14(time) => "Remise à zéro : ${time}";

  static String m15(name) => "Progrès de ${name}";

  static String m16(done, total, coins) =>
      "${done} sur ${total} faites aujourd\'hui · ${coins} pièces en attente";

  static String m17(name) => "Pour le reste, ${name} te demandera";

  static String m18(name) => "Ce que ${name} peut utiliser";

  static String m19(time) => "${time} chaque jour";

  static String m20(count) =>
      "${Intl.plural(count, zero: 'Aucune pour l’instant', one: '1 appli', other: '${count} applis')}";

  static String m21(name, time) => "${name} demande · il y a ${time}";

  static String m22(name) => "${name} demande · à l’instant";

  static String m23(app, name) => "${name} demande ${app}";

  static String m24(count) => "Demande à ouvrir · ${count}";

  static String m25(name) => "Comment fonctionnera le téléphone de ${name} ?";

  static String m26(name) =>
      "Appels, messageries et applis d’école restent ouverts. Le reste seulement avec votre accord : ${name} demandera.";

  static String m27(coins, minutes, name, wait) =>
      "Sans réponse en ${wait} min, ${name} pourra l’ouvrir ${minutes} min pour ${coins}.";

  static String m28(coins, minutes) =>
      "Peut l’ouvrir ${minutes} min pour ${coins}";

  static String m29(wait, name, coins) =>
      "Sans réponse en ${wait} min, ${name} pourra l’ouvrir pour ${coins}";

  static String m30(wait) => "Sans réponse en ${wait} minutes";

  static String m31(name) =>
      "Les nouveaux jeux et applis sur le téléphone de ${name} restent fermés tant que vous ne les autorisez pas. ${name} demande, vous répondez d’un geste.";

  static String m32(date) => "Activé depuis le ${date}";

  static String m33(time) => "${time} par jour";

  static String m34(name) =>
      "Aujourd’hui tout marche comme avant sur le téléphone de ${name}. Parlez-lui des nouvelles règles, par exemple :";

  static String m35(step, total) => "Étape ${step} sur ${total}";

  static String m36(name) =>
      "Ouvrir maintenant toutes les applis du téléphone de ${name} ? Si vous le réactivez, il reprendra le lendemain.";

  static String m37(name) =>
      "Pour l’activer, mettez à jour Safini sur le téléphone de ${name}.";

  static String m38(time) => "${time} cette semaine";

  static String m39(name) => "Ce que ${name} a utilisé cette semaine";

  static String m40(time) => "Limite actuelle : ${time} par jour";

  static String m41(name) => "Le code de ${name} est prêt";

  static String m42(count) =>
      "${Intl.plural(count, one: '${count} pièce', other: '${count} pièces')}";

  static String m43(count) =>
      "${Intl.plural(count, one: '1 pièce', other: '${count} pièces')}";

  static String m44(count) =>
      "${Intl.plural(count, one: '1 pièce', other: '${count} pièces')}";

  static String m45(count) =>
      "${Intl.plural(count, one: 'Récompense de ${count} pièce', other: 'Récompense de ${count} pièces')}";

  static String m46(name) => "${name} · par jour";

  static String m47(time) => "Limite quotidienne · ${time}";

  static String m48(name) => "Modifier ${name}";

  static String m49(date, time) => "Expire : ${date}, ${time}";

  static String m50(name) => "Tout ce que Fini a fait pour ${name}";

  static String m51(name) => "Ajouter un objectif pour ${name}";

  static String m52(time) => "Autoriser ${time} par jour";

  static String m53(time) =>
      "Fini ne sait pas ce que c\'est. En attendant votre choix, les nouvelles apps partagent ${time} par jour.";

  static String m54(time) => "Elle partage les ${time} par jour.";

  static String m55(name, minutes) =>
      "${name} demande ${minutes} minutes de plus";

  static String m56(app, time) => "Baisser ${app} à ${time} par jour ?";

  static String m57(app, time) => "Monter ${app} à ${time} par jour ?";

  static String m58(goal) => "${goal} : le temps du jour est écoulé.";

  static String m59(app) => "Nouvelle app : ${app}. Où la ranger ?";

  static String m60(app, category) => "Ranger ${app} dans ${category} ?";

  static String m61(app, time) => "${app} : ${time} par jour à elle";

  static String m62(app) => "${app} bloquée";

  static String m63(minutes) => "${minutes} min en plus données";

  static String m64(app, time) => "${app} réglée à ${time} par jour";

  static String m65(name) => "Mot envoyé à ${name}";

  static String m66(app, category) => "${app} → ${category}";

  static String m67(app, category) => "${app} ajoutée à ${category}";

  static String m68(app) => "${app} débloquée";

  static String m69(minutes) => "Donner ${minutes} min";

  static String m70(name) => "Connectons maintenant le téléphone de ${name}.";

  static String m71(name) =>
      "Fini démarre une fois le téléphone de ${name} connecté.";

  static String m72(category) => "Pas ${category}";

  static String m73(name) => "Mettre Fini en pause pour ${name}";

  static String m74(child) => "La semaine de ${child}";

  static String m75(name) => "Réactiver Fini pour ${name}";

  static String m76(minutes) =>
      "Jusqu’à ${minutes} min par jour si l’enfant a fait des efforts";

  static String m77(name) =>
      "Choisissez un objectif pour ${name}, je m\'occupe du reste.";

  static String m78(name) =>
      "Je m\'occupe de ${name}. Prochain petit pas lundi.";

  static String m79(name) =>
      "Je suis en pause pour ${name}. Toutes les règles restent en place.";

  static String m80(count) =>
      "${Intl.plural(count, one: '1 chose vous attend.', other: '${count} choses vous attendent.')}";

  static String m81(name) =>
      "Je proposerai des changements pour ${name} ; vous décidez.";

  static String m82(on, total) => "${on} sur ${total} activés";

  static String m83(count) =>
      "${Intl.plural(count, zero: 'Rien pour l\'instant', one: '1 action aujourd\'hui', other: '${count} actions aujourd\'hui')}";

  static String m84(count) =>
      "${Intl.plural(count, one: 'Essai gratuit · ${count} jour restant', other: 'Essai gratuit · ${count} jours restants')}";

  static String m85(app, used, needed) =>
      "${app} : ${used} aujourd\'hui, la tâche demandait ${needed}.";

  static String m86(count) =>
      "${Intl.plural(count, one: '1 cadeau', other: '${count} cadeaux')}";

  static String m87(name) => "Retirer ${name} ?";

  static String m88(count) =>
      "${Intl.plural(count, one: '1 tâche aujourd\'hui', other: '${count} tâches aujourd\'hui')}";

  static String m89(done, total) => "${done} sur ${total}";

  static String m90(length) =>
      "Safini Pro se juge mieux après quelques vraies semaines à la maison que sur son prix. Il est donc à vous gratuitement pendant ${length}, puis vous décidez.";

  static String m91(length) => "Prendre ${length} gratuits";

  static String m92(target) => "Passer à ${target} maintenant";

  static String m93(time) => "${time} par jour";

  static String m94(target) =>
      "Objectif atteint : ${target} par jour. Je le garde.";

  static String m95(target) =>
      "Sur iPhone je ne vois pas le temps d\'app, l\'objectif s\'applique tel quel : ${target} par jour, sans paliers.";

  static String m96(target) =>
      "Démarre demain à ${target}. Attendez-vous à quelques protestations les premiers jours.";

  static String m97(current, next, weeks) =>
      "Limite du jour : ${current}. Lundi prochain : ${next}, objectif dans ${weeks} semaines.";

  static String m98(start, target, weeks) =>
      "Environ ${start} par jour aujourd\'hui. Un petit pas chaque lundi, ${target} en ${weeks} semaines.";

  static String m99(name) =>
      "J\'observe dès que le téléphone de ${name} est connecté.";

  static String m100(seen, total, name) =>
      "Observation : jour ${seen} sur ${total}. Ensuite le plan part de ce que ${name} utilise vraiment.";

  static String m101(from, to) => "Écrans éteints ${from}-${to}";

  static String m102(n) => "sem ${n}";

  static String m103(from, to) => "${from}-${to}";

  static String m104(name) => "Limiter ${name} ?";

  static String m105(name) => "${name} est bloquée";

  static String m106(count) =>
      "${Intl.plural(count, zero: 'Aucune app', one: '1 app', other: '${count} apps')}";

  static String m107(name) =>
      "Quand ${name} ouvrira Safini sur son téléphone, ses apps apparaîtront ici.";

  static String m108(name) =>
      "Apple ne permet pas à Safini de lire la liste des apps de l\'iPhone de ${name}, les limites ne peuvent donc pas encore être choisies ici.";

  static String m109(date) => "Dernière synchro ${date}";

  static String m110(name) =>
      "Tout ce qui est installé sur le téléphone de ${name}";

  static String m111(name) => "Bonjour ${name} !";

  static String m112(date) => "d\'ici le ${date}";

  static String m113(date) => "Apps de loisir d\'ici le ${date}";

  static String m114(count) =>
      "${Intl.plural(count, one: '1 objectif', other: '${count} objectifs')}";

  static String m115(band) =>
      "Fini les a remplis pour ${band} ans. Modifiez ce que vous voulez, en un geste.";

  static String m116(count, name) =>
      "${Intl.plural(count, one: 'Un plan rend à ${name} environ 1 heure par semaine pour le sommeil, l\'école et les amis.', other: 'Un plan rend à ${name} environ ${count} heures par semaine pour le sommeil, l\'école et les amis.')}";

  static String m117(name) =>
      "\"Maintenant\" est votre estimation. Fini utilise les vrais chiffres de ${name} une fois le téléphone connecté.";

  static String m118(name) =>
      "Les tâches finies rapportent des pièces. Vous validez d\'un geste, ${name} les dépense en minutes ou en cadeaux.";

  static String m119(name) => "${name} gagne du temps en plus";

  static String m120(name) =>
      "Installez Safini sur le téléphone de ${name} et scannez le code. Le plan démarre tout de suite.";

  static String m121(name) => "Connecter le téléphone de ${name}";

  static String m122(name) => "Quel téléphone utilise ${name} ?";

  static String m123(name) =>
      "Fini baisse un peu la limite chaque lundi pour laisser ${name} s\'adapter. Commencez doucement, vous pourrez accélérer.";

  static String m124(count) =>
      "${Intl.plural(count, one: 'Un petit pas chaque lundi, 1 semaine', other: 'Un petit pas chaque lundi, ${count} semaines')}";

  static String m125(count) =>
      "${Intl.plural(count, one: 'Des pas plus grands, 1 semaine', other: 'Des pas plus grands, ${count} semaines')}";

  static String m126(name) => "Plan de ${name}";

  static String m127(time, date) => "${time} par jour d\'ici le ${date}";

  static String m128(time) => "${time} par jour dès demain";

  static String m129(from, to, goals) => "${from} → ${to} par jour · ${goals}";

  static String m130(name) => "${name} · aujourd\'hui";

  static String m131(name, time) => "${name} arrive à ${time} par jour";

  static String m132(band) => "Limites pour les ${band} ans";

  static String m133(from, to) => "Paliers du lundi, de ${from} à ${to}";

  static String m134(name) =>
      "Une estimation suffit. Fini mesure le vrai chiffre une fois le téléphone de ${name} connecté.";

  static String m135(name) =>
      "Combien de temps ${name} passe-t-il sur les écrans un jour d\'école ?";

  static String m136(name) => "Fixer les objectifs de ${name}";

  static String m137(step, total) => "${step} sur ${total}";

  static String m138(time, name) => "À ${time} par jour, ${name} passera";

  static String m139(now, age, target, freed) =>
      "D\'après votre réponse : ${now} par jour de ${age} à 18 ans. Un plan à ${target} par jour libère ${freed} par jour, 7 jours sur 7.";

  static String m140(count) =>
      "${Intl.plural(count, one: '1 semaine', other: '${count} semaines')}";

  static String m141(years) => "${years} ans";

  static String m142(name) =>
      "Choisissez une app dans le catalogue Safini. ${name} associe l\'app installée correspondante dans la configuration Temps d\'écran de son iPhone.";

  static String m143(apps) => "${apps} · temps écoulé pour aujourd\'hui";

  static String m144(minutes) => "Demander ${minutes} à un parent";

  static String m145(parent, minutes) => "${parent} a dit oui : +${minutes}";

  static String m146(minutes) => "Oui : +${minutes}. Tes tâches sont faites.";

  static String m147(limit) =>
      "Le plan de ta famille : ${limit} de jeux par jour.";

  static String m148(limit) => "Le plan de ta famille : ${limit} par jour.";

  static String m149(limit) =>
      "Le plan de ta famille : ${limit} de scroll par jour.";

  static String m150(time) => "+${time} grâce aux pièces";

  static String m151(name, time) => "Il reste ${time} à ${name} aujourd\'hui";

  static String m152(time) => "Retour à ${time}";

  static String m153(time) => "${time} par jour";

  static String m154(time) => "Encore ${time} aujourd\'hui";

  static String m155(step, total) => "${step} sur ${total}";

  static String m156(name, time) => "${name} a utilisé ${time} aujourd\'hui";

  static String m157(time) => "Écrans au repos jusqu\'à ${time}";

  static String m158(time) => "Dîner jusqu\'à ${time}";

  static String m159(time) => "Temps d\'école jusqu\'à ${time}";

  static String m160(name) => "Apps de ${name}";

  static String m161(level) => "Héros niveau ${level}";

  static String m162(level) => "Niveau ${level}";

  static String m163(name) => "Téléphone de ${name} · aujourd\'hui";

  static String m164(time) => "Ici depuis ${time}";

  static String m165(child) =>
      "Connectez d\'abord le téléphone de ${child} à Safini.";

  static String m166(time) => "Pas de connexion depuis ${time}";

  static String m167(child) =>
      "Activez le partage de position pour voir où est le téléphone de ${child}. ${child} devra l\'autoriser et verra toujours qu\'il est activé.";

  static String m168(child) =>
      "La position est coupée sur le téléphone de ${child}.";

  static String m169(child) =>
      "En attente de l\'autorisation de position sur le téléphone de ${child}.";

  static String m170(name) => "Supprimer « ${name} » ?";

  static String m171(meters) => "Rayon : ${meters} m";

  static String m172(child) =>
      "Vous serez prévenu quand ${child} arrive ou part.";

  static String m173(count) =>
      "${Intl.plural(count, one: '${count} minute', other: '${count} minutes')}";

  static String m174(minutes) => "${minutes} min restantes";

  static String m175(minutes) => "${minutes} min restantes aujourd\'hui";

  static String m176(minutes) =>
      "${Intl.plural(minutes, one: '1 minute restante', other: '${minutes} minutes restantes')}";

  static String m177(count) =>
      "${Intl.plural(count, one: 'Encore 1 pièce', other: 'Encore ${count} pièces')}";

  static String m178(app) => "Surtout sur ${app}";

  static String m179(count) =>
      "${Intl.plural(count, one: 'Série de 1 jour', other: 'Série de ${count} jours')}";

  static String m180(name) => "Que voulez-vous changer pour ${name} ?";

  static String m181(from, to) =>
      "De ${from} à ${to}, les apps restent fermées.";

  static String m182(name) =>
      "Une fois le téléphone de ${name} connecté, j\'apprends une journée normale. Rien ne change encore.";

  static String m183(age) =>
      "Pas sûr ? Voici nos points de départ suggérés pour ${age} ans. Modifiables à tout moment.";

  static String m184(day) => "Jour ${day}";

  static String m185(name) =>
      "Là où vous voulez arriver. Fini y emmène ${name} pas à pas.";

  static String m186(total) => "sur ${total}";

  static String m187(name, coins) => "${name} · ${coins} payées";

  static String m188(name) => "Installez Safini sur le téléphone de ${name}";

  static String m189(link, code) =>
      "Ouvre ce lien sur ton téléphone pour le connecter à Safini : ${link}\nSi un code est demandé, choisis \"Je suis un enfant\" et saisis ${code}.";

  static String m190(link, code) =>
      "Rejoins notre famille sur Safini : ${link}\nSi un code est demandé, saisis ${code}. L\'invitation est valable 24 heures.";

  static String m191(name) =>
      "${name} : les applis sont fermées. Appels et messages marchent.";

  static String m192(name) => "${name} : pause de combien de temps ?";

  static String m193(time) => "En pause jusqu’à ${time}";

  static String m194(percent) => "${percent} % avant le niveau suivant";

  static String m195(name) => "Le téléphone de ${name} est connecté !";

  static String m196(child) =>
      "Placez l\'école sur la carte. Vous serez prévenu quand ${child} arrive ou part.";

  static String m197(child) => "Sachez quand ${child} arrive à l\'école";

  static String m198(to) =>
      "L\'objectif s\'applique tel quel : ${to} par jour.";

  static String m199(from, to) =>
      "${from} a été épuisé chaque jour la semaine dernière. Assouplir à ${to} une semaine ?";

  static String m200(to) =>
      "La limite n\'a jamais été atteinte la semaine dernière. Passer à ${to} par jour ?";

  static String m201(to) => "Objectif atteint d\'un coup : ${to} par jour.";

  static String m202(to) =>
      "Le plan a démarré à ${to} par jour, après observation.";

  static String m203(from, to, target) =>
      "Palier du lundi : ${from} -> ${to} par jour, vers ${target}.";

  static String m204(used, limit) => "${used} sur ${limit} aujourd\'hui";

  static String m205(limit) => "${limit} épuisé aujourd\'hui";

  static String m206(coins) =>
      "${coins} mises de côté. Marquez-le comme donné une fois remis.";

  static String m207(name, prize) => "${name} a demandé ${prize}";

  static String m208(name) =>
      "Quand ${name} demande un cadeau, ses pièces sont mises de côté. Marquez-le comme donné, ou refusez et les pièces reviennent.";

  static String m209(name) => "${name} l\'a demandé";

  static String m210(name) =>
      "De vrais cadeaux pour lesquels ${name} peut économiser. C\'est vous qui les donnez.";

  static String m211(name) => "Cadeaux de ${name}";

  static String m212(date) => "Actif jusqu\'au ${date}";

  static String m213(name) =>
      "Safini Pro est terminé. Le forfait gratuit couvre un enfant, donc les limites d’apps, le temps quotidien et les tâches répétées de ${name} sont en pause. Rien n’est supprimé : avec Pro, tout revient comme avant.";

  static String m214(name) => "Les limites de ${name} sont en pause";

  static String m215(price) => "${price} par mois";

  static String m216(price) => "${price} par an";

  static String m217(date) => "Renouvellement le ${date}";

  static String m218(percent) => "Économisez ${percent} %";

  static String m219(count) =>
      "${Intl.plural(count, one: '${count} jour gratuit', other: '${count} jours gratuits')}";

  static String m220(count) =>
      "${Intl.plural(count, one: '${count} mois gratuit', other: '${count} mois gratuits')}";

  static String m221(trial, price) => "${trial}, puis ${price}";

  static String m222(date) => "Essai gratuit jusqu\'au ${date}";

  static String m223(count) =>
      "${Intl.plural(count, one: '${count} semaine gratuite', other: '${count} semaines gratuites')}";

  static String m224(count) =>
      "${Intl.plural(count, one: '${count} an gratuit', other: '${count} ans gratuits')}";

  static String m225(name) => "Ce qui change pour ${name}";

  static String m226(price) =>
      "${price} pour le mois. Résiliez avant et vous ne payez rien.";

  static String m227(price) =>
      "${price} pour l\'année. Résiliez avant et vous ne payez rien.";

  static String m228(code) => "Code ${code} appliqué";

  static String m229(count) =>
      "${Intl.plural(count, one: '1 jour', other: '${count} jours')}";

  static String m230(name, target, date) =>
      "Plan de ${name} · ${target} par jour d\'ici le ${date}";

  static String m231(length) => "${length} gratuits";

  static String m232(length) => "${length} à prix réduit";

  static String m233(count) =>
      "${Intl.plural(count, one: '1 mois', other: '${count} mois')}";

  static String m234(price) => "${price} par mois";

  static String m235(price) => "Seulement ${price} par semaine";

  static String m236(price) => "${price} par an";

  static String m237(length) =>
      "Des soirées plus calmes, gratuites pendant ${length}";

  static String m238(length) =>
      "Démarrez le plan gratuitement pendant ${length}";

  static String m239(length) =>
      "Essayez Safini Pro gratuitement pendant ${length}";

  static String m240(date) => "Aujourd\'hui, ${date}";

  static String m241(first, length, price) =>
      "${first} pendant ${length}, puis ${price} par mois. Résiliable à tout moment.";

  static String m242(first, length, price) =>
      "${first} pendant ${length}, puis ${price} par an. Résiliable à tout moment.";

  static String m243(price) => "${price} par mois. Résiliable à tout moment.";

  static String m244(length, price) =>
      "${length} gratuits, puis ${price} par an. Résiliable à tout moment.";

  static String m245(price) => "${price} par an. Résiliable à tout moment.";

  static String m246(count) =>
      "${Intl.plural(count, one: '1 an', other: '${count} ans')}";

  static String m247(name) => "Contact perdu avec le téléphone de ${name}";

  static String m248(name) =>
      "Safini ne voit pas le temps sur le téléphone de ${name}";

  static String m249(name) =>
      "Le téléphone de ${name} n\'est pas relié à Safini";

  static String m250(name) =>
      "${name} n\'a pas encore utilisé le téléphone aujourd\'hui";

  static String m251(name) =>
      "${name} n\'a pas encore utilisé le téléphone aujourd\'hui";

  static String m252(name) =>
      "Safini est déconnecté sur le téléphone de ${name}";

  static String m253(name) =>
      "Saisissez-le sur le nouveau téléphone de ${name}, sous \"Je suis un enfant\". Pièces, tâches et historique suivent, et l\'ancien téléphone n\'a plus de limites.";

  static String m254(cost, time) =>
      "L\'enfant peut dépenser ${cost} pièces pour débloquer ${time} au-delà de la limite quotidienne.";

  static String m255(minutes) => "${minutes} min restantes";

  static String m256(name) =>
      "Le compte de ${name} et toutes ses données, tâches, pièces et réglages d\'apps compris, seront définitivement supprimés. Action irréversible.";

  static String m257(name) => "Supprimer le compte de ${name} ?";

  static String m258(name) =>
      "Le compte de ${name} a été définitivement supprimé.";

  static String m259(name) => "Enregistrer pour ${name}";

  static String m260(name) => "Enregistré pour ${name}";

  static String m261(name) => "Envoyer sur le téléphone de ${name}";

  static String m262(time) =>
      "Temps passé dans cet espace aujourd\'hui : environ ${time}";

  static String m263(count) => "Afficher les ${count} apps";

  static String m264(code) => "Code ${code} · les limites se désactivent";

  static String m265(name) => "${name} veut se déconnecter";

  static String m266(count) =>
      "${Intl.plural(count, one: 'Code incorrect. Encore 1 essai.', other: 'Code incorrect. Encore ${count} essais.')}";

  static String m267(count) =>
      "${Intl.plural(count, one: '1 tâche', other: '${count} tâches')}";

  static String m268(app, used, needed) =>
      "Fini : ${app}, ${used} sur ${needed} aujourd\'hui";

  static String m269(note) => "Fini : ${note}";

  static String m270(tasks, coins) => "${tasks} · ${coins}";

  static String m271(scope, tasks) => "${scope} · ${tasks}";

  static String m272(tasks, coins) => "${tasks} · ${coins}";

  static String m273(time) => "${time} restant";

  static String m274(time) => "${time} utilisé";

  static String m275(count) => "Encore ${count}";

  static String m276(step, total) => "${step} sur ${total}";

  static String m277(name) =>
      "Pas de mauvaise surprise. Activez les notifications pour recevoir le rappel et les demandes de tâches de ${name}.";

  static String m278(date) => "${date}, 2 jours avant";

  static String m279(name) => "${name} demande du temps";

  static String m280(name, length) =>
      "Fini suit le plan de ${name} gratuitement pendant ${length}. Si ça n\'aide pas à la maison, vous ne payez rien.";

  static String m281(name) =>
      "Saisissez-le sur le téléphone de ${name}, sous \"Je suis un enfant\".";

  static String m282(used, limit) => "${used} utilisé / ${limit} limite";

  static String m283(used) => "${used} · sans limite";

  static String m284(used, limit) => "${used} sur ${limit}";

  static String m285(used, limit) => "${used} sur ${limit} · dépassé";

  static String m286(time) => "${time} aujourd\'hui";

  static String m287(seconds) => "${seconds} s restantes";

  static String m288(count) =>
      "${Intl.plural(count, one: '1 en attente', other: '${count} en attente')}";

  static String m289(name) => "En attente du téléphone de ${name}…";

  static String m290(count) =>
      "${Intl.plural(count, one: 'jour d’affilée', other: 'jours d’affilée')}";

  static String m291(coins) =>
      "${Intl.plural(coins, one: '${coins} pièce gagnée', other: '${coins} pièces gagnées')}";

  static String m292(count) =>
      "${Intl.plural(count, one: 'tâche cette semaine', other: 'tâches cette semaine')}";

  static String m293(name) =>
      "Fixez un prix et il arrive dans la boutique de ${name}.";

  static String m294(name, prize) => "${name} rêve de ${prize}";

  static String m295(name, coins) => "${name} · vaut ${coins}";

  static String m296(age) =>
      "${Intl.plural(age, one: '1 an', other: '${age} ans')}";

  static String m297(count) =>
      "${Intl.plural(count, one: 'Il te manque 1 pièce.', other: 'Il te manque ${count} pièces.')}";

  static String m298(name) => "${name} (vous)";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "achievements": MessageLookupByLibrary.simpleMessage("Succès"),
    "activeTasks": MessageLookupByLibrary.simpleMessage("Tâches actives"),
    "addAChild": MessageLookupByLibrary.simpleMessage("Ajouter un enfant"),
    "addAPrize": MessageLookupByLibrary.simpleMessage("Ajouter un cadeau"),
    "addAnApp": MessageLookupByLibrary.simpleMessage("Ajouter une app"),
    "addAnAppLimit": MessageLookupByLibrary.simpleMessage("Ajouter une limite"),
    "addAnotherApp": MessageLookupByLibrary.simpleMessage(
      "Ajouter une autre app",
    ),
    "addAnotherChild": MessageLookupByLibrary.simpleMessage(
      "Ajouter un enfant",
    ),
    "addAppAction": MessageLookupByLibrary.simpleMessage("Ajouter une app"),
    "addChild": MessageLookupByLibrary.simpleMessage("Ajouter un enfant"),
    "addLimitAction": MessageLookupByLibrary.simpleMessage(
      "Ajouter une limite",
    ),
    "addPhoto": MessageLookupByLibrary.simpleMessage("Ajouter une photo"),
    "addPrizeFor": m0,
    "addShort": MessageLookupByLibrary.simpleMessage("Ajouter"),
    "addToEveryonesList": MessageLookupByLibrary.simpleMessage(
      "Ajouter pour tous",
    ),
    "addToList": m1,
    "addToStore": MessageLookupByLibrary.simpleMessage("Ajouter à la boutique"),
    "admin": MessageLookupByLibrary.simpleMessage("Admin"),
    "ageAndGender": m2,
    "ageFieldLabel": MessageLookupByLibrary.simpleMessage("Âge"),
    "ageLabel": m3,
    "ageMustBeInteger": MessageLookupByLibrary.simpleMessage(
      "L\'âge doit être un nombre entier.",
    ),
    "ageRange": MessageLookupByLibrary.simpleMessage(
      "L\'âge doit être entre 0 et 18 ans.",
    ),
    "ageRequired": MessageLookupByLibrary.simpleMessage(
      "L\'âge est obligatoire.",
    ),
    "alertDigestSubtitle": MessageLookupByLibrary.simpleMessage(
      "Chaque soir, et toute la semaine le dimanche",
    ),
    "alertDigestTitle": MessageLookupByLibrary.simpleMessage(
      "Bilan du jour et de la semaine",
    ),
    "alertLimitsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Quand un enfant n\'a plus de temps",
    ),
    "alertLimitsTitle": MessageLookupByLibrary.simpleMessage("Limite atteinte"),
    "alertSaveFailed": MessageLookupByLibrary.simpleMessage(
      "Enregistrement impossible. Vérifiez la connexion et réessayez.",
    ),
    "alertSubmissionsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Notification dès qu\'une tâche est envoyée",
    ),
    "alertSubmissionsTitle": MessageLookupByLibrary.simpleMessage(
      "Nouveaux envois",
    ),
    "alertsAlwaysOn": MessageLookupByLibrary.simpleMessage(
      "Les alertes de protection du téléphone d\'un enfant restent toujours actives.",
    ),
    "allAppsButton": MessageLookupByLibrary.simpleMessage("Toutes les applis"),
    "allCaughtUp": MessageLookupByLibrary.simpleMessage("Tout est à jour"),
    "allDoneToday": MessageLookupByLibrary.simpleMessage(
      "Tout est fait aujourd\'hui",
    ),
    "allDoneTodayBody": MessageLookupByLibrary.simpleMessage(
      "Toutes les tâches sont validées et les pièces sont dans ta tirelire.",
    ),
    "allTasks": MessageLookupByLibrary.simpleMessage("Toutes les tâches"),
    "alwaysAllowedNoRedemption": MessageLookupByLibrary.simpleMessage(
      "Toujours autorisée · sans pièces",
    ),
    "appLimits": MessageLookupByLibrary.simpleMessage("Limites d\'apps"),
    "appLimitsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Fixez des limites d\'écran quotidiennes",
    ),
    "appLock": MessageLookupByLibrary.simpleMessage("Verrouillage"),
    "appLockChange": MessageLookupByLibrary.simpleMessage("Changer le PIN"),
    "appLockChanged": MessageLookupByLibrary.simpleMessage("PIN mis à jour"),
    "appLockConfirmNewPin": MessageLookupByLibrary.simpleMessage(
      "Saisissez à nouveau le nouveau PIN",
    ),
    "appLockConfirmPin": MessageLookupByLibrary.simpleMessage(
      "Saisissez-le à nouveau",
    ),
    "appLockCreatePin": MessageLookupByLibrary.simpleMessage(
      "Choisissez un PIN à 4 chiffres",
    ),
    "appLockCurrentPin": MessageLookupByLibrary.simpleMessage(
      "Saisissez votre PIN actuel",
    ),
    "appLockDisabled": MessageLookupByLibrary.simpleMessage(
      "Verrouillage désactivé",
    ),
    "appLockEnabled": MessageLookupByLibrary.simpleMessage(
      "Verrouillage activé",
    ),
    "appLockEnterPin": MessageLookupByLibrary.simpleMessage(
      "Saisissez votre PIN",
    ),
    "appLockForgot": MessageLookupByLibrary.simpleMessage(
      "Déconnectez-vous puis reconnectez-vous. Cela efface le PIN de ce téléphone.",
    ),
    "appLockForgotAction": MessageLookupByLibrary.simpleMessage(
      "Mot de passe oublié ?",
    ),
    "appLockInvalidPin": MessageLookupByLibrary.simpleMessage(
      "Utilisez 4 chiffres",
    ),
    "appLockLockout": MessageLookupByLibrary.simpleMessage(
      "Trop d\'essais. Patientez un instant.",
    ),
    "appLockMismatch": MessageLookupByLibrary.simpleMessage(
      "Les PIN ne correspondent pas. Réessayez.",
    ),
    "appLockNewPin": MessageLookupByLibrary.simpleMessage(
      "Choisissez un nouveau PIN",
    ),
    "appLockOff": MessageLookupByLibrary.simpleMessage("Désactivé"),
    "appLockOffHint": MessageLookupByLibrary.simpleMessage(
      "Un PIN à 4 chiffres, sur ce téléphone seulement. Déconnectez-vous pour le réinitialiser.",
    ),
    "appLockOn": MessageLookupByLibrary.simpleMessage("Activé"),
    "appLockSignOut": MessageLookupByLibrary.simpleMessage("Se déconnecter"),
    "appLockSignOutFailed": MessageLookupByLibrary.simpleMessage(
      "Déconnexion impossible. Réessayez.",
    ),
    "appLockStorageError": MessageLookupByLibrary.simpleMessage(
      "Impossible d\'enregistrer le PIN sur ce téléphone.",
    ),
    "appLockSubtitle": MessageLookupByLibrary.simpleMessage(
      "Demander un PIN à l\'ouverture de Safini",
    ),
    "appLockWrongPin": MessageLookupByLibrary.simpleMessage(
      "Ce PIN ne correspond pas",
    ),
    "appName": MessageLookupByLibrary.simpleMessage("SAFINI"),
    "appRuleChildChanged": MessageLookupByLibrary.simpleMessage(
      "L\'enfant sélectionné a changé. Fermez cette règle et rouvrez-la.",
    ),
    "appTimeItem": m4,
    "appTimeMinutes": m5,
    "appTimeTab": MessageLookupByLibrary.simpleMessage("Temps d\'app"),
    "approve": MessageLookupByLibrary.simpleMessage("Valider"),
    "approvePayCoins": m6,
    "approvedBy": m7,
    "approvedLabel": MessageLookupByLibrary.simpleMessage("Validée"),
    "approvedTaskConflict": MessageLookupByLibrary.simpleMessage(
      "Une tâche validée ne peut être ni modifiée ni supprimée.",
    ),
    "approvedWhen": m8,
    "apps": MessageLookupByLibrary.simpleMessage("Apps"),
    "arabic": MessageLookupByLibrary.simpleMessage("Arabe"),
    "askForPrize": MessageLookupByLibrary.simpleMessage("Le demander"),
    "askForSomethingNew": MessageLookupByLibrary.simpleMessage(
      "Demande quelque chose de nouveau, ton parent peut l\'ajouter à la boutique.",
    ),
    "askForThis": MessageLookupByLibrary.simpleMessage("Débloquer"),
    "askParentToDeleteAccount": MessageLookupByLibrary.simpleMessage(
      "Pour supprimer ton compte, demande à un parent.",
    ),
    "askToRedo": MessageLookupByLibrary.simpleMessage("Demander de refaire"),
    "askedToRedoBy": m9,
    "askedToRedoLabel": MessageLookupByLibrary.simpleMessage("À refaire"),
    "avatarItem": MessageLookupByLibrary.simpleMessage("Objet d\'avatar"),
    "avatarItemsTab": MessageLookupByLibrary.simpleMessage("Objets d\'avatar"),
    "avatarTabAccessories": MessageLookupByLibrary.simpleMessage("Accessoires"),
    "avatarTabCharacters": MessageLookupByLibrary.simpleMessage("Personnages"),
    "avatarTabHead": MessageLookupByLibrary.simpleMessage("Tête"),
    "avatarTabVehicles": MessageLookupByLibrary.simpleMessage("Véhicules"),
    "averagePerDay": m10,
    "backToSignIn": MessageLookupByLibrary.simpleMessage(
      "Retour à la connexion",
    ),
    "badgeCoins": m11,
    "badgeTasksDone": m12,
    "badges": MessageLookupByLibrary.simpleMessage("Badges"),
    "blockCompletely": MessageLookupByLibrary.simpleMessage(
      "Bloquer complètement",
    ),
    "blockSegment": MessageLookupByLibrary.simpleMessage("Bloquer"),
    "bothParentsSee": MessageLookupByLibrary.simpleMessage(
      "Tous les adultes invités voient les mêmes tâches et peuvent les valider.",
    ),
    "budgetCardHint": MessageLookupByLibrary.simpleMessage(
      "Pour toutes les applis avec limite, au total",
    ),
    "budgetCardTitle": MessageLookupByLibrary.simpleMessage("Temps par jour"),
    "budgetEnabled": MessageLookupByLibrary.simpleMessage("Activé"),
    "budgetExplanation": MessageLookupByLibrary.simpleMessage(
      "Quand le budget est épuisé, les apps gérées se mettent en pause. Les limites par app s\'appliquent toujours. Téléphone, Messages et les apps sans règle Safini restent disponibles.",
    ),
    "budgetMinutesError": MessageLookupByLibrary.simpleMessage(
      "Saisissez un nombre entier entre 0 et 1440.",
    ),
    "budgetMinutesHint": MessageLookupByLibrary.simpleMessage(
      "0 minute met les apps gérées en pause.",
    ),
    "budgetNoFreeTime": MessageLookupByLibrary.simpleMessage(
      "Pas de temps libre",
    ),
    "budgetOffExplanation": MessageLookupByLibrary.simpleMessage(
      "Seules les limites par app s\'appliquent. L\'utilisation du jour est conservée.",
    ),
    "budgetPaused": MessageLookupByLibrary.simpleMessage(
      "Les apps gérées sont en pause jusqu\'à la remise à zéro.",
    ),
    "budgetPausedUntil": m13,
    "budgetRemaining": MessageLookupByLibrary.simpleMessage("Restant"),
    "budgetResetAt": m14,
    "budgetScope": MessageLookupByLibrary.simpleMessage(
      "Pour les apps gérées par Safini",
    ),
    "budgetUnavailable": MessageLookupByLibrary.simpleMessage(
      "Budget indisponible. Tirez pour actualiser.",
    ),
    "budgetUsageUnknown": MessageLookupByLibrary.simpleMessage(
      "Les rapports d\'utilisation iPhone arrivent bientôt.",
    ),
    "budgetUsedToday": MessageLookupByLibrary.simpleMessage(
      "Utilisé aujourd\'hui",
    ),
    "buyIt": MessageLookupByLibrary.simpleMessage("Acheter !"),
    "buyMoreTime": MessageLookupByLibrary.simpleMessage("Acheter du temps"),
    "buysLabel": MessageLookupByLibrary.simpleMessage("Donne"),
    "canBuyExtraTime": MessageLookupByLibrary.simpleMessage(
      "Peut acheter du temps",
    ),
    "canBuyExtraTimeHint": MessageLookupByLibrary.simpleMessage(
      "Désactivé : la limite du jour est définitive",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Annuler"),
    "catAll": MessageLookupByLibrary.simpleMessage("Toutes"),
    "catFitness": MessageLookupByLibrary.simpleMessage("Sport"),
    "catHealth": MessageLookupByLibrary.simpleMessage("Santé"),
    "catHome": MessageLookupByLibrary.simpleMessage("Maison"),
    "catLearn": MessageLookupByLibrary.simpleMessage("Apprendre"),
    "catLogic": MessageLookupByLibrary.simpleMessage("Logique"),
    "catOther": MessageLookupByLibrary.simpleMessage("Autre"),
    "catOutdoor": MessageLookupByLibrary.simpleMessage("Dehors"),
    "catSchool": MessageLookupByLibrary.simpleMessage("École"),
    "categoryAll": MessageLookupByLibrary.simpleMessage("Toutes"),
    "categoryFitness": MessageLookupByLibrary.simpleMessage("Sport"),
    "categoryLearn": MessageLookupByLibrary.simpleMessage("Apprendre"),
    "categoryLogic": MessageLookupByLibrary.simpleMessage("Logique"),
    "changeAvatar": MessageLookupByLibrary.simpleMessage("Changer d\'avatar"),
    "changeLanguage": MessageLookupByLibrary.simpleMessage("Changer de langue"),
    "changeOutfit": MessageLookupByLibrary.simpleMessage(
      "Tenue, coiffure et plus",
    ),
    "childCodeSub": MessageLookupByLibrary.simpleMessage(
      "Il est sur leur téléphone, dans Safini",
    ),
    "childCodeTitle": MessageLookupByLibrary.simpleMessage(
      "Saisis le code de tes parents",
    ),
    "childInviteCodeTitle": MessageLookupByLibrary.simpleMessage("Code enfant"),
    "childProgressTitle": m15,
    "childTasksSubtitle": m16,
    "childUpdatedSuccess": MessageLookupByLibrary.simpleMessage(
      "Profil de l\'enfant mis à jour.",
    ),
    "chooseFromLibrary": MessageLookupByLibrary.simpleMessage(
      "Choisir dans la galerie",
    ),
    "chooseTaskBody": MessageLookupByLibrary.simpleMessage(
      "Partez d\'une routine toute prête ou créez la vôtre.",
    ),
    "chooseTaskTitle": MessageLookupByLibrary.simpleMessage("Créer une tâche"),
    "chooseYourRole": MessageLookupByLibrary.simpleMessage("Choisis ton rôle"),
    "cleanTheRoom": MessageLookupByLibrary.simpleMessage("Ranger la chambre"),
    "close": MessageLookupByLibrary.simpleMessage("Fermer"),
    "closedModeAccept": MessageLookupByLibrary.simpleMessage("Accepter"),
    "closedModeAllow": MessageLookupByLibrary.simpleMessage("Autorisée"),
    "closedModeAllowedNote": m17,
    "closedModeAllowedTitle": m18,
    "closedModeAlways": m19,
    "closedModeAlwaysOpen": MessageLookupByLibrary.simpleMessage(
      "Toujours ouvertes",
    ),
    "closedModeAnswers": MessageLookupByLibrary.simpleMessage(
      "Applis autorisées",
    ),
    "closedModeAppCount": m20,
    "closedModeAskedAgo": m21,
    "closedModeAskedNow": m22,
    "closedModeAsksFor": m23,
    "closedModeAsksSection": m24,
    "closedModeAsksTitle": MessageLookupByLibrary.simpleMessage(
      "En attente de réponse",
    ),
    "closedModeBlock": MessageLookupByLibrary.simpleMessage("Fermée"),
    "closedModeChangeLater": MessageLookupByLibrary.simpleMessage(
      "Vous pouvez le changer à tout moment dans Limites.",
    ),
    "closedModeChildMessage": MessageLookupByLibrary.simpleMessage(
      "« Dès demain, jeux et applis se décident avec nous. S’il t’en faut une, touche Demander à l’écran. »",
    ),
    "closedModeChoiceTitle": m25,
    "closedModeClosedBody": m26,
    "closedModeClosedTitle": MessageLookupByLibrary.simpleMessage(
      "Sur autorisation",
    ),
    "closedModeDone": MessageLookupByLibrary.simpleMessage("Terminé"),
    "closedModeEssentialsNote": MessageLookupByLibrary.simpleMessage(
      "Les applis en couleur restent ouvertes. Touchez pour fermer. Appels et messages marchent toujours.",
    ),
    "closedModeEssentialsTitle": MessageLookupByLibrary.simpleMessage(
      "Qu’est-ce qui reste ouvert ?",
    ),
    "closedModeFallbackNote": m27,
    "closedModeFallbackOff": MessageLookupByLibrary.simpleMessage(
      "Attend votre réponse",
    ),
    "closedModeFallbackOn": m28,
    "closedModeFallbackShort": m29,
    "closedModeFallbackTitle": m30,
    "closedModeFilterAll": MessageLookupByLibrary.simpleMessage("Toutes"),
    "closedModeFilterLimit": MessageLookupByLibrary.simpleMessage("Limite"),
    "closedModeFiniGames": MessageLookupByLibrary.simpleMessage(
      "Jeux : 1 h par jour pour tous",
    ),
    "closedModeFiniSuggests": MessageLookupByLibrary.simpleMessage(
      "Fini propose",
    ),
    "closedModeForToday": MessageLookupByLibrary.simpleMessage(
      "Toute la journée",
    ),
    "closedModeGotIt": MessageLookupByLibrary.simpleMessage("Compris"),
    "closedModeNewBadge": MessageLookupByLibrary.simpleMessage("Nouveau"),
    "closedModeNewBody": m31,
    "closedModeNewPoints": MessageLookupByLibrary.simpleMessage(
      "Appels et messageries toujours ouverts\nLes applis triées en 2 minutes\nDésactivable à tout moment",
    ),
    "closedModeNext": MessageLookupByLibrary.simpleMessage("Suivant"),
    "closedModeNo": MessageLookupByLibrary.simpleMessage("Non"),
    "closedModeNotNow": MessageLookupByLibrary.simpleMessage("Pas maintenant"),
    "closedModeOff": MessageLookupByLibrary.simpleMessage("Désactivé"),
    "closedModeOnRequest": MessageLookupByLibrary.simpleMessage("Sur demande"),
    "closedModeOnSince": m32,
    "closedModeOpenBody": MessageLookupByLibrary.simpleMessage(
      "Les applis marchent, jeux et réseaux ont une limite par jour.",
    ),
    "closedModeOpenTitle": MessageLookupByLibrary.simpleMessage(
      "Tout ouvert, Fini limite",
    ),
    "closedModeOtherApps": MessageLookupByLibrary.simpleMessage(
      "Autres applis",
    ),
    "closedModePerDay": m33,
    "closedModeRecommended": MessageLookupByLibrary.simpleMessage(
      "Recommandé avant 12 ans",
    ),
    "closedModeSave": MessageLookupByLibrary.simpleMessage("Enregistrer"),
    "closedModeSaveFailed": MessageLookupByLibrary.simpleMessage(
      "Impossible d’enregistrer. Vérifiez internet et réessayez.",
    ),
    "closedModeStartsBody": m34,
    "closedModeStartsTitle": MessageLookupByLibrary.simpleMessage(
      "On commence demain",
    ),
    "closedModeStepOf": m35,
    "closedModeSubtitle": MessageLookupByLibrary.simpleMessage(
      "L’essentiel reste ouvert, le reste sur demande",
    ),
    "closedModeTileAllowed": MessageLookupByLibrary.simpleMessage("autorisées"),
    "closedModeTileNoAnswer": MessageLookupByLibrary.simpleMessage(
      "sans réponse",
    ),
    "closedModeTileOpen": MessageLookupByLibrary.simpleMessage("ouvertes"),
    "closedModeTry": MessageLookupByLibrary.simpleMessage("Essayer"),
    "closedModeTurnOff": MessageLookupByLibrary.simpleMessage("Désactiver"),
    "closedModeTurnOffAsk": m36,
    "closedModeUpdateChild": m37,
    "closedModeUsuallyNeeded": MessageLookupByLibrary.simpleMessage(
      "Souvent utiles",
    ),
    "closedModeWeekEmpty": MessageLookupByLibrary.simpleMessage(
      "Rien d’utilisé pour l’instant. Vous pourrez trier plus tard dans Limites.",
    ),
    "closedModeWeekTime": m38,
    "closedModeWeekTitle": m39,
    "closedModeWeekWasLimit": m40,
    "closedModeWeekWasPaused": MessageLookupByLibrary.simpleMessage(
      "En pause pour l\'instant",
    ),
    "codeCopied": MessageLookupByLibrary.simpleMessage("Code copié"),
    "codeIsReady": m41,
    "coinCount": m42,
    "coinCountShort": m43,
    "coins": MessageLookupByLibrary.simpleMessage("Pièces"),
    "coinsCount": m44,
    "coinsPaidAfterApproval": MessageLookupByLibrary.simpleMessage(
      "Les pièces ne sont versées qu\'après votre validation. Les tâches récurrentes reviennent le lendemain.",
    ),
    "coinsReward": m45,
    "coinsText": MessageLookupByLibrary.simpleMessage("Pièces"),
    "comingSoon": MessageLookupByLibrary.simpleMessage("Bientôt !"),
    "comingSoonSubtitle": MessageLookupByLibrary.simpleMessage(
      "On ajoute encore plein de choses. Reviens plus tard !",
    ),
    "completeDailyQuests": MessageLookupByLibrary.simpleMessage(
      "Termine tes missions du jour pour gagner plus de pièces !",
    ),
    "completed": MessageLookupByLibrary.simpleMessage("Terminées"),
    "continueAction": MessageLookupByLibrary.simpleMessage("Continuer"),
    "copy": MessageLookupByLibrary.simpleMessage("Copier"),
    "copyCode": MessageLookupByLibrary.simpleMessage("Copier le code"),
    "costsLabel": MessageLookupByLibrary.simpleMessage("Coûte"),
    "createAnInviteCode": MessageLookupByLibrary.simpleMessage(
      "Créer un code d\'invitation",
    ),
    "createChildButton": MessageLookupByLibrary.simpleMessage(
      "Créer le profil",
    ),
    "createChildInviteCode": MessageLookupByLibrary.simpleMessage(
      "Créer un code enfant",
    ),
    "createChildProfileSubtitle": MessageLookupByLibrary.simpleMessage(
      "Remplissez les infos ci-dessous pour ajouter un enfant.",
    ),
    "createChildProfileTitle": MessageLookupByLibrary.simpleMessage(
      "Créer un profil enfant",
    ),
    "createFamilyAction": MessageLookupByLibrary.simpleMessage(
      "Créer une famille",
    ),
    "createFamilySubtitle": MessageLookupByLibrary.simpleMessage(
      "Créez un espace familial et invitez les autres",
    ),
    "createOrJoinFamily": MessageLookupByLibrary.simpleMessage(
      "Créez une famille ou rejoignez-en une avec un code.",
    ),
    "createParentInviteCode": MessageLookupByLibrary.simpleMessage(
      "Créer un code parent",
    ),
    "createTaskAddButton": MessageLookupByLibrary.simpleMessage(
      "Ajouter la tâche",
    ),
    "createTaskCategoryDailyChore": MessageLookupByLibrary.simpleMessage(
      "Corvée du jour",
    ),
    "createTaskCategoryEducational": MessageLookupByLibrary.simpleMessage(
      "Éducatif",
    ),
    "createTaskCategoryHobby": MessageLookupByLibrary.simpleMessage("Loisir"),
    "createTaskCategoryOther": MessageLookupByLibrary.simpleMessage("Autre"),
    "createTaskCategoryTitle": MessageLookupByLibrary.simpleMessage(
      "Catégorie",
    ),
    "createTaskNameHint": MessageLookupByLibrary.simpleMessage(
      "ex. Range ta chambre",
    ),
    "createTaskNameLabel": MessageLookupByLibrary.simpleMessage(
      "Nom de la tâche",
    ),
    "createTaskPickEmojiLabel": MessageLookupByLibrary.simpleMessage(
      "Choisir un emoji",
    ),
    "createTaskRewardLabel": MessageLookupByLibrary.simpleMessage(
      "Récompense (Pièces de Temps)",
    ),
    "createTaskSaveButton": MessageLookupByLibrary.simpleMessage("Enregistrer"),
    "createTaskSheetTitle": MessageLookupByLibrary.simpleMessage(
      "Nouvelle tâche",
    ),
    "customizeAvatar": MessageLookupByLibrary.simpleMessage(
      "Personnaliser l\'avatar",
    ),
    "dailyAllowanceFor": m46,
    "dailyChore": MessageLookupByLibrary.simpleMessage("Corvée du jour"),
    "dailyLimit": MessageLookupByLibrary.simpleMessage("Limite quotidienne"),
    "dailyLimitAppRuleMeaning": MessageLookupByLibrary.simpleMessage(
      "La limite propre d\'une app peut l\'arrêter plus tôt.",
    ),
    "dailyLimitAvailableMeaning": MessageLookupByLibrary.simpleMessage(
      "Téléphone, Messages et les apps sans règle Safini restent disponibles.",
    ),
    "dailyLimitSharedMeaning": MessageLookupByLibrary.simpleMessage(
      "Un seul temps partagé couvre toutes les apps gérées par Safini.",
    ),
    "dailyLimitValue": m47,
    "dateToday": MessageLookupByLibrary.simpleMessage("Aujourd\'hui"),
    "dateTomorrow": MessageLookupByLibrary.simpleMessage("Demain"),
    "dateYesterday": MessageLookupByLibrary.simpleMessage("Hier"),
    "dayStreak": MessageLookupByLibrary.simpleMessage("Série de jours"),
    "deleteAccount": MessageLookupByLibrary.simpleMessage(
      "Supprimer le compte",
    ),
    "deleteAccountConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "Supprimer le compte ?",
    ),
    "deleteAccountFailed": MessageLookupByLibrary.simpleMessage(
      "Votre session a expiré. Reconnectez-vous avant de supprimer votre compte.",
    ),
    "deleteAccountParentConfirmBody": MessageLookupByLibrary.simpleMessage(
      "Votre compte et vos données personnelles seront définitivement supprimés. Si vous êtes le seul parent, la famille et toute l\'activité des enfants le seront aussi. Action irréversible.",
    ),
    "deleteAccountRetry": MessageLookupByLibrary.simpleMessage(
      "Suppression momentanément indisponible. Réessayez.",
    ),
    "deleteTaskBody": MessageLookupByLibrary.simpleMessage(
      "Action irréversible.",
    ),
    "deleteTaskButton": MessageLookupByLibrary.simpleMessage("Supprimer"),
    "deleteTaskTitle": MessageLookupByLibrary.simpleMessage(
      "Supprimer la tâche ?",
    ),
    "deletingAccount": MessageLookupByLibrary.simpleMessage(
      "Suppression du compte…",
    ),
    "detailsFieldLabel": MessageLookupByLibrary.simpleMessage("Détails"),
    "detailsSection": MessageLookupByLibrary.simpleMessage("Détails"),
    "displayNameFallback": MessageLookupByLibrary.simpleMessage("Ce parent"),
    "doHomework": MessageLookupByLibrary.simpleMessage("Faire ses devoirs"),
    "doThisNext": MessageLookupByLibrary.simpleMessage("À faire ensuite"),
    "doneAction": MessageLookupByLibrary.simpleMessage("Terminé"),
    "doneTaskSheetTitle": MessageLookupByLibrary.simpleMessage("Tâche faite"),
    "doneToday": MessageLookupByLibrary.simpleMessage("Fait aujourd\'hui"),
    "earnMoreCoins": MessageLookupByLibrary.simpleMessage(
      "Gagner plus de pièces",
    ),
    "earnedToday": MessageLookupByLibrary.simpleMessage("Gagné aujourd\'hui"),
    "edit": MessageLookupByLibrary.simpleMessage("Modifier"),
    "editChild": MessageLookupByLibrary.simpleMessage("Modifier l\'enfant"),
    "editMyProfile": MessageLookupByLibrary.simpleMessage(
      "Modifier mon profil",
    ),
    "editName": m48,
    "editPrize": MessageLookupByLibrary.simpleMessage("Modifier le cadeau"),
    "editProfile": MessageLookupByLibrary.simpleMessage("Modifier le profil"),
    "editProfileSubtitle": MessageLookupByLibrary.simpleMessage(
      "Mettez à jour les infos de votre enfant.",
    ),
    "editTaskSheetTitle": MessageLookupByLibrary.simpleMessage(
      "Modifier la tâche",
    ),
    "educational": MessageLookupByLibrary.simpleMessage("Éducatif"),
    "emailHint": MessageLookupByLibrary.simpleMessage("vous@exemple.com"),
    "emailLabel": MessageLookupByLibrary.simpleMessage("E-mail"),
    "emailRequired": MessageLookupByLibrary.simpleMessage(
      "Saisissez un e-mail valide",
    ),
    "emailSignInDescription": MessageLookupByLibrary.simpleMessage(
      "Utilisez l\'e-mail et le mot de passe d\'un compte Safini existant.",
    ),
    "emailSignInTitle": MessageLookupByLibrary.simpleMessage(
      "Connexion par e-mail",
    ),
    "emptyActiveBody": MessageLookupByLibrary.simpleMessage(
      "Ajoutez-en une avec le bouton ci-dessous.",
    ),
    "emptyDoneBody": MessageLookupByLibrary.simpleMessage(
      "Les tâches validées apparaissent ici.",
    ),
    "emptyNoActiveTasks": MessageLookupByLibrary.simpleMessage(
      "Aucune tâche active",
    ),
    "emptyNothingPaidYet": MessageLookupByLibrary.simpleMessage(
      "Rien de payé pour l\'instant",
    ),
    "emptyNothingToReview": MessageLookupByLibrary.simpleMessage(
      "Rien à vérifier",
    ),
    "emptyReviewBody": MessageLookupByLibrary.simpleMessage(
      "Les nouveaux envois arrivent ici.",
    ),
    "enforcementActive": MessageLookupByLibrary.simpleMessage(
      "Les limites d\'apps fonctionnent",
    ),
    "enforcementAttention": MessageLookupByLibrary.simpleMessage(
      "Les limites d\'apps demandent votre attention sur le téléphone de l\'enfant.",
    ),
    "enforcementNotConfigured": MessageLookupByLibrary.simpleMessage(
      "Configurez les limites d\'apps sur le téléphone de votre enfant.",
    ),
    "enforcementOffline": MessageLookupByLibrary.simpleMessage(
      "L\'appareil de l\'enfant est hors ligne ou ne répond plus. Vérifiez le téléphone.",
    ),
    "enforcementSignedOut": MessageLookupByLibrary.simpleMessage(
      "Votre enfant s\'est déconnecté de Safini sur son téléphone. Les limites sont désactivées jusqu\'à sa reconnexion.",
    ),
    "enforcementUnknown": MessageLookupByLibrary.simpleMessage(
      "Vérification impossible. Touchez pour réessayer.",
    ),
    "english": MessageLookupByLibrary.simpleMessage("Anglais"),
    "equipped": MessageLookupByLibrary.simpleMessage("PORTÉ"),
    "everyAppSetUp": MessageLookupByLibrary.simpleMessage(
      "Toutes les apps sont déjà réglées",
    ),
    "everythingIsWithParent": MessageLookupByLibrary.simpleMessage(
      "Tout est chez ton parent",
    ),
    "everythingSent": MessageLookupByLibrary.simpleMessage("Tout est envoyé"),
    "expiresLabel": m49,
    "expiresTonight": MessageLookupByLibrary.simpleMessage(
      "Utilise-le aujourd\'hui, il expire à minuit.",
    ),
    "extraAccessory": MessageLookupByLibrary.simpleMessage("Accessoire"),
    "extraBackpack": MessageLookupByLibrary.simpleMessage("Sac à dos"),
    "extraHair": MessageLookupByLibrary.simpleMessage("Coiffure"),
    "extraHead": MessageLookupByLibrary.simpleMessage("Tête"),
    "extraOutfit": MessageLookupByLibrary.simpleMessage("Tenue"),
    "extraVehicle": MessageLookupByLibrary.simpleMessage("Véhicule"),
    "extrasFootnote": MessageLookupByLibrary.simpleMessage(
      "Les extras coûtent des pièces une seule fois. Tes tâches ne changent pas.",
    ),
    "extrasSection": MessageLookupByLibrary.simpleMessage("Extras"),
    "faceSection": MessageLookupByLibrary.simpleMessage("Visage"),
    "family": MessageLookupByLibrary.simpleMessage("Famille"),
    "familyAdmin": MessageLookupByLibrary.simpleMessage("Admin de la famille"),
    "familyDecisionSubtitle": MessageLookupByLibrary.simpleMessage(
      "Créez l\'espace de votre famille et invitez vos enfants à gagner du temps d\'écran.",
    ),
    "familyLabel": MessageLookupByLibrary.simpleMessage("Famille"),
    "finiActAlone": MessageLookupByLibrary.simpleMessage("Fini agit seul"),
    "finiActAloneSub": MessageLookupByLibrary.simpleMessage(
      "Désactivé : Fini te demande avant chaque étape",
    ),
    "finiActivity": MessageLookupByLibrary.simpleMessage("Activité"),
    "finiActivityEmpty": MessageLookupByLibrary.simpleMessage(
      "Rien pour l\'instant. Les actions de Fini s\'affichent ici, avec Annuler.",
    ),
    "finiActivitySub": m50,
    "finiAddGoal": MessageLookupByLibrary.simpleMessage("Ajouter un objectif"),
    "finiAddGoalFor": m51,
    "finiAllSet": MessageLookupByLibrary.simpleMessage(
      "Tout est prêt ! Super départ.",
    ),
    "finiAllowApp": m52,
    "finiAlwaysAsks": MessageLookupByLibrary.simpleMessage(
      "Vous demande toujours",
    ),
    "finiAppCantSort": m53,
    "finiAppCategoryEducation": MessageLookupByLibrary.simpleMessage(
      "Apprentissage",
    ),
    "finiAppCategoryGames": MessageLookupByLibrary.simpleMessage("Jeux"),
    "finiAppCategoryOther": MessageLookupByLibrary.simpleMessage("Sans limite"),
    "finiAppCategoryShortVideo": MessageLookupByLibrary.simpleMessage(
      "Vidéos courtes",
    ),
    "finiAppCategorySocial": MessageLookupByLibrary.simpleMessage(
      "Réseaux sociaux",
    ),
    "finiAppCategoryVideo": MessageLookupByLibrary.simpleMessage("Vidéo"),
    "finiAppSortedBlocked": MessageLookupByLibrary.simpleMessage(
      "Ce temps est bloqué pour l\'instant, donc l\'app aussi.",
    ),
    "finiAppSortedShares": m54,
    "finiApprove": MessageLookupByLibrary.simpleMessage("Valider"),
    "finiAskApprove": MessageLookupByLibrary.simpleMessage(
      "Valider cette tâche ?",
    ),
    "finiAskCoins": MessageLookupByLibrary.simpleMessage(
      "Des pièces au-delà de la récompense",
    ),
    "finiAskGeneric": MessageLookupByLibrary.simpleMessage(
      "Fini a une suggestion",
    ),
    "finiAskGrant": m55,
    "finiAskLimit": m56,
    "finiAskRaise": MessageLookupByLibrary.simpleMessage(
      "Augmenter une limite",
    ),
    "finiAskRaiseLimit": m57,
    "finiAskReason": m58,
    "finiAskReject": MessageLookupByLibrary.simpleMessage("Refuser une tâche"),
    "finiAskSortApp": m59,
    "finiAskSortedApp": m60,
    "finiAskUnblock": MessageLookupByLibrary.simpleMessage("Débloquer une app"),
    "finiDayEarlier": MessageLookupByLibrary.simpleMessage("Plus tôt"),
    "finiDayToday": MessageLookupByLibrary.simpleMessage("Aujourd\'hui"),
    "finiDidAllowApp": m61,
    "finiDidApprove": MessageLookupByLibrary.simpleMessage("Tâche validée"),
    "finiDidBlock": m62,
    "finiDidGoal": MessageLookupByLibrary.simpleMessage("Objectif préparé"),
    "finiDidGrant": m63,
    "finiDidLimit": m64,
    "finiDidMessage": m65,
    "finiDidMoveApp": m66,
    "finiDidReject": MessageLookupByLibrary.simpleMessage("Tâche renvoyée"),
    "finiDidSortApp": m67,
    "finiDidTasks": MessageLookupByLibrary.simpleMessage(
      "Nouvelles tâches proposées",
    ),
    "finiDidUnblock": m68,
    "finiDone": MessageLookupByLibrary.simpleMessage("Terminé"),
    "finiGive": m69,
    "finiGoalsHeader": MessageLookupByLibrary.simpleMessage("Objectifs"),
    "finiIosNote": MessageLookupByLibrary.simpleMessage(
      "Les limites fonctionnent ; les plans progressifs demandent Android pour l\'instant.",
    ),
    "finiIosSoonBody": MessageLookupByLibrary.simpleMessage(
      "Les plans hebdo avec Fini ne sont pas encore sur iPhone. En attendant, limites quotidiennes et tâches fonctionnent.",
    ),
    "finiIosSoonTitle": MessageLookupByLibrary.simpleMessage(
      "Fini arrive bientôt dans le mode enfant iPhone",
    ),
    "finiKeepWithPro": MessageLookupByLibrary.simpleMessage(
      "Continuer avec Fini Pro",
    ),
    "finiNeedsProBody": MessageLookupByLibrary.simpleMessage(
      "Vos limites et tâches fonctionnent déjà. Lancez l\'essai gratuit et Fini fait baisser le plan chaque lundi.",
    ),
    "finiNeedsProTitle": MessageLookupByLibrary.simpleMessage(
      "Fini suit le plan avec Safini Pro",
    ),
    "finiNeedsYou": MessageLookupByLibrary.simpleMessage("Vous attend"),
    "finiNeverNames": MessageLookupByLibrary.simpleMessage(
      "Jamais le prénom ni les photos de l\'enfant",
    ),
    "finiNewApp": MessageLookupByLibrary.simpleMessage("Nouvelle app"),
    "finiNextAppLock": MessageLookupByLibrary.simpleMessage(
      "Définissez un PIN pour être seul à ouvrir Safini.",
    ),
    "finiNextChild": MessageLookupByLibrary.simpleMessage(
      "Commençons par ajouter votre enfant.",
    ),
    "finiNextLimit": MessageLookupByLibrary.simpleMessage(
      "Combien de temps d\'écran par jour suffit ?",
    ),
    "finiNextPhone": m70,
    "finiNextPrize": MessageLookupByLibrary.simpleMessage(
      "Ajoutez un cadeau qui vaut la peine d\'économiser.",
    ),
    "finiNextTask": MessageLookupByLibrary.simpleMessage(
      "Ajoutez une première tâche. Les tâches rapportent des pièces.",
    ),
    "finiNoChild": MessageLookupByLibrary.simpleMessage(
      "Ajoutez votre enfant pour découvrir Fini.",
    ),
    "finiNotAGame": MessageLookupByLibrary.simpleMessage("Pas un jeu"),
    "finiNotConnected": m71,
    "finiNotInCategory": m72,
    "finiNotNow": MessageLookupByLibrary.simpleMessage("Plus tard"),
    "finiNotToday": MessageLookupByLibrary.simpleMessage("Pas aujourd\'hui"),
    "finiOnItsOwn": MessageLookupByLibrary.simpleMessage("En autonomie"),
    "finiPauseFor": m73,
    "finiPauseNote": MessageLookupByLibrary.simpleMessage(
      "La pause garde toutes les règles telles quelles.",
    ),
    "finiPausedBody": MessageLookupByLibrary.simpleMessage(
      "L\'essai gratuit est terminé. Toutes les limites restent en place.",
    ),
    "finiPausedTitle": MessageLookupByLibrary.simpleMessage(
      "Fini se repose. Vos règles fonctionnent toujours.",
    ),
    "finiPickGoal": MessageLookupByLibrary.simpleMessage("Choisir un objectif"),
    "finiPromise": MessageLookupByLibrary.simpleMessage(
      "Je n’assouplis jamais une limite sans ton accord.",
    ),
    "finiReportOverline": MessageLookupByLibrary.simpleMessage(
      "Bilan du dimanche",
    ),
    "finiReportTitle": m74,
    "finiResultAccepted": MessageLookupByLibrary.simpleMessage(
      "Vous avez dit oui",
    ),
    "finiResultDismissed": MessageLookupByLibrary.simpleMessage(
      "Vous avez dit non",
    ),
    "finiResultRefused": MessageLookupByLibrary.simpleMessage(
      "Non autorisé, donc non exécuté",
    ),
    "finiResultUndone": MessageLookupByLibrary.simpleMessage("Annulé"),
    "finiResumeFor": m75,
    "finiRuleLower": MessageLookupByLibrary.simpleMessage(
      "Baisser la limite petit à petit",
    ),
    "finiRuleLowerSub": MessageLookupByLibrary.simpleMessage(
      "Chaque lundi, comme prévu",
    ),
    "finiRulePhoto": MessageLookupByLibrary.simpleMessage(
      "Vérifier les photos des tâches",
    ),
    "finiRulePhotoSub": MessageLookupByLibrary.simpleMessage(
      "Une photo nette est validée, sinon il te demande",
    ),
    "finiRuleSort": MessageLookupByLibrary.simpleMessage(
      "Classer les nouvelles applis",
    ),
    "finiRuleSortSub": MessageLookupByLibrary.simpleMessage(
      "Un nouveau jeu entre tout de suite dans la limite des jeux",
    ),
    "finiRuleTime": MessageLookupByLibrary.simpleMessage(
      "Offrir du temps bonus",
    ),
    "finiRuleTimeSub": m76,
    "finiRuleUsage": MessageLookupByLibrary.simpleMessage(
      "Vérifier les tâches faites dans les applis",
    ),
    "finiRuleUsageSub": MessageLookupByLibrary.simpleMessage(
      "10 minutes sur Duolingo, les pièces arrivent seules",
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
      "Essayer Safini Pro gratuitement",
    ),
    "finiUndo": MessageLookupByLibrary.simpleMessage("Annuler"),
    "finiUsageProof": m85,
    "finiWhatItCanDo": MessageLookupByLibrary.simpleMessage(
      "Ce que Fini sait faire",
    ),
    "finiWhatItLookedAt": MessageLookupByLibrary.simpleMessage(
      "Ce qu\'il a regardé",
    ),
    "finiWhyAdmin": MessageLookupByLibrary.simpleMessage(
      "Pour que Safini reste actif. Ton parent est prévenu s\'il est désactivé.",
    ),
    "finiWhyAutostart": MessageLookupByLibrary.simpleMessage(
      "Ton téléphone ferme les applis tout seul. Le démarrage auto permet à Safini de revenir.",
    ),
    "finiWhyBackgroundLocation": MessageLookupByLibrary.simpleMessage(
      "Safini utilise la position en arrière-plan, même fermé ou pas utilisé, pour que ton parent voie toujours où tu es.",
    ),
    "finiWhyBattery": MessageLookupByLibrary.simpleMessage(
      "Ton téléphone met les applis en veille. Sans ça, les limites ne marchent plus.",
    ),
    "finiWhyLocation": MessageLookupByLibrary.simpleMessage(
      "Safini collecte la position de ce téléphone et la partage avec ton parent. Ainsi, il voit où tu es, même quand Safini est fermé ou pas utilisé.",
    ),
    "finiWhyLocationOn": MessageLookupByLibrary.simpleMessage(
      "La position est coupée sur ce téléphone, ton parent ne voit pas où tu es.",
    ),
    "finiWhyOverlay": MessageLookupByLibrary.simpleMessage(
      "Comme ça je peux mettre une app en pause quand le temps est fini.",
    ),
    "finiWhyUsage": MessageLookupByLibrary.simpleMessage(
      "Comme ça je vois quelle app est ouverte et je compte le temps.",
    ),
    "footerText": MessageLookupByLibrary.simpleMessage(
      "Un temps d\'écran sûr pour des enfants malins",
    ),
    "free": MessageLookupByLibrary.simpleMessage("GRATUIT"),
    "freeLimitApps": MessageLookupByLibrary.simpleMessage(
      "L\'offre gratuite limite cinq apps par enfant. Avec Safini Pro, limitez toutes les apps.",
    ),
    "freeLimitChildren": MessageLookupByLibrary.simpleMessage(
      "L\'offre gratuite comprend un enfant. Avec Safini Pro, ajoutez tous vos enfants.",
    ),
    "freeLimitParents": MessageLookupByLibrary.simpleMessage(
      "L\'offre gratuite comprend un parent. Avec Safini Pro, un second parent peut rejoindre la famille.",
    ),
    "freeLimitPlaces": MessageLookupByLibrary.simpleMessage(
      "L\'offre gratuite comprend un lieu par enfant. Avec Safini Pro, jusqu\'à 10.",
    ),
    "freeLimitSeePro": MessageLookupByLibrary.simpleMessage("Voir Safini Pro"),
    "freeLimitTasks": MessageLookupByLibrary.simpleMessage(
      "L\'offre gratuite répète cinq tâches par enfant. Avec Safini Pro, toutes peuvent se répéter.",
    ),
    "freeLimitTitle": MessageLookupByLibrary.simpleMessage(
      "C\'est la limite de l\'offre gratuite",
    ),
    "freeLimitWeb": MessageLookupByLibrary.simpleMessage(
      "Les offres se gèrent dans votre compte Safini.",
    ),
    "french": MessageLookupByLibrary.simpleMessage("Français"),
    "fri": MessageLookupByLibrary.simpleMessage("VEN"),
    "friends": MessageLookupByLibrary.simpleMessage("Amis"),
    "friendsAdd": MessageLookupByLibrary.simpleMessage("Ajouter un ami"),
    "friendsAddHint": MessageLookupByLibrary.simpleMessage(
      "Saisis son identifiant Safini à 6 chiffres.",
    ),
    "friendsAddTitle": MessageLookupByLibrary.simpleMessage("Ajouter un ami"),
    "friendsAlready": MessageLookupByLibrary.simpleMessage(
      "Vous êtes déjà amis.",
    ),
    "friendsCopied": MessageLookupByLibrary.simpleMessage("Identifiant copié"),
    "friendsCopy": MessageLookupByLibrary.simpleMessage("Copier"),
    "friendsEmptyBody": MessageLookupByLibrary.simpleMessage(
      "Demande son identifiant Safini à un ami et ajoute-le ici.",
    ),
    "friendsEmptyTitle": MessageLookupByLibrary.simpleMessage(
      "Pas encore d\'amis",
    ),
    "friendsError": MessageLookupByLibrary.simpleMessage(
      "Impossible de charger tes amis. Tire pour réessayer.",
    ),
    "friendsInvalid": MessageLookupByLibrary.simpleMessage(
      "Saisis les 6 chiffres.",
    ),
    "friendsNotFound": MessageLookupByLibrary.simpleMessage(
      "Personne n\'a cet identifiant.",
    ),
    "friendsPrizes": m86,
    "friendsRemove": MessageLookupByLibrary.simpleMessage("Retirer"),
    "friendsRemoveBody": MessageLookupByLibrary.simpleMessage(
      "Tu pourras le rajouter avec son identifiant.",
    ),
    "friendsRemoveTitle": m87,
    "friendsRowSubtitle": MessageLookupByLibrary.simpleMessage(
      "Vois comment vont tes amis",
    ),
    "friendsSortLevel": MessageLookupByLibrary.simpleMessage("Par niveau"),
    "friendsSortRecent": MessageLookupByLibrary.simpleMessage("Récents"),
    "friendsTasksToday": m88,
    "friendsYourId": MessageLookupByLibrary.simpleMessage(
      "Ton identifiant Safini",
    ),
    "friendsYourIdHint": MessageLookupByLibrary.simpleMessage(
      "Un ami le saisit pour t\'ajouter.",
    ),
    "friendsYourself": MessageLookupByLibrary.simpleMessage(
      "C\'est ton propre identifiant.",
    ),
    "genderBoy": MessageLookupByLibrary.simpleMessage("Garçon"),
    "genderGirl": MessageLookupByLibrary.simpleMessage("Fille"),
    "genderOptional": MessageLookupByLibrary.simpleMessage(
      "Genre (facultatif)",
    ),
    "genericErrorRetry": MessageLookupByLibrary.simpleMessage(
      "Un problème est survenu. Réessayez.",
    ),
    "german": MessageLookupByLibrary.simpleMessage("Allemand"),
    "gettingStartedCount": m89,
    "gettingStartedHide": MessageLookupByLibrary.simpleMessage("Masquer"),
    "gettingStartedTitle": MessageLookupByLibrary.simpleMessage(
      "Pour commencer",
    ),
    "giftApplied": MessageLookupByLibrary.simpleMessage(
      "Safini Pro est activé. Profitez-en !",
    ),
    "giftBody": m90,
    "giftNoThanks": MessageLookupByLibrary.simpleMessage("Non merci"),
    "giftRemind": MessageLookupByLibrary.simpleMessage(
      "On vous prévient 2 jours avant la fin",
    ),
    "giftRowAll": MessageLookupByLibrary.simpleMessage(
      "Tous les enfants, toutes les applis",
    ),
    "giftRowAllSub": MessageLookupByLibrary.simpleMessage(
      "Aucune limite du plan gratuit pendant l’essai",
    ),
    "giftRowFree": MessageLookupByLibrary.simpleMessage("Rien à payer"),
    "giftRowFreeSub": MessageLookupByLibrary.simpleMessage(
      "Sans carte. Ça s’arrête, rien ne se renouvelle",
    ),
    "giftRowPlan": MessageLookupByLibrary.simpleMessage(
      "Fini gère le plan de la semaine",
    ),
    "giftRowPlanSub": MessageLookupByLibrary.simpleMessage(
      "Tâches, récompenses et temps d’écran, prêts pour vous",
    ),
    "giftTake": m91,
    "giftTitle": MessageLookupByLibrary.simpleMessage(
      "Attendez, on a un cadeau",
    ),
    "goToMyFamily": MessageLookupByLibrary.simpleMessage("Aller à ma famille"),
    "goToTasks": MessageLookupByLibrary.simpleMessage("Voir les tâches"),
    "goalADayTogether": MessageLookupByLibrary.simpleMessage(
      "par jour, toutes ensemble",
    ),
    "goalAdded": MessageLookupByLibrary.simpleMessage("Ajouté"),
    "goalBedtime": MessageLookupByLibrary.simpleMessage("Coucher"),
    "goalDinner": MessageLookupByLibrary.simpleMessage("Dîner sans écran"),
    "goalFrom": MessageLookupByLibrary.simpleMessage("De"),
    "goalGames": MessageLookupByLibrary.simpleMessage("Moins de jeux"),
    "goalGamesSub": MessageLookupByLibrary.simpleMessage(
      "Roblox, Minecraft, Brawl Stars…",
    ),
    "goalHomework": MessageLookupByLibrary.simpleMessage("Devoirs d\'abord"),
    "goalHomeworkDetail": MessageLookupByLibrary.simpleMessage(
      "Les jeux restent fermés jusqu\'à la validation d\'une tâche scolaire.",
    ),
    "goalHomeworkSub": MessageLookupByLibrary.simpleMessage(
      "Les jeux s\'ouvrent une fois finis",
    ),
    "goalJumpNote": MessageLookupByLibrary.simpleMessage(
      "Saute les étapes restantes. Attendez-vous à quelques protestations au début.",
    ),
    "goalJumpNow": m92,
    "goalLearning": MessageLookupByLibrary.simpleMessage(
      "Apps éducatives libres",
    ),
    "goalLearningDetail": MessageLookupByLibrary.simpleMessage(
      "Les apps éducatives ne comptent jamais dans une limite.",
    ),
    "goalLearningSub": MessageLookupByLibrary.simpleMessage(
      "Duolingo ne compte jamais",
    ),
    "goalMinutesADay": m93,
    "goalNoMoreThan": MessageLookupByLibrary.simpleMessage("Pas plus de"),
    "goalPlanAtTarget": m94,
    "goalPlanIphone": m95,
    "goalPlanNow": m96,
    "goalPlanStepping": m97,
    "goalPlanText": m98,
    "goalPlanWaitingPhone": m99,
    "goalPlanWatching": MessageLookupByLibrary.simpleMessage(
      "J\'observe d\'abord 3 jours d\'utilisation, puis je planifie les étapes.",
    ),
    "goalPlanWatchingDays": m100,
    "goalPoolNote": MessageLookupByLibrary.simpleMessage(
      "Fini range les apps dans cet objectif au fur et à mesure.",
    ),
    "goalRemove": MessageLookupByLibrary.simpleMessage("Retirer l\'objectif"),
    "goalRemoveNote": MessageLookupByLibrary.simpleMessage(
      "Les limites déjà posées restent en place.",
    ),
    "goalSchool": MessageLookupByLibrary.simpleMessage("Heures d\'école"),
    "goalScreensOff": m101,
    "goalScrolling": MessageLookupByLibrary.simpleMessage("Moins de scroll"),
    "goalScrollingSub": MessageLookupByLibrary.simpleMessage(
      "TikTok, Shorts, Reels",
    ),
    "goalThePlan": MessageLookupByLibrary.simpleMessage("Le plan"),
    "goalUntil": MessageLookupByLibrary.simpleMessage("Jusqu\'à"),
    "goalVideo": MessageLookupByLibrary.simpleMessage("Moins de vidéos"),
    "goalVideoSub": MessageLookupByLibrary.simpleMessage(
      "YouTube, hors Shorts · bientôt",
    ),
    "goalWeekN": m102,
    "goalWeekNow": MessageLookupByLibrary.simpleMessage("maint."),
    "goalWeekendExtra": MessageLookupByLibrary.simpleMessage(
      "Bonus le week-end",
    ),
    "goalWeekendExtraSub": MessageLookupByLibrary.simpleMessage(
      "+30 min samedi et dimanche",
    ),
    "goalWindow": m103,
    "goalWindowDays": MessageLookupByLibrary.simpleMessage("Jours"),
    "goodAfternoon": MessageLookupByLibrary.simpleMessage("Bon après-midi"),
    "goodEvening": MessageLookupByLibrary.simpleMessage("Bonsoir"),
    "goodMorning": MessageLookupByLibrary.simpleMessage("Bonjour"),
    "goodNight": MessageLookupByLibrary.simpleMessage("Bonne nuit"),
    "googleClientIdMissing": MessageLookupByLibrary.simpleMessage(
      "Google Web Client ID manquant. Définissez GOOGLE_WEB_CLIENT_ID (client Web OAuth de Google Cloud).",
    ),
    "gotIt": MessageLookupByLibrary.simpleMessage("Compris"),
    "holdToMarkDone": MessageLookupByLibrary.simpleMessage(
      "Maintiens pour valider",
    ),
    "home": MessageLookupByLibrary.simpleMessage("Accueil"),
    "howDailyLimitWorks": MessageLookupByLibrary.simpleMessage(
      "Comment marche la limite quotidienne",
    ),
    "iconSection": MessageLookupByLibrary.simpleMessage("Icône"),
    "imAKid": MessageLookupByLibrary.simpleMessage("Je suis un enfant !"),
    "imAParent": MessageLookupByLibrary.simpleMessage("Je suis parent"),
    "inTheFamilySince": MessageLookupByLibrary.simpleMessage(
      "Dans la famille depuis",
    ),
    "indonesian": MessageLookupByLibrary.simpleMessage("Indonésien"),
    "installedAppsAddBody": MessageLookupByLibrary.simpleMessage(
      "Ajoutez-la aux limites de ce téléphone. Vous réglerez la limite ensuite.",
    ),
    "installedAppsAddTitle": m104,
    "installedAppsAlwaysAllowed": MessageLookupByLibrary.simpleMessage(
      "Toujours autorisée",
    ),
    "installedAppsAlwaysAllowedInfo": MessageLookupByLibrary.simpleMessage(
      "Téléphone, Messages et Réglages restent autorisés pour que votre enfant puisse toujours vous joindre.",
    ),
    "installedAppsBlockCompletely": MessageLookupByLibrary.simpleMessage(
      "Bloquer complètement",
    ),
    "installedAppsBlockedSnack": m105,
    "installedAppsCount": m106,
    "installedAppsEmptyBody": m107,
    "installedAppsEmptyTitle": MessageLookupByLibrary.simpleMessage(
      "Aucune app synchronisée",
    ),
    "installedAppsIosBody": m108,
    "installedAppsIosTitle": MessageLookupByLibrary.simpleMessage(
      "Les apps iPhone n\'apparaissent pas ici",
    ),
    "installedAppsLastSynced": m109,
    "installedAppsLimited": MessageLookupByLibrary.simpleMessage("Limitée"),
    "installedAppsNoMatch": MessageLookupByLibrary.simpleMessage(
      "Aucune app ne correspond.",
    ),
    "installedAppsNotControllable": MessageLookupByLibrary.simpleMessage(
      "Safini ne peut pas encore limiter cette app.",
    ),
    "installedAppsSearchHint": MessageLookupByLibrary.simpleMessage(
      "Rechercher une app",
    ),
    "installedAppsSetLimit": MessageLookupByLibrary.simpleMessage(
      "Fixer une limite",
    ),
    "installedAppsSubtitle": m110,
    "installedAppsTapHint": MessageLookupByLibrary.simpleMessage(
      "Touchez une app que vous connaissez pour la limiter ou la bloquer.",
    ),
    "installedAppsTitle": MessageLookupByLibrary.simpleMessage(
      "Apps installées",
    ),
    "interviewBadNumber": MessageLookupByLibrary.simpleMessage(
      "Saisissez votre numéro avec l’indicatif du pays, par exemple +33 6 12 34 56 78.",
    ),
    "interviewBodyFree": MessageLookupByLibrary.simpleMessage(
      "Partagez votre expérience de Safini lors d’un appel de 5 minutes. Laissez votre WhatsApp et nous vous contacterons. Pour vous remercier, vous recevez 1 mois de Safini Pro offert.",
    ),
    "interviewBodyPro": MessageLookupByLibrary.simpleMessage(
      "Partagez votre expérience de Safini lors d’un appel de 5 minutes. Laissez votre WhatsApp et nous vous contacterons. Pour vous remercier, nous ajoutons 1 mois à votre Safini Pro.",
    ),
    "interviewHi": m111,
    "interviewHiNoName": MessageLookupByLibrary.simpleMessage("Bonjour !"),
    "interviewNotNow": MessageLookupByLibrary.simpleMessage("Pas maintenant"),
    "interviewSend": MessageLookupByLibrary.simpleMessage("Envoyer"),
    "interviewThanksBody": MessageLookupByLibrary.simpleMessage(
      "Nous vous écrirons bientôt sur WhatsApp. Votre mois de Pro arrive juste après l’appel.",
    ),
    "interviewThanksTitle": MessageLookupByLibrary.simpleMessage("Merci !"),
    "introAge": MessageLookupByLibrary.simpleMessage("Âge"),
    "introBadgeBold": MessageLookupByLibrary.simpleMessage("Ferme"),
    "introBadgeGentle": MessageLookupByLibrary.simpleMessage("Doux"),
    "introBadgeRecommended": MessageLookupByLibrary.simpleMessage("Recommandé"),
    "introBuildMyPlan": MessageLookupByLibrary.simpleMessage("Créer mon plan"),
    "introBuildPlanFor": MessageLookupByLibrary.simpleMessage("Créer le plan"),
    "introBuilding": MessageLookupByLibrary.simpleMessage(
      "Fini prépare le plan",
    ),
    "introByDate": m112,
    "introEarnHow": MessageLookupByLibrary.simpleMessage(
      "Les tâches rapportent des pièces, les pièces achètent des minutes.",
    ),
    "introEarnRule": MessageLookupByLibrary.simpleMessage(
      "Jusqu\'à 30 minutes par jour",
    ),
    "introEarnTitle": MessageLookupByLibrary.simpleMessage(
      "Gagner du temps en plus",
    ),
    "introEnterAsChild": MessageLookupByLibrary.simpleMessage(
      "Entrer en tant qu’enfant",
    ),
    "introFiniHello": MessageLookupByLibrary.simpleMessage(
      "Salut, je suis Fini. Trois petites questions et je prépare un plan adapté à votre famille.",
    ),
    "introFourToSix": MessageLookupByLibrary.simpleMessage("4 à 6 heures"),
    "introFromTomorrow": MessageLookupByLibrary.simpleMessage("dès demain"),
    "introFunAppsBy": m113,
    "introFunAppsNow": MessageLookupByLibrary.simpleMessage(
      "Apps de loisir dès demain",
    ),
    "introGoalCount": m114,
    "introGoalsSub": m115,
    "introGoodNews": MessageLookupByLibrary.simpleMessage("LA BONNE NOUVELLE"),
    "introGoodNewsBody": m116,
    "introGuessNote": m117,
    "introHaveAccount": MessageLookupByLibrary.simpleMessage(
      "J\'ai déjà un compte",
    ),
    "introHonest": MessageLookupByLibrary.simpleMessage(
      "Soyons honnêtes un instant",
    ),
    "introHowDailyBody": m118,
    "introHowDailyTitle": m119,
    "introHowDailyWhen": MessageLookupByLibrary.simpleMessage("CHAQUE JOUR"),
    "introHowMondayBody": MessageLookupByLibrary.simpleMessage(
      "Les limites baissent un peu chaque semaine. Vous recevez un court bilan chaque dimanche.",
    ),
    "introHowMondayTitle": MessageLookupByLibrary.simpleMessage(
      "Fini fait un petit pas",
    ),
    "introHowMondayWhen": MessageLookupByLibrary.simpleMessage("CHAQUE LUNDI"),
    "introHowSub": MessageLookupByLibrary.simpleMessage(
      "Vous le configurez une fois. Ensuite, environ une minute par jour.",
    ),
    "introHowTitle": MessageLookupByLibrary.simpleMessage(
      "Comment le plan fonctionne",
    ),
    "introHowTodayBody": m120,
    "introHowTodayTitle": m121,
    "introHowTodayWhen": MessageLookupByLibrary.simpleMessage(
      "AUJOURD\'HUI · 2 MINUTES",
    ),
    "introImAChild": MessageLookupByLibrary.simpleMessage("Je suis un enfant"),
    "introImParent": MessageLookupByLibrary.simpleMessage("Je suis parent"),
    "introInCharge": MessageLookupByLibrary.simpleMessage(
      "Vous gardez toujours la main. Changez une limite ou donnez du temps d\'un geste.",
    ),
    "introIphoneBetaBadge": MessageLookupByLibrary.simpleMessage("Bêta"),
    "introIphoneBetaBody": MessageLookupByLibrary.simpleMessage(
      "Les tâches et limites d\'apps marchent déjà sur iPhone, vous pouvez donc essayer Safini dès maintenant. Certaines fonctions peuvent encore manquer.",
    ),
    "introIphoneBetaPro": MessageLookupByLibrary.simpleMessage(
      "Safini Pro pour iPhone arrive bientôt.",
    ),
    "introIphoneBetaStayTuned": MessageLookupByLibrary.simpleMessage(
      "Restez à l\'écoute : on vous prévient quand c\'est prêt.",
    ),
    "introIphoneBetaTitle": MessageLookupByLibrary.simpleMessage(
      "Le mode enfant sur iPhone est en bêta",
    ),
    "introKidPhoneBody": MessageLookupByLibrary.simpleMessage(
      "On configurera le mode enfant pour ce téléphone.",
    ),
    "introKidPhoneNotYours": MessageLookupByLibrary.simpleMessage(
      "Choisissez le téléphone de votre enfant, pas le vôtre",
    ),
    "introKidPhoneTitle": m122,
    "introKidPhoneTitleNoName": MessageLookupByLibrary.simpleMessage(
      "Quel téléphone utilise votre enfant ?",
    ),
    "introMakePlan": MessageLookupByLibrary.simpleMessage(
      "Créer un plan pour mon enfant",
    ),
    "introNeverCount": MessageLookupByLibrary.simpleMessage(
      "Appels, messages, cartes et apps éducatives comme Duolingo ne comptent jamais.",
    ),
    "introNow": MessageLookupByLibrary.simpleMessage("Maintenant"),
    "introOverSix": MessageLookupByLibrary.simpleMessage("Plus de 6 heures"),
    "introPaceBody": m123,
    "introPaceGentle": MessageLookupByLibrary.simpleMessage("Doux"),
    "introPaceGentleSub": m124,
    "introPaceNow": MessageLookupByLibrary.simpleMessage("Tout de suite"),
    "introPaceNowSub": MessageLookupByLibrary.simpleMessage(
      "Dès demain. La première semaine peut être agitée",
    ),
    "introPaceSteady": MessageLookupByLibrary.simpleMessage("Régulier"),
    "introPaceSteadySub": m125,
    "introPaceTitle": MessageLookupByLibrary.simpleMessage(
      "À quel rythme Fini doit-il aller ?",
    ),
    "introPainHint": MessageLookupByLibrary.simpleMessage(
      "Choisissez tout ce qui correspond",
    ),
    "introPainSub": MessageLookupByLibrary.simpleMessage(
      "Cochez tout ce qui s\'applique. Chacun devient un objectif suivi par Fini.",
    ),
    "introPainTitle": MessageLookupByLibrary.simpleMessage(
      "Qu\'est-ce qui est le plus dur en ce moment ?",
    ),
    "introPlanCardTitle": m126,
    "introPlanHeadline": m127,
    "introPlanHeadlineNow": m128,
    "introPlanReady": MessageLookupByLibrary.simpleMessage("Le plan est prêt"),
    "introPlanSub": MessageLookupByLibrary.simpleMessage(
      "Un petit pas chaque lundi. Voici ce que fait chaque objectif.",
    ),
    "introPlanSummary": m129,
    "introPreviewCoins": MessageLookupByLibrary.simpleMessage("+15 pièces"),
    "introPreviewHomework": MessageLookupByLibrary.simpleMessage(
      "Devoirs faits ✓",
    ),
    "introPreviewToday": m130,
    "introPreviewUsed": MessageLookupByLibrary.simpleMessage(
      "1 h 15 sur 2 h utilisées",
    ),
    "introReaches": m131,
    "introRowAge": m132,
    "introRowAgeNote": MessageLookupByLibrary.simpleMessage("chargées"),
    "introRowAnswers": MessageLookupByLibrary.simpleMessage(
      "Lecture de vos réponses",
    ),
    "introRowSort": MessageLookupByLibrary.simpleMessage(
      "Tri des apps par objectif",
    ),
    "introRowSteps": m133,
    "introSaveBody": MessageLookupByLibrary.simpleMessage(
      "On crée votre famille à partir de lui, rien à remplir deux fois.",
    ),
    "introSavePlan": MessageLookupByLibrary.simpleMessage(
      "Enregistrer le plan",
    ),
    "introSaveTitle": MessageLookupByLibrary.simpleMessage(
      "Enregistrer le plan dans votre compte",
    ),
    "introScreenTimeBody": m134,
    "introScreenTimeHint": MessageLookupByLibrary.simpleMessage(
      "Une estimation suffit. Fini verra le vrai chiffre plus tard.",
    ),
    "introScreenTimeTitle": m135,
    "introSeePlan": MessageLookupByLibrary.simpleMessage("Voir le plan"),
    "introSetGoals": m136,
    "introSettingUp": MessageLookupByLibrary.simpleMessage(
      "Configuration du plan…",
    ),
    "introSetupFailed": MessageLookupByLibrary.simpleMessage(
      "Le plan est enregistré sur ce téléphone. Vérifiez la connexion et réessayez.",
    ),
    "introStepOf": m137,
    "introTruthLead": m138,
    "introTruthMath": m139,
    "introTruthTail": MessageLookupByLibrary.simpleMessage(
      "sur les écrans, jour et nuit, avant ses 18 ans.",
    ),
    "introTwoToFour": MessageLookupByLibrary.simpleMessage("2 à 4 heures"),
    "introUnderTwo": MessageLookupByLibrary.simpleMessage("Moins de 2 heures"),
    "introWeekCount": m140,
    "introWelcomeBody": MessageLookupByLibrary.simpleMessage(
      "Les enfants gagnent leur temps d\'écran avec de vraies tâches. Vous fixez les règles une fois, Fini les applique chaque jour.",
    ),
    "introWelcomeTitle": MessageLookupByLibrary.simpleMessage(
      "Le temps d\'écran sans disputes.",
    ),
    "introWhoTitle": MessageLookupByLibrary.simpleMessage(
      "Pour qui est le plan ?",
    ),
    "introWhoUsesPhone": MessageLookupByLibrary.simpleMessage(
      "Qui va utiliser ce téléphone ?",
    ),
    "introWindowHow": MessageLookupByLibrary.simpleMessage(
      "Les appels et messages avec la famille fonctionnent toujours.",
    ),
    "introYears": m141,
    "inviteAParent": MessageLookupByLibrary.simpleMessage("Inviter un parent"),
    "inviteAParentBody": MessageLookupByLibrary.simpleMessage(
      "Installer Safini, se connecter, puis saisir ce code.",
    ),
    "inviteAlreadyChild": MessageLookupByLibrary.simpleMessage(
      "Ce téléphone est déjà connecté comme téléphone d\'enfant.",
    ),
    "inviteAlreadyParent": MessageLookupByLibrary.simpleMessage(
      "Ce compte fait déjà partie d\'une famille et ne peut pas en rejoindre une autre.",
    ),
    "inviteChildBody": MessageLookupByLibrary.simpleMessage(
      "Ce sera le téléphone d\'un enfant. Un parent y fixera des limites de temps d\'écran et des tâches.",
    ),
    "inviteChildOrRefresh": MessageLookupByLibrary.simpleMessage(
      "Invitez un enfant ou actualisez après avoir lié un proche.",
    ),
    "inviteChildTitle": MessageLookupByLibrary.simpleMessage(
      "Connecter ce téléphone à ta famille ?",
    ),
    "inviteCodeCaption": MessageLookupByLibrary.simpleMessage(
      "Code d\'invitation",
    ),
    "inviteCodeCopied": MessageLookupByLibrary.simpleMessage("Code copié"),
    "inviteCodeValid": MessageLookupByLibrary.simpleMessage(
      "Code d\'invitation · valable 24 h",
    ),
    "inviteConnectAction": MessageLookupByLibrary.simpleMessage(
      "Connecter ce téléphone",
    ),
    "inviteExpired": MessageLookupByLibrary.simpleMessage(
      "Cette invitation a expiré ou a déjà été utilisée. Demandes-en une nouvelle.",
    ),
    "inviteFailed": MessageLookupByLibrary.simpleMessage(
      "Impossible d\'utiliser l\'invitation pour le moment. Réessaie dans un instant.",
    ),
    "inviteFamilyFull": MessageLookupByLibrary.simpleMessage(
      "Cette famille a besoin de Safini Pro pour ajouter un autre parent. Préviens le parent qui t\'a invité.",
    ),
    "inviteJoinAction": MessageLookupByLibrary.simpleMessage(
      "Rejoindre la famille",
    ),
    "inviteNotNow": MessageLookupByLibrary.simpleMessage("Pas maintenant"),
    "inviteParentBody": MessageLookupByLibrary.simpleMessage(
      "Tu verras les enfants, leurs tâches et leur temps d\'écran, et tu pourras modifier les règles.",
    ),
    "inviteParentOnChildLink": MessageLookupByLibrary.simpleMessage(
      "Ce compte est celui d\'un parent. Ouvre le lien sur le téléphone de l\'enfant.",
    ),
    "inviteParentTitle": MessageLookupByLibrary.simpleMessage(
      "Rejoindre cette famille en tant que parent ?",
    ),
    "inviteSignInAction": MessageLookupByLibrary.simpleMessage(
      "Se connecter pour continuer",
    ),
    "invited": MessageLookupByLibrary.simpleMessage("Invité"),
    "iosAppCatalogBody": m142,
    "iosAppCatalogNoMatch": MessageLookupByLibrary.simpleMessage(
      "Aucune app ne correspond.",
    ),
    "iosAppCatalogSearchHint": MessageLookupByLibrary.simpleMessage(
      "Rechercher dans le catalogue",
    ),
    "iosInventoryAllow": MessageLookupByLibrary.simpleMessage(
      "Partager les apps installées",
    ),
    "iosInventoryCached": MessageLookupByLibrary.simpleMessage(
      "Voici la dernière liste synchronisée. Ouvrez Safini sur l\'iPhone de l\'enfant pour rafraîchir l\'accès.",
    ),
    "iosInventoryEmpty": MessageLookupByLibrary.simpleMessage(
      "Cet iPhone n\'a signalé aucune app.",
    ),
    "iosInventoryNotInstalled": MessageLookupByLibrary.simpleMessage(
      "Non installée sur cet iPhone",
    ),
    "iosInventoryPermission": MessageLookupByLibrary.simpleMessage(
      "Autorise l\'accès aux données des apps pour partager la liste avec ton parent.",
    ),
    "iosInventoryPrivacy": MessageLookupByLibrary.simpleMessage(
      "Avec ton accord, Safini partage les noms et identifiants des apps avec ton parent. Les rapports d\'utilisation restent sur cet iPhone.",
    ),
    "iosInventorySetup": MessageLookupByLibrary.simpleMessage(
      "Configurez le partage des apps sur l\'iPhone de l\'enfant pour voir la liste complète. Le catalogue ci-dessous n\'indique pas ce qui est installé.",
    ),
    "iosInventoryTitle": MessageLookupByLibrary.simpleMessage(
      "Apps installées",
    ),
    "iosInventoryUnavailable": MessageLookupByLibrary.simpleMessage(
      "Le partage des apps installées demande iOS 26.4 ou plus. Disponible dans l\'UE avec un Compte Apple de la région UE.",
    ),
    "iosScreenTimeAllow": MessageLookupByLibrary.simpleMessage(
      "Autoriser Temps d\'écran",
    ),
    "iosScreenTimeChoose": MessageLookupByLibrary.simpleMessage(
      "Pour chaque règle, choisissez l\'app correspondante dans le sélecteur d\'Apple. Une seule app, pas une catégorie. Pour changer un lien enregistré, retirez l\'accès de Safini à Temps d\'écran dans Réglages, puis autorisez à nouveau.",
    ),
    "iosScreenTimeDone": MessageLookupByLibrary.simpleMessage("Terminé"),
    "iosScreenTimeErrorCanceled": MessageLookupByLibrary.simpleMessage(
      "Accès à Temps d\'écran annulé.",
    ),
    "iosScreenTimeErrorGeneric": MessageLookupByLibrary.simpleMessage(
      "Accès à Temps d\'écran impossible. Réessayez.",
    ),
    "iosScreenTimeErrorInvalidAccount": MessageLookupByLibrary.simpleMessage(
      "Ce Compte Apple ne peut pas autoriser Temps d\'écran. Vérifiez le Compte Apple et les réglages Temps d\'écran, puis réessayez.",
    ),
    "iosScreenTimeErrorNetwork": MessageLookupByLibrary.simpleMessage(
      "Impossible de joindre Apple pour confirmer l\'accès. Vérifiez la connexion et réessayez.",
    ),
    "iosScreenTimeErrorRestricted": MessageLookupByLibrary.simpleMessage(
      "Temps d\'écran est restreint sur cet appareil. Un parent ou un profil de gestion l\'a désactivé.",
    ),
    "iosScreenTimeErrorSelection": MessageLookupByLibrary.simpleMessage(
      "Choisissez une seule app pas encore liée. Ne sélectionnez ni catégories ni sites.",
    ),
    "iosScreenTimeErrorUnavailable": MessageLookupByLibrary.simpleMessage(
      "Temps d\'écran n\'est pas disponible. Activez-le dans Réglages, puis réessayez.",
    ),
    "iosScreenTimeFamily": MessageLookupByLibrary.simpleMessage(
      "Autorisez Temps d\'écran sur cet iPhone ou iPad et confirmez la demande d\'Apple. Le Partage familial n\'est pas nécessaire. L\'utilisateur de l\'appareil peut retirer l\'accès ou supprimer Safini.",
    ),
    "iosScreenTimeLinked": MessageLookupByLibrary.simpleMessage(
      "Liée sur cet appareil",
    ),
    "iosScreenTimeLocalUsage": MessageLookupByLibrary.simpleMessage(
      "Consultez l\'utilisation réelle dans Temps d\'écran sur l\'appareil de l\'enfant.",
    ),
    "iosScreenTimeLocalUsageShort": MessageLookupByLibrary.simpleMessage(
      "Utilisation sur l\'appareil de l\'enfant",
    ),
    "iosScreenTimeNoRules": MessageLookupByLibrary.simpleMessage(
      "Ton parent peut ajouter des règles dans Limites.",
    ),
    "iosScreenTimeNotSetUp": MessageLookupByLibrary.simpleMessage(
      "Temps d\'écran n\'est pas configuré sur l\'iPhone de votre enfant, donc les limites ne fonctionnent pas. Ouvrez Safini dessus et autorisez Temps d\'écran.",
    ),
    "iosScreenTimeOff": MessageLookupByLibrary.simpleMessage(
      "La configuration demande attention",
    ),
    "iosScreenTimeOn": MessageLookupByLibrary.simpleMessage("Suivi configuré"),
    "iosScreenTimeParent": MessageLookupByLibrary.simpleMessage(
      "Temps d\'écran iOS · dernier état",
    ),
    "iosScreenTimePrivacy": MessageLookupByLibrary.simpleMessage(
      "Les rapports d\'utilisation restent sur cet appareil. Safini synchronise les règles et l\'état de protection, pas votre historique d\'utilisation.",
    ),
    "iosScreenTimeReport": MessageLookupByLibrary.simpleMessage(
      "Voir le rapport d\'activité",
    ),
    "iosScreenTimeRetry": MessageLookupByLibrary.simpleMessage(
      "Mise à jour de Temps d\'écran impossible. Vérifiez la connexion et les autorisations, puis réessayez. Les limites enregistrées restent actives.",
    ),
    "iosScreenTimeSelect": MessageLookupByLibrary.simpleMessage(
      "Choisir l\'app",
    ),
    "iosScreenTimeSetup": MessageLookupByLibrary.simpleMessage(
      "Configurer Temps d\'écran",
    ),
    "iosScreenTimeSync": MessageLookupByLibrary.simpleMessage(
      "Synchroniser règles et état",
    ),
    "iosScreenTimeSyncHint": MessageLookupByLibrary.simpleMessage(
      "Ouvrez Safini sur cet appareil pour recevoir les nouvelles règles. Les limites enregistrées continuent quand Safini est fermé. Les minutes gagnées expirent à minuit (heure de la famille) ; les limites s\'appliquent à cet appareil.",
    ),
    "iosScreenTimeWeek": MessageLookupByLibrary.simpleMessage("7 jours"),
    "iosSetAppLimits": MessageLookupByLibrary.simpleMessage(
      "Fixer les limites d\'apps",
    ),
    "iosUsageSharingBody": MessageLookupByLibrary.simpleMessage(
      "Tes parents voient à peu près combien de temps tu utilises les applis limitées. Tu peux désactiver à tout moment et ce qui a été partagé est supprimé.",
    ),
    "iosUsageSharingTitle": MessageLookupByLibrary.simpleMessage(
      "Partager mon temps d’applis avec mes parents",
    ),
    "iosUsageSoonBody": MessageLookupByLibrary.simpleMessage(
      "Les limites quotidiennes d\'apps marchent déjà sur iPhone, vous pouvez les fixer maintenant.",
    ),
    "iosUsageSoonTitle": MessageLookupByLibrary.simpleMessage(
      "Les rapports d\'utilisation iPhone arrivent bientôt",
    ),
    "joinFamilyAction": MessageLookupByLibrary.simpleMessage(
      "Rejoindre avec un code",
    ),
    "joinFamilySubtitle": MessageLookupByLibrary.simpleMessage(
      "Utilisez le code de l\'autre parent",
    ),
    "kazakh": MessageLookupByLibrary.simpleMessage("Kazakh"),
    "keepHolding": MessageLookupByLibrary.simpleMessage("Continue d\'appuyer…"),
    "kidAppBlocked": MessageLookupByLibrary.simpleMessage("Bloquée"),
    "kidAppBlockedBody": MessageLookupByLibrary.simpleMessage(
      "Ton parent a désactivé cette app",
    ),
    "kidAppTimesUp": MessageLookupByLibrary.simpleMessage("Temps écoulé"),
    "kidAskAppsUp": m143,
    "kidAskButton": m144,
    "kidAskDeclined": MessageLookupByLibrary.simpleMessage(
      "Pas aujourd\'hui. Ton temps revient demain.",
    ),
    "kidAskGrantedBy": m145,
    "kidAskGrantedFini": m146,
    "kidAskOnceADay": MessageLookupByLibrary.simpleMessage(
      "Tu peux demander une fois par jour.",
    ),
    "kidAskPending": MessageLookupByLibrary.simpleMessage(
      "Demandé ! Un parent va répondre bientôt.",
    ),
    "kidAskPlanGames": m147,
    "kidAskPlanOther": m148,
    "kidAskPlanScrolling": m149,
    "kidAskTitleGames": MessageLookupByLibrary.simpleMessage(
      "Envie de plus de jeu ?",
    ),
    "kidAskTitleOther": MessageLookupByLibrary.simpleMessage(
      "Envie de plus de temps ?",
    ),
    "kidAskTitleScrolling": MessageLookupByLibrary.simpleMessage(
      "Envie de plus de scroll ?",
    ),
    "kidBonusFromCoins": m150,
    "kidBudgetShared": MessageLookupByLibrary.simpleMessage(
      "Partagé entre les apps gérées par ton parent",
    ),
    "kidGetMoreInStore": MessageLookupByLibrary.simpleMessage(
      "Obtiens plus de temps dans la Boutique",
    ),
    "kidHasLeftToday": m151,
    "kidHelloGo": MessageLookupByLibrary.simpleMessage("C\'est parti"),
    "kidHelloParent": MessageLookupByLibrary.simpleMessage(
      "Ton parent peut voir les apps que tu utilises",
    ),
    "kidHelloSpend": MessageLookupByLibrary.simpleMessage(
      "Dépense tes pièces en temps d\'écran et cadeaux",
    ),
    "kidHelloTasks": MessageLookupByLibrary.simpleMessage(
      "Fais des tâches, gagne des pièces",
    ),
    "kidHelloTitle": MessageLookupByLibrary.simpleMessage(
      "Salut ! Je suis Fini.",
    ),
    "kidScreenTimeBackAt": m152,
    "kidScreenTimeDaily": m153,
    "kidScreenTimeLeft": m154,
    "kidScreenTimeUp": MessageLookupByLibrary.simpleMessage(
      "Plus de temps libre aujourd\'hui",
    ),
    "kidSetupAlmost": MessageLookupByLibrary.simpleMessage("Presque fini !"),
    "kidSetupAutostartDone": MessageLookupByLibrary.simpleMessage(
      "C’est fait, activé",
    ),
    "kidSetupBadge": MessageLookupByLibrary.simpleMessage(
      "Téléphone de l\'enfant",
    ),
    "kidSetupBatteryLink": MessageLookupByLibrary.simpleMessage(
      "Safini se ferme tout seul ?",
    ),
    "kidSetupGo": MessageLookupByLibrary.simpleMessage("Y aller"),
    "kidSetupHintAdmin": MessageLookupByLibrary.simpleMessage(
      "Fais défiler et touche Activer.",
    ),
    "kidSetupHintAutostart": MessageLookupByLibrary.simpleMessage(
      "Trouve Safini, active le démarrage auto, puis reviens ici.",
    ),
    "kidSetupHintBackgroundLocation": MessageLookupByLibrary.simpleMessage(
      "Ouvrez Position et choisissez « Toujours autoriser ».",
    ),
    "kidSetupHintBattery": MessageLookupByLibrary.simpleMessage(
      "Appuie sur Autoriser.",
    ),
    "kidSetupHintList": MessageLookupByLibrary.simpleMessage(
      "Trouve Safini dans la liste et active-le.",
    ),
    "kidSetupHintLocation": MessageLookupByLibrary.simpleMessage(
      "Touchez Autoriser quand le téléphone le demande.",
    ),
    "kidSetupHintLocationOn": MessageLookupByLibrary.simpleMessage(
      "Activez Position dans les Paramètres.",
    ),
    "kidSetupSkip": MessageLookupByLibrary.simpleMessage(
      "Passer pour l’instant",
    ),
    "kidSetupStepOf": m155,
    "kidSubtitle": MessageLookupByLibrary.simpleMessage(
      "Gagne des pièces et joue",
    ),
    "kidUsedToday": m156,
    "kidWindowBedtime": m157,
    "kidWindowDinner": m158,
    "kidWindowSchool": m159,
    "kidWindowSub": MessageLookupByLibrary.simpleMessage(
      "Les apps se reposent jusque-là. Téléphone et messages marchent.",
    ),
    "kidsApps": m160,
    "kidsEarnTimeCoins": MessageLookupByLibrary.simpleMessage(
      "Les enfants gagnent des Pièces de Temps pour débloquer des minutes en plus sur ces apps.",
    ),
    "kyrgyz": MessageLookupByLibrary.simpleMessage("Kirghiz"),
    "laneActive": MessageLookupByLibrary.simpleMessage("Actives"),
    "laneDone": MessageLookupByLibrary.simpleMessage("Faites"),
    "laneToReview": MessageLookupByLibrary.simpleMessage("À vérifier"),
    "lastSevenDays": MessageLookupByLibrary.simpleMessage("7 derniers jours"),
    "lessons": MessageLookupByLibrary.simpleMessage("Leçons"),
    "lessonsChangeText": MessageLookupByLibrary.simpleMessage(
      "+1 aujourd\'hui",
    ),
    "levelHero": m161,
    "levelShort": MessageLookupByLibrary.simpleMessage("Niveau"),
    "levelValue": m162,
    "limitCounted": MessageLookupByLibrary.simpleMessage(
      "Compté dans la limite",
    ),
    "limitThisApp": MessageLookupByLibrary.simpleMessage("Limiter cette app"),
    "limitsAutostartStep": MessageLookupByLibrary.simpleMessage(
      "Activer le démarrage auto",
    ),
    "limitsBackgroundLocationStep": MessageLookupByLibrary.simpleMessage(
      "Position tout le temps",
    ),
    "limitsBattery": MessageLookupByLibrary.simpleMessage("Réglages batterie"),
    "limitsBatteryHint": MessageLookupByLibrary.simpleMessage(
      "Sur Samsung, autorisez la batterie sans restriction. Sur Xiaomi, activez aussi le démarrage auto. Ne mettez pas Safini en veille.",
    ),
    "limitsBatteryStep": MessageLookupByLibrary.simpleMessage(
      "Garder Safini actif",
    ),
    "limitsDeviceAdmin": MessageLookupByLibrary.simpleMessage(
      "Empêcher la désinstallation",
    ),
    "limitsDeviceAdminHint": MessageLookupByLibrary.simpleMessage(
      "Empêche la suppression des limites ; le parent est prévenu si c\'est désactivé.",
    ),
    "limitsFootnote": MessageLookupByLibrary.simpleMessage(
      "Quand la limite du jour est atteinte, l\'app ne s\'ouvre plus et l\'écran Safini s\'affiche.",
    ),
    "limitsLocationOnStep": MessageLookupByLibrary.simpleMessage(
      "Activez la position",
    ),
    "limitsLocationStep": MessageLookupByLibrary.simpleMessage(
      "Partager la position",
    ),
    "limitsNotYetEnforced": MessageLookupByLibrary.simpleMessage(
      "Le blocage démarre une fois Safini installé sur le téléphone de votre enfant.",
    ),
    "limitsOverlayAccess": MessageLookupByLibrary.simpleMessage(
      "Superposition aux autres apps",
    ),
    "limitsPools": MessageLookupByLibrary.simpleMessage("Budgets Fini"),
    "limitsRetry": MessageLookupByLibrary.simpleMessage(
      "Vérifier et connecter",
    ),
    "limitsSetupError": MessageLookupByLibrary.simpleMessage(
      "Connexion des limites impossible. Vérifiez la connexion et réessayez.",
    ),
    "limitsSubtitle": m163,
    "limitsUsageAccess": MessageLookupByLibrary.simpleMessage(
      "Accès aux données d\'utilisation",
    ),
    "lockedLabel": MessageLookupByLibrary.simpleMessage("Verrouillé"),
    "loginBack": MessageLookupByLibrary.simpleMessage("Retour"),
    "loginSubtitle": MessageLookupByLibrary.simpleMessage(
      "Connectez-vous pour continuer",
    ),
    "loginTitle": MessageLookupByLibrary.simpleMessage("Connexion"),
    "loginWithApple": MessageLookupByLibrary.simpleMessage(
      "Continuer avec Apple",
    ),
    "loginWithEmail": MessageLookupByLibrary.simpleMessage(
      "Connexion par e-mail",
    ),
    "loginWithGoogle": MessageLookupByLibrary.simpleMessage(
      "Continuer avec Google",
    ),
    "logout": MessageLookupByLibrary.simpleMessage("Se déconnecter"),
    "logoutConfirmBody": MessageLookupByLibrary.simpleMessage(
      "Voulez-vous vraiment vous déconnecter ?",
    ),
    "logoutConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "Se déconnecter ?",
    ),
    "lookCloser": MessageLookupByLibrary.simpleMessage("Voir de près"),
    "manageAll": MessageLookupByLibrary.simpleMessage("Tout gérer"),
    "manualBlockHint": MessageLookupByLibrary.simpleMessage(
      "Mettre cette app en pause, temps acheté compris.",
    ),
    "mapAddPlace": MessageLookupByLibrary.simpleMessage("Ajouter un lieu"),
    "mapAddZoneTitle": MessageLookupByLibrary.simpleMessage("Nouveau lieu"),
    "mapHereSince": m164,
    "mapLoadFailed": MessageLookupByLibrary.simpleMessage(
      "Impossible de charger la carte. Vérifiez la connexion.",
    ),
    "mapMyLocation": MessageLookupByLibrary.simpleMessage("Ma position"),
    "mapMyLocationDenied": MessageLookupByLibrary.simpleMessage(
      "Autorisez la position pour Safini afin de voir où vous êtes.",
    ),
    "mapMyLocationOff": MessageLookupByLibrary.simpleMessage(
      "Activez la position sur votre téléphone pour voir où vous êtes.",
    ),
    "mapMyLocationUnknown": MessageLookupByLibrary.simpleMessage(
      "Impossible de trouver où vous êtes. Réessayez dans une minute.",
    ),
    "mapNoPhone": m165,
    "mapNoPoints": MessageLookupByLibrary.simpleMessage(
      "Pas encore de lieux pour ce jour.",
    ),
    "mapOffline": m166,
    "mapPlaceHere": MessageLookupByLibrary.simpleMessage("Choisir ce lieu"),
    "mapPlaceMove": MessageLookupByLibrary.simpleMessage(
      "Déplacez la carte pour placer le repère au bon endroit.",
    ),
    "mapSaveFailed": MessageLookupByLibrary.simpleMessage(
      "Enregistrement impossible. Vérifiez la connexion et réessayez.",
    ),
    "mapSharing": MessageLookupByLibrary.simpleMessage("Partage de position"),
    "mapSharingOff": m167,
    "mapTitle": MessageLookupByLibrary.simpleMessage("Carte"),
    "mapToday": MessageLookupByLibrary.simpleMessage("Aujourd\'hui"),
    "mapTurnedOff": m168,
    "mapUnavailable": MessageLookupByLibrary.simpleMessage(
      "La carte n\'est pas disponible dans cette version de Safini.",
    ),
    "mapWaiting": m169,
    "mapZoneDelete": MessageLookupByLibrary.simpleMessage("Supprimer le lieu"),
    "mapZoneDeleteAsk": m170,
    "mapZoneName": MessageLookupByLibrary.simpleMessage("Nom"),
    "mapZoneNameHint": MessageLookupByLibrary.simpleMessage("Maison, École…"),
    "mapZoneRadius": m171,
    "mapZones": MessageLookupByLibrary.simpleMessage("Zones sûres"),
    "mapZonesFull": MessageLookupByLibrary.simpleMessage(
      "Vous pouvez ajouter jusqu\'à 10 lieux.",
    ),
    "mapZonesHint": m172,
    "markGiven": MessageLookupByLibrary.simpleMessage("Donné"),
    "markItDone": MessageLookupByLibrary.simpleMessage("C\'est fait"),
    "micPermissionDenied": MessageLookupByLibrary.simpleMessage(
      "Le micro est désactivé. Activez-le dans Réglages pour enregistrer une consigne.",
    ),
    "minuteCount": m173,
    "minutes": MessageLookupByLibrary.simpleMessage("Minutes"),
    "minutesLeftShort": m174,
    "minutesLeftToday": m175,
    "minutesPerPurchase": MessageLookupByLibrary.simpleMessage(
      "Minutes par achat",
    ),
    "minutesRemainingLong": m176,
    "mon": MessageLookupByLibrary.simpleMessage("LUN"),
    "monitor": MessageLookupByLibrary.simpleMessage("Suivi"),
    "moreCoinsNeeded": m177,
    "mostOfItIn": m178,
    "myAvatar": MessageLookupByLibrary.simpleMessage("Mon avatar"),
    "myFamily": MessageLookupByLibrary.simpleMessage("Ma famille"),
    "myProfile": MessageLookupByLibrary.simpleMessage("Mon profil"),
    "myQuests": MessageLookupByLibrary.simpleMessage("Mes missions"),
    "myUsageToday": MessageLookupByLibrary.simpleMessage(
      "Mon utilisation du jour",
    ),
    "nDayStreak": m179,
    "name": MessageLookupByLibrary.simpleMessage("Prénom"),
    "nameHintExample": MessageLookupByLibrary.simpleMessage("Hugo"),
    "nameYourFamily": MessageLookupByLibrary.simpleMessage(
      "Choisissez un nom que toute la famille reconnaît. Vous pourrez ensuite inviter d\'autres personnes.",
    ),
    "navBack": MessageLookupByLibrary.simpleMessage("Retour"),
    "needsPhotoProof": MessageLookupByLibrary.simpleMessage("Photo requise"),
    "needsYourReview": MessageLookupByLibrary.simpleMessage("À vérifier"),
    "networkError": MessageLookupByLibrary.simpleMessage(
      "Erreur réseau. Vérifiez votre connexion.",
    ),
    "newBtn": MessageLookupByLibrary.simpleMessage("Nouvelle"),
    "newCustomTask": MessageLookupByLibrary.simpleMessage(
      "Nouvelle tâche perso",
    ),
    "newSubmissionsLandHere": MessageLookupByLibrary.simpleMessage(
      "Les nouveaux envois arrivent ici.",
    ),
    "newTask": MessageLookupByLibrary.simpleMessage("Nouvelle tâche"),
    "nicknameLabel": MessageLookupByLibrary.simpleMessage("Surnom"),
    "nicknameRequired": MessageLookupByLibrary.simpleMessage(
      "Le surnom est obligatoire.",
    ),
    "nicknameTooLong": MessageLookupByLibrary.simpleMessage(
      "80 caractères maximum.",
    ),
    "noChildYetBody": MessageLookupByLibrary.simpleMessage(
      "Ajoutez un enfant pour voir sa journée ici.",
    ),
    "noChildrenFoundYet": MessageLookupByLibrary.simpleMessage(
      "Pas encore d\'enfant",
    ),
    "noChildrenYet": MessageLookupByLibrary.simpleMessage(
      "Pas encore d\'enfant",
    ),
    "noChildrenYetBody": MessageLookupByLibrary.simpleMessage(
      "Ajoutez-en un, il recevra un code d\'appairage.",
    ),
    "noCodeAskParent": MessageLookupByLibrary.simpleMessage(
      "Pas de code ? Demande à ton parent d\'ouvrir Safini, puis Ma famille.",
    ),
    "noCodeAskThem": MessageLookupByLibrary.simpleMessage(
      "Pas de code ? Demandez-lui d\'ouvrir Safini, puis Ma famille.",
    ),
    "noCosmeticsYet": MessageLookupByLibrary.simpleMessage(
      "Pas encore d\'objets",
    ),
    "noDailyLimit": MessageLookupByLibrary.simpleMessage(
      "Pas de limite quotidienne",
    ),
    "noFamilySetupYet": MessageLookupByLibrary.simpleMessage(
      "Pas encore de famille",
    ),
    "noFreeTime": MessageLookupByLibrary.simpleMessage("Pas de temps libre"),
    "noLimitLabel": MessageLookupByLibrary.simpleMessage("Sans limite"),
    "noLimitsSet": MessageLookupByLibrary.simpleMessage("Aucune limite"),
    "noOverallDailyBudget": MessageLookupByLibrary.simpleMessage("Désactivé"),
    "noPrizesYet": MessageLookupByLibrary.simpleMessage(
      "Pas encore de cadeau. Fais un vœu, ton parent peut l\'ajouter.",
    ),
    "noQuestsInCategory": MessageLookupByLibrary.simpleMessage(
      "Aucune mission dans cette catégorie",
    ),
    "noScreenTimeCap": MessageLookupByLibrary.simpleMessage(
      "Pas de plafond global",
    ),
    "noTasksYet": MessageLookupByLibrary.simpleMessage(
      "Pas encore de tâche pour ce jour.",
    ),
    "notEnoughCoins": MessageLookupByLibrary.simpleMessage(
      "Pas assez de pièces !",
    ),
    "notPairedYet": MessageLookupByLibrary.simpleMessage("Pas encore appairé"),
    "notRecorded": MessageLookupByLibrary.simpleMessage("Non renseigné"),
    "notSet": MessageLookupByLibrary.simpleMessage("Non défini"),
    "notThisTime": MessageLookupByLibrary.simpleMessage("Pas cette fois"),
    "notUsedLastSevenDays": MessageLookupByLibrary.simpleMessage(
      "Pas utilisée ces 7 derniers jours",
    ),
    "notYet": MessageLookupByLibrary.simpleMessage("Pas encore"),
    "noteForParent": MessageLookupByLibrary.simpleMessage("Mot"),
    "noteFromParent": MessageLookupByLibrary.simpleMessage("Mot de ton parent"),
    "nothingForToday": MessageLookupByLibrary.simpleMessage(
      "Rien aujourd\'hui",
    ),
    "nothingForTodayBody": MessageLookupByLibrary.simpleMessage(
      "Pas encore de tâche. Profite de ta journée.",
    ),
    "nothingHereYet": MessageLookupByLibrary.simpleMessage(
      "Rien ici pour l\'instant",
    ),
    "nothingInStore": MessageLookupByLibrary.simpleMessage(
      "Rien dans la boutique pour l\'instant.",
    ),
    "nothingLeft": MessageLookupByLibrary.simpleMessage("Plus rien"),
    "nothingSentWithTask": MessageLookupByLibrary.simpleMessage(
      "Rien n\'a été envoyé avec cette tâche",
    ),
    "notificationsEmpty": MessageLookupByLibrary.simpleMessage(
      "Rien pour l’instant. Tout ce que Safini vous envoie apparaîtra ici.",
    ),
    "notificationsOffBody": MessageLookupByLibrary.simpleMessage(
      "Activez-les dans les réglages du téléphone pour recevoir ces alertes.",
    ),
    "notificationsOffTitle": MessageLookupByLibrary.simpleMessage(
      "Les notifications de Safini sont désactivées",
    ),
    "notificationsReadAll": MessageLookupByLibrary.simpleMessage(
      "Tout marquer comme lu",
    ),
    "notificationsTitle": MessageLookupByLibrary.simpleMessage("Notifications"),
    "obADayAtMost": MessageLookupByLibrary.simpleMessage(
      "par jour, au maximum",
    ),
    "obAge16Plus": MessageLookupByLibrary.simpleMessage("16+"),
    "obAndroid": MessageLookupByLibrary.simpleMessage("Android"),
    "obAnyStudyTask": MessageLookupByLibrary.simpleMessage(
      "Toute tâche scolaire que vous validez",
    ),
    "obChangeLimits": MessageLookupByLibrary.simpleMessage(
      "Changer les limites",
    ),
    "obChildName": MessageLookupByLibrary.simpleMessage("Prénom de l\'enfant"),
    "obGoalsSub": MessageLookupByLibrary.simpleMessage(
      "Choisissez-en autant que vous voulez.",
    ),
    "obGoalsTitle": m180,
    "obHiWho": MessageLookupByLibrary.simpleMessage(
      "Salut, je suis Fini ! Qui aide-t-on ?",
    ),
    "obHomeworkGate": MessageLookupByLibrary.simpleMessage(
      "Les jeux s\'ouvrent après cette tâche",
    ),
    "obInCharge": MessageLookupByLibrary.simpleMessage(
      "Vous gardez la main. Je n\'assouplis jamais une limite ni ne débloque une app sans vous demander.",
    ),
    "obIphone": MessageLookupByLibrary.simpleMessage("iPhone"),
    "obPlanHomeworkBody": MessageLookupByLibrary.simpleMessage(
      "Les jeux restent fermés jusqu\'à ce que vous validiez une tâche scolaire.",
    ),
    "obPlanHomeworkTitle": MessageLookupByLibrary.simpleMessage(
      "Chaque jour : devoirs d\'abord",
    ),
    "obPlanMondayBody": MessageLookupByLibrary.simpleMessage(
      "Environ un quart de moins chaque semaine, jusqu\'à atteindre chaque limite fixée.",
    ),
    "obPlanMondayTitle": MessageLookupByLibrary.simpleMessage(
      "Chaque lundi : un petit pas",
    ),
    "obPlanNightBody": m181,
    "obPlanNightTitle": MessageLookupByLibrary.simpleMessage(
      "Chaque soir : écrans éteints",
    ),
    "obPlanTitle": MessageLookupByLibrary.simpleMessage(
      "Voici mon plan. Pas de coupure brutale, donc moins de disputes.",
    ),
    "obPlanWatchBody": m182,
    "obPlanWatchTitle": MessageLookupByLibrary.simpleMessage(
      "3 premiers jours : j\'observe",
    ),
    "obScreensOff": MessageLookupByLibrary.simpleMessage("Écrans éteints"),
    "obSkip": MessageLookupByLibrary.simpleMessage("Passer"),
    "obSoundsGood": MessageLookupByLibrary.simpleMessage("Ça me va"),
    "obStartTrial": MessageLookupByLibrary.simpleMessage(
      "Commencer 7 jours gratuits",
    ),
    "obSuggested": m183,
    "obTheirPhone": MessageLookupByLibrary.simpleMessage("Son téléphone"),
    "obTrialDay": m184,
    "obTrialDay12Body": MessageLookupByLibrary.simpleMessage(
      "On vous prévient avant la fin de l\'essai",
    ),
    "obTrialDay14Body": MessageLookupByLibrary.simpleMessage(
      "Gardez-le avec Safini Pro. Sinon Fini se met en pause et vos règles restent.",
    ),
    "obTrialLead": MessageLookupByLibrary.simpleMessage("On vous offre"),
    "obTrialSub": MessageLookupByLibrary.simpleMessage(
      "Sans carte. Fini suit le plan, vous jetez juste un œil.",
    ),
    "obTrialTitle": MessageLookupByLibrary.simpleMessage(
      "7 jours de Fini gratuits",
    ),
    "obTrialTodayBody": MessageLookupByLibrary.simpleMessage(
      "Toutes les fonctions de Fini, pour chaque enfant",
    ),
    "obTuneSub": m185,
    "obTuneTitle": MessageLookupByLibrary.simpleMessage(
      "Fixez les limites souhaitées",
    ),
    "ofTotal": m186,
    "offMeansAlwaysAllowed": MessageLookupByLibrary.simpleMessage(
      "Désactivé : toujours autorisée",
    ),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "on": MessageLookupByLibrary.simpleMessage("ACTIF"),
    "openOneFromList": MessageLookupByLibrary.simpleMessage(
      "Ouvrez-en une dans la liste pour changer sa limite.",
    ),
    "outfitsAndItems": MessageLookupByLibrary.simpleMessage("Tenues et objets"),
    "overallDailyBudget": MessageLookupByLibrary.simpleMessage(
      "Budget quotidien global",
    ),
    "paceGentle": MessageLookupByLibrary.simpleMessage("Doux"),
    "paceNow": MessageLookupByLibrary.simpleMessage("Tout de suite"),
    "paceSteady": MessageLookupByLibrary.simpleMessage("Régulier"),
    "paidCoinsTo": m187,
    "paidOutNice": MessageLookupByLibrary.simpleMessage("Payé. Bravo !"),
    "pairOrTypeCode": MessageLookupByLibrary.simpleMessage(
      "ou saisissez le code",
    ),
    "pairScanWithCamera": MessageLookupByLibrary.simpleMessage(
      "Ouvrez l\'appareil photo du téléphone de votre enfant et visez le code",
    ),
    "pairStepAllow": MessageLookupByLibrary.simpleMessage(
      "Autorisez l\'accès au temps d\'écran",
    ),
    "pairStepInstall": m188,
    "pairStepTap": MessageLookupByLibrary.simpleMessage(
      "Touchez \"Je suis un enfant\" et saisissez le code",
    ),
    "paired": MessageLookupByLibrary.simpleMessage("Appairé"),
    "pairingCodeCaption": MessageLookupByLibrary.simpleMessage(
      "Code d\'appairage",
    ),
    "pairingShareText": m189,
    "parentAccount": MessageLookupByLibrary.simpleMessage("COMPTE PARENT"),
    "parentHomeScreen": MessageLookupByLibrary.simpleMessage("Accueil parent"),
    "parentInviteCodeTitle": MessageLookupByLibrary.simpleMessage(
      "Code parent",
    ),
    "parentInviteShareText": m190,
    "parentName": MessageLookupByLibrary.simpleMessage("Parent Safini"),
    "parentReviewsNext": MessageLookupByLibrary.simpleMessage(
      "Ton parent les vérifie maintenant. Les pièces arrivent ensuite.",
    ),
    "parentSubtitle": MessageLookupByLibrary.simpleMessage(
      "Suivre et récompenser",
    ),
    "parentVoiceInstruction": MessageLookupByLibrary.simpleMessage(
      "Message vocal de ton parent",
    ),
    "parents": MessageLookupByLibrary.simpleMessage("Parents"),
    "parentsNote": MessageLookupByLibrary.simpleMessage("Mot du parent"),
    "passwordHint": MessageLookupByLibrary.simpleMessage(
      "Saisissez le mot de passe",
    ),
    "passwordLabel": MessageLookupByLibrary.simpleMessage("Mot de passe"),
    "passwordRequired": MessageLookupByLibrary.simpleMessage(
      "Saisissez votre mot de passe",
    ),
    "pause120": MessageLookupByLibrary.simpleMessage("2 heures"),
    "pause30": MessageLookupByLibrary.simpleMessage("30 minutes"),
    "pause60": MessageLookupByLibrary.simpleMessage("1 heure"),
    "pauseEnd": MessageLookupByLibrary.simpleMessage("Arrêter la pause"),
    "pauseOnBody": m191,
    "pauseSheetBody": MessageLookupByLibrary.simpleMessage(
      "Toutes les applis se ferment tout de suite. Appels et messages restent.",
    ),
    "pauseSheetTitle": m192,
    "pauseShort": MessageLookupByLibrary.simpleMessage("Mettre en pause"),
    "pauseUntil": m193,
    "pauseVoice": MessageLookupByLibrary.simpleMessage("Pause"),
    "pendingApproval": MessageLookupByLibrary.simpleMessage(
      "En attente de validation",
    ),
    "percentToNextLevel": m194,
    "phoneConnectedBody": MessageLookupByLibrary.simpleMessage(
      "Tâches et limites lui arrivent maintenant.",
    ),
    "phoneConnectedTitle": m195,
    "photoProofAsked": MessageLookupByLibrary.simpleMessage(
      "Une photo était demandée",
    ),
    "photoRequired": MessageLookupByLibrary.simpleMessage(
      "Cette tâche demande une photo.",
    ),
    "photoUploadFailed": MessageLookupByLibrary.simpleMessage(
      "Envoi de la photo impossible. Réessaie.",
    ),
    "pickAtLeastOneDay": MessageLookupByLibrary.simpleMessage(
      "Choisissez au moins un jour.",
    ),
    "pillCheck": MessageLookupByLibrary.simpleMessage("Vérifier"),
    "pillPaid": MessageLookupByLibrary.simpleMessage("Payée"),
    "pillWaiting": MessageLookupByLibrary.simpleMessage("En attente"),
    "placesCardAction": MessageLookupByLibrary.simpleMessage("Placer l\'école"),
    "placesCardBody": m196,
    "placesCardTitle": m197,
    "planAccountTitle": MessageLookupByLibrary.simpleMessage("Offre et compte"),
    "planLineAtTarget": m198,
    "planLineEase": m199,
    "planLineJump": m200,
    "planLineJumped": m201,
    "planLineStart": m202,
    "planLineStep": m203,
    "playVoice": MessageLookupByLibrary.simpleMessage("Écouter"),
    "poolUsedOf": m204,
    "poolUsedUp": m205,
    "portuguese": MessageLookupByLibrary.simpleMessage("Portugais"),
    "priceLabel": MessageLookupByLibrary.simpleMessage("Prix"),
    "privacyPolicy": MessageLookupByLibrary.simpleMessage(
      "Politique de confidentialité",
    ),
    "privacyPolicyOpenFailed": MessageLookupByLibrary.simpleMessage(
      "Impossible d\'ouvrir la Politique de confidentialité.",
    ),
    "privacyPolicySubtitle": MessageLookupByLibrary.simpleMessage(
      "Comment Safini traite les données familiales",
    ),
    "prizeAskReviewBody": m206,
    "prizeAskReviewTitle": m207,
    "prizeAsked": MessageLookupByLibrary.simpleMessage(
      "Demandé ! Ton parent va le voir.",
    ),
    "prizeBlurb": MessageLookupByLibrary.simpleMessage(
      "Ton parent te le donne. D\'ici là, tes pièces sont mises de côté.",
    ),
    "prizeHoldExplainer": m208,
    "prizeIdeaBackpack": MessageLookupByLibrary.simpleMessage(
      "Un nouveau sac à dos",
    ),
    "prizeIdeaBike": MessageLookupByLibrary.simpleMessage("Un nouveau vélo"),
    "prizeIdeaBook": MessageLookupByLibrary.simpleMessage("Un nouveau livre"),
    "prizeIdeaCinema": MessageLookupByLibrary.simpleMessage("Sortie au cinéma"),
    "prizeIdeaIceCream": MessageLookupByLibrary.simpleMessage("Une glace"),
    "prizeIdeaLego": MessageLookupByLibrary.simpleMessage("Une boîte de Lego"),
    "prizeIdeaNewToy": MessageLookupByLibrary.simpleMessage("Un nouveau jouet"),
    "prizeIdeaPet": MessageLookupByLibrary.simpleMessage("Un animal"),
    "prizeIdeaPizzaNight": MessageLookupByLibrary.simpleMessage("Soirée pizza"),
    "prizeIdeaVideoGame": MessageLookupByLibrary.simpleMessage(
      "Un nouveau jeu vidéo",
    ),
    "prizeIdeasTitle": MessageLookupByLibrary.simpleMessage("Idées"),
    "prizeLabel": MessageLookupByLibrary.simpleMessage("Cadeau"),
    "prizeNameHint": MessageLookupByLibrary.simpleMessage("Une glace"),
    "prizeNameLabel": MessageLookupByLibrary.simpleMessage("Nom"),
    "prizeNoteHint": MessageLookupByLibrary.simpleMessage(
      "Le week-end seulement",
    ),
    "prizeNoteLabel": MessageLookupByLibrary.simpleMessage("Note"),
    "prizePriceLabel": MessageLookupByLibrary.simpleMessage("Prix"),
    "prizeWaiting": MessageLookupByLibrary.simpleMessage("En attente"),
    "prizeWaitingBody": MessageLookupByLibrary.simpleMessage(
      "Ton parent va le voir. Tes pièces sont mises de côté jusqu\'à sa réponse.",
    ),
    "prizeWaitingForYou": m209,
    "prizesBody": m210,
    "prizesFootnote": MessageLookupByLibrary.simpleMessage(
      "De vrais cadeaux de ton parent. Économise, demande, et il te le donne.",
    ),
    "prizesFor": m211,
    "prizesTab": MessageLookupByLibrary.simpleMessage("Cadeaux"),
    "proActivating": MessageLookupByLibrary.simpleMessage(
      "Paiement reçu. Pro s\'active dans une minute.",
    ),
    "proActiveTitle": MessageLookupByLibrary.simpleMessage(
      "Votre famille a Safini Pro",
    ),
    "proActiveUntil": m212,
    "proBuyOnWeb": MessageLookupByLibrary.simpleMessage("Gérer le compte"),
    "proFailed": MessageLookupByLibrary.simpleMessage(
      "L\'achat n\'a pas abouti. Réessayez.",
    ),
    "proFeatureApps": MessageLookupByLibrary.simpleMessage(
      "Des limites sur toutes les apps, pas cinq",
    ),
    "proFeatureChildren": MessageLookupByLibrary.simpleMessage(
      "Tous les enfants, pas un seul",
    ),
    "proFeatureFini": MessageLookupByLibrary.simpleMessage(
      "Fini suit votre plan, pas à pas",
    ),
    "proFeatureParents": MessageLookupByLibrary.simpleMessage(
      "De la place pour un second parent",
    ),
    "proFeaturePlaces": MessageLookupByLibrary.simpleMessage(
      "Jusqu\'à 10 lieux sur la carte, pas un seul",
    ),
    "proFeatureTasks": MessageLookupByLibrary.simpleMessage(
      "Tâches récurrentes illimitées",
    ),
    "proHeadline": MessageLookupByLibrary.simpleMessage(
      "Un abonnement pour toute la famille",
    ),
    "proLede": MessageLookupByLibrary.simpleMessage(
      "Les deux parents et tous les enfants le partagent. Résiliable à tout moment.",
    ),
    "proLegal": MessageLookupByLibrary.simpleMessage(
      "Le paiement est débité sur votre identifiant Apple. L\'abonnement se renouvelle automatiquement au même prix sauf résiliation au moins 24 heures avant la fin de la période. Gérez-le ou résiliez-le dans les réglages de l\'App Store.",
    ),
    "proLegalTrial": MessageLookupByLibrary.simpleMessage(
      "Rien n\'est facturé pendant l\'essai gratuit. Résiliez au moins 24 heures avant la fin et vous ne payez rien ; sinon l\'abonnement démarre à la fin de l\'essai.",
    ),
    "proLegalWeb": MessageLookupByLibrary.simpleMessage(
      "Vous payez sur safini.fun via Paddle, notre revendeur. L\'abonnement se renouvelle automatiquement au même prix jusqu\'à résiliation. Gérez-le ou résiliez-le dans votre compte Safini sur safini.fun.",
    ),
    "proLockedBody": m213,
    "proLockedTitle": m214,
    "proManage": MessageLookupByLibrary.simpleMessage("Gérer l\'abonnement"),
    "proManageOnWeb": MessageLookupByLibrary.simpleMessage(
      "Gérer sur safini.fun",
    ),
    "proMonthly": MessageLookupByLibrary.simpleMessage("Mensuel"),
    "proNothingToRestore": MessageLookupByLibrary.simpleMessage(
      "Aucun abonnement Safini Pro sur cet identifiant Apple.",
    ),
    "proPaidByOtherParent": MessageLookupByLibrary.simpleMessage(
      "Un autre parent de la famille paie Safini Pro. Lui seul peut le modifier ou le résilier.",
    ),
    "proPaymentIssue": MessageLookupByLibrary.simpleMessage(
      "Apple n\'a pas pu débiter votre carte. Mettez-la à jour pour garder Pro.",
    ),
    "proPending": MessageLookupByLibrary.simpleMessage(
      "En attente d\'approbation. Pro s\'active dès l\'accord.",
    ),
    "proPerMonth": m215,
    "proPerYear": m216,
    "proRenewsOn": m217,
    "proRestore": MessageLookupByLibrary.simpleMessage("Restaurer les achats"),
    "proRestored": MessageLookupByLibrary.simpleMessage(
      "Safini Pro est restauré.",
    ),
    "proSave": m218,
    "proSettingsFree": MessageLookupByLibrary.simpleMessage("Offre gratuite"),
    "proStartTrial": MessageLookupByLibrary.simpleMessage(
      "Commencer l\'essai gratuit",
    ),
    "proStoreUnavailable": MessageLookupByLibrary.simpleMessage(
      "Impossible de joindre l\'App Store.",
    ),
    "proSubscribe": MessageLookupByLibrary.simpleMessage("S\'abonner"),
    "proTerms": MessageLookupByLibrary.simpleMessage(
      "Conditions d\'utilisation",
    ),
    "proTitle": MessageLookupByLibrary.simpleMessage("Safini Pro"),
    "proTrialDays": m219,
    "proTrialMonths": m220,
    "proTrialThen": m221,
    "proTrialUntil": m222,
    "proTrialWeeks": m223,
    "proTrialYears": m224,
    "proWebFailed": MessageLookupByLibrary.simpleMessage(
      "Impossible d\'ouvrir safini.fun. Réessayez.",
    ),
    "proWebLede": MessageLookupByLibrary.simpleMessage(
      "Votre offre et vos paiements se gèrent dans votre compte Safini. Vous restez connecté. Un code promo ? Saisissez-le ci-dessous.",
    ),
    "proWelcome": MessageLookupByLibrary.simpleMessage(
      "Bienvenue dans Safini Pro !",
    ),
    "proYearly": MessageLookupByLibrary.simpleMessage("Annuel"),
    "profile": MessageLookupByLibrary.simpleMessage("Profil"),
    "profileUpdated": MessageLookupByLibrary.simpleMessage("Enregistré"),
    "promoAlreadyPro": MessageLookupByLibrary.simpleMessage(
      "Votre famille a déjà Safini Pro.",
    ),
    "promoAlreadyUsed": MessageLookupByLibrary.simpleMessage(
      "Votre famille a déjà utilisé ce code.",
    ),
    "promoApplied": MessageLookupByLibrary.simpleMessage(
      "Code appliqué. Votre famille a Safini Pro.",
    ),
    "promoApply": MessageLookupByLibrary.simpleMessage("Appliquer"),
    "promoDiscountApplied": MessageLookupByLibrary.simpleMessage(
      "Réduction appliquée. Le nouveau prix figure dans vos offres.",
    ),
    "promoFailed": MessageLookupByLibrary.simpleMessage(
      "Vérification du code impossible. Réessayez.",
    ),
    "promoHint": MessageLookupByLibrary.simpleMessage("Saisir le code"),
    "promoInvalid": MessageLookupByLibrary.simpleMessage(
      "Ce code promo n\'est pas valide.",
    ),
    "promoRedeemAppStore": MessageLookupByLibrary.simpleMessage(
      "Utiliser un code App Store",
    ),
    "promoTitle": MessageLookupByLibrary.simpleMessage("Code promo"),
    "promoTooMany": MessageLookupByLibrary.simpleMessage(
      "Trop d\'essais. Patientez quelques minutes et réessayez.",
    ),
    "promoUsedUp": MessageLookupByLibrary.simpleMessage(
      "Ce code promo est épuisé.",
    ),
    "proofPhotoFailed": MessageLookupByLibrary.simpleMessage(
      "Impossible de charger la photo",
    ),
    "pwAll": MessageLookupByLibrary.simpleMessage("Tous"),
    "pwChangesTitle": m225,
    "pwChargeMonth": m226,
    "pwChargeYear": m227,
    "pwClose": MessageLookupByLibrary.simpleMessage("Fermer"),
    "pwCodeApplied": m228,
    "pwCompareTitle": MessageLookupByLibrary.simpleMessage(
      "Gratuit ou Safini Pro",
    ),
    "pwDays": m229,
    "pwEyebrowPlan": m230,
    "pwFaqCancelA": MessageLookupByLibrary.simpleMessage(
      "Dans Réglages de l\'iPhone, sous votre nom puis Abonnements, en deux gestes. Résiliez avant la fin de l\'essai et vous ne payez jamais.",
    ),
    "pwFaqCancelQ": MessageLookupByLibrary.simpleMessage("Comment résilier ?"),
    "pwFaqCancelWebA": MessageLookupByLibrary.simpleMessage(
      "Dans votre compte Safini sur safini.fun, en deux gestes. Safini Pro reste actif jusqu\'à la fin de la période payée.",
    ),
    "pwFaqKnowA": MessageLookupByLibrary.simpleMessage(
      "Oui. Il voit son temps quotidien et gagne du temps avec les tâches, donc c\'est juste, pas secret.",
    ),
    "pwFaqKnowQ": MessageLookupByLibrary.simpleMessage(
      "Mon enfant verra-t-il les limites ?",
    ),
    "pwFaqPartnerA": MessageLookupByLibrary.simpleMessage(
      "Non. Les deux parents et tous les enfants partagent un seul Safini Pro.",
    ),
    "pwFaqPartnerQ": MessageLookupByLibrary.simpleMessage(
      "L\'autre parent doit-il payer aussi ?",
    ),
    "pwFaqStopA": MessageLookupByLibrary.simpleMessage(
      "Safini repasse en offre gratuite. Vos limites et tâches continuent, Fini arrête de faire baisser le plan.",
    ),
    "pwFaqStopQ": MessageLookupByLibrary.simpleMessage(
      "Et si j\'arrête de payer ?",
    ),
    "pwFaqTitle": MessageLookupByLibrary.simpleMessage("Questions de parents"),
    "pwFree": MessageLookupByLibrary.simpleMessage("Gratuit"),
    "pwFreeFlag": m231,
    "pwIntroFor": m232,
    "pwMonths": m233,
    "pwNoTrial": MessageLookupByLibrary.simpleMessage("Pas d\'essai gratuit"),
    "pwNoTrialMonthly": MessageLookupByLibrary.simpleMessage(
      "Pas d\'essai gratuit, facturé chaque mois",
    ),
    "pwNowCard": MessageLookupByLibrary.simpleMessage(
      "par jour aujourd\'hui, selon vous",
    ),
    "pwPerMonth": m234,
    "pwPerWeek": m235,
    "pwPerYear": m236,
    "pwRemindBody": MessageLookupByLibrary.simpleMessage(
      "On vous prévient avant la fin de l\'essai.",
    ),
    "pwRowApps": MessageLookupByLibrary.simpleMessage("Apps avec limites"),
    "pwRowChildren": MessageLookupByLibrary.simpleMessage("Enfants"),
    "pwRowFini": MessageLookupByLibrary.simpleMessage("Plan hebdo de Fini"),
    "pwRowParent": MessageLookupByLibrary.simpleMessage("Second parent"),
    "pwRowReport": MessageLookupByLibrary.simpleMessage("Bilan du dimanche"),
    "pwRowTasks": MessageLookupByLibrary.simpleMessage("Tâches récurrentes"),
    "pwSecured": MessageLookupByLibrary.simpleMessage("Sécurisé par Apple"),
    "pwSecuredWeb": MessageLookupByLibrary.simpleMessage(
      "Paiement sécurisé par Paddle",
    ),
    "pwShortTitle": m237,
    "pwTargetCard": MessageLookupByLibrary.simpleMessage(
      "par jour, temps en plus gagné avec les tâches",
    ),
    "pwTitlePlanTrial": m238,
    "pwTitleTrial": m239,
    "pwToday": m240,
    "pwTodayBody": MessageLookupByLibrary.simpleMessage(
      "Toutes les fonctions Pro se débloquent. Fini lance le plan.",
    ),
    "pwUnderIntroMonth": m241,
    "pwUnderIntroYear": m242,
    "pwUnderMonth": m243,
    "pwUnderTrialYear": m244,
    "pwUnderYear": m245,
    "pwYears": m246,
    "questsDone": MessageLookupByLibrary.simpleMessage("Missions faites"),
    "questsText": MessageLookupByLibrary.simpleMessage("Missions"),
    "quietLost": m247,
    "quietLostBody": MessageLookupByLibrary.simpleMessage(
      "Vérifiez que le téléphone est allumé et connecté à internet.",
    ),
    "quietNoAccess": m248,
    "quietNoAccessBody": MessageLookupByLibrary.simpleMessage(
      "Ouvrez Safini sur le téléphone de l\'enfant et activez l\'accès demandé.",
    ),
    "quietNotConnected": m249,
    "quietNotConnectedBody": MessageLookupByLibrary.simpleMessage(
      "Ouvrez Famille pour le relier.",
    ),
    "quietNotUsed": m250,
    "quietNotUsedGirl": m251,
    "quietSignedOut": m252,
    "quietSignedOutBody": MessageLookupByLibrary.simpleMessage(
      "Les limites ne marchent plus tant que personne ne s\'y reconnecte.",
    ),
    "rateApp": MessageLookupByLibrary.simpleMessage("Noter Safini"),
    "readFor20Mins": MessageLookupByLibrary.simpleMessage("Lire 20 min"),
    "readyToSpend": MessageLookupByLibrary.simpleMessage(
      "Prêt à dépenser tes pièces ?",
    ),
    "readyWhenYouAre": MessageLookupByLibrary.simpleMessage(
      "Prêt quand tu l\'es",
    ),
    "realWorldTasks": MessageLookupByLibrary.simpleMessage(
      "Tâches de la vraie vie",
    ),
    "reconnectCodeValid": MessageLookupByLibrary.simpleMessage(
      "Code de reconnexion · valable 24 h",
    ),
    "reconnectMovesProfile": m253,
    "reconnectWithCode": MessageLookupByLibrary.simpleMessage(
      "Reconnecter avec un code",
    ),
    "recordVoiceInstruction": MessageLookupByLibrary.simpleMessage(
      "Enregistrer une consigne vocale",
    ),
    "recordingVoice": MessageLookupByLibrary.simpleMessage("Enregistrement"),
    "redeemExplainer": m254,
    "redoNoteHint": MessageLookupByLibrary.simpleMessage(
      "Que faut-il corriger ? Facultatif.",
    ),
    "reject": MessageLookupByLibrary.simpleMessage("Refuser"),
    "remaining": MessageLookupByLibrary.simpleMessage("Restant"),
    "remainingTime": m255,
    "removeChild": MessageLookupByLibrary.simpleMessage(
      "Supprimer le compte enfant",
    ),
    "removeChildConfirmBody": m256,
    "removeChildConfirmTitle": m257,
    "removeChildDeletedSuccess": m258,
    "removeChildError": MessageLookupByLibrary.simpleMessage(
      "Impossible de supprimer ce compte. Réessayez.",
    ),
    "removeChildForbidden": MessageLookupByLibrary.simpleMessage(
      "Vous n\'avez pas le droit de supprimer ce compte.",
    ),
    "removeChildInProgress": MessageLookupByLibrary.simpleMessage(
      "Suppression du compte enfant…",
    ),
    "removeChildNetworkError": MessageLookupByLibrary.simpleMessage(
      "Connexion impossible. Vérifiez votre internet et réessayez.",
    ),
    "removeChildNotFound": MessageLookupByLibrary.simpleMessage(
      "Cet enfant n\'est plus dans votre famille. La liste a été mise à jour.",
    ),
    "removeChildRefreshError": MessageLookupByLibrary.simpleMessage(
      "Le compte a été supprimé, mais la liste n\'a pas pu être actualisée. Actualisez-la à nouveau.",
    ),
    "removeChildUnauthorized": MessageLookupByLibrary.simpleMessage(
      "Votre session a expiré. Reconnectez-vous pour supprimer ce compte.",
    ),
    "removeFromFamily": MessageLookupByLibrary.simpleMessage(
      "Retirer de la famille",
    ),
    "removeLimit": MessageLookupByLibrary.simpleMessage("Retirer la limite"),
    "removeParent": MessageLookupByLibrary.simpleMessage(
      "Retirer de la famille",
    ),
    "removeParentConfirmBody": MessageLookupByLibrary.simpleMessage(
      "Voulez-vous vraiment retirer ce parent de la famille ?",
    ),
    "removeParentConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "Retirer ce parent ?",
    ),
    "removePrize": MessageLookupByLibrary.simpleMessage("Retirer le cadeau"),
    "removeVoice": MessageLookupByLibrary.simpleMessage("Supprimer"),
    "repeatDaily": MessageLookupByLibrary.simpleMessage("Tous les jours"),
    "repeatDailyShort": MessageLookupByLibrary.simpleMessage("Quotidienne"),
    "repeatLabel": MessageLookupByLibrary.simpleMessage("Répéter"),
    "repeatOnce": MessageLookupByLibrary.simpleMessage("Une fois"),
    "repeatWeekly": MessageLookupByLibrary.simpleMessage("Certains jours"),
    "repeatWeeklyShort": MessageLookupByLibrary.simpleMessage("Hebdo"),
    "rerecordVoice": MessageLookupByLibrary.simpleMessage("Réenregistrer"),
    "retakePhoto": MessageLookupByLibrary.simpleMessage("Reprendre"),
    "retry": MessageLookupByLibrary.simpleMessage("Réessayer"),
    "reviewNoteHint": MessageLookupByLibrary.simpleMessage("Facultatif"),
    "reviewTaskSheetTitle": MessageLookupByLibrary.simpleMessage(
      "Vérifier la tâche",
    ),
    "rewardBlurbAppTime": MessageLookupByLibrary.simpleMessage(
      "Ajouté tout de suite. Utilise-le aujourd\'hui, il expire à minuit.",
    ),
    "rewardBlurbAvatar": MessageLookupByLibrary.simpleMessage(
      "Porte-le sur ton avatar. Il est à toi.",
    ),
    "rewardFieldLabel": MessageLookupByLibrary.simpleMessage("Récompense"),
    "rewardStore": MessageLookupByLibrary.simpleMessage(
      "Boutique de récompenses",
    ),
    "rewardsForYou": MessageLookupByLibrary.simpleMessage(
      "Récompenses pour toi",
    ),
    "roleLabel": MessageLookupByLibrary.simpleMessage("Rôle"),
    "roleOwner": MessageLookupByLibrary.simpleMessage("Propriétaire"),
    "roleParent": MessageLookupByLibrary.simpleMessage("Parent"),
    "roleSelectionSubtitle": MessageLookupByLibrary.simpleMessage(
      "Comment vas-tu utiliser Safini ?",
    ),
    "russian": MessageLookupByLibrary.simpleMessage("Russe"),
    "sat": MessageLookupByLibrary.simpleMessage("SAM"),
    "save": MessageLookupByLibrary.simpleMessage("Enregistrer"),
    "saveChanges": MessageLookupByLibrary.simpleMessage("Enregistrer"),
    "saveForName": m259,
    "saveMyLook": MessageLookupByLibrary.simpleMessage("Garder ce look !"),
    "savedForName": m260,
    "scopeEveryone": MessageLookupByLibrary.simpleMessage("Tout le monde"),
    "screenTime": MessageLookupByLibrary.simpleMessage("Temps d\'écran"),
    "screenTimeAllApps": MessageLookupByLibrary.simpleMessage(
      "Aujourd\'hui, toutes applis",
    ),
    "screenTimeCap": MessageLookupByLibrary.simpleMessage(
      "Temps d\'écran par jour",
    ),
    "screenTimeCapHint": MessageLookupByLibrary.simpleMessage(
      "Sur toutes les apps contrôlées. Désactivé : limites par app seulement.",
    ),
    "sectionAccount": MessageLookupByLibrary.simpleMessage("Compte"),
    "sectionAlerts": MessageLookupByLibrary.simpleMessage("Alertes"),
    "sectionApp": MessageLookupByLibrary.simpleMessage("App"),
    "seeAllApps": MessageLookupByLibrary.simpleMessage(
      "Voir toutes les apps du téléphone",
    ),
    "seeAllRewards": MessageLookupByLibrary.simpleMessage("Tout voir"),
    "selectLanguage": MessageLookupByLibrary.simpleMessage("Choisir la langue"),
    "sendCodeToPhone": m261,
    "sendWish": MessageLookupByLibrary.simpleMessage("Envoyer le vœu"),
    "sentForApproval": MessageLookupByLibrary.simpleMessage(
      "Envoyée pour validation",
    ),
    "separateSpaceBody": MessageLookupByLibrary.simpleMessage(
      "Le téléphone de votre enfant a un dossier sécurisé, un espace privé, un profil professionnel ou des apps clonées. Safini ne peut ni voir ni limiter les apps qui s\'y trouvent.",
    ),
    "separateSpaceTime": m262,
    "separateSpaceTitle": MessageLookupByLibrary.simpleMessage(
      "Les apps d\'un espace séparé ne sont pas limitées",
    ),
    "setUpANewProfile": MessageLookupByLibrary.simpleMessage(
      "Créer un nouveau profil",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("Réglages"),
    "setupStepAppLock": MessageLookupByLibrary.simpleMessage(
      "Définissez un code PIN",
    ),
    "setupStepChild": MessageLookupByLibrary.simpleMessage(
      "Ajoutez votre enfant",
    ),
    "setupStepLimit": MessageLookupByLibrary.simpleMessage(
      "Fixez une limite quotidienne",
    ),
    "setupStepPhone": MessageLookupByLibrary.simpleMessage(
      "Connectez son téléphone",
    ),
    "setupStepPrize": MessageLookupByLibrary.simpleMessage("Ajoutez un cadeau"),
    "setupStepTask": MessageLookupByLibrary.simpleMessage("Créez une tâche"),
    "setupYourFamily": MessageLookupByLibrary.simpleMessage(
      "Configurer votre famille",
    ),
    "shareApp": MessageLookupByLibrary.simpleMessage("Partager Safini"),
    "shareAppFailed": MessageLookupByLibrary.simpleMessage(
      "Impossible d\'ouvrir le menu de partage.",
    ),
    "shareAppMessage": MessageLookupByLibrary.simpleMessage(
      "Découvre Safini. Les enfants gagnent du temps d\'écran en faisant leurs tâches.",
    ),
    "shareAppSubtitle": MessageLookupByLibrary.simpleMessage(
      "Invitez vos amis",
    ),
    "shareInviteLink": MessageLookupByLibrary.simpleMessage(
      "Partager le lien d\'invitation",
    ),
    "showAllAppsCount": m263,
    "showFewerApps": MessageLookupByLibrary.simpleMessage("Afficher moins"),
    "signInAction": MessageLookupByLibrary.simpleMessage("Se connecter"),
    "signInError": MessageLookupByLibrary.simpleMessage(
      "Échec de la connexion. Réessayez.",
    ),
    "signedInSuccess": MessageLookupByLibrary.simpleMessage(
      "Connexion réussie",
    ),
    "signingIn": MessageLookupByLibrary.simpleMessage("Connexion..."),
    "signoutAllow": MessageLookupByLibrary.simpleMessage("Autoriser"),
    "signoutAskAgain": MessageLookupByLibrary.simpleMessage("Redemander"),
    "signoutAskBody": MessageLookupByLibrary.simpleMessage(
      "Se déconnecter désactive tes limites, donc ton parent doit dire oui. On lui a envoyé une demande.",
    ),
    "signoutAskTitle": MessageLookupByLibrary.simpleMessage(
      "Demande à un parent pour te déconnecter",
    ),
    "signoutDenied": MessageLookupByLibrary.simpleMessage(
      "Ton parent a dit non, tu restes connecté.",
    ),
    "signoutEnded": MessageLookupByLibrary.simpleMessage(
      "Cette demande a expiré. Redemande si tu dois encore te déconnecter.",
    ),
    "signoutKeep": MessageLookupByLibrary.simpleMessage("Rester connecté"),
    "signoutReviewMeta": m264,
    "signoutReviewTitle": m265,
    "signoutTypeCode": MessageLookupByLibrary.simpleMessage(
      "Ou saisis le code que ton parent te donne",
    ),
    "signoutWaiting": MessageLookupByLibrary.simpleMessage(
      "En attente de réponse…",
    ),
    "signoutWrongCode": m266,
    "snowAwayBody": MessageLookupByLibrary.simpleMessage(
      "Fini est sous la neige",
    ),
    "snowAwayTitle": MessageLookupByLibrary.simpleMessage("Ça fait longtemps"),
    "snowBackBody": MessageLookupByLibrary.simpleMessage(
      "Fini s\'est réveillé et t\'attendait",
    ),
    "snowBackTitle": MessageLookupByLibrary.simpleMessage(
      "Super, te revoilà !",
    ),
    "snowWipeBody": MessageLookupByLibrary.simpleMessage(
      "Passe ton doigt sur l\'écran",
    ),
    "snowWipeTitle": MessageLookupByLibrary.simpleMessage("Essuie la neige"),
    "spanish": MessageLookupByLibrary.simpleMessage("Espagnol"),
    "spendYourTimeCoins": MessageLookupByLibrary.simpleMessage(
      "Dépense tes Pièces de Temps",
    ),
    "splashGoodNight": MessageLookupByLibrary.simpleMessage("Bonne nuit"),
    "splashTagline": MessageLookupByLibrary.simpleMessage(
      "Le temps d’écran sans disputes",
    ),
    "statCoins": MessageLookupByLibrary.simpleMessage("Pièces"),
    "statDayStreak": MessageLookupByLibrary.simpleMessage("Série"),
    "statTasksDone": MessageLookupByLibrary.simpleMessage("Tâches faites"),
    "statusActive": MessageLookupByLibrary.simpleMessage("ACTIVE"),
    "statusDone": MessageLookupByLibrary.simpleMessage("FAIT"),
    "statusPending": MessageLookupByLibrary.simpleMessage("EN ATTENTE"),
    "step1of2": MessageLookupByLibrary.simpleMessage(
      "Étape 1 sur 2 - d\'autres enfants plus tard.",
    ),
    "step2of2": MessageLookupByLibrary.simpleMessage(
      "Étape 2 sur 2 - le code est valable 24 heures.",
    ),
    "steps": MessageLookupByLibrary.simpleMessage("Pas"),
    "stepsChangeText": MessageLookupByLibrary.simpleMessage("+12 % vs hier"),
    "stepsToday": MessageLookupByLibrary.simpleMessage("Pas aujourd\'hui"),
    "stopRecording": MessageLookupByLibrary.simpleMessage("Arrêter"),
    "store": MessageLookupByLibrary.simpleMessage("Boutique"),
    "storeAppTimeTab": MessageLookupByLibrary.simpleMessage("Temps d\'app"),
    "storeAvatarTab": MessageLookupByLibrary.simpleMessage("Avatar"),
    "storeEmptyNow": MessageLookupByLibrary.simpleMessage(
      "Rien ici pour l’instant",
    ),
    "storeSubtitle": MessageLookupByLibrary.simpleMessage(
      "Tes pièces, ton choix",
    ),
    "streakText": MessageLookupByLibrary.simpleMessage("Série"),
    "sun": MessageLookupByLibrary.simpleMessage("DIM"),
    "supabaseConfigMissing": MessageLookupByLibrary.simpleMessage(
      "URL ou clé anon Supabase manquante. Définissez SUPABASE_URL et SUPABASE_ANON_KEY au lancement de l\'app.",
    ),
    "surname": MessageLookupByLibrary.simpleMessage("Nom"),
    "switchToKidMode": MessageLookupByLibrary.simpleMessage(
      "Passer en mode enfant / Se déconnecter",
    ),
    "tabFamily": MessageLookupByLibrary.simpleMessage("Famille"),
    "tabFini": MessageLookupByLibrary.simpleMessage("Fini"),
    "tabLimits": MessageLookupByLibrary.simpleMessage("Limites"),
    "tabMe": MessageLookupByLibrary.simpleMessage("Moi"),
    "tabStore": MessageLookupByLibrary.simpleMessage("Boutique"),
    "tabTasks": MessageLookupByLibrary.simpleMessage("Tâches"),
    "tabToday": MessageLookupByLibrary.simpleMessage("Aujourd\'hui"),
    "tagline": MessageLookupByLibrary.simpleMessage("Apprends. Gagne. Joue."),
    "takePhoto": MessageLookupByLibrary.simpleMessage("Prendre une photo"),
    "taskApprovedMessage": MessageLookupByLibrary.simpleMessage(
      "Tâche validée !",
    ),
    "taskChessSub": MessageLookupByLibrary.simpleMessage(
      "Maîtrise l\'échiquier",
    ),
    "taskChessTitle": MessageLookupByLibrary.simpleMessage("Leçon d\'échecs"),
    "taskCount": m267,
    "taskCreatedMessage": MessageLookupByLibrary.simpleMessage("Tâche créée !"),
    "taskDeletedMessage": MessageLookupByLibrary.simpleMessage(
      "Tâche supprimée.",
    ),
    "taskDetailsHint": MessageLookupByLibrary.simpleMessage(
      "Quand est-ce que c\'est fait ? Facultatif.",
    ),
    "taskDuolingoSub": MessageLookupByLibrary.simpleMessage("Bonus de série !"),
    "taskDuolingoTitle": MessageLookupByLibrary.simpleMessage("Faire Duolingo"),
    "taskFieldLabel": MessageLookupByLibrary.simpleMessage("Tâche"),
    "taskFiniApproved": MessageLookupByLibrary.simpleMessage(
      "Validée par Fini",
    ),
    "taskFiniCheck": MessageLookupByLibrary.simpleMessage(
      "Laisser Fini vérifier",
    ),
    "taskFiniCheckSub": MessageLookupByLibrary.simpleMessage(
      "Fini lit la tâche avec le temps d\'app du jour et la photo s\'il y en a une, et ne valide que si c\'est clair. Annulable 24 h.",
    ),
    "taskFiniCheckingTask": MessageLookupByLibrary.simpleMessage(
      "Fini vérifie",
    ),
    "taskFiniNoSignals": MessageLookupByLibrary.simpleMessage(
      "Fini : pas de temps d\'app ni de photo à vérifier aujourd\'hui",
    ),
    "taskFiniSawApp": m268,
    "taskFiniSawPhoto": m269,
    "taskFiniUndo": MessageLookupByLibrary.simpleMessage("Annuler"),
    "taskGroupSummary": m270,
    "taskIdeaBrushTeethDetails": MessageLookupByLibrary.simpleMessage(
      "Brosse-toi deux minutes au réveil, puis envoie une photo.",
    ),
    "taskIdeaBrushTeethTitle": MessageLookupByLibrary.simpleMessage(
      "Te brosser les dents le matin",
    ),
    "taskIdeaDuolingoDetails": MessageLookupByLibrary.simpleMessage(
      "Termine au moins une leçon Duolingo aujourd\'hui.",
    ),
    "taskIdeaDuolingoTitle": MessageLookupByLibrary.simpleMessage(
      "Faire une leçon Duolingo",
    ),
    "taskIdeaExerciseDetails": MessageLookupByLibrary.simpleMessage(
      "Bouge activement au moins 20 minutes, dedans ou dehors.",
    ),
    "taskIdeaExerciseTitle": MessageLookupByLibrary.simpleMessage(
      "Bouger 20 minutes",
    ),
    "taskIdeaFeedPetDetails": MessageLookupByLibrary.simpleMessage(
      "Donne à l\'animal la bonne nourriture et de l\'eau fraîche.",
    ),
    "taskIdeaFeedPetTitle": MessageLookupByLibrary.simpleMessage(
      "Nourrir l\'animal",
    ),
    "taskIdeaHomeworkDetails": MessageLookupByLibrary.simpleMessage(
      "Termine les devoirs pour le prochain jour d\'école.",
    ),
    "taskIdeaHomeworkTitle": MessageLookupByLibrary.simpleMessage(
      "Finir tes devoirs",
    ),
    "taskIdeaMakeBedDetails": MessageLookupByLibrary.simpleMessage(
      "Fais bien ton lit en te levant et envoie une photo.",
    ),
    "taskIdeaMakeBedTitle": MessageLookupByLibrary.simpleMessage(
      "Faire son lit",
    ),
    "taskIdeaPackSchoolBagDetails": MessageLookupByLibrary.simpleMessage(
      "Mets les livres et fournitures du prochain jour d\'école.",
    ),
    "taskIdeaPackSchoolBagTitle": MessageLookupByLibrary.simpleMessage(
      "Préparer ton cartable",
    ),
    "taskIdeaPracticeInstrumentDetails": MessageLookupByLibrary.simpleMessage(
      "Entraîne-toi au moins 20 minutes avec concentration.",
    ),
    "taskIdeaPracticeInstrumentTitle": MessageLookupByLibrary.simpleMessage(
      "Jouer de ton instrument",
    ),
    "taskIdeaPutAwayLaundryDetails": MessageLookupByLibrary.simpleMessage(
      "Plie tes vêtements propres et range-les dans les bons tiroirs.",
    ),
    "taskIdeaPutAwayLaundryTitle": MessageLookupByLibrary.simpleMessage(
      "Ranger le linge propre",
    ),
    "taskIdeaPutAwayToysDetails": MessageLookupByLibrary.simpleMessage(
      "Remets chaque jouet dans sa boîte ou sur son étagère.",
    ),
    "taskIdeaPutAwayToysTitle": MessageLookupByLibrary.simpleMessage(
      "Ranger tes jouets",
    ),
    "taskIdeaRead20Details": MessageLookupByLibrary.simpleMessage(
      "Lis un livre au moins 20 minutes sans utiliser d\'autre app.",
    ),
    "taskIdeaRead20Title": MessageLookupByLibrary.simpleMessage(
      "Lire 20 minutes",
    ),
    "taskIdeaSetTableDetails": MessageLookupByLibrary.simpleMessage(
      "Pose les assiettes, les verres et les couverts pour le repas.",
    ),
    "taskIdeaSetTableTitle": MessageLookupByLibrary.simpleMessage(
      "Mettre la table",
    ),
    "taskIdeaSolvePuzzleDetails": MessageLookupByLibrary.simpleMessage(
      "Termine un puzzle, une devinette ou un exercice d\'échecs de ton âge.",
    ),
    "taskIdeaSolvePuzzleTitle": MessageLookupByLibrary.simpleMessage(
      "Résoudre une énigme",
    ),
    "taskIdeaTidyRoomDetails": MessageLookupByLibrary.simpleMessage(
      "Remets chaque chose à sa place et libère le sol.",
    ),
    "taskIdeaTidyRoomTitle": MessageLookupByLibrary.simpleMessage(
      "Ranger ta chambre",
    ),
    "taskIdeaWaterPlantsDetails": MessageLookupByLibrary.simpleMessage(
      "Regarde les plantes et arrose celles qui en ont besoin.",
    ),
    "taskIdeaWaterPlantsTitle": MessageLookupByLibrary.simpleMessage(
      "Arroser les plantes",
    ),
    "taskIdeasEmptyTitle": MessageLookupByLibrary.simpleMessage(
      "Pas encore de tâche",
    ),
    "taskIdeasHint": MessageLookupByLibrary.simpleMessage(
      "Touchez une idée pour voir les détails, puis ajoutez-la.",
    ),
    "taskIdeasMoreTitle": MessageLookupByLibrary.simpleMessage("Plus d\'idées"),
    "taskPuzzleSub": MessageLookupByLibrary.simpleMessage("Muscle ton cerveau"),
    "taskPuzzleTitle": MessageLookupByLibrary.simpleMessage("Énigme logique"),
    "taskReadingSub": MessageLookupByLibrary.simpleMessage("Ouvre ton esprit"),
    "taskReadingTitle": MessageLookupByLibrary.simpleMessage("Lire 20 min"),
    "taskRejectedMessage": MessageLookupByLibrary.simpleMessage(
      "Tâche refusée.",
    ),
    "taskRoomSub": MessageLookupByLibrary.simpleMessage("Corvée du jour"),
    "taskRoomTitle": MessageLookupByLibrary.simpleMessage("Ranger ta chambre"),
    "taskScopeLine": m271,
    "taskStepsSub": MessageLookupByLibrary.simpleMessage(
      "Continue de bouger !",
    ),
    "taskStepsTitle": MessageLookupByLibrary.simpleMessage("Marcher 5 000 pas"),
    "taskSubmittedForReview": MessageLookupByLibrary.simpleMessage(
      "Envoyé à ton parent",
    ),
    "taskTemplatesTitle": MessageLookupByLibrary.simpleMessage("Modèles"),
    "taskTitleHint": MessageLookupByLibrary.simpleMessage(
      "Arroser les plantes",
    ),
    "taskUpdatedMessage": MessageLookupByLibrary.simpleMessage(
      "Tâche mise à jour !",
    ),
    "tasks": MessageLookupByLibrary.simpleMessage("Tâches"),
    "tasksAndRewards": MessageLookupByLibrary.simpleMessage(
      "Tâches et récompenses",
    ),
    "tasksLeftCoinsOnTable": m272,
    "theirNote": MessageLookupByLibrary.simpleMessage("Son mot"),
    "theyInstallSafini": MessageLookupByLibrary.simpleMessage(
      "Installer Safini, se connecter, puis saisir ce code.",
    ),
    "thisWeek": MessageLookupByLibrary.simpleMessage("Cette semaine"),
    "thu": MessageLookupByLibrary.simpleMessage("JEU"),
    "timeCoins": MessageLookupByLibrary.simpleMessage("Pièces de Temps"),
    "timeLeft": m273,
    "timeUsed": m274,
    "tip1": MessageLookupByLibrary.simpleMessage(
      "Proposez des tâches utiles qui apprennent la responsabilité",
    ),
    "tip2": MessageLookupByLibrary.simpleMessage(
      "Équilibrez le temps d\'écran avec des activités dehors",
    ),
    "tip3": MessageLookupByLibrary.simpleMessage(
      "Célébrez les réussites avec votre enfant",
    ),
    "tip4": MessageLookupByLibrary.simpleMessage(
      "Ajustez les pièces selon l\'effort",
    ),
    "tipsForParents": MessageLookupByLibrary.simpleMessage(
      "Conseils aux parents",
    ),
    "toGo": m275,
    "todayOffline": MessageLookupByLibrary.simpleMessage("Pas de connexion"),
    "todayOfflineBody": MessageLookupByLibrary.simpleMessage(
      "Tes tâches s\'affichent une fois en ligne. Tire vers le bas pour réessayer.",
    ),
    "todaysQuests": MessageLookupByLibrary.simpleMessage("Missions du jour"),
    "tourChildFriendsBody": MessageLookupByLibrary.simpleMessage(
      "Ajoute un ami avec son ID Safini à 6 chiffres.",
    ),
    "tourChildFriendsTitle": MessageLookupByLibrary.simpleMessage("Tes amis"),
    "tourChildMeBody": MessageLookupByLibrary.simpleMessage(
      "Ton avatar, ton niveau et tes badges.",
    ),
    "tourChildMeTitle": MessageLookupByLibrary.simpleMessage("Ton espace"),
    "tourChildStoreBody": MessageLookupByLibrary.simpleMessage(
      "Échange tes pièces contre du temps de jeu, des habits d’avatar ou des cadeaux.",
    ),
    "tourChildStoreTitle": MessageLookupByLibrary.simpleMessage(
      "Dépense tes pièces",
    ),
    "tourChildTasksBody": MessageLookupByLibrary.simpleMessage(
      "Fais la tâche, maintiens le bouton, et reçois des pièces après vérification.",
    ),
    "tourChildTasksTitle": MessageLookupByLibrary.simpleMessage("Tes tâches"),
    "tourChildTodayBody": MessageLookupByLibrary.simpleMessage(
      "Ton temps, tes pièces et ta prochaine tâche. Tes parents voient tes applis.",
    ),
    "tourChildTodayTitle": MessageLookupByLibrary.simpleMessage(
      "Ta page du jour",
    ),
    "tourDone": MessageLookupByLibrary.simpleMessage("Compris"),
    "tourNext": MessageLookupByLibrary.simpleMessage("Suivant"),
    "tourParentAddBody": MessageLookupByLibrary.simpleMessage(
      "Le « + » vert ajoute une tâche. Il est toujours en bas à droite.",
    ),
    "tourParentAddTitle": MessageLookupByLibrary.simpleMessage("Ajouter"),
    "tourParentFamilyBody": MessageLookupByLibrary.simpleMessage(
      "Ajoute un enfant, connecte son téléphone, invite l’autre parent. Les réglages sont ici aussi.",
    ),
    "tourParentFamilyTitle": MessageLookupByLibrary.simpleMessage("Famille"),
    "tourParentFiniBody": MessageLookupByLibrary.simpleMessage(
      "Choisis un objectif, comme moins de jeux. Fini baisse la limite petit à petit et fait le point chaque semaine.",
    ),
    "tourParentFiniTitle": MessageLookupByLibrary.simpleMessage("Fini"),
    "tourParentGiftsBody": MessageLookupByLibrary.simpleMessage(
      "De vrais cadeaux pour lesquels il économise : glace, cinéma, sortie.",
    ),
    "tourParentGiftsTitle": MessageLookupByLibrary.simpleMessage("Cadeaux"),
    "tourParentLimitsBody": MessageLookupByLibrary.simpleMessage(
      "Temps par jour et règles par appli. Le « + » vert limite une appli.",
    ),
    "tourParentLimitsTitle": MessageLookupByLibrary.simpleMessage("Limites"),
    "tourParentMapBody": MessageLookupByLibrary.simpleMessage(
      "Où est ton enfant maintenant. Ajoute la maison ou l’école et reçois une alerte à l’arrivée.",
    ),
    "tourParentMapTitle": MessageLookupByLibrary.simpleMessage("Carte"),
    "tourParentReviewBody": MessageLookupByLibrary.simpleMessage(
      "Les tâches faites et les demandes attendent ici. Accepte, et les pièces vont à l’enfant.",
    ),
    "tourParentReviewTitle": MessageLookupByLibrary.simpleMessage("À vérifier"),
    "tourParentTasksBody": MessageLookupByLibrary.simpleMessage(
      "Corvées et devoirs contre des pièces. L’enfant coche, tu vérifies.",
    ),
    "tourParentTasksTitle": MessageLookupByLibrary.simpleMessage("Tâches"),
    "tourParentTodayBody": MessageLookupByLibrary.simpleMessage(
      "Temps d’écran, tâches et pièces de ton enfant d’un coup d’œil.",
    ),
    "tourParentTodayTitle": MessageLookupByLibrary.simpleMessage("Aujourd’hui"),
    "tourReplay": MessageLookupByLibrary.simpleMessage("Revoir les astuces"),
    "tourSkip": MessageLookupByLibrary.simpleMessage("Passer"),
    "tourStep": m276,
    "trialNoPayment": MessageLookupByLibrary.simpleMessage(
      "Aucun paiement maintenant",
    ),
    "trialRemindBody": m277,
    "trialRemindEnds": MessageLookupByLibrary.simpleMessage(
      "L\'essai se termine bientôt",
    ),
    "trialRemindEndsSub": m278,
    "trialRemindReport": MessageLookupByLibrary.simpleMessage(
      "Bilan du dimanche",
    ),
    "trialRemindReportSub": MessageLookupByLibrary.simpleMessage(
      "La semaine, objectif par objectif",
    ),
    "trialRemindTasks": m279,
    "trialRemindTasksSub": MessageLookupByLibrary.simpleMessage(
      "Validez les tâches d\'un geste",
    ),
    "trialRemindTitle": MessageLookupByLibrary.simpleMessage(
      "On vous prévient 2 jours avant la fin de l\'essai",
    ),
    "trialThenAllow": MessageLookupByLibrary.simpleMessage(
      "Puis touchez Autoriser",
    ),
    "trialTryBody": m280,
    "trialTryTitle": MessageLookupByLibrary.simpleMessage(
      "Essayez Safini Pro gratuitement",
    ),
    "tryAgain": MessageLookupByLibrary.simpleMessage("Réessayer"),
    "tue": MessageLookupByLibrary.simpleMessage("MAR"),
    "turkish": MessageLookupByLibrary.simpleMessage("Turc"),
    "typeCodeFromOtherParent": MessageLookupByLibrary.simpleMessage(
      "Saisissez le code de l\'autre parent",
    ),
    "typeCodeFromParent": MessageLookupByLibrary.simpleMessage(
      "Saisis le code de ton parent",
    ),
    "typeItOnPhone": m281,
    "unitHour": MessageLookupByLibrary.simpleMessage("h"),
    "unitMinute": MessageLookupByLibrary.simpleMessage("min"),
    "unlockExtraTime": MessageLookupByLibrary.simpleMessage(
      "Débloquer du temps",
    ),
    "unlockOnceKeepForever": MessageLookupByLibrary.simpleMessage(
      "Débloque une fois, garde-le pour toujours",
    ),
    "unlocked": MessageLookupByLibrary.simpleMessage("débloqué"),
    "updateCta": MessageLookupByLibrary.simpleMessage("Mettre à jour"),
    "updateDismiss": MessageLookupByLibrary.simpleMessage("Plus tard"),
    "updateHardBody": MessageLookupByLibrary.simpleMessage(
      "Cette version n\'est plus prise en charge. Mettez à jour pour continuer.",
    ),
    "updateHardTitle": MessageLookupByLibrary.simpleMessage(
      "Mise à jour requise",
    ),
    "updateSoftBody": MessageLookupByLibrary.simpleMessage(
      "Une nouvelle version est prête.",
    ),
    "updateSoftTitle": MessageLookupByLibrary.simpleMessage(
      "Mise à jour disponible",
    ),
    "usedLimit": m282,
    "usedNoLimit": m283,
    "usedOfLimit": m284,
    "usedOfLimitOver": m285,
    "usedTodayShort": m286,
    "uzbek": MessageLookupByLibrary.simpleMessage("Ouzbek"),
    "viewAsKid": MessageLookupByLibrary.simpleMessage("Voir comme l\'enfant"),
    "viewPhoto": MessageLookupByLibrary.simpleMessage("Voir la photo"),
    "voiceAttachFailed": MessageLookupByLibrary.simpleMessage(
      "Impossible de joindre le message vocal. Réessayez.",
    ),
    "voiceInstructionLabel": MessageLookupByLibrary.simpleMessage(
      "Consigne vocale",
    ),
    "voicePlaybackFailed": MessageLookupByLibrary.simpleMessage(
      "Impossible de lire le message vocal.",
    ),
    "voiceSecondsLeft": m287,
    "waitingCount": m288,
    "waitingForParentCheck": MessageLookupByLibrary.simpleMessage(
      "En attente de la vérification de ton parent",
    ),
    "waitingForPhone": m289,
    "wearLabel": MessageLookupByLibrary.simpleMessage("Porter"),
    "wed": MessageLookupByLibrary.simpleMessage("MER"),
    "weekdayFri": MessageLookupByLibrary.simpleMessage("Ven"),
    "weekdayMon": MessageLookupByLibrary.simpleMessage("Lun"),
    "weekdaySat": MessageLookupByLibrary.simpleMessage("Sam"),
    "weekdaySun": MessageLookupByLibrary.simpleMessage("Dim"),
    "weekdayThu": MessageLookupByLibrary.simpleMessage("Jeu"),
    "weekdayTue": MessageLookupByLibrary.simpleMessage("Mar"),
    "weekdayWed": MessageLookupByLibrary.simpleMessage("Mer"),
    "weeklyScreenTime": MessageLookupByLibrary.simpleMessage(
      "Temps d\'écran de la semaine",
    ),
    "whereIsCode": MessageLookupByLibrary.simpleMessage("Où trouver le code ?"),
    "whereIsCodeBody": MessageLookupByLibrary.simpleMessage(
      "Demande à un parent d\'ouvrir Safini → Famille → Ajouter un enfant. Vise le QR code avec l\'appareil photo ou saisis le code de 4 caractères, comme K7PW.",
    ),
    "whereTheTimeWent": MessageLookupByLibrary.simpleMessage(
      "Où le temps est passé",
    ),
    "whoAreWeSettingUp": MessageLookupByLibrary.simpleMessage(
      "Qui configure-t-on ?",
    ),
    "whoSection": MessageLookupByLibrary.simpleMessage("Qui"),
    "winBannerHint": MessageLookupByLibrary.simpleMessage(
      "Partagez-le avec vos proches",
    ),
    "winFirstNote": MessageLookupByLibrary.simpleMessage(
      "La toute première ! Ainsi naît une habitude",
    ),
    "winFirstUnit": MessageLookupByLibrary.simpleMessage("tâche faite"),
    "winShareButton": MessageLookupByLibrary.simpleMessage("Partager"),
    "winShareShowName": MessageLookupByLibrary.simpleMessage(
      "Afficher le prénom",
    ),
    "winShareShowNameHint": MessageLookupByLibrary.simpleMessage(
      "Seulement le prénom. Ni photo, ni lieu.",
    ),
    "winShareTitle": MessageLookupByLibrary.simpleMessage(
      "Partager la réussite",
    ),
    "winStreakNote": MessageLookupByLibrary.simpleMessage(
      "Une tâche faite chaque jour",
    ),
    "winStreakUnit": m290,
    "winWeekNote": m291,
    "winWeekUnit": m292,
    "wishForSomething": MessageLookupByLibrary.simpleMessage("Faire un vœu"),
    "wishLabel": MessageLookupByLibrary.simpleMessage("Vœu"),
    "wishNameHint": MessageLookupByLibrary.simpleMessage("Un ballon de foot"),
    "wishPriceLabel": MessageLookupByLibrary.simpleMessage("Valeur"),
    "wishReviewBody": m293,
    "wishReviewTitle": m294,
    "wishSent": MessageLookupByLibrary.simpleMessage(
      "Vœu envoyé. Ton parent va le voir.",
    ),
    "wishSheetBody": MessageLookupByLibrary.simpleMessage(
      "Dis combien ça vaut. Ton parent peut l\'ajouter à ta boutique.",
    ),
    "wishSheetTitle": MessageLookupByLibrary.simpleMessage(
      "Qu\'est-ce qui te ferait plaisir ?",
    ),
    "wornLabel": MessageLookupByLibrary.simpleMessage("Porté"),
    "worthCoins": m295,
    "yearsOld": m296,
    "youNeedMoreCoins": m297,
    "youSuffix": m298,
    "yourAccount": MessageLookupByLibrary.simpleMessage("Votre compte"),
    "yourAvatar": MessageLookupByLibrary.simpleMessage("Ton avatar"),
    "yourChildren": MessageLookupByLibrary.simpleMessage("VOS ENFANTS"),
    "yourName": MessageLookupByLibrary.simpleMessage("Votre prénom"),
    "yourOwnPrize": MessageLookupByLibrary.simpleMessage("Votre propre cadeau"),
    "yoursLabel": MessageLookupByLibrary.simpleMessage("À toi"),
  };
}
