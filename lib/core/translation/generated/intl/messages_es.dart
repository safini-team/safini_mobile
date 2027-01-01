// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a es locale. All the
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
  String get localeName => 'es';

  static String m0(name) => "Añadir para ${name}";

  static String m1(name) => "Añadir a la lista de ${name}";

  static String m2(age, gender) => "${age} años • ${gender}";

  static String m3(age) => "Edad: ${age}";

  static String m4(app, minutes) => "${app} · ${minutes} min";

  static String m5(minutes) => "${minutes} min";

  static String m6(coins) => "Aprobar · pagar ${coins}";

  static String m7(name) => "Aprobada por ${name}";

  static String m8(when) => "Aprobada · ${when}";

  static String m9(name) => "${name} pidió repetirla";

  static String m10(time) => "${time} al día de media";

  static String m11(count) =>
      "${Intl.plural(count, one: '1 moneda', other: '${count} monedas')}";

  static String m12(count) =>
      "${Intl.plural(count, one: '1 tarea hecha', other: '${count} tareas hechas')}";

  static String m13(time) =>
      "Las apps gestionadas están en pausa hasta las ${time}.";

  static String m14(time) => "Se reinicia: ${time}";

  static String m15(name) => "Progreso de ${name}";

  static String m16(done, total, coins) =>
      "${done} de ${total} hechas hoy · ${coins} monedas esperando";

  static String m17(name) => "Lo demás, ${name} te lo pedirá";

  static String m18(name) => "Qué puede usar ${name}";

  static String m19(time) => "${time} cada día";

  static String m20(count) =>
      "${Intl.plural(count, zero: 'Ninguna aún', one: '1 app', other: '${count} apps')}";

  static String m21(name, time) => "${name} lo pide · hace ${time}";

  static String m22(name) => "${name} lo pide · ahora";

  static String m23(app, name) => "${name} pide ${app}";

  static String m24(count) => "Pide abrir · ${count}";

  static String m25(name) => "¿Cómo funcionará el teléfono de ${name}?";

  static String m26(name) =>
      "Llamadas, mensajería y apps del cole quedan abiertas. Lo demás, solo con tu permiso: ${name} lo pedirá.";

  static String m27(coins, minutes, name, wait) =>
      "Sin respuesta en ${wait} min, ${name} podrá abrirla ${minutes} min por ${coins}.";

  static String m28(coins, minutes) =>
      "Puede abrirla ${minutes} min por ${coins}";

  static String m29(wait, name, coins) =>
      "Sin respuesta en ${wait} min, ${name} podrá abrirla por ${coins}";

  static String m30(wait) => "Sin respuesta en ${wait} minutos";

  static String m31(name) =>
      "Los juegos y apps nuevos en el teléfono de ${name} quedan cerrados hasta que lo permitas. ${name} pide y tú respondes con un toque.";

  static String m32(date) => "Activo desde el ${date}";

  static String m33(time) => "${time} al día";

  static String m34(name) =>
      "Hoy todo funciona como antes en el teléfono de ${name}. Cuéntale las nuevas reglas, por ejemplo:";

  static String m35(step, total) => "Paso ${step} de ${total}";

  static String m36(name) =>
      "¿Abrir ahora todas las apps del teléfono de ${name}? Si lo vuelves a activar, empezará al día siguiente.";

  static String m37(name) =>
      "Para activarlo, actualiza Safini en el teléfono de ${name}.";

  static String m38(time) => "${time} esta semana";

  static String m39(name) => "Qué usó ${name} esta semana";

  static String m40(time) => "Límite actual: ${time} al día";

  static String m41(name) => "El código de ${name} está listo";

  static String m42(count) =>
      "${Intl.plural(count, one: '${count} moneda', other: '${count} monedas')}";

  static String m43(count) =>
      "${Intl.plural(count, one: '1 moneda', other: '${count} monedas')}";

  static String m44(count) =>
      "${Intl.plural(count, one: '1 moneda', other: '${count} monedas')}";

  static String m45(count) =>
      "${Intl.plural(count, one: 'Premio de ${count} moneda', other: 'Premio de ${count} monedas')}";

  static String m46(name) => "${name} · tiempo diario";

  static String m47(time) => "Límite diario · ${time}";

  static String m48(name) => "Editar a ${name}";

  static String m49(date, time) => "Caduca: ${date}, ${time}";

  static String m50(name) => "Todo lo que Fini hizo para ${name}";

  static String m51(name) => "Añadir objetivo para ${name}";

  static String m52(time) => "Permitir ${time} al día";

  static String m53(time) =>
      "Fini no sabe qué es. Hasta que elijas, las apps nuevas comparten ${time} al día.";

  static String m54(time) => "Comparte los ${time} al día.";

  static String m55(name, minutes) => "${name} pide ${minutes} minutos más";

  static String m56(app, time) => "¿Bajar ${app} a ${time} al día?";

  static String m57(app, time) => "¿Subir ${app} a ${time} al día?";

  static String m58(goal) => "${goal}: se acabó el tiempo de hoy.";

  static String m59(app) => "App nueva: ${app}. ¿Dónde va?";

  static String m60(app, category) => "¿Poner ${app} en ${category}?";

  static String m61(app, time) => "${app}: ${time} al día propios";

  static String m62(app) => "Bloqueó ${app}";

  static String m63(minutes) => "Dio ${minutes} min extra";

  static String m64(app, time) => "Puso ${app} a ${time} al día";

  static String m65(name) => "Envió una nota a ${name}";

  static String m66(app, category) => "${app} → ${category}";

  static String m67(app, category) => "Añadió ${app} a ${category}";

  static String m68(app) => "Desbloqueó ${app}";

  static String m69(minutes) => "Dar ${minutes} min";

  static String m70(name) => "Ahora conectemos el teléfono de ${name}.";

  static String m71(name) =>
      "Fini empieza cuando el teléfono de ${name} esté conectado.";

  static String m72(category) => "No es ${category}";

  static String m73(name) => "Pausar Fini para ${name}";

  static String m74(child) => "La semana de ${child}";

  static String m75(name) => "Reactivar Fini para ${name}";

  static String m76(minutes) => "Hasta ${minutes} min al día si se esforzó";

  static String m77(name) => "Elige un objetivo para ${name} y yo me encargo.";

  static String m78(name) =>
      "Me encargo de ${name}. El próximo pasito, el lunes.";

  static String m79(name) =>
      "Estoy en pausa para ${name}. Todas las reglas siguen igual.";

  static String m80(count) =>
      "${Intl.plural(count, one: '1 cosa te necesita.', other: '${count} cosas te necesitan.')}";

  static String m81(name) => "Te sugeriré cambios para ${name}; tú decides.";

  static String m82(on, total) => "${on} de ${total} activados";

  static String m83(count) =>
      "${Intl.plural(count, zero: 'Nada todavía hoy', one: '1 cosa hoy', other: '${count} cosas hoy')}";

  static String m84(count) =>
      "${Intl.plural(count, one: 'Prueba gratis · queda ${count} día', other: 'Prueba gratis · quedan ${count} días')}";

  static String m85(app, used, needed) =>
      "${app}: ${used} hoy, la tarea pedía ${needed}.";

  static String m86(count) =>
      "${Intl.plural(count, one: '1 premio', other: '${count} premios')}";

  static String m87(name) => "¿Quitar a ${name}?";

  static String m88(count) =>
      "${Intl.plural(count, one: '1 tarea hoy', other: '${count} tareas hoy')}";

  static String m89(done, total) => "${done} de ${total}";

  static String m90(length) =>
      "Safini Pro se juzga mejor tras un par de semanas reales en casa que por su precio. Así que es tuyo gratis durante ${length} y luego decides.";

  static String m91(length) => "Llévate ${length} gratis";

  static String m92(target) => "Ir a ${target} ya";

  static String m93(time) => "${time} al día";

  static String m94(target) =>
      "En el objetivo: ${target} al día. Lo mantengo así.";

  static String m95(target) =>
      "En iPhone no veo el tiempo de las apps, así que el objetivo se aplica tal cual: ${target} al día, sin pasos.";

  static String m96(target) =>
      "Empieza mañana con ${target}. Espera algo de resistencia los primeros días.";

  static String m97(current, next, weeks) =>
      "El límite de hoy es ${current}. El próximo lunes pasa a ${next}, el objetivo en ${weeks} semanas.";

  static String m98(start, target, weeks) =>
      "Ahora unos ${start} al día. Un pasito cada lunes, ${target} en ${weeks} semanas.";

  static String m99(name) =>
      "Empiezo a observar cuando se conecte el teléfono de ${name}.";

  static String m100(seen, total, name) =>
      "Observando: día ${seen} de ${total}. Luego el plan empieza con lo que ${name} usa de verdad.";

  static String m101(from, to) => "Pantallas apagadas ${from}-${to}";

  static String m102(n) => "sem ${n}";

  static String m103(from, to) => "${from}-${to}";

  static String m104(name) => "¿Limitar ${name}?";

  static String m105(name) => "${name} está bloqueada";

  static String m106(count) =>
      "${Intl.plural(count, zero: 'Sin apps', one: '1 app', other: '${count} apps')}";

  static String m107(name) =>
      "Cuando ${name} abra Safini en su teléfono, sus apps aparecerán aquí.";

  static String m108(name) =>
      "Apple no deja que Safini lea la lista de apps del iPhone de ${name}, así que aún no se pueden elegir límites desde aquí.";

  static String m109(date) => "Última sincronización ${date}";

  static String m110(name) => "Todo lo instalado en el teléfono de ${name}";

  static String m111(name) => "¡Hola, ${name}!";

  static String m112(date) => "para el ${date}";

  static String m113(date) => "Apps de ocio para el ${date}";

  static String m114(count) =>
      "${Intl.plural(count, one: '1 objetivo', other: '${count} objetivos')}";

  static String m115(band) =>
      "Fini los rellenó para alguien de ${band} años. Cambia lo que quieras con un toque.";

  static String m116(count, name) =>
      "${Intl.plural(count, one: 'Un plan le devuelve a ${name} cerca de 1 hora a la semana para dormir, estudiar y estar con amigos.', other: 'Un plan le devuelve a ${name} cerca de ${count} horas a la semana para dormir, estudiar y estar con amigos.')}";

  static String m117(name) =>
      "\"Ahora\" es tu estimación. Fini usa los datos reales de ${name} cuando el teléfono esté conectado.";

  static String m118(name) =>
      "Las tareas terminadas dan monedas. Apruebas con un toque y ${name} las gasta en minutos o regalos.";

  static String m119(name) => "${name} gana tiempo extra";

  static String m120(name) =>
      "Instala Safini en el teléfono de ${name} y escanea el código. El plan empieza al momento.";

  static String m121(name) => "Conecta el teléfono de ${name}";

  static String m122(name) => "¿Qué teléfono usa ${name}?";

  static String m123(name) =>
      "Fini baja un poco el límite cada lunes para que ${name} se adapte. Empieza suave; puedes acelerar cualquier semana.";

  static String m124(count) =>
      "${Intl.plural(count, one: 'Un pasito cada lunes, 1 semana', other: 'Un pasito cada lunes, ${count} semanas')}";

  static String m125(count) =>
      "${Intl.plural(count, one: 'Pasos más grandes, 1 semana', other: 'Pasos más grandes, ${count} semanas')}";

  static String m126(name) => "Plan de ${name}";

  static String m127(time, date) => "${time} al día para el ${date}";

  static String m128(time) => "${time} al día desde mañana";

  static String m129(from, to, goals) => "${from} → ${to} al día · ${goals}";

  static String m130(name) => "${name} · hoy";

  static String m131(name, time) => "${name} llega a ${time} al día";

  static String m132(band) => "Límites para ${band} años";

  static String m133(from, to) => "Pasos de los lunes, de ${from} a ${to}";

  static String m134(name) =>
      "Basta con una estimación. Fini mide el número real cuando se conecte el teléfono de ${name}.";

  static String m135(name) =>
      "¿Cuánto tiempo pasa ${name} frente a pantallas un día de clase?";

  static String m136(name) => "Fija los objetivos de ${name}";

  static String m137(step, total) => "${step} de ${total}";

  static String m138(time, name) => "Con ${time} al día, ${name} pasará";

  static String m139(now, age, target, freed) =>
      "Según tu respuesta: ${now} al día desde los ${age} hasta los 18. Un plan de ${target} al día libera ${freed} al día, 7 días a la semana.";

  static String m140(count) =>
      "${Intl.plural(count, one: '1 semana', other: '${count} semanas')}";

  static String m141(years) => "${years} años";

  static String m142(name) =>
      "Elige una app del catálogo de Safini. ${name} vincula la app instalada correspondiente en la configuración de Tiempo de uso de su iPhone.";

  static String m143(apps) => "${apps} · se acabó el tiempo por hoy";

  static String m144(minutes) => "Pedir ${minutes} a tu padre o madre";

  static String m145(parent, minutes) => "${parent} dijo que sí: +${minutes}";

  static String m146(minutes) => "Sí: +${minutes}. Tus tareas están hechas.";

  static String m147(limit) =>
      "El plan de tu familia es ${limit} de juegos al día.";

  static String m148(limit) => "El plan de tu familia es ${limit} al día.";

  static String m149(limit) =>
      "El plan de tu familia es ${limit} de scroll al día.";

  static String m150(time) => "+${time} con monedas";

  static String m151(name, time) => "A ${name} le queda ${time} hoy";

  static String m152(time) => "Vuelve a las ${time}";

  static String m153(time) => "${time} al día";

  static String m154(time) => "Te quedan ${time} hoy";

  static String m155(step, total) => "${step} de ${total}";

  static String m156(name, time) => "${name} usó ${time} hoy";

  static String m157(time) => "Pantallas en reposo hasta las ${time}";

  static String m158(time) => "Hora de cenar hasta las ${time}";

  static String m159(time) => "Hora de clase hasta las ${time}";

  static String m160(name) => "Apps de ${name}";

  static String m161(level) => "Héroe de nivel ${level}";

  static String m162(level) => "Nivel ${level}";

  static String m163(name) => "Teléfono de ${name} · hoy";

  static String m164(time) => "Aquí desde las ${time}";

  static String m165(child) =>
      "Primero conecta el teléfono de ${child} a Safini.";

  static String m166(time) => "Sin conexión desde las ${time}";

  static String m167(child) =>
      "Activa la ubicación para ver dónde está el teléfono de ${child}. Se le pedirá a ${child} que la permita y siempre verá que está activa.";

  static String m168(child) =>
      "La ubicación está desactivada en el teléfono de ${child}.";

  static String m169(child) =>
      "Esperando a que ${child} permita la ubicación en su teléfono.";

  static String m170(name) => "¿Eliminar «${name}»?";

  static String m171(meters) => "Radio: ${meters} m";

  static String m172(child) =>
      "Recibirás un aviso cuando ${child} llegue o se vaya.";

  static String m173(count) =>
      "${Intl.plural(count, one: '${count} minuto', other: '${count} minutos')}";

  static String m174(minutes) => "Quedan ${minutes} min";

  static String m175(minutes) => "Quedan ${minutes} min hoy";

  static String m176(minutes) =>
      "${Intl.plural(minutes, one: 'Queda 1 minuto', other: 'Quedan ${minutes} minutos')}";

  static String m177(count) =>
      "${Intl.plural(count, one: 'Falta 1 moneda', other: 'Faltan ${count} monedas')}";

  static String m178(app) => "Sobre todo en ${app}";

  static String m179(count) =>
      "${Intl.plural(count, one: 'Racha de 1 día', other: 'Racha de ${count} días')}";

  static String m180(name) => "¿Qué te gustaría cambiar para ${name}?";

  static String m181(from, to) =>
      "De ${from} a ${to}, las apps siguen cerradas.";

  static String m182(name) =>
      "Cuando se conecte el teléfono de ${name}, aprendo cómo es un día normal. Aún no cambia nada.";

  static String m183(age) =>
      "¿No sabes? Estos son los puntos de partida que sugerimos para ${age} años. Puedes cambiarlos cuando quieras.";

  static String m184(day) => "Día ${day}";

  static String m185(name) =>
      "A donde quieres llegar. Fini lleva a ${name} paso a paso.";

  static String m186(total) => "de ${total}";

  static String m187(name, coins) => "${name} · pagado ${coins}";

  static String m188(name) => "Instala Safini en el teléfono de ${name}";

  static String m189(link, code) =>
      "Abre este enlace en tu teléfono para conectarlo a Safini: ${link}\nSi te pide un código, elige \"Soy niño o niña\" y escribe ${code}.";

  static String m190(link, code) =>
      "Únete a nuestra familia en Safini: ${link}\nSi te pide un código, escribe ${code}. La invitación vale 24 horas.";

  static String m191(name) =>
      "${name}: las apps están cerradas. Llamadas y mensajes funcionan.";

  static String m192(name) => "${name}: ¿cuánto dura la pausa?";

  static String m193(time) => "En pausa hasta las ${time}";

  static String m194(percent) => "${percent} % para el siguiente nivel";

  static String m195(name) => "¡El teléfono de ${name} está conectado!";

  static String m196(child) =>
      "Marca el colegio en el mapa. Recibirás un aviso cuando ${child} llegue o se vaya.";

  static String m197(child) => "Entérate cuando ${child} llegue al colegio";

  static String m198(to) => "El objetivo se aplica tal cual: ${to} al día.";

  static String m199(from, to) =>
      "${from} se agotó cada día la semana pasada. ¿Aflojar a ${to} durante una semana?";

  static String m200(to) =>
      "La semana pasada el límite nunca se agotó. ¿Pasar ya a ${to} al día?";

  static String m201(to) => "Saltó al objetivo: ${to} al día.";

  static String m202(to) => "El plan empezó en ${to} al día, tras observar.";

  static String m203(from, to, target) =>
      "Paso del lunes: de ${from} a ${to} al día, camino de ${target}.";

  static String m204(used, limit) => "${used} de ${limit} hoy";

  static String m205(limit) => "${limit} agotado hoy";

  static String m206(coins) =>
      "${coins} reservadas. Márcalo como entregado cuando se lo des.";

  static String m207(name, prize) => "${name} pidió ${prize}";

  static String m208(name) =>
      "Cuando ${name} pide un regalo, sus monedas se reservan. Márcalo como entregado al dárselo, o recházalo y las monedas vuelven.";

  static String m209(name) => "${name} lo pidió";

  static String m210(name) =>
      "Regalos de verdad para los que ${name} puede ahorrar monedas. Tú se los das.";

  static String m211(name) => "Regalos de ${name}";

  static String m212(date) => "Activo hasta el ${date}";

  static String m213(name) =>
      "Safini Pro terminó. El plan gratis cubre un solo hijo, así que los límites de apps, el tiempo diario y las tareas repetidas de ${name} están en pausa. No se borró nada: con Pro todo vuelve como estaba.";

  static String m214(name) => "Los límites de ${name} están en pausa";

  static String m215(price) => "${price} al mes";

  static String m216(price) => "${price} al año";

  static String m217(date) => "Se renueva el ${date}";

  static String m218(percent) => "Ahorra un ${percent} %";

  static String m219(count) =>
      "${Intl.plural(count, one: '${count} día gratis', other: '${count} días gratis')}";

  static String m220(count) =>
      "${Intl.plural(count, one: '${count} mes gratis', other: '${count} meses gratis')}";

  static String m221(trial, price) => "${trial} y después ${price}";

  static String m222(date) => "Prueba gratis hasta el ${date}";

  static String m223(count) =>
      "${Intl.plural(count, one: '${count} semana gratis', other: '${count} semanas gratis')}";

  static String m224(count) =>
      "${Intl.plural(count, one: '${count} año gratis', other: '${count} años gratis')}";

  static String m225(name) => "Qué cambia para ${name}";

  static String m226(price) =>
      "${price} por el mes. Cancela antes y no pagas nada.";

  static String m227(price) =>
      "${price} por el año. Cancela antes y no pagas nada.";

  static String m228(code) => "Código ${code} aplicado";

  static String m229(count) =>
      "${Intl.plural(count, one: '1 día', other: '${count} días')}";

  static String m230(name, target, date) =>
      "Plan de ${name} · ${target} al día para el ${date}";

  static String m231(length) => "${length} gratis";

  static String m232(length) => "${length} con descuento";

  static String m233(count) =>
      "${Intl.plural(count, one: '1 mes', other: '${count} meses')}";

  static String m234(price) => "${price} al mes";

  static String m235(price) => "Solo ${price} a la semana";

  static String m236(price) => "${price} al año";

  static String m237(length) =>
      "Tardes más tranquilas, gratis durante ${length}";

  static String m238(length) => "Empieza el plan gratis durante ${length}";

  static String m239(length) => "Prueba Safini Pro gratis durante ${length}";

  static String m240(date) => "Hoy, ${date}";

  static String m241(first, length, price) =>
      "${first} durante ${length}, luego ${price} al mes. Cancela cuando quieras.";

  static String m242(first, length, price) =>
      "${first} durante ${length}, luego ${price} al año. Cancela cuando quieras.";

  static String m243(price) => "${price} al mes. Cancela cuando quieras.";

  static String m244(length, price) =>
      "${length} gratis, luego ${price} al año. Cancela cuando quieras.";

  static String m245(price) => "${price} al año. Cancela cuando quieras.";

  static String m246(count) =>
      "${Intl.plural(count, one: '1 año', other: '${count} años')}";

  static String m247(name) =>
      "Se perdió el contacto con el teléfono de ${name}";

  static String m248(name) =>
      "Safini no ve el tiempo en el teléfono de ${name}";

  static String m249(name) =>
      "El teléfono de ${name} no está conectado a Safini";

  static String m250(name) => "${name} aún no ha usado el teléfono hoy";

  static String m251(name) => "${name} aún no ha usado el teléfono hoy";

  static String m252(name) =>
      "En el teléfono de ${name} se cerró la sesión de Safini";

  static String m253(name) =>
      "Escríbelo en el teléfono nuevo de ${name}, en \"Soy niño o niña\". Monedas, tareas e historial pasan al nuevo, y el antiguo deja de tener límites.";

  static String m254(cost, time) =>
      "El niño puede gastar ${cost} monedas para desbloquear ${time} más allá del límite diario.";

  static String m255(minutes) => "Quedan ${minutes} min";

  static String m256(name) =>
      "Se eliminará para siempre la cuenta de ${name} y todos sus datos, incluidas tareas, monedas y ajustes de apps. No se puede deshacer.";

  static String m257(name) => "¿Eliminar la cuenta de ${name}?";

  static String m258(name) => "La cuenta de ${name} se eliminó para siempre.";

  static String m259(name) => "Guardar para ${name}";

  static String m260(name) => "Guardado para ${name}";

  static String m261(name) => "Enviar al teléfono de ${name}";

  static String m262(time) => "Hoy pasó ahí cerca de ${time}";

  static String m263(count) => "Ver las ${count} apps";

  static String m264(code) => "Código ${code} · los límites se desactivan";

  static String m265(name) => "${name} quiere cerrar sesión";

  static String m266(count) =>
      "${Intl.plural(count, one: 'Código incorrecto. Te queda 1 intento.', other: 'Código incorrecto. Te quedan ${count} intentos.')}";

  static String m267(count) =>
      "${Intl.plural(count, one: '1 tarea', other: '${count} tareas')}";

  static String m268(app, used, needed) =>
      "Fini: ${app}, ${used} de ${needed} hoy";

  static String m269(note) => "Fini: ${note}";

  static String m270(tasks, coins) => "${tasks} · ${coins}";

  static String m271(scope, tasks) => "${scope} · ${tasks}";

  static String m272(tasks, coins) => "${tasks} · ${coins}";

  static String m273(time) => "Quedan ${time}";

  static String m274(time) => "${time} usado";

  static String m275(count) => "Faltan ${count}";

  static String m276(step, total) => "${step} de ${total}";

  static String m277(name) =>
      "Sin cargos sorpresa. Activa las notificaciones para recibir el aviso y los pedidos de tareas de ${name}.";

  static String m278(date) => "${date}, 2 días antes";

  static String m279(name) => "${name} pide tiempo";

  static String m280(name, length) =>
      "Fini lleva el plan de ${name} gratis durante ${length}. Si no ayuda en casa, no pagas nada.";

  static String m281(name) =>
      "Escríbelo en el teléfono de ${name}, en \"Soy niño o niña\".";

  static String m282(used, limit) => "${used} usado / ${limit} límite";

  static String m283(used) => "${used} · sin límite";

  static String m284(used, limit) => "${used} de ${limit}";

  static String m285(used, limit) => "${used} de ${limit} · excedido";

  static String m286(time) => "${time} hoy";

  static String m287(seconds) => "Quedan ${seconds} s";

  static String m288(count) =>
      "${Intl.plural(count, one: '1 en espera', other: '${count} en espera')}";

  static String m289(name) => "Esperando el teléfono de ${name}…";

  static String m290(count) =>
      "${Intl.plural(count, one: 'día seguido', other: 'días seguidos')}";

  static String m291(coins) =>
      "${Intl.plural(coins, one: '${coins} moneda ganada', other: '${coins} monedas ganadas')}";

  static String m292(count) =>
      "${Intl.plural(count, one: 'tarea esta semana', other: 'tareas esta semana')}";

  static String m293(name) =>
      "Ponle un precio y entra en la tienda de ${name}.";

  static String m294(name, prize) => "${name} desea ${prize}";

  static String m295(name, coins) => "${name} · vale ${coins}";

  static String m296(age) =>
      "${Intl.plural(age, one: '1 año', other: '${age} años')}";

  static String m297(count) =>
      "${Intl.plural(count, one: 'Te falta 1 moneda.', other: 'Te faltan ${count} monedas.')}";

  static String m298(name) => "${name} (tú)";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "achievements": MessageLookupByLibrary.simpleMessage("Logros"),
    "activeTasks": MessageLookupByLibrary.simpleMessage("Tareas activas"),
    "addAChild": MessageLookupByLibrary.simpleMessage("Añadir un hijo"),
    "addAPrize": MessageLookupByLibrary.simpleMessage("Añadir regalo"),
    "addAnApp": MessageLookupByLibrary.simpleMessage("Añadir una app"),
    "addAnAppLimit": MessageLookupByLibrary.simpleMessage(
      "Añadir límite de app",
    ),
    "addAnotherApp": MessageLookupByLibrary.simpleMessage("Añadir otra app"),
    "addAnotherChild": MessageLookupByLibrary.simpleMessage("Añadir otro hijo"),
    "addAppAction": MessageLookupByLibrary.simpleMessage("Añadir app"),
    "addChild": MessageLookupByLibrary.simpleMessage("Añadir hijo"),
    "addLimitAction": MessageLookupByLibrary.simpleMessage("Añadir límite"),
    "addPhoto": MessageLookupByLibrary.simpleMessage("Añadir foto"),
    "addPrizeFor": m0,
    "addShort": MessageLookupByLibrary.simpleMessage("Añadir"),
    "addToEveryonesList": MessageLookupByLibrary.simpleMessage(
      "Añadir para todos",
    ),
    "addToList": m1,
    "addToStore": MessageLookupByLibrary.simpleMessage("Añadir a la tienda"),
    "admin": MessageLookupByLibrary.simpleMessage("Admin"),
    "ageAndGender": m2,
    "ageFieldLabel": MessageLookupByLibrary.simpleMessage("Edad"),
    "ageLabel": m3,
    "ageMustBeInteger": MessageLookupByLibrary.simpleMessage(
      "La edad debe ser un número entero.",
    ),
    "ageRange": MessageLookupByLibrary.simpleMessage(
      "La edad debe estar entre 0 y 18.",
    ),
    "ageRequired": MessageLookupByLibrary.simpleMessage(
      "La edad es obligatoria.",
    ),
    "alertDigestSubtitle": MessageLookupByLibrary.simpleMessage(
      "Cada noche, y el domingo toda la semana",
    ),
    "alertDigestTitle": MessageLookupByLibrary.simpleMessage(
      "Resumen del día y de la semana",
    ),
    "alertLimitsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Cuando a un hijo se le acaba el tiempo",
    ),
    "alertLimitsTitle": MessageLookupByLibrary.simpleMessage(
      "Límite alcanzado",
    ),
    "alertSaveFailed": MessageLookupByLibrary.simpleMessage(
      "No se pudo guardar. Revisa la conexión e inténtalo de nuevo.",
    ),
    "alertSubmissionsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Aviso en cuanto se envía una tarea",
    ),
    "alertSubmissionsTitle": MessageLookupByLibrary.simpleMessage(
      "Nuevos envíos",
    ),
    "alertsAlwaysOn": MessageLookupByLibrary.simpleMessage(
      "Las alertas sobre la protección en el teléfono de un hijo siempre están activas.",
    ),
    "allAppsButton": MessageLookupByLibrary.simpleMessage("Todas las apps"),
    "allCaughtUp": MessageLookupByLibrary.simpleMessage("Todo al día"),
    "allDoneToday": MessageLookupByLibrary.simpleMessage("Todo listo por hoy"),
    "allDoneTodayBody": MessageLookupByLibrary.simpleMessage(
      "Todas las tareas están aprobadas y las monedas ya están en tu cartera.",
    ),
    "allTasks": MessageLookupByLibrary.simpleMessage("Todas las tareas"),
    "alwaysAllowedNoRedemption": MessageLookupByLibrary.simpleMessage(
      "Siempre permitida · sin monedas",
    ),
    "appLimits": MessageLookupByLibrary.simpleMessage("Límites de apps"),
    "appLimitsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Fija límites diarios de pantalla",
    ),
    "appLock": MessageLookupByLibrary.simpleMessage("Bloqueo de la app"),
    "appLockChange": MessageLookupByLibrary.simpleMessage("Cambiar PIN"),
    "appLockChanged": MessageLookupByLibrary.simpleMessage("PIN actualizado"),
    "appLockConfirmNewPin": MessageLookupByLibrary.simpleMessage(
      "Escribe el PIN nuevo otra vez",
    ),
    "appLockConfirmPin": MessageLookupByLibrary.simpleMessage(
      "Escríbelo otra vez",
    ),
    "appLockCreatePin": MessageLookupByLibrary.simpleMessage(
      "Elige un PIN de 4 dígitos",
    ),
    "appLockCurrentPin": MessageLookupByLibrary.simpleMessage(
      "Escribe tu PIN actual",
    ),
    "appLockDisabled": MessageLookupByLibrary.simpleMessage(
      "Bloqueo desactivado",
    ),
    "appLockEnabled": MessageLookupByLibrary.simpleMessage("Bloqueo activado"),
    "appLockEnterPin": MessageLookupByLibrary.simpleMessage("Escribe tu PIN"),
    "appLockForgot": MessageLookupByLibrary.simpleMessage(
      "Cierra sesión y vuelve a entrar. Así se borra el PIN de este teléfono.",
    ),
    "appLockForgotAction": MessageLookupByLibrary.simpleMessage(
      "¿Olvidaste la contraseña?",
    ),
    "appLockInvalidPin": MessageLookupByLibrary.simpleMessage("Usa 4 dígitos"),
    "appLockLockout": MessageLookupByLibrary.simpleMessage(
      "Demasiados intentos. Espera un momento.",
    ),
    "appLockMismatch": MessageLookupByLibrary.simpleMessage(
      "Los PIN no coinciden. Inténtalo de nuevo.",
    ),
    "appLockNewPin": MessageLookupByLibrary.simpleMessage("Elige un PIN nuevo"),
    "appLockOff": MessageLookupByLibrary.simpleMessage("Desactivado"),
    "appLockOffHint": MessageLookupByLibrary.simpleMessage(
      "Un PIN de 4 dígitos solo en este teléfono. Cierra sesión para restablecerlo.",
    ),
    "appLockOn": MessageLookupByLibrary.simpleMessage("Activado"),
    "appLockSignOut": MessageLookupByLibrary.simpleMessage("Cerrar sesión"),
    "appLockSignOutFailed": MessageLookupByLibrary.simpleMessage(
      "No se pudo cerrar sesión. Inténtalo de nuevo.",
    ),
    "appLockStorageError": MessageLookupByLibrary.simpleMessage(
      "No se pudo guardar el PIN en este teléfono.",
    ),
    "appLockSubtitle": MessageLookupByLibrary.simpleMessage(
      "Pedir un PIN al abrir Safini",
    ),
    "appLockWrongPin": MessageLookupByLibrary.simpleMessage(
      "Ese PIN no coincide",
    ),
    "appName": MessageLookupByLibrary.simpleMessage("SAFINI"),
    "appRuleChildChanged": MessageLookupByLibrary.simpleMessage(
      "Cambió el hijo seleccionado. Cierra esta regla y ábrela otra vez.",
    ),
    "appTimeItem": m4,
    "appTimeMinutes": m5,
    "appTimeTab": MessageLookupByLibrary.simpleMessage("Tiempo de apps"),
    "approve": MessageLookupByLibrary.simpleMessage("Aprobar"),
    "approvePayCoins": m6,
    "approvedBy": m7,
    "approvedLabel": MessageLookupByLibrary.simpleMessage("Aprobada"),
    "approvedTaskConflict": MessageLookupByLibrary.simpleMessage(
      "Las tareas aprobadas no se pueden editar ni eliminar.",
    ),
    "approvedWhen": m8,
    "apps": MessageLookupByLibrary.simpleMessage("Apps"),
    "arabic": MessageLookupByLibrary.simpleMessage("Árabe"),
    "askForPrize": MessageLookupByLibrary.simpleMessage("Pedirlo"),
    "askForSomethingNew": MessageLookupByLibrary.simpleMessage(
      "Pide algo nuevo y tu padre o madre puede añadirlo a la tienda.",
    ),
    "askForThis": MessageLookupByLibrary.simpleMessage("Desbloquear"),
    "askParentToDeleteAccount": MessageLookupByLibrary.simpleMessage(
      "Para borrar tu cuenta, pídeselo a un padre.",
    ),
    "askToRedo": MessageLookupByLibrary.simpleMessage("Pedir que la repita"),
    "askedToRedoBy": m9,
    "askedToRedoLabel": MessageLookupByLibrary.simpleMessage(
      "Se pidió repetir",
    ),
    "avatarItem": MessageLookupByLibrary.simpleMessage("Objeto de avatar"),
    "avatarItemsTab": MessageLookupByLibrary.simpleMessage("Objetos de avatar"),
    "avatarTabAccessories": MessageLookupByLibrary.simpleMessage("Accesorios"),
    "avatarTabCharacters": MessageLookupByLibrary.simpleMessage("Personajes"),
    "avatarTabHead": MessageLookupByLibrary.simpleMessage("Cabeza"),
    "avatarTabVehicles": MessageLookupByLibrary.simpleMessage("Vehículos"),
    "averagePerDay": m10,
    "backToSignIn": MessageLookupByLibrary.simpleMessage(
      "Volver a iniciar sesión",
    ),
    "badgeCoins": m11,
    "badgeTasksDone": m12,
    "badges": MessageLookupByLibrary.simpleMessage("Insignias"),
    "blockCompletely": MessageLookupByLibrary.simpleMessage(
      "Bloquear del todo",
    ),
    "blockSegment": MessageLookupByLibrary.simpleMessage("Bloquear"),
    "bothParentsSee": MessageLookupByLibrary.simpleMessage(
      "Todos los adultos invitados ven las mismas tareas y pueden aprobarlas.",
    ),
    "budgetCardHint": MessageLookupByLibrary.simpleMessage(
      "Para todas las apps con límite, en total",
    ),
    "budgetCardTitle": MessageLookupByLibrary.simpleMessage("Tiempo al día"),
    "budgetEnabled": MessageLookupByLibrary.simpleMessage("Activado"),
    "budgetExplanation": MessageLookupByLibrary.simpleMessage(
      "Cuando se agota el presupuesto, las apps gestionadas se pausan. Los límites por app siguen aplicándose. Teléfono, Mensajes y las apps sin reglas de Safini siguen disponibles.",
    ),
    "budgetMinutesError": MessageLookupByLibrary.simpleMessage(
      "Escribe un número entero de 0 a 1440.",
    ),
    "budgetMinutesHint": MessageLookupByLibrary.simpleMessage(
      "0 minutos pausa las apps gestionadas.",
    ),
    "budgetNoFreeTime": MessageLookupByLibrary.simpleMessage(
      "Sin tiempo libre",
    ),
    "budgetOffExplanation": MessageLookupByLibrary.simpleMessage(
      "Solo se aplican los límites por app. Se conserva el uso de hoy.",
    ),
    "budgetPaused": MessageLookupByLibrary.simpleMessage(
      "Las apps gestionadas están en pausa hasta el reinicio diario.",
    ),
    "budgetPausedUntil": m13,
    "budgetRemaining": MessageLookupByLibrary.simpleMessage("Restante"),
    "budgetResetAt": m14,
    "budgetScope": MessageLookupByLibrary.simpleMessage(
      "Para las apps gestionadas por Safini",
    ),
    "budgetUnavailable": MessageLookupByLibrary.simpleMessage(
      "La información del presupuesto no está disponible. Desliza para actualizar.",
    ),
    "budgetUsageUnknown": MessageLookupByLibrary.simpleMessage(
      "Los informes de uso para iPhone llegan pronto.",
    ),
    "budgetUsedToday": MessageLookupByLibrary.simpleMessage("Usado hoy"),
    "buyIt": MessageLookupByLibrary.simpleMessage("¡Comprar!"),
    "buyMoreTime": MessageLookupByLibrary.simpleMessage("Comprar más tiempo"),
    "buysLabel": MessageLookupByLibrary.simpleMessage("Compra"),
    "canBuyExtraTime": MessageLookupByLibrary.simpleMessage(
      "Puede comprar tiempo extra",
    ),
    "canBuyExtraTimeHint": MessageLookupByLibrary.simpleMessage(
      "Desactivado: el límite diario es final",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Cancelar"),
    "catAll": MessageLookupByLibrary.simpleMessage("Todas"),
    "catFitness": MessageLookupByLibrary.simpleMessage("Deporte"),
    "catHealth": MessageLookupByLibrary.simpleMessage("Salud"),
    "catHome": MessageLookupByLibrary.simpleMessage("Casa"),
    "catLearn": MessageLookupByLibrary.simpleMessage("Aprender"),
    "catLogic": MessageLookupByLibrary.simpleMessage("Lógica"),
    "catOther": MessageLookupByLibrary.simpleMessage("Otra"),
    "catOutdoor": MessageLookupByLibrary.simpleMessage("Al aire libre"),
    "catSchool": MessageLookupByLibrary.simpleMessage("Escuela"),
    "categoryAll": MessageLookupByLibrary.simpleMessage("Todas"),
    "categoryFitness": MessageLookupByLibrary.simpleMessage("Deporte"),
    "categoryLearn": MessageLookupByLibrary.simpleMessage("Aprender"),
    "categoryLogic": MessageLookupByLibrary.simpleMessage("Lógica"),
    "changeAvatar": MessageLookupByLibrary.simpleMessage("Cambiar avatar"),
    "changeLanguage": MessageLookupByLibrary.simpleMessage("Cambiar idioma"),
    "changeOutfit": MessageLookupByLibrary.simpleMessage(
      "Cambia ropa, pelo y más",
    ),
    "childCodeSub": MessageLookupByLibrary.simpleMessage(
      "Está en su teléfono, en Safini",
    ),
    "childCodeTitle": MessageLookupByLibrary.simpleMessage(
      "Escribe el código de tus padres",
    ),
    "childInviteCodeTitle": MessageLookupByLibrary.simpleMessage(
      "Código para hijo",
    ),
    "childProgressTitle": m15,
    "childTasksSubtitle": m16,
    "childUpdatedSuccess": MessageLookupByLibrary.simpleMessage(
      "Perfil actualizado.",
    ),
    "chooseFromLibrary": MessageLookupByLibrary.simpleMessage(
      "Elegir de la galería",
    ),
    "chooseTaskBody": MessageLookupByLibrary.simpleMessage(
      "Empieza con una rutina lista o crea la tuya.",
    ),
    "chooseTaskTitle": MessageLookupByLibrary.simpleMessage("Crear una tarea"),
    "chooseYourRole": MessageLookupByLibrary.simpleMessage("Elige tu rol"),
    "cleanTheRoom": MessageLookupByLibrary.simpleMessage("Ordenar el cuarto"),
    "close": MessageLookupByLibrary.simpleMessage("Cerrar"),
    "closedModeAccept": MessageLookupByLibrary.simpleMessage("Aceptar"),
    "closedModeAllow": MessageLookupByLibrary.simpleMessage("Permitida"),
    "closedModeAllowedNote": m17,
    "closedModeAllowedTitle": m18,
    "closedModeAlways": m19,
    "closedModeAlwaysOpen": MessageLookupByLibrary.simpleMessage(
      "Siempre abiertas",
    ),
    "closedModeAnswers": MessageLookupByLibrary.simpleMessage(
      "Apps permitidas",
    ),
    "closedModeAppCount": m20,
    "closedModeAskedAgo": m21,
    "closedModeAskedNow": m22,
    "closedModeAsksFor": m23,
    "closedModeAsksSection": m24,
    "closedModeAsksTitle": MessageLookupByLibrary.simpleMessage(
      "Esperando respuesta",
    ),
    "closedModeBlock": MessageLookupByLibrary.simpleMessage("Cerrada"),
    "closedModeChangeLater": MessageLookupByLibrary.simpleMessage(
      "Puedes cambiarlo cuando quieras en Límites.",
    ),
    "closedModeChildMessage": MessageLookupByLibrary.simpleMessage(
      "«Desde mañana, juegos y apps se acuerdan con nosotros. Si necesitas una, toca Pedir en la pantalla.»",
    ),
    "closedModeChoiceTitle": m25,
    "closedModeClosedBody": m26,
    "closedModeClosedTitle": MessageLookupByLibrary.simpleMessage(
      "Con permiso",
    ),
    "closedModeDone": MessageLookupByLibrary.simpleMessage("Listo"),
    "closedModeEssentialsNote": MessageLookupByLibrary.simpleMessage(
      "Las apps en color siguen abiertas. Toca una para cerrarla. Llamadas y mensajes siempre funcionan.",
    ),
    "closedModeEssentialsTitle": MessageLookupByLibrary.simpleMessage(
      "¿Qué queda abierto?",
    ),
    "closedModeFallbackNote": m27,
    "closedModeFallbackOff": MessageLookupByLibrary.simpleMessage(
      "Espera tu respuesta",
    ),
    "closedModeFallbackOn": m28,
    "closedModeFallbackShort": m29,
    "closedModeFallbackTitle": m30,
    "closedModeFilterAll": MessageLookupByLibrary.simpleMessage("Todas"),
    "closedModeFilterLimit": MessageLookupByLibrary.simpleMessage("Límite"),
    "closedModeFiniGames": MessageLookupByLibrary.simpleMessage(
      "Juegos: 1 h al día entre todos",
    ),
    "closedModeFiniSuggests": MessageLookupByLibrary.simpleMessage(
      "Fini sugiere",
    ),
    "closedModeForToday": MessageLookupByLibrary.simpleMessage("Todo el día"),
    "closedModeGotIt": MessageLookupByLibrary.simpleMessage("Entendido"),
    "closedModeNewBadge": MessageLookupByLibrary.simpleMessage("Nuevo"),
    "closedModeNewBody": m31,
    "closedModeNewPoints": MessageLookupByLibrary.simpleMessage(
      "Llamadas y mensajería siempre abiertas\nOrdenas las apps en 2 minutos\nLo desactivas cuando quieras",
    ),
    "closedModeNext": MessageLookupByLibrary.simpleMessage("Siguiente"),
    "closedModeNo": MessageLookupByLibrary.simpleMessage("Rechazar"),
    "closedModeNotNow": MessageLookupByLibrary.simpleMessage("Ahora no"),
    "closedModeOff": MessageLookupByLibrary.simpleMessage("Desactivado"),
    "closedModeOnRequest": MessageLookupByLibrary.simpleMessage("A petición"),
    "closedModeOnSince": m32,
    "closedModeOpenBody": MessageLookupByLibrary.simpleMessage(
      "Las apps funcionan y los juegos y redes tienen un límite diario.",
    ),
    "closedModeOpenTitle": MessageLookupByLibrary.simpleMessage(
      "Todo abierto, Fini pone límites",
    ),
    "closedModeOtherApps": MessageLookupByLibrary.simpleMessage("Otras apps"),
    "closedModePerDay": m33,
    "closedModeRecommended": MessageLookupByLibrary.simpleMessage(
      "Recomendado para menores de 12",
    ),
    "closedModeSave": MessageLookupByLibrary.simpleMessage("Guardar"),
    "closedModeSaveFailed": MessageLookupByLibrary.simpleMessage(
      "No se pudo guardar. Revisa internet e inténtalo de nuevo.",
    ),
    "closedModeStartsBody": m34,
    "closedModeStartsTitle": MessageLookupByLibrary.simpleMessage(
      "Empezamos mañana",
    ),
    "closedModeStepOf": m35,
    "closedModeSubtitle": MessageLookupByLibrary.simpleMessage(
      "Lo necesario abierto, lo demás a petición",
    ),
    "closedModeTileAllowed": MessageLookupByLibrary.simpleMessage("permitidas"),
    "closedModeTileNoAnswer": MessageLookupByLibrary.simpleMessage(
      "sin respuesta",
    ),
    "closedModeTileOpen": MessageLookupByLibrary.simpleMessage("abiertas"),
    "closedModeTry": MessageLookupByLibrary.simpleMessage("Probar"),
    "closedModeTurnOff": MessageLookupByLibrary.simpleMessage("Desactivar"),
    "closedModeTurnOffAsk": m36,
    "closedModeUpdateChild": m37,
    "closedModeUsuallyNeeded": MessageLookupByLibrary.simpleMessage(
      "Normalmente necesarias",
    ),
    "closedModeWeekEmpty": MessageLookupByLibrary.simpleMessage(
      "Aún no hay uso. Puedes ordenar las apps luego en Límites.",
    ),
    "closedModeWeekTime": m38,
    "closedModeWeekTitle": m39,
    "closedModeWeekWasLimit": m40,
    "closedModeWeekWasPaused": MessageLookupByLibrary.simpleMessage(
      "Ahora en pausa",
    ),
    "codeCopied": MessageLookupByLibrary.simpleMessage("Código copiado"),
    "codeIsReady": m41,
    "coinCount": m42,
    "coinCountShort": m43,
    "coins": MessageLookupByLibrary.simpleMessage("Monedas"),
    "coinsCount": m44,
    "coinsPaidAfterApproval": MessageLookupByLibrary.simpleMessage(
      "Las monedas se pagan solo cuando apruebas. Las tareas que se repiten vuelven al día siguiente.",
    ),
    "coinsReward": m45,
    "coinsText": MessageLookupByLibrary.simpleMessage("Monedas"),
    "comingSoon": MessageLookupByLibrary.simpleMessage("¡Muy pronto!"),
    "comingSoonSubtitle": MessageLookupByLibrary.simpleMessage(
      "Estamos añadiendo más cosas divertidas. ¡Vuelve más tarde!",
    ),
    "completeDailyQuests": MessageLookupByLibrary.simpleMessage(
      "¡Completa tus misiones diarias para ganar más monedas!",
    ),
    "completed": MessageLookupByLibrary.simpleMessage("Completadas"),
    "continueAction": MessageLookupByLibrary.simpleMessage("Continuar"),
    "copy": MessageLookupByLibrary.simpleMessage("Copiar"),
    "copyCode": MessageLookupByLibrary.simpleMessage("Copiar código"),
    "costsLabel": MessageLookupByLibrary.simpleMessage("Cuesta"),
    "createAnInviteCode": MessageLookupByLibrary.simpleMessage(
      "Crear código de invitación",
    ),
    "createChildButton": MessageLookupByLibrary.simpleMessage("Crear perfil"),
    "createChildInviteCode": MessageLookupByLibrary.simpleMessage(
      "Crear código para hijo",
    ),
    "createChildProfileSubtitle": MessageLookupByLibrary.simpleMessage(
      "Completa los datos para añadir un hijo a tu familia.",
    ),
    "createChildProfileTitle": MessageLookupByLibrary.simpleMessage(
      "Crear perfil de hijo",
    ),
    "createFamilyAction": MessageLookupByLibrary.simpleMessage(
      "Crear una familia",
    ),
    "createFamilySubtitle": MessageLookupByLibrary.simpleMessage(
      "Crea un espacio familiar e invita a otros",
    ),
    "createOrJoinFamily": MessageLookupByLibrary.simpleMessage(
      "Crea una familia o únete con un código de invitación.",
    ),
    "createParentInviteCode": MessageLookupByLibrary.simpleMessage(
      "Crear código para padre o madre",
    ),
    "createTaskAddButton": MessageLookupByLibrary.simpleMessage("Añadir tarea"),
    "createTaskCategoryDailyChore": MessageLookupByLibrary.simpleMessage(
      "Tarea diaria",
    ),
    "createTaskCategoryEducational": MessageLookupByLibrary.simpleMessage(
      "Educativa",
    ),
    "createTaskCategoryHobby": MessageLookupByLibrary.simpleMessage("Hobby"),
    "createTaskCategoryOther": MessageLookupByLibrary.simpleMessage("Otra"),
    "createTaskCategoryTitle": MessageLookupByLibrary.simpleMessage(
      "Categoría",
    ),
    "createTaskNameHint": MessageLookupByLibrary.simpleMessage(
      "p. ej. Ordena tu cuarto",
    ),
    "createTaskNameLabel": MessageLookupByLibrary.simpleMessage(
      "Nombre de la tarea",
    ),
    "createTaskPickEmojiLabel": MessageLookupByLibrary.simpleMessage(
      "Elige un emoji",
    ),
    "createTaskRewardLabel": MessageLookupByLibrary.simpleMessage(
      "Premio (Monedas de Tiempo)",
    ),
    "createTaskSaveButton": MessageLookupByLibrary.simpleMessage("Guardar"),
    "createTaskSheetTitle": MessageLookupByLibrary.simpleMessage("Nueva tarea"),
    "customizeAvatar": MessageLookupByLibrary.simpleMessage(
      "Personalizar avatar",
    ),
    "dailyAllowanceFor": m46,
    "dailyChore": MessageLookupByLibrary.simpleMessage("Tarea diaria"),
    "dailyLimit": MessageLookupByLibrary.simpleMessage("Límite diario"),
    "dailyLimitAppRuleMeaning": MessageLookupByLibrary.simpleMessage(
      "El límite propio de una app puede pararla antes.",
    ),
    "dailyLimitAvailableMeaning": MessageLookupByLibrary.simpleMessage(
      "Teléfono, Mensajes y las apps sin reglas de Safini siguen disponibles.",
    ),
    "dailyLimitSharedMeaning": MessageLookupByLibrary.simpleMessage(
      "Un solo tiempo compartido cubre todas las apps gestionadas por Safini.",
    ),
    "dailyLimitValue": m47,
    "dateToday": MessageLookupByLibrary.simpleMessage("Hoy"),
    "dateTomorrow": MessageLookupByLibrary.simpleMessage("Mañana"),
    "dateYesterday": MessageLookupByLibrary.simpleMessage("Ayer"),
    "dayStreak": MessageLookupByLibrary.simpleMessage("Racha de días"),
    "deleteAccount": MessageLookupByLibrary.simpleMessage("Eliminar cuenta"),
    "deleteAccountConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "¿Eliminar la cuenta?",
    ),
    "deleteAccountFailed": MessageLookupByLibrary.simpleMessage(
      "Tu sesión ya no es válida. Vuelve a iniciar sesión antes de eliminar tu cuenta.",
    ),
    "deleteAccountParentConfirmBody": MessageLookupByLibrary.simpleMessage(
      "Tu cuenta y tus datos personales se eliminarán para siempre. Si eres el único padre o madre, también se eliminarán la familia y toda la actividad de los hijos. No se puede deshacer.",
    ),
    "deleteAccountRetry": MessageLookupByLibrary.simpleMessage(
      "Ahora no se puede eliminar la cuenta. Inténtalo de nuevo.",
    ),
    "deleteTaskBody": MessageLookupByLibrary.simpleMessage(
      "No se puede deshacer.",
    ),
    "deleteTaskButton": MessageLookupByLibrary.simpleMessage("Eliminar"),
    "deleteTaskTitle": MessageLookupByLibrary.simpleMessage(
      "¿Eliminar la tarea?",
    ),
    "deletingAccount": MessageLookupByLibrary.simpleMessage(
      "Eliminando tu cuenta…",
    ),
    "detailsFieldLabel": MessageLookupByLibrary.simpleMessage("Detalles"),
    "detailsSection": MessageLookupByLibrary.simpleMessage("Detalles"),
    "displayNameFallback": MessageLookupByLibrary.simpleMessage("Este adulto"),
    "doHomework": MessageLookupByLibrary.simpleMessage("Hacer los deberes"),
    "doThisNext": MessageLookupByLibrary.simpleMessage("Lo siguiente"),
    "doneAction": MessageLookupByLibrary.simpleMessage("Listo"),
    "doneTaskSheetTitle": MessageLookupByLibrary.simpleMessage("Tarea hecha"),
    "doneToday": MessageLookupByLibrary.simpleMessage("Hecho hoy"),
    "earnMoreCoins": MessageLookupByLibrary.simpleMessage("Gana más monedas"),
    "earnedToday": MessageLookupByLibrary.simpleMessage("Ganado hoy"),
    "edit": MessageLookupByLibrary.simpleMessage("Editar"),
    "editChild": MessageLookupByLibrary.simpleMessage("Editar hijo"),
    "editMyProfile": MessageLookupByLibrary.simpleMessage("Editar mi perfil"),
    "editName": m48,
    "editPrize": MessageLookupByLibrary.simpleMessage("Editar regalo"),
    "editProfile": MessageLookupByLibrary.simpleMessage("Editar perfil"),
    "editProfileSubtitle": MessageLookupByLibrary.simpleMessage(
      "Actualiza los datos de tu hijo.",
    ),
    "editTaskSheetTitle": MessageLookupByLibrary.simpleMessage("Editar tarea"),
    "educational": MessageLookupByLibrary.simpleMessage("Educativa"),
    "emailHint": MessageLookupByLibrary.simpleMessage("tu@ejemplo.com"),
    "emailLabel": MessageLookupByLibrary.simpleMessage("Correo"),
    "emailRequired": MessageLookupByLibrary.simpleMessage(
      "Escribe un correo válido",
    ),
    "emailSignInDescription": MessageLookupByLibrary.simpleMessage(
      "Usa el correo y la contraseña de una cuenta de Safini existente.",
    ),
    "emailSignInTitle": MessageLookupByLibrary.simpleMessage(
      "Entrar con correo",
    ),
    "emptyActiveBody": MessageLookupByLibrary.simpleMessage(
      "Añade una con el botón de abajo.",
    ),
    "emptyDoneBody": MessageLookupByLibrary.simpleMessage(
      "Las tareas aprobadas aparecen aquí.",
    ),
    "emptyNoActiveTasks": MessageLookupByLibrary.simpleMessage(
      "No hay tareas activas",
    ),
    "emptyNothingPaidYet": MessageLookupByLibrary.simpleMessage(
      "Aún no se ha pagado nada",
    ),
    "emptyNothingToReview": MessageLookupByLibrary.simpleMessage(
      "Nada que revisar",
    ),
    "emptyReviewBody": MessageLookupByLibrary.simpleMessage(
      "Los nuevos envíos llegan aquí.",
    ),
    "enforcementActive": MessageLookupByLibrary.simpleMessage(
      "Los límites de apps están activos",
    ),
    "enforcementAttention": MessageLookupByLibrary.simpleMessage(
      "Los límites de apps necesitan atención en el teléfono del niño.",
    ),
    "enforcementNotConfigured": MessageLookupByLibrary.simpleMessage(
      "Configura los límites de apps en el teléfono de tu hijo.",
    ),
    "enforcementOffline": MessageLookupByLibrary.simpleMessage(
      "El dispositivo del niño está sin conexión o dejó de informar. Revisa el teléfono.",
    ),
    "enforcementSignedOut": MessageLookupByLibrary.simpleMessage(
      "Tu hijo cerró sesión en Safini en su teléfono. Los límites están desactivados hasta que vuelva a entrar.",
    ),
    "enforcementUnknown": MessageLookupByLibrary.simpleMessage(
      "No se pudo comprobar la protección. Toca para reintentar.",
    ),
    "english": MessageLookupByLibrary.simpleMessage("Inglés"),
    "equipped": MessageLookupByLibrary.simpleMessage("PUESTO"),
    "everyAppSetUp": MessageLookupByLibrary.simpleMessage(
      "Todas las apps ya están configuradas",
    ),
    "everythingIsWithParent": MessageLookupByLibrary.simpleMessage(
      "Todo está con tu padre o madre",
    ),
    "everythingSent": MessageLookupByLibrary.simpleMessage("Todo enviado"),
    "expiresLabel": m49,
    "expiresTonight": MessageLookupByLibrary.simpleMessage(
      "Úsalo hoy, caduca a medianoche.",
    ),
    "extraAccessory": MessageLookupByLibrary.simpleMessage("Accesorio"),
    "extraBackpack": MessageLookupByLibrary.simpleMessage("Mochila"),
    "extraHair": MessageLookupByLibrary.simpleMessage("Pelo"),
    "extraHead": MessageLookupByLibrary.simpleMessage("Cabeza"),
    "extraOutfit": MessageLookupByLibrary.simpleMessage("Ropa"),
    "extraVehicle": MessageLookupByLibrary.simpleMessage("Vehículo"),
    "extrasFootnote": MessageLookupByLibrary.simpleMessage(
      "Los extras cuestan monedas una sola vez. No cambian tus tareas.",
    ),
    "extrasSection": MessageLookupByLibrary.simpleMessage("Extras"),
    "faceSection": MessageLookupByLibrary.simpleMessage("Cara"),
    "family": MessageLookupByLibrary.simpleMessage("Familia"),
    "familyAdmin": MessageLookupByLibrary.simpleMessage("Admin. de la familia"),
    "familyDecisionSubtitle": MessageLookupByLibrary.simpleMessage(
      "Crea el espacio de tu familia e invita a tus hijos a ganar tiempo de pantalla.",
    ),
    "familyLabel": MessageLookupByLibrary.simpleMessage("Familia"),
    "finiActAlone": MessageLookupByLibrary.simpleMessage("Fini actúa solo"),
    "finiActAloneSub": MessageLookupByLibrary.simpleMessage(
      "Apagado: Fini te pregunta antes de cada paso",
    ),
    "finiActivity": MessageLookupByLibrary.simpleMessage("Actividad"),
    "finiActivityEmpty": MessageLookupByLibrary.simpleMessage(
      "Nada todavía. Lo que haga Fini aparece aquí, con Deshacer.",
    ),
    "finiActivitySub": m50,
    "finiAddGoal": MessageLookupByLibrary.simpleMessage("Añadir objetivo"),
    "finiAddGoalFor": m51,
    "finiAllSet": MessageLookupByLibrary.simpleMessage(
      "¡Todo listo! Gran comienzo.",
    ),
    "finiAllowApp": m52,
    "finiAlwaysAsks": MessageLookupByLibrary.simpleMessage(
      "Siempre te pregunta",
    ),
    "finiAppCantSort": m53,
    "finiAppCategoryEducation": MessageLookupByLibrary.simpleMessage(
      "Aprendizaje",
    ),
    "finiAppCategoryGames": MessageLookupByLibrary.simpleMessage("Juegos"),
    "finiAppCategoryOther": MessageLookupByLibrary.simpleMessage("Sin límite"),
    "finiAppCategoryShortVideo": MessageLookupByLibrary.simpleMessage(
      "Vídeos cortos",
    ),
    "finiAppCategorySocial": MessageLookupByLibrary.simpleMessage("Redes"),
    "finiAppCategoryVideo": MessageLookupByLibrary.simpleMessage("Vídeo"),
    "finiAppSortedBlocked": MessageLookupByLibrary.simpleMessage(
      "Ese tiempo está bloqueado por ahora, así que la app también.",
    ),
    "finiAppSortedShares": m54,
    "finiApprove": MessageLookupByLibrary.simpleMessage("Aprobar"),
    "finiAskApprove": MessageLookupByLibrary.simpleMessage(
      "¿Aprobar esta tarea?",
    ),
    "finiAskCoins": MessageLookupByLibrary.simpleMessage(
      "Monedas por encima del premio de una tarea",
    ),
    "finiAskGeneric": MessageLookupByLibrary.simpleMessage(
      "Fini tiene una sugerencia",
    ),
    "finiAskGrant": m55,
    "finiAskLimit": m56,
    "finiAskRaise": MessageLookupByLibrary.simpleMessage(
      "Subir cualquier límite",
    ),
    "finiAskRaiseLimit": m57,
    "finiAskReason": m58,
    "finiAskReject": MessageLookupByLibrary.simpleMessage("Rechazar una tarea"),
    "finiAskSortApp": m59,
    "finiAskSortedApp": m60,
    "finiAskUnblock": MessageLookupByLibrary.simpleMessage(
      "Desbloquear una app",
    ),
    "finiDayEarlier": MessageLookupByLibrary.simpleMessage("Antes"),
    "finiDayToday": MessageLookupByLibrary.simpleMessage("Hoy"),
    "finiDidAllowApp": m61,
    "finiDidApprove": MessageLookupByLibrary.simpleMessage("Aprobó una tarea"),
    "finiDidBlock": m62,
    "finiDidGoal": MessageLookupByLibrary.simpleMessage("Preparó un objetivo"),
    "finiDidGrant": m63,
    "finiDidLimit": m64,
    "finiDidMessage": m65,
    "finiDidMoveApp": m66,
    "finiDidReject": MessageLookupByLibrary.simpleMessage("Devolvió una tarea"),
    "finiDidSortApp": m67,
    "finiDidTasks": MessageLookupByLibrary.simpleMessage(
      "Sugirió tareas nuevas",
    ),
    "finiDidUnblock": m68,
    "finiDone": MessageLookupByLibrary.simpleMessage("Listo"),
    "finiGive": m69,
    "finiGoalsHeader": MessageLookupByLibrary.simpleMessage("Objetivos"),
    "finiIosNote": MessageLookupByLibrary.simpleMessage(
      "Los límites funcionan; los planes paso a paso necesitan Android por ahora.",
    ),
    "finiIosSoonBody": MessageLookupByLibrary.simpleMessage(
      "Los planes semanales con Fini aún no están en iPhone. Mientras tanto, los límites diarios y las tareas ya funcionan.",
    ),
    "finiIosSoonTitle": MessageLookupByLibrary.simpleMessage(
      "Fini llega pronto al modo niño de iPhone",
    ),
    "finiKeepWithPro": MessageLookupByLibrary.simpleMessage(
      "Continuar con Fini Pro",
    ),
    "finiNeedsProBody": MessageLookupByLibrary.simpleMessage(
      "Tus límites y tareas ya funcionan. Empieza la prueba gratis y Fini baja el plan cada lunes.",
    ),
    "finiNeedsProTitle": MessageLookupByLibrary.simpleMessage(
      "Fini lleva el plan con Safini Pro",
    ),
    "finiNeedsYou": MessageLookupByLibrary.simpleMessage("Te necesita"),
    "finiNeverNames": MessageLookupByLibrary.simpleMessage(
      "Nunca el nombre ni las fotos del niño",
    ),
    "finiNewApp": MessageLookupByLibrary.simpleMessage("App nueva"),
    "finiNextAppLock": MessageLookupByLibrary.simpleMessage(
      "Pon un PIN para que solo tú abras Safini.",
    ),
    "finiNextChild": MessageLookupByLibrary.simpleMessage(
      "Primero añadamos a tu hijo.",
    ),
    "finiNextLimit": MessageLookupByLibrary.simpleMessage(
      "¿Cuánto tiempo de pantalla al día es suficiente?",
    ),
    "finiNextPhone": m70,
    "finiNextPrize": MessageLookupByLibrary.simpleMessage(
      "Añade un regalo por el que valga la pena ahorrar.",
    ),
    "finiNextTask": MessageLookupByLibrary.simpleMessage(
      "Añade una primera tarea. Las tareas dan monedas.",
    ),
    "finiNoChild": MessageLookupByLibrary.simpleMessage(
      "Añade a tu hijo para conocer a Fini.",
    ),
    "finiNotAGame": MessageLookupByLibrary.simpleMessage("No es un juego"),
    "finiNotConnected": m71,
    "finiNotInCategory": m72,
    "finiNotNow": MessageLookupByLibrary.simpleMessage("Ahora no"),
    "finiNotToday": MessageLookupByLibrary.simpleMessage("Hoy no"),
    "finiOnItsOwn": MessageLookupByLibrary.simpleMessage("Por su cuenta"),
    "finiPauseFor": m73,
    "finiPauseNote": MessageLookupByLibrary.simpleMessage(
      "Pausar mantiene todas las reglas como están.",
    ),
    "finiPausedBody": MessageLookupByLibrary.simpleMessage(
      "La prueba gratis terminó. Todos los límites siguen como están.",
    ),
    "finiPausedTitle": MessageLookupByLibrary.simpleMessage(
      "Fini está descansando. Tus reglas siguen funcionando.",
    ),
    "finiPickGoal": MessageLookupByLibrary.simpleMessage("Elige un objetivo"),
    "finiPromise": MessageLookupByLibrary.simpleMessage(
      "Nunca aflojo un límite sin tu permiso.",
    ),
    "finiReportOverline": MessageLookupByLibrary.simpleMessage(
      "Informe del domingo",
    ),
    "finiReportTitle": m74,
    "finiResultAccepted": MessageLookupByLibrary.simpleMessage(
      "Dijiste que sí",
    ),
    "finiResultDismissed": MessageLookupByLibrary.simpleMessage(
      "Dijiste que no",
    ),
    "finiResultRefused": MessageLookupByLibrary.simpleMessage(
      "No permitido, no se ejecutó",
    ),
    "finiResultUndone": MessageLookupByLibrary.simpleMessage("Deshecho"),
    "finiResumeFor": m75,
    "finiRuleLower": MessageLookupByLibrary.simpleMessage(
      "Bajar el límite poco a poco",
    ),
    "finiRuleLowerSub": MessageLookupByLibrary.simpleMessage(
      "Cada lunes, como en el plan",
    ),
    "finiRulePhoto": MessageLookupByLibrary.simpleMessage(
      "Revisar fotos de tareas",
    ),
    "finiRulePhotoSub": MessageLookupByLibrary.simpleMessage(
      "Aprueba una foto clara; si no, te pregunta",
    ),
    "finiRuleSort": MessageLookupByLibrary.simpleMessage("Ordenar apps nuevas"),
    "finiRuleSortSub": MessageLookupByLibrary.simpleMessage(
      "Un juego nuevo entra en el límite de juegos",
    ),
    "finiRuleTime": MessageLookupByLibrary.simpleMessage("Dar tiempo extra"),
    "finiRuleTimeSub": m76,
    "finiRuleUsage": MessageLookupByLibrary.simpleMessage(
      "Revisar tareas hechas en apps",
    ),
    "finiRuleUsageSub": MessageLookupByLibrary.simpleMessage(
      "10 minutos en Duolingo y las monedas llegan solas",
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
      "Prueba Safini Pro gratis",
    ),
    "finiUndo": MessageLookupByLibrary.simpleMessage("Deshacer"),
    "finiUsageProof": m85,
    "finiWhatItCanDo": MessageLookupByLibrary.simpleMessage(
      "Qué puede hacer Fini",
    ),
    "finiWhatItLookedAt": MessageLookupByLibrary.simpleMessage("Qué revisó"),
    "finiWhyAdmin": MessageLookupByLibrary.simpleMessage(
      "Para que Safini siga activo. Tu padre o madre se entera si se desactiva.",
    ),
    "finiWhyAutostart": MessageLookupByLibrary.simpleMessage(
      "Tu teléfono cierra apps solo. El inicio automático deja que Safini vuelva.",
    ),
    "finiWhyBackgroundLocation": MessageLookupByLibrary.simpleMessage(
      "Safini usa la ubicación en segundo plano, incluso cerrado o sin usarse, para que tu madre o padre siempre vea dónde estás.",
    ),
    "finiWhyBattery": MessageLookupByLibrary.simpleMessage(
      "Tu teléfono duerme las apps. Sin esto, los límites dejan de funcionar.",
    ),
    "finiWhyLocation": MessageLookupByLibrary.simpleMessage(
      "Safini recoge la ubicación de este teléfono y la comparte con tu madre o padre. Así ven dónde estás, incluso cuando Safini está cerrado o no se usa.",
    ),
    "finiWhyLocationOn": MessageLookupByLibrary.simpleMessage(
      "La ubicación está desactivada en este teléfono y no pueden ver dónde estás.",
    ),
    "finiWhyOverlay": MessageLookupByLibrary.simpleMessage(
      "Así puedo pausar una app cuando se acaba el tiempo.",
    ),
    "finiWhyUsage": MessageLookupByLibrary.simpleMessage(
      "Así veo qué app está abierta y puedo contar el tiempo.",
    ),
    "footerText": MessageLookupByLibrary.simpleMessage(
      "Tiempo de pantalla seguro para niños listos",
    ),
    "free": MessageLookupByLibrary.simpleMessage("GRATIS"),
    "freeLimitApps": MessageLookupByLibrary.simpleMessage(
      "El plan gratuito limita cinco apps por hijo. Con Safini Pro puedes limitar todas.",
    ),
    "freeLimitChildren": MessageLookupByLibrary.simpleMessage(
      "El plan gratuito incluye un hijo. Con Safini Pro puedes añadir a todos tus hijos.",
    ),
    "freeLimitParents": MessageLookupByLibrary.simpleMessage(
      "El plan gratuito incluye un adulto. Con Safini Pro otro adulto puede unirse a tu familia.",
    ),
    "freeLimitPlaces": MessageLookupByLibrary.simpleMessage(
      "El plan gratuito tiene un lugar por hijo. Con Safini Pro puedes añadir hasta 10.",
    ),
    "freeLimitSeePro": MessageLookupByLibrary.simpleMessage("Ver Safini Pro"),
    "freeLimitTasks": MessageLookupByLibrary.simpleMessage(
      "El plan gratuito repite cinco tareas por hijo. Con Safini Pro todas pueden repetirse.",
    ),
    "freeLimitTitle": MessageLookupByLibrary.simpleMessage(
      "Es el límite del plan gratuito",
    ),
    "freeLimitWeb": MessageLookupByLibrary.simpleMessage(
      "Los planes se gestionan en tu cuenta de Safini.",
    ),
    "french": MessageLookupByLibrary.simpleMessage("Francés"),
    "fri": MessageLookupByLibrary.simpleMessage("VIE"),
    "friends": MessageLookupByLibrary.simpleMessage("Amigos"),
    "friendsAdd": MessageLookupByLibrary.simpleMessage("Añadir amigo"),
    "friendsAddHint": MessageLookupByLibrary.simpleMessage(
      "Escribe su ID de Safini de 6 dígitos.",
    ),
    "friendsAddTitle": MessageLookupByLibrary.simpleMessage("Añadir amigo"),
    "friendsAlready": MessageLookupByLibrary.simpleMessage("Ya sois amigos."),
    "friendsCopied": MessageLookupByLibrary.simpleMessage("ID copiado"),
    "friendsCopy": MessageLookupByLibrary.simpleMessage("Copiar"),
    "friendsEmptyBody": MessageLookupByLibrary.simpleMessage(
      "Pide a un amigo su ID de Safini y añádelo aquí.",
    ),
    "friendsEmptyTitle": MessageLookupByLibrary.simpleMessage(
      "Aún no tienes amigos",
    ),
    "friendsError": MessageLookupByLibrary.simpleMessage(
      "No se pudieron cargar los amigos. Desliza para reintentar.",
    ),
    "friendsInvalid": MessageLookupByLibrary.simpleMessage(
      "Escribe los 6 dígitos.",
    ),
    "friendsNotFound": MessageLookupByLibrary.simpleMessage(
      "Nadie tiene ese ID.",
    ),
    "friendsPrizes": m86,
    "friendsRemove": MessageLookupByLibrary.simpleMessage("Quitar"),
    "friendsRemoveBody": MessageLookupByLibrary.simpleMessage(
      "Puedes volver a añadirlo con su ID.",
    ),
    "friendsRemoveTitle": m87,
    "friendsRowSubtitle": MessageLookupByLibrary.simpleMessage(
      "Mira cómo les va a tus amigos",
    ),
    "friendsSortLevel": MessageLookupByLibrary.simpleMessage("Por nivel"),
    "friendsSortRecent": MessageLookupByLibrary.simpleMessage("Recientes"),
    "friendsTasksToday": m88,
    "friendsYourId": MessageLookupByLibrary.simpleMessage("Tu ID de Safini"),
    "friendsYourIdHint": MessageLookupByLibrary.simpleMessage(
      "Un amigo lo escribe para añadirte.",
    ),
    "friendsYourself": MessageLookupByLibrary.simpleMessage(
      "Ese es tu propio ID.",
    ),
    "genderBoy": MessageLookupByLibrary.simpleMessage("Niño"),
    "genderGirl": MessageLookupByLibrary.simpleMessage("Niña"),
    "genderOptional": MessageLookupByLibrary.simpleMessage("Género (opcional)"),
    "genericErrorRetry": MessageLookupByLibrary.simpleMessage(
      "Algo salió mal. Inténtalo de nuevo.",
    ),
    "german": MessageLookupByLibrary.simpleMessage("Alemán"),
    "gettingStartedCount": m89,
    "gettingStartedHide": MessageLookupByLibrary.simpleMessage("Ocultar"),
    "gettingStartedTitle": MessageLookupByLibrary.simpleMessage(
      "Primeros pasos",
    ),
    "giftApplied": MessageLookupByLibrary.simpleMessage(
      "Safini Pro activado. ¡Disfrútalo!",
    ),
    "giftBody": m90,
    "giftNoThanks": MessageLookupByLibrary.simpleMessage("No, gracias"),
    "giftRemind": MessageLookupByLibrary.simpleMessage(
      "Te avisamos 2 días antes de que termine",
    ),
    "giftRowAll": MessageLookupByLibrary.simpleMessage(
      "Todos los hijos, todas las apps",
    ),
    "giftRowAllSub": MessageLookupByLibrary.simpleMessage(
      "Sin límites del plan gratis mientras pruebas",
    ),
    "giftRowFree": MessageLookupByLibrary.simpleMessage("Nada que pagar"),
    "giftRowFreeSub": MessageLookupByLibrary.simpleMessage(
      "Sin tarjeta. Simplemente termina, no se renueva",
    ),
    "giftRowPlan": MessageLookupByLibrary.simpleMessage(
      "Fini lleva el plan semanal",
    ),
    "giftRowPlanSub": MessageLookupByLibrary.simpleMessage(
      "Tareas, premios y tiempo de pantalla, listos para ti",
    ),
    "giftTake": m91,
    "giftTitle": MessageLookupByLibrary.simpleMessage(
      "Espera, tenemos un regalo",
    ),
    "goToMyFamily": MessageLookupByLibrary.simpleMessage("Ir a mi familia"),
    "goToTasks": MessageLookupByLibrary.simpleMessage("Ir a tareas"),
    "goalADayTogether": MessageLookupByLibrary.simpleMessage(
      "al día, todas juntas",
    ),
    "goalAdded": MessageLookupByLibrary.simpleMessage("Añadido"),
    "goalBedtime": MessageLookupByLibrary.simpleMessage("Hora de dormir"),
    "goalDinner": MessageLookupByLibrary.simpleMessage("Cena sin pantallas"),
    "goalFrom": MessageLookupByLibrary.simpleMessage("Desde"),
    "goalGames": MessageLookupByLibrary.simpleMessage("Menos juegos"),
    "goalGamesSub": MessageLookupByLibrary.simpleMessage(
      "Roblox, Minecraft, Brawl Stars…",
    ),
    "goalHomework": MessageLookupByLibrary.simpleMessage("Deberes primero"),
    "goalHomeworkDetail": MessageLookupByLibrary.simpleMessage(
      "Los juegos siguen cerrados hasta que se apruebe una tarea de estudio.",
    ),
    "goalHomeworkSub": MessageLookupByLibrary.simpleMessage(
      "Los juegos se abren al terminarlos",
    ),
    "goalJumpNote": MessageLookupByLibrary.simpleMessage(
      "Se salta el resto de pasos. Espera algo de resistencia los primeros días.",
    ),
    "goalJumpNow": m92,
    "goalLearning": MessageLookupByLibrary.simpleMessage(
      "Apps educativas libres",
    ),
    "goalLearningDetail": MessageLookupByLibrary.simpleMessage(
      "Las apps educativas nunca cuentan para un límite.",
    ),
    "goalLearningSub": MessageLookupByLibrary.simpleMessage(
      "Duolingo nunca cuenta",
    ),
    "goalMinutesADay": m93,
    "goalNoMoreThan": MessageLookupByLibrary.simpleMessage("No más de"),
    "goalPlanAtTarget": m94,
    "goalPlanIphone": m95,
    "goalPlanNow": m96,
    "goalPlanStepping": m97,
    "goalPlanText": m98,
    "goalPlanWaitingPhone": m99,
    "goalPlanWatching": MessageLookupByLibrary.simpleMessage(
      "Primero observaré 3 días de uso y luego planearé los pasos.",
    ),
    "goalPlanWatchingDays": m100,
    "goalPoolNote": MessageLookupByLibrary.simpleMessage(
      "Fini añade apps a este objetivo a medida que las conoce.",
    ),
    "goalRemove": MessageLookupByLibrary.simpleMessage("Quitar objetivo"),
    "goalRemoveNote": MessageLookupByLibrary.simpleMessage(
      "Los límites que ya puso se quedan como están.",
    ),
    "goalSchool": MessageLookupByLibrary.simpleMessage("Horario escolar"),
    "goalScreensOff": m101,
    "goalScrolling": MessageLookupByLibrary.simpleMessage("Menos scroll"),
    "goalScrollingSub": MessageLookupByLibrary.simpleMessage(
      "TikTok, Shorts, Reels",
    ),
    "goalThePlan": MessageLookupByLibrary.simpleMessage("El plan"),
    "goalUntil": MessageLookupByLibrary.simpleMessage("Hasta"),
    "goalVideo": MessageLookupByLibrary.simpleMessage("Menos vídeo"),
    "goalVideoSub": MessageLookupByLibrary.simpleMessage(
      "YouTube, sin Shorts · pronto",
    ),
    "goalWeekN": m102,
    "goalWeekNow": MessageLookupByLibrary.simpleMessage("ahora"),
    "goalWeekendExtra": MessageLookupByLibrary.simpleMessage(
      "Extra el fin de semana",
    ),
    "goalWeekendExtraSub": MessageLookupByLibrary.simpleMessage(
      "+30 min sábado y domingo",
    ),
    "goalWindow": m103,
    "goalWindowDays": MessageLookupByLibrary.simpleMessage("Días"),
    "goodAfternoon": MessageLookupByLibrary.simpleMessage("Buenas tardes"),
    "goodEvening": MessageLookupByLibrary.simpleMessage("Buenas tardes"),
    "goodMorning": MessageLookupByLibrary.simpleMessage("Buenos días"),
    "goodNight": MessageLookupByLibrary.simpleMessage("Buenas noches"),
    "googleClientIdMissing": MessageLookupByLibrary.simpleMessage(
      "Falta el Google Web Client ID. Define GOOGLE_WEB_CLIENT_ID (cliente web OAuth de Google Cloud).",
    ),
    "gotIt": MessageLookupByLibrary.simpleMessage("Entendido"),
    "holdToMarkDone": MessageLookupByLibrary.simpleMessage(
      "Mantén pulsado para marcarla",
    ),
    "home": MessageLookupByLibrary.simpleMessage("Inicio"),
    "howDailyLimitWorks": MessageLookupByLibrary.simpleMessage(
      "Cómo funciona el límite diario",
    ),
    "iconSection": MessageLookupByLibrary.simpleMessage("Icono"),
    "imAKid": MessageLookupByLibrary.simpleMessage("¡Soy niño o niña!"),
    "imAParent": MessageLookupByLibrary.simpleMessage("Soy madre o padre"),
    "inTheFamilySince": MessageLookupByLibrary.simpleMessage(
      "En la familia desde",
    ),
    "indonesian": MessageLookupByLibrary.simpleMessage("Indonesio"),
    "installedAppsAddBody": MessageLookupByLibrary.simpleMessage(
      "Añádela a los límites de este teléfono. Luego puedes ajustar el límite diario.",
    ),
    "installedAppsAddTitle": m104,
    "installedAppsAlwaysAllowed": MessageLookupByLibrary.simpleMessage(
      "Siempre permitida",
    ),
    "installedAppsAlwaysAllowedInfo": MessageLookupByLibrary.simpleMessage(
      "Teléfono, Mensajes y Ajustes siempre están permitidos para que tu hijo pueda contactarte.",
    ),
    "installedAppsBlockCompletely": MessageLookupByLibrary.simpleMessage(
      "Bloquear del todo",
    ),
    "installedAppsBlockedSnack": m105,
    "installedAppsCount": m106,
    "installedAppsEmptyBody": m107,
    "installedAppsEmptyTitle": MessageLookupByLibrary.simpleMessage(
      "Aún no hay apps sincronizadas",
    ),
    "installedAppsIosBody": m108,
    "installedAppsIosTitle": MessageLookupByLibrary.simpleMessage(
      "Las apps de iPhone no aparecen aquí",
    ),
    "installedAppsLastSynced": m109,
    "installedAppsLimited": MessageLookupByLibrary.simpleMessage("Limitada"),
    "installedAppsNoMatch": MessageLookupByLibrary.simpleMessage(
      "Ninguna app coincide con tu búsqueda.",
    ),
    "installedAppsNotControllable": MessageLookupByLibrary.simpleMessage(
      "Safini aún no puede limitar esta app.",
    ),
    "installedAppsSearchHint": MessageLookupByLibrary.simpleMessage(
      "Buscar apps instaladas",
    ),
    "installedAppsSetLimit": MessageLookupByLibrary.simpleMessage(
      "Fijar límite diario",
    ),
    "installedAppsSubtitle": m110,
    "installedAppsTapHint": MessageLookupByLibrary.simpleMessage(
      "Toca una app que conozcas para ponerle límite o bloquearla.",
    ),
    "installedAppsTitle": MessageLookupByLibrary.simpleMessage(
      "Apps instaladas",
    ),
    "interviewBadNumber": MessageLookupByLibrary.simpleMessage(
      "Escribe tu número con el código de país, por ejemplo +34 612 345 678.",
    ),
    "interviewBodyFree": MessageLookupByLibrary.simpleMessage(
      "Comparte tu experiencia con Safini en una llamada de 5 minutos. Deja tu WhatsApp y te contactaremos. Como agradecimiento, recibes 1 mes de Safini Pro gratis.",
    ),
    "interviewBodyPro": MessageLookupByLibrary.simpleMessage(
      "Comparte tu experiencia con Safini en una llamada de 5 minutos. Deja tu WhatsApp y te contactaremos. Como agradecimiento, añadimos 1 mes a tu Safini Pro.",
    ),
    "interviewHi": m111,
    "interviewHiNoName": MessageLookupByLibrary.simpleMessage("¡Hola!"),
    "interviewNotNow": MessageLookupByLibrary.simpleMessage("Ahora no"),
    "interviewSend": MessageLookupByLibrary.simpleMessage("Enviar"),
    "interviewThanksBody": MessageLookupByLibrary.simpleMessage(
      "Pronto te escribiremos por WhatsApp. Tu mes de Pro llega justo después de la llamada.",
    ),
    "interviewThanksTitle": MessageLookupByLibrary.simpleMessage("¡Gracias!"),
    "introAge": MessageLookupByLibrary.simpleMessage("Edad"),
    "introBadgeBold": MessageLookupByLibrary.simpleMessage("Firme"),
    "introBadgeGentle": MessageLookupByLibrary.simpleMessage("Suave"),
    "introBadgeRecommended": MessageLookupByLibrary.simpleMessage(
      "Recomendado",
    ),
    "introBuildMyPlan": MessageLookupByLibrary.simpleMessage("Crear mi plan"),
    "introBuildPlanFor": MessageLookupByLibrary.simpleMessage("Crear el plan"),
    "introBuilding": MessageLookupByLibrary.simpleMessage(
      "Fini está creando el plan",
    ),
    "introByDate": m112,
    "introEarnHow": MessageLookupByLibrary.simpleMessage(
      "Las tareas dan monedas y las monedas compran minutos.",
    ),
    "introEarnRule": MessageLookupByLibrary.simpleMessage(
      "Hasta 30 minutos al día",
    ),
    "introEarnTitle": MessageLookupByLibrary.simpleMessage("Gana tiempo extra"),
    "introEnterAsChild": MessageLookupByLibrary.simpleMessage(
      "Entrar como niño",
    ),
    "introFiniHello": MessageLookupByLibrary.simpleMessage(
      "Hola, soy Fini. Tres preguntas rápidas y armo un plan a la medida de tu familia.",
    ),
    "introFourToSix": MessageLookupByLibrary.simpleMessage("De 4 a 6 horas"),
    "introFromTomorrow": MessageLookupByLibrary.simpleMessage("desde mañana"),
    "introFunAppsBy": m113,
    "introFunAppsNow": MessageLookupByLibrary.simpleMessage(
      "Apps de ocio desde mañana",
    ),
    "introGoalCount": m114,
    "introGoalsSub": m115,
    "introGoodNews": MessageLookupByLibrary.simpleMessage("LA BUENA NOTICIA"),
    "introGoodNewsBody": m116,
    "introGuessNote": m117,
    "introHaveAccount": MessageLookupByLibrary.simpleMessage("Ya tengo cuenta"),
    "introHonest": MessageLookupByLibrary.simpleMessage(
      "Seamos sinceros un momento",
    ),
    "introHowDailyBody": m118,
    "introHowDailyTitle": m119,
    "introHowDailyWhen": MessageLookupByLibrary.simpleMessage("CADA DÍA"),
    "introHowMondayBody": MessageLookupByLibrary.simpleMessage(
      "Los límites bajan un poco cada semana. Recibes un breve informe cada domingo.",
    ),
    "introHowMondayTitle": MessageLookupByLibrary.simpleMessage(
      "Fini da un pasito",
    ),
    "introHowMondayWhen": MessageLookupByLibrary.simpleMessage("CADA LUNES"),
    "introHowSub": MessageLookupByLibrary.simpleMessage(
      "Lo configuras una vez. Después lleva un minuto al día.",
    ),
    "introHowTitle": MessageLookupByLibrary.simpleMessage(
      "Cómo funciona el plan",
    ),
    "introHowTodayBody": m120,
    "introHowTodayTitle": m121,
    "introHowTodayWhen": MessageLookupByLibrary.simpleMessage(
      "HOY · 2 MINUTOS",
    ),
    "introImAChild": MessageLookupByLibrary.simpleMessage("Soy niño o niña"),
    "introImParent": MessageLookupByLibrary.simpleMessage("Soy padre o madre"),
    "introInCharge": MessageLookupByLibrary.simpleMessage(
      "Siempre mandas tú. Cambia un límite o da tiempo extra con un toque.",
    ),
    "introIphoneBetaBadge": MessageLookupByLibrary.simpleMessage("Beta"),
    "introIphoneBetaBody": MessageLookupByLibrary.simpleMessage(
      "Las tareas y los límites de apps ya funcionan en iPhone, así que puedes probar Safini ya. Puede que falten algunas funciones por ahora.",
    ),
    "introIphoneBetaPro": MessageLookupByLibrary.simpleMessage(
      "Safini Pro para iPhone llega pronto.",
    ),
    "introIphoneBetaStayTuned": MessageLookupByLibrary.simpleMessage(
      "Atento: te avisaremos cuando esté listo.",
    ),
    "introIphoneBetaTitle": MessageLookupByLibrary.simpleMessage(
      "El modo niño en iPhone está en beta",
    ),
    "introKidPhoneBody": MessageLookupByLibrary.simpleMessage(
      "Configuraremos el modo niño para ese teléfono.",
    ),
    "introKidPhoneNotYours": MessageLookupByLibrary.simpleMessage(
      "Elige el teléfono de tu hijo, no el tuyo",
    ),
    "introKidPhoneTitle": m122,
    "introKidPhoneTitleNoName": MessageLookupByLibrary.simpleMessage(
      "¿Qué teléfono usa tu hijo?",
    ),
    "introMakePlan": MessageLookupByLibrary.simpleMessage(
      "Hacer un plan para mi hijo",
    ),
    "introNeverCount": MessageLookupByLibrary.simpleMessage(
      "Llamadas, mensajes, mapas y apps educativas como Duolingo nunca cuentan.",
    ),
    "introNow": MessageLookupByLibrary.simpleMessage("Ahora"),
    "introOverSix": MessageLookupByLibrary.simpleMessage("Más de 6 horas"),
    "introPaceBody": m123,
    "introPaceGentle": MessageLookupByLibrary.simpleMessage("Suave"),
    "introPaceGentleSub": m124,
    "introPaceNow": MessageLookupByLibrary.simpleMessage("Ya mismo"),
    "introPaceNowSub": MessageLookupByLibrary.simpleMessage(
      "Desde mañana. La primera semana puede ser movida",
    ),
    "introPaceSteady": MessageLookupByLibrary.simpleMessage("Constante"),
    "introPaceSteadySub": m125,
    "introPaceTitle": MessageLookupByLibrary.simpleMessage(
      "¿A qué ritmo debe ir Fini?",
    ),
    "introPainHint": MessageLookupByLibrary.simpleMessage(
      "Elige todo lo que encaje",
    ),
    "introPainSub": MessageLookupByLibrary.simpleMessage(
      "Elige todo lo que aplique. Cada uno se convierte en un objetivo que lleva Fini.",
    ),
    "introPainTitle": MessageLookupByLibrary.simpleMessage(
      "¿Qué es lo más difícil ahora?",
    ),
    "introPlanCardTitle": m126,
    "introPlanHeadline": m127,
    "introPlanHeadlineNow": m128,
    "introPlanReady": MessageLookupByLibrary.simpleMessage(
      "El plan está listo",
    ),
    "introPlanSub": MessageLookupByLibrary.simpleMessage(
      "Un pasito cada lunes. Esto es lo que hace cada objetivo.",
    ),
    "introPlanSummary": m129,
    "introPreviewCoins": MessageLookupByLibrary.simpleMessage("+15 monedas"),
    "introPreviewHomework": MessageLookupByLibrary.simpleMessage(
      "Deberes hechos ✓",
    ),
    "introPreviewToday": m130,
    "introPreviewUsed": MessageLookupByLibrary.simpleMessage(
      "1 h 15 min de 2 h usados",
    ),
    "introReaches": m131,
    "introRowAge": m132,
    "introRowAgeNote": MessageLookupByLibrary.simpleMessage("cargados"),
    "introRowAnswers": MessageLookupByLibrary.simpleMessage(
      "Leyendo tus respuestas",
    ),
    "introRowSort": MessageLookupByLibrary.simpleMessage(
      "Clasificando apps por objetivo",
    ),
    "introRowSteps": m133,
    "introSaveBody": MessageLookupByLibrary.simpleMessage(
      "Creamos tu familia a partir de él, así no rellenas nada dos veces.",
    ),
    "introSavePlan": MessageLookupByLibrary.simpleMessage("Guardar el plan"),
    "introSaveTitle": MessageLookupByLibrary.simpleMessage(
      "Guarda el plan en tu cuenta",
    ),
    "introScreenTimeBody": m134,
    "introScreenTimeHint": MessageLookupByLibrary.simpleMessage(
      "Puedes calcularlo a ojo. Fini verá el dato real después.",
    ),
    "introScreenTimeTitle": m135,
    "introSeePlan": MessageLookupByLibrary.simpleMessage("Ver el plan"),
    "introSetGoals": m136,
    "introSettingUp": MessageLookupByLibrary.simpleMessage(
      "Configurando el plan…",
    ),
    "introSetupFailed": MessageLookupByLibrary.simpleMessage(
      "El plan está guardado en este teléfono. Revisa la conexión e inténtalo de nuevo.",
    ),
    "introStepOf": m137,
    "introTruthLead": m138,
    "introTruthMath": m139,
    "introTruthTail": MessageLookupByLibrary.simpleMessage(
      "frente a pantallas, día y noche, antes de cumplir 18.",
    ),
    "introTwoToFour": MessageLookupByLibrary.simpleMessage("De 2 a 4 horas"),
    "introUnderTwo": MessageLookupByLibrary.simpleMessage("Menos de 2 horas"),
    "introWeekCount": m140,
    "introWelcomeBody": MessageLookupByLibrary.simpleMessage(
      "Los niños se ganan su tiempo de pantalla con tareas reales. Tú pones las reglas una vez y Fini las aplica cada día.",
    ),
    "introWelcomeTitle": MessageLookupByLibrary.simpleMessage(
      "Tiempo de pantalla sin peleas.",
    ),
    "introWhoTitle": MessageLookupByLibrary.simpleMessage(
      "¿Para quién es el plan?",
    ),
    "introWhoUsesPhone": MessageLookupByLibrary.simpleMessage(
      "¿Quién usará este teléfono?",
    ),
    "introWindowHow": MessageLookupByLibrary.simpleMessage(
      "Las llamadas y mensajes con la familia siguen funcionando.",
    ),
    "introYears": m141,
    "inviteAParent": MessageLookupByLibrary.simpleMessage(
      "Invitar a un adulto",
    ),
    "inviteAParentBody": MessageLookupByLibrary.simpleMessage(
      "Instala Safini, inicia sesión y escribe este código.",
    ),
    "inviteAlreadyChild": MessageLookupByLibrary.simpleMessage(
      "Este teléfono ya está conectado como teléfono de un niño.",
    ),
    "inviteAlreadyParent": MessageLookupByLibrary.simpleMessage(
      "Esta cuenta ya está en una familia y no puede unirse a otra.",
    ),
    "inviteChildBody": MessageLookupByLibrary.simpleMessage(
      "Será el teléfono de un niño o una niña. Un padre o una madre le pondrá límites de tiempo de pantalla y tareas.",
    ),
    "inviteChildOrRefresh": MessageLookupByLibrary.simpleMessage(
      "Invita a un hijo o actualiza tras vincular a un familiar.",
    ),
    "inviteChildTitle": MessageLookupByLibrary.simpleMessage(
      "¿Conectar este teléfono a tu familia?",
    ),
    "inviteCodeCaption": MessageLookupByLibrary.simpleMessage(
      "Código de invitación",
    ),
    "inviteCodeCopied": MessageLookupByLibrary.simpleMessage("Código copiado"),
    "inviteCodeValid": MessageLookupByLibrary.simpleMessage(
      "Código de invitación · válido 24 horas",
    ),
    "inviteConnectAction": MessageLookupByLibrary.simpleMessage(
      "Conectar este teléfono",
    ),
    "inviteExpired": MessageLookupByLibrary.simpleMessage(
      "Esta invitación caducó o ya se usó. Pide una nueva.",
    ),
    "inviteFailed": MessageLookupByLibrary.simpleMessage(
      "No se pudo usar la invitación ahora. Inténtalo de nuevo en un momento.",
    ),
    "inviteFamilyFull": MessageLookupByLibrary.simpleMessage(
      "Esta familia necesita Safini Pro para añadir otro padre o madre. Avisa a quien te invitó.",
    ),
    "inviteJoinAction": MessageLookupByLibrary.simpleMessage(
      "Unirme a la familia",
    ),
    "inviteNotNow": MessageLookupByLibrary.simpleMessage("Ahora no"),
    "inviteParentBody": MessageLookupByLibrary.simpleMessage(
      "Verás a los niños, sus tareas y su tiempo de pantalla, y podrás cambiar las reglas.",
    ),
    "inviteParentOnChildLink": MessageLookupByLibrary.simpleMessage(
      "Esta cuenta es de un padre o una madre. Abre el enlace en el teléfono del niño.",
    ),
    "inviteParentTitle": MessageLookupByLibrary.simpleMessage(
      "¿Unirte a esta familia como padre o madre?",
    ),
    "inviteSignInAction": MessageLookupByLibrary.simpleMessage(
      "Iniciar sesión para continuar",
    ),
    "invited": MessageLookupByLibrary.simpleMessage("Invitado"),
    "iosAppCatalogBody": m142,
    "iosAppCatalogNoMatch": MessageLookupByLibrary.simpleMessage(
      "Ninguna app coincide con tu búsqueda.",
    ),
    "iosAppCatalogSearchHint": MessageLookupByLibrary.simpleMessage(
      "Buscar en el catálogo",
    ),
    "iosInventoryAllow": MessageLookupByLibrary.simpleMessage(
      "Compartir apps instaladas",
    ),
    "iosInventoryCached": MessageLookupByLibrary.simpleMessage(
      "Es la última lista sincronizada. Abre Safini en el iPhone del niño para actualizar el acceso.",
    ),
    "iosInventoryEmpty": MessageLookupByLibrary.simpleMessage(
      "Este iPhone no informó de apps instaladas.",
    ),
    "iosInventoryNotInstalled": MessageLookupByLibrary.simpleMessage(
      "No instalada en este iPhone",
    ),
    "iosInventoryPermission": MessageLookupByLibrary.simpleMessage(
      "Permite el acceso a datos de apps para compartir la lista con tu padre o madre.",
    ),
    "iosInventoryPrivacy": MessageLookupByLibrary.simpleMessage(
      "Con tu permiso, Safini comparte los nombres e identificadores de las apps con tu padre o madre. Los informes de uso se quedan en este iPhone.",
    ),
    "iosInventorySetup": MessageLookupByLibrary.simpleMessage(
      "Configura el envío de apps instaladas en el iPhone del niño para ver la lista completa. El catálogo de abajo no indica qué apps están instaladas.",
    ),
    "iosInventoryTitle": MessageLookupByLibrary.simpleMessage(
      "Apps instaladas",
    ),
    "iosInventoryUnavailable": MessageLookupByLibrary.simpleMessage(
      "Compartir apps instaladas requiere iOS 26.4 o posterior. Está disponible en la UE con una Cuenta de Apple de la región UE.",
    ),
    "iosScreenTimeAllow": MessageLookupByLibrary.simpleMessage(
      "Permitir Tiempo de uso",
    ),
    "iosScreenTimeChoose": MessageLookupByLibrary.simpleMessage(
      "Para cada regla, elige su app en el selector de Apple. Selecciona exactamente una app, no una categoría. Para cambiar un vínculo guardado, revoca el acceso de Safini a Tiempo de uso en Ajustes y vuelve a autorizar.",
    ),
    "iosScreenTimeDone": MessageLookupByLibrary.simpleMessage("Listo"),
    "iosScreenTimeErrorCanceled": MessageLookupByLibrary.simpleMessage(
      "Se canceló el acceso a Tiempo de uso.",
    ),
    "iosScreenTimeErrorGeneric": MessageLookupByLibrary.simpleMessage(
      "No se pudo conceder el acceso a Tiempo de uso. Inténtalo de nuevo.",
    ),
    "iosScreenTimeErrorInvalidAccount": MessageLookupByLibrary.simpleMessage(
      "Esta Cuenta de Apple no puede dar acceso a Tiempo de uso. Revisa la Cuenta de Apple y los ajustes de Tiempo de uso e inténtalo de nuevo.",
    ),
    "iosScreenTimeErrorNetwork": MessageLookupByLibrary.simpleMessage(
      "No se pudo contactar con Apple para confirmar el acceso. Revisa la conexión e inténtalo de nuevo.",
    ),
    "iosScreenTimeErrorRestricted": MessageLookupByLibrary.simpleMessage(
      "Tiempo de uso está restringido en este dispositivo. Un adulto o un perfil de gestión lo desactivó.",
    ),
    "iosScreenTimeErrorSelection": MessageLookupByLibrary.simpleMessage(
      "Elige exactamente una app que no esté ya vinculada. No marques categorías ni sitios web.",
    ),
    "iosScreenTimeErrorUnavailable": MessageLookupByLibrary.simpleMessage(
      "Tiempo de uso no está disponible. Actívalo en Ajustes e inténtalo de nuevo.",
    ),
    "iosScreenTimeFamily": MessageLookupByLibrary.simpleMessage(
      "Permite Tiempo de uso en este iPhone o iPad y confirma el aviso de autorización de Apple. No hace falta En familia. Quien usa el dispositivo puede revocar el acceso o eliminar Safini.",
    ),
    "iosScreenTimeLinked": MessageLookupByLibrary.simpleMessage(
      "Vinculada en este dispositivo",
    ),
    "iosScreenTimeLocalUsage": MessageLookupByLibrary.simpleMessage(
      "Consulta el uso real en Tiempo de uso, en el dispositivo del niño.",
    ),
    "iosScreenTimeLocalUsageShort": MessageLookupByLibrary.simpleMessage(
      "Uso en el dispositivo del niño",
    ),
    "iosScreenTimeNoRules": MessageLookupByLibrary.simpleMessage(
      "Tu padre o madre puede añadir reglas en Límites.",
    ),
    "iosScreenTimeNotSetUp": MessageLookupByLibrary.simpleMessage(
      "Tiempo de uso no está configurado en el iPhone de tu hijo, así que los límites no funcionan. Abre Safini allí y permite Tiempo de uso.",
    ),
    "iosScreenTimeOff": MessageLookupByLibrary.simpleMessage(
      "La configuración necesita atención",
    ),
    "iosScreenTimeOn": MessageLookupByLibrary.simpleMessage(
      "Supervisión configurada",
    ),
    "iosScreenTimeParent": MessageLookupByLibrary.simpleMessage(
      "Tiempo de uso de iOS · último estado",
    ),
    "iosScreenTimePrivacy": MessageLookupByLibrary.simpleMessage(
      "Los informes de uso se quedan en este dispositivo. Safini sincroniza reglas y estado de protección, no tu historial de uso.",
    ),
    "iosScreenTimeReport": MessageLookupByLibrary.simpleMessage(
      "Ver informe de actividad",
    ),
    "iosScreenTimeRetry": MessageLookupByLibrary.simpleMessage(
      "No se pudo actualizar Tiempo de uso. Revisa la conexión y los permisos e inténtalo de nuevo. Los límites guardados siguen activos.",
    ),
    "iosScreenTimeSelect": MessageLookupByLibrary.simpleMessage(
      "Elegir la app",
    ),
    "iosScreenTimeSetup": MessageLookupByLibrary.simpleMessage(
      "Configurar Tiempo de uso",
    ),
    "iosScreenTimeSync": MessageLookupByLibrary.simpleMessage(
      "Sincronizar reglas y estado",
    ),
    "iosScreenTimeSyncHint": MessageLookupByLibrary.simpleMessage(
      "Abre Safini en este dispositivo para recibir reglas nuevas. Los límites guardados siguen activos con Safini cerrado. Los minutos ganados caducan a la medianoche de la familia; los límites aplican a este dispositivo.",
    ),
    "iosScreenTimeWeek": MessageLookupByLibrary.simpleMessage("7 días"),
    "iosSetAppLimits": MessageLookupByLibrary.simpleMessage(
      "Poner límites de apps",
    ),
    "iosUsageSharingBody": MessageLookupByLibrary.simpleMessage(
      "Tus padres ven aproximadamente cuánto usas las apps con límite. Puedes desactivarlo cuando quieras y lo compartido se borra.",
    ),
    "iosUsageSharingTitle": MessageLookupByLibrary.simpleMessage(
      "Compartir mi tiempo en apps con mis padres",
    ),
    "iosUsageSoonBody": MessageLookupByLibrary.simpleMessage(
      "Los límites diarios de apps ya funcionan en iPhone, así que puedes ponerlos ya.",
    ),
    "iosUsageSoonTitle": MessageLookupByLibrary.simpleMessage(
      "Los informes de uso en iPhone llegan pronto",
    ),
    "joinFamilyAction": MessageLookupByLibrary.simpleMessage(
      "Unirme con código",
    ),
    "joinFamilySubtitle": MessageLookupByLibrary.simpleMessage(
      "Usa un código de invitación del otro adulto",
    ),
    "kazakh": MessageLookupByLibrary.simpleMessage("Kazajo"),
    "keepHolding": MessageLookupByLibrary.simpleMessage("Sigue pulsando…"),
    "kidAppBlocked": MessageLookupByLibrary.simpleMessage("Bloqueada"),
    "kidAppBlockedBody": MessageLookupByLibrary.simpleMessage(
      "Tu padre o madre desactivó esta app",
    ),
    "kidAppTimesUp": MessageLookupByLibrary.simpleMessage("Se acabó el tiempo"),
    "kidAskAppsUp": m143,
    "kidAskButton": m144,
    "kidAskDeclined": MessageLookupByLibrary.simpleMessage(
      "Hoy no. Tu tiempo vuelve mañana.",
    ),
    "kidAskGrantedBy": m145,
    "kidAskGrantedFini": m146,
    "kidAskOnceADay": MessageLookupByLibrary.simpleMessage(
      "Puedes pedirlo una vez al día.",
    ),
    "kidAskPending": MessageLookupByLibrary.simpleMessage(
      "¡Pedido! Te responderán pronto.",
    ),
    "kidAskPlanGames": m147,
    "kidAskPlanOther": m148,
    "kidAskPlanScrolling": m149,
    "kidAskTitleGames": MessageLookupByLibrary.simpleMessage(
      "¿Quieres más tiempo de juego?",
    ),
    "kidAskTitleOther": MessageLookupByLibrary.simpleMessage(
      "¿Quieres más tiempo?",
    ),
    "kidAskTitleScrolling": MessageLookupByLibrary.simpleMessage(
      "¿Quieres más tiempo de scroll?",
    ),
    "kidBonusFromCoins": m150,
    "kidBudgetShared": MessageLookupByLibrary.simpleMessage(
      "Compartido entre las apps que gestiona tu padre o madre",
    ),
    "kidGetMoreInStore": MessageLookupByLibrary.simpleMessage(
      "Consigue más tiempo en la Tienda",
    ),
    "kidHasLeftToday": m151,
    "kidHelloGo": MessageLookupByLibrary.simpleMessage("¡Vamos!"),
    "kidHelloParent": MessageLookupByLibrary.simpleMessage(
      "Tu padre o madre puede ver qué apps usas",
    ),
    "kidHelloSpend": MessageLookupByLibrary.simpleMessage(
      "Gasta monedas en pantalla y regalos",
    ),
    "kidHelloTasks": MessageLookupByLibrary.simpleMessage(
      "Haz tareas, gana monedas",
    ),
    "kidHelloTitle": MessageLookupByLibrary.simpleMessage("¡Hola! Soy Fini."),
    "kidScreenTimeBackAt": m152,
    "kidScreenTimeDaily": m153,
    "kidScreenTimeLeft": m154,
    "kidScreenTimeUp": MessageLookupByLibrary.simpleMessage(
      "Hoy no queda tiempo libre",
    ),
    "kidSetupAlmost": MessageLookupByLibrary.simpleMessage("¡Casi listo!"),
    "kidSetupAutostartDone": MessageLookupByLibrary.simpleMessage(
      "Listo, está activado",
    ),
    "kidSetupBadge": MessageLookupByLibrary.simpleMessage("Teléfono del niño"),
    "kidSetupBatteryLink": MessageLookupByLibrary.simpleMessage(
      "¿Safini se cierra solo?",
    ),
    "kidSetupGo": MessageLookupByLibrary.simpleMessage("Llévame allí"),
    "kidSetupHintAdmin": MessageLookupByLibrary.simpleMessage(
      "Desliza hacia abajo y toca Activar.",
    ),
    "kidSetupHintAutostart": MessageLookupByLibrary.simpleMessage(
      "Busca Safini, activa el inicio automático y vuelve aquí.",
    ),
    "kidSetupHintBackgroundLocation": MessageLookupByLibrary.simpleMessage(
      "Abre Ubicación y elige “Permitir todo el tiempo”.",
    ),
    "kidSetupHintBattery": MessageLookupByLibrary.simpleMessage(
      "Toca Permitir.",
    ),
    "kidSetupHintList": MessageLookupByLibrary.simpleMessage(
      "Busca Safini en la lista y actívalo.",
    ),
    "kidSetupHintLocation": MessageLookupByLibrary.simpleMessage(
      "Toca Permitir cuando el teléfono lo pida.",
    ),
    "kidSetupHintLocationOn": MessageLookupByLibrary.simpleMessage(
      "Activa Ubicación en Ajustes.",
    ),
    "kidSetupSkip": MessageLookupByLibrary.simpleMessage("Omitir por ahora"),
    "kidSetupStepOf": m155,
    "kidSubtitle": MessageLookupByLibrary.simpleMessage("Gana monedas y juega"),
    "kidUsedToday": m156,
    "kidWindowBedtime": m157,
    "kidWindowDinner": m158,
    "kidWindowSchool": m159,
    "kidWindowSub": MessageLookupByLibrary.simpleMessage(
      "Las apps descansan hasta entonces. El teléfono y los mensajes funcionan.",
    ),
    "kidsApps": m160,
    "kidsEarnTimeCoins": MessageLookupByLibrary.simpleMessage(
      "Los niños ganan Monedas de Tiempo para desbloquear minutos extra en estas apps.",
    ),
    "kyrgyz": MessageLookupByLibrary.simpleMessage("Kirguís"),
    "laneActive": MessageLookupByLibrary.simpleMessage("Activas"),
    "laneDone": MessageLookupByLibrary.simpleMessage("Hechas"),
    "laneToReview": MessageLookupByLibrary.simpleMessage("Por revisar"),
    "lastSevenDays": MessageLookupByLibrary.simpleMessage("Últimos 7 días"),
    "lessons": MessageLookupByLibrary.simpleMessage("Lecciones"),
    "lessonsChangeText": MessageLookupByLibrary.simpleMessage("+1 hoy"),
    "levelHero": m161,
    "levelShort": MessageLookupByLibrary.simpleMessage("Nivel"),
    "levelValue": m162,
    "limitCounted": MessageLookupByLibrary.simpleMessage(
      "Cuenta para el límite",
    ),
    "limitThisApp": MessageLookupByLibrary.simpleMessage("Limitar esta app"),
    "limitsAutostartStep": MessageLookupByLibrary.simpleMessage(
      "Activa el inicio automático",
    ),
    "limitsBackgroundLocationStep": MessageLookupByLibrary.simpleMessage(
      "Ubicación siempre",
    ),
    "limitsBattery": MessageLookupByLibrary.simpleMessage("Ajustes de batería"),
    "limitsBatteryHint": MessageLookupByLibrary.simpleMessage(
      "En Samsung, permite batería sin restricciones. En Xiaomi, activa también el inicio automático. No pongas Safini en listas de apps en reposo.",
    ),
    "limitsBatteryStep": MessageLookupByLibrary.simpleMessage(
      "Mantén Safini activo",
    ),
    "limitsDeviceAdmin": MessageLookupByLibrary.simpleMessage(
      "Evitar desinstalación",
    ),
    "limitsDeviceAdminHint": MessageLookupByLibrary.simpleMessage(
      "Evita que se borren los límites; se avisa al adulto si se desactiva.",
    ),
    "limitsFootnote": MessageLookupByLibrary.simpleMessage(
      "Cuando se acaba el límite diario, la app deja de abrirse y aparece la pantalla de Safini.",
    ),
    "limitsLocationOnStep": MessageLookupByLibrary.simpleMessage(
      "Activa la ubicación",
    ),
    "limitsLocationStep": MessageLookupByLibrary.simpleMessage(
      "Compartir ubicación",
    ),
    "limitsNotYetEnforced": MessageLookupByLibrary.simpleMessage(
      "El bloqueo empieza cuando Safini esté configurado en el teléfono de tu hijo.",
    ),
    "limitsOverlayAccess": MessageLookupByLibrary.simpleMessage(
      "Mostrar sobre otras apps",
    ),
    "limitsPools": MessageLookupByLibrary.simpleMessage("Presupuestos de Fini"),
    "limitsRetry": MessageLookupByLibrary.simpleMessage("Comprobar y conectar"),
    "limitsSetupError": MessageLookupByLibrary.simpleMessage(
      "No se pudieron conectar los límites. Revisa la conexión e inténtalo de nuevo.",
    ),
    "limitsSubtitle": m163,
    "limitsUsageAccess": MessageLookupByLibrary.simpleMessage(
      "Acceso a datos de uso",
    ),
    "lockedLabel": MessageLookupByLibrary.simpleMessage("Bloqueado"),
    "loginBack": MessageLookupByLibrary.simpleMessage("Atrás"),
    "loginSubtitle": MessageLookupByLibrary.simpleMessage(
      "Inicia sesión para continuar",
    ),
    "loginTitle": MessageLookupByLibrary.simpleMessage("Iniciar sesión"),
    "loginWithApple": MessageLookupByLibrary.simpleMessage(
      "Continuar con Apple",
    ),
    "loginWithEmail": MessageLookupByLibrary.simpleMessage("Entrar con correo"),
    "loginWithGoogle": MessageLookupByLibrary.simpleMessage(
      "Continuar con Google",
    ),
    "logout": MessageLookupByLibrary.simpleMessage("Cerrar sesión"),
    "logoutConfirmBody": MessageLookupByLibrary.simpleMessage(
      "¿Seguro que quieres cerrar sesión?",
    ),
    "logoutConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "¿Cerrar sesión?",
    ),
    "lookCloser": MessageLookupByLibrary.simpleMessage("Ver de cerca"),
    "manageAll": MessageLookupByLibrary.simpleMessage("Gestionar todo"),
    "manualBlockHint": MessageLookupByLibrary.simpleMessage(
      "Pausa esta app, incluido el tiempo comprado.",
    ),
    "mapAddPlace": MessageLookupByLibrary.simpleMessage("Añadir un lugar"),
    "mapAddZoneTitle": MessageLookupByLibrary.simpleMessage("Nuevo lugar"),
    "mapHereSince": m164,
    "mapLoadFailed": MessageLookupByLibrary.simpleMessage(
      "No se pudo cargar el mapa. Revisa la conexión.",
    ),
    "mapMyLocation": MessageLookupByLibrary.simpleMessage("Mi ubicación"),
    "mapMyLocationDenied": MessageLookupByLibrary.simpleMessage(
      "Permite la ubicación a Safini para ver dónde estás.",
    ),
    "mapMyLocationOff": MessageLookupByLibrary.simpleMessage(
      "Activa la ubicación del teléfono para ver dónde estás.",
    ),
    "mapMyLocationUnknown": MessageLookupByLibrary.simpleMessage(
      "No se pudo encontrar dónde estás. Inténtalo en un minuto.",
    ),
    "mapNoPhone": m165,
    "mapNoPoints": MessageLookupByLibrary.simpleMessage(
      "Aún no hay lugares para este día.",
    ),
    "mapOffline": m166,
    "mapPlaceHere": MessageLookupByLibrary.simpleMessage("Elegir este lugar"),
    "mapPlaceMove": MessageLookupByLibrary.simpleMessage(
      "Mueve el mapa hasta que el marcador esté en el lugar correcto.",
    ),
    "mapSaveFailed": MessageLookupByLibrary.simpleMessage(
      "No se pudo guardar. Revisa la conexión e inténtalo de nuevo.",
    ),
    "mapSharing": MessageLookupByLibrary.simpleMessage("Compartir ubicación"),
    "mapSharingOff": m167,
    "mapTitle": MessageLookupByLibrary.simpleMessage("Mapa"),
    "mapToday": MessageLookupByLibrary.simpleMessage("Hoy"),
    "mapTurnedOff": m168,
    "mapUnavailable": MessageLookupByLibrary.simpleMessage(
      "El mapa no está disponible en esta versión de Safini.",
    ),
    "mapWaiting": m169,
    "mapZoneDelete": MessageLookupByLibrary.simpleMessage("Eliminar lugar"),
    "mapZoneDeleteAsk": m170,
    "mapZoneName": MessageLookupByLibrary.simpleMessage("Nombre"),
    "mapZoneNameHint": MessageLookupByLibrary.simpleMessage("Casa, Escuela…"),
    "mapZoneRadius": m171,
    "mapZones": MessageLookupByLibrary.simpleMessage("Zonas seguras"),
    "mapZonesFull": MessageLookupByLibrary.simpleMessage(
      "Puedes añadir hasta 10 lugares.",
    ),
    "mapZonesHint": m172,
    "markGiven": MessageLookupByLibrary.simpleMessage("Entregado"),
    "markItDone": MessageLookupByLibrary.simpleMessage("Marcar como hecha"),
    "micPermissionDenied": MessageLookupByLibrary.simpleMessage(
      "El micrófono está desactivado. Actívalo en Ajustes para grabar una instrucción.",
    ),
    "minuteCount": m173,
    "minutes": MessageLookupByLibrary.simpleMessage("Minutos"),
    "minutesLeftShort": m174,
    "minutesLeftToday": m175,
    "minutesPerPurchase": MessageLookupByLibrary.simpleMessage(
      "Minutos por compra",
    ),
    "minutesRemainingLong": m176,
    "mon": MessageLookupByLibrary.simpleMessage("LUN"),
    "monitor": MessageLookupByLibrary.simpleMessage("Supervisar"),
    "moreCoinsNeeded": m177,
    "mostOfItIn": m178,
    "myAvatar": MessageLookupByLibrary.simpleMessage("Mi avatar"),
    "myFamily": MessageLookupByLibrary.simpleMessage("Mi familia"),
    "myProfile": MessageLookupByLibrary.simpleMessage("Mi perfil"),
    "myQuests": MessageLookupByLibrary.simpleMessage("Mis misiones"),
    "myUsageToday": MessageLookupByLibrary.simpleMessage("Mi uso de hoy"),
    "nDayStreak": m179,
    "name": MessageLookupByLibrary.simpleMessage("Nombre"),
    "nameHintExample": MessageLookupByLibrary.simpleMessage("Mateo"),
    "nameYourFamily": MessageLookupByLibrary.simpleMessage(
      "Ponle un nombre que toda la familia reconozca. Podrás invitar a otros cuando exista.",
    ),
    "navBack": MessageLookupByLibrary.simpleMessage("Atrás"),
    "needsPhotoProof": MessageLookupByLibrary.simpleMessage("Requiere foto"),
    "needsYourReview": MessageLookupByLibrary.simpleMessage(
      "Pendiente de revisar",
    ),
    "networkError": MessageLookupByLibrary.simpleMessage(
      "Error de red. Revisa tu conexión.",
    ),
    "newBtn": MessageLookupByLibrary.simpleMessage("Nueva"),
    "newCustomTask": MessageLookupByLibrary.simpleMessage("Nueva tarea propia"),
    "newSubmissionsLandHere": MessageLookupByLibrary.simpleMessage(
      "Los nuevos envíos llegan aquí.",
    ),
    "newTask": MessageLookupByLibrary.simpleMessage("Nueva tarea"),
    "nicknameLabel": MessageLookupByLibrary.simpleMessage("Apodo"),
    "nicknameRequired": MessageLookupByLibrary.simpleMessage(
      "El apodo es obligatorio.",
    ),
    "nicknameTooLong": MessageLookupByLibrary.simpleMessage(
      "El apodo puede tener 80 caracteres como máximo.",
    ),
    "noChildYetBody": MessageLookupByLibrary.simpleMessage(
      "Añade un hijo y su día aparecerá aquí.",
    ),
    "noChildrenFoundYet": MessageLookupByLibrary.simpleMessage(
      "Aún no hay hijos",
    ),
    "noChildrenYet": MessageLookupByLibrary.simpleMessage("Aún no hay hijos"),
    "noChildrenYetBody": MessageLookupByLibrary.simpleMessage(
      "Añade uno y recibirá un código de vinculación.",
    ),
    "noCodeAskParent": MessageLookupByLibrary.simpleMessage(
      "¿Sin código? Pide a tu padre o madre que abra Safini y luego Mi familia.",
    ),
    "noCodeAskThem": MessageLookupByLibrary.simpleMessage(
      "¿Sin código? Pídele que abra Safini y luego Mi familia.",
    ),
    "noCosmeticsYet": MessageLookupByLibrary.simpleMessage(
      "Aún no hay objetos",
    ),
    "noDailyLimit": MessageLookupByLibrary.simpleMessage("Sin límite diario"),
    "noFamilySetupYet": MessageLookupByLibrary.simpleMessage(
      "Aún no hay familia",
    ),
    "noFreeTime": MessageLookupByLibrary.simpleMessage("Sin tiempo libre"),
    "noLimitLabel": MessageLookupByLibrary.simpleMessage("Sin límite"),
    "noLimitsSet": MessageLookupByLibrary.simpleMessage("Sin límites"),
    "noOverallDailyBudget": MessageLookupByLibrary.simpleMessage("Desactivado"),
    "noPrizesYet": MessageLookupByLibrary.simpleMessage(
      "Aún no hay regalos. Pide un deseo y tu padre o madre puede añadirlo.",
    ),
    "noQuestsInCategory": MessageLookupByLibrary.simpleMessage(
      "No hay misiones en esta categoría",
    ),
    "noScreenTimeCap": MessageLookupByLibrary.simpleMessage("Sin tope general"),
    "noTasksYet": MessageLookupByLibrary.simpleMessage(
      "Aún no hay tareas para este día.",
    ),
    "notEnoughCoins": MessageLookupByLibrary.simpleMessage(
      "¡No tienes suficientes monedas!",
    ),
    "notPairedYet": MessageLookupByLibrary.simpleMessage("Aún no vinculado"),
    "notRecorded": MessageLookupByLibrary.simpleMessage("Sin registrar"),
    "notSet": MessageLookupByLibrary.simpleMessage("Sin definir"),
    "notThisTime": MessageLookupByLibrary.simpleMessage("Esta vez no"),
    "notUsedLastSevenDays": MessageLookupByLibrary.simpleMessage(
      "Sin uso en los últimos 7 días",
    ),
    "notYet": MessageLookupByLibrary.simpleMessage("Todavía no"),
    "noteForParent": MessageLookupByLibrary.simpleMessage("Nota"),
    "noteFromParent": MessageLookupByLibrary.simpleMessage(
      "Nota de tu padre o madre",
    ),
    "nothingForToday": MessageLookupByLibrary.simpleMessage("Nada para hoy"),
    "nothingForTodayBody": MessageLookupByLibrary.simpleMessage(
      "Aún no hay tareas. Disfruta el día.",
    ),
    "nothingHereYet": MessageLookupByLibrary.simpleMessage("Aún no hay nada"),
    "nothingInStore": MessageLookupByLibrary.simpleMessage(
      "Aún no hay nada en la tienda.",
    ),
    "nothingLeft": MessageLookupByLibrary.simpleMessage("No queda nada"),
    "nothingSentWithTask": MessageLookupByLibrary.simpleMessage(
      "No se envió nada con esta tarea",
    ),
    "notificationsEmpty": MessageLookupByLibrary.simpleMessage(
      "Aún no hay nada. Todo lo que Safini te envíe aparecerá aquí.",
    ),
    "notificationsOffBody": MessageLookupByLibrary.simpleMessage(
      "Actívalas en los ajustes del teléfono para recibir estas alertas.",
    ),
    "notificationsOffTitle": MessageLookupByLibrary.simpleMessage(
      "Las notificaciones de Safini están desactivadas",
    ),
    "notificationsReadAll": MessageLookupByLibrary.simpleMessage(
      "Marcar todo como leído",
    ),
    "notificationsTitle": MessageLookupByLibrary.simpleMessage(
      "Notificaciones",
    ),
    "obADayAtMost": MessageLookupByLibrary.simpleMessage("al día, como máximo"),
    "obAge16Plus": MessageLookupByLibrary.simpleMessage("16+"),
    "obAndroid": MessageLookupByLibrary.simpleMessage("Android"),
    "obAnyStudyTask": MessageLookupByLibrary.simpleMessage(
      "Cualquier tarea de estudio que apruebes",
    ),
    "obChangeLimits": MessageLookupByLibrary.simpleMessage(
      "Cambiar los límites",
    ),
    "obChildName": MessageLookupByLibrary.simpleMessage("Nombre del niño"),
    "obGoalsSub": MessageLookupByLibrary.simpleMessage(
      "Elige todos los que quieras.",
    ),
    "obGoalsTitle": m180,
    "obHiWho": MessageLookupByLibrary.simpleMessage(
      "¡Hola, soy Fini! ¿A quién ayudamos?",
    ),
    "obHomeworkGate": MessageLookupByLibrary.simpleMessage(
      "Los juegos se abren tras esta tarea",
    ),
    "obInCharge": MessageLookupByLibrary.simpleMessage(
      "Tú mandas. Nunca aflojo un límite ni desbloqueo una app sin preguntarte.",
    ),
    "obIphone": MessageLookupByLibrary.simpleMessage("iPhone"),
    "obPlanHomeworkBody": MessageLookupByLibrary.simpleMessage(
      "Los juegos siguen cerrados hasta que apruebes una tarea de estudio.",
    ),
    "obPlanHomeworkTitle": MessageLookupByLibrary.simpleMessage(
      "Cada día: deberes primero",
    ),
    "obPlanMondayBody": MessageLookupByLibrary.simpleMessage(
      "Más o menos un cuarto menos cada semana, hasta que cada límite llegue a lo que pusiste.",
    ),
    "obPlanMondayTitle": MessageLookupByLibrary.simpleMessage(
      "Cada lunes: un pasito",
    ),
    "obPlanNightBody": m181,
    "obPlanNightTitle": MessageLookupByLibrary.simpleMessage(
      "Cada noche: pantallas apagadas",
    ),
    "obPlanTitle": MessageLookupByLibrary.simpleMessage(
      "Este es mi plan. Sin cortes bruscos, así hay menos peleas.",
    ),
    "obPlanWatchBody": m182,
    "obPlanWatchTitle": MessageLookupByLibrary.simpleMessage(
      "Primeros 3 días: observo",
    ),
    "obScreensOff": MessageLookupByLibrary.simpleMessage("Pantallas apagadas"),
    "obSkip": MessageLookupByLibrary.simpleMessage("Saltar"),
    "obSoundsGood": MessageLookupByLibrary.simpleMessage("Me parece bien"),
    "obStartTrial": MessageLookupByLibrary.simpleMessage(
      "Empezar 7 días gratis",
    ),
    "obSuggested": m183,
    "obTheirPhone": MessageLookupByLibrary.simpleMessage("Su teléfono"),
    "obTrialDay": m184,
    "obTrialDay12Body": MessageLookupByLibrary.simpleMessage(
      "Te avisamos antes de que acabe la prueba",
    ),
    "obTrialDay14Body": MessageLookupByLibrary.simpleMessage(
      "Sigue con Safini Pro. Si no, Fini se pausa y tus reglas siguen como están.",
    ),
    "obTrialLead": MessageLookupByLibrary.simpleMessage("Te regalamos"),
    "obTrialSub": MessageLookupByLibrary.simpleMessage(
      "Sin tarjeta. Fini lleva el plan, tú solo echas un vistazo.",
    ),
    "obTrialTitle": MessageLookupByLibrary.simpleMessage(
      "7 días de Fini gratis",
    ),
    "obTrialTodayBody": MessageLookupByLibrary.simpleMessage(
      "Todas las funciones de Fini, para cada hijo",
    ),
    "obTuneSub": m185,
    "obTuneTitle": MessageLookupByLibrary.simpleMessage(
      "Pon los límites que quieras",
    ),
    "ofTotal": m186,
    "offMeansAlwaysAllowed": MessageLookupByLibrary.simpleMessage(
      "Desactivado: siempre permitida",
    ),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "on": MessageLookupByLibrary.simpleMessage("ACTIVO"),
    "openOneFromList": MessageLookupByLibrary.simpleMessage(
      "Abre una de la lista para cambiar su límite.",
    ),
    "outfitsAndItems": MessageLookupByLibrary.simpleMessage("Ropa y objetos"),
    "overallDailyBudget": MessageLookupByLibrary.simpleMessage(
      "Presupuesto diario total",
    ),
    "paceGentle": MessageLookupByLibrary.simpleMessage("Suave"),
    "paceNow": MessageLookupByLibrary.simpleMessage("Ya mismo"),
    "paceSteady": MessageLookupByLibrary.simpleMessage("Constante"),
    "paidCoinsTo": m187,
    "paidOutNice": MessageLookupByLibrary.simpleMessage("Pagada. ¡Bien hecho!"),
    "pairOrTypeCode": MessageLookupByLibrary.simpleMessage(
      "o escribe el código",
    ),
    "pairScanWithCamera": MessageLookupByLibrary.simpleMessage(
      "Abre la cámara del teléfono de tu hijo y apunta al código",
    ),
    "pairStepAllow": MessageLookupByLibrary.simpleMessage(
      "Permite el acceso al tiempo de pantalla cuando se pida",
    ),
    "pairStepInstall": m188,
    "pairStepTap": MessageLookupByLibrary.simpleMessage(
      "Toca \"Soy niño o niña\" y escribe el código",
    ),
    "paired": MessageLookupByLibrary.simpleMessage("Vinculado"),
    "pairingCodeCaption": MessageLookupByLibrary.simpleMessage(
      "Código de vinculación",
    ),
    "pairingShareText": m189,
    "parentAccount": MessageLookupByLibrary.simpleMessage(
      "CUENTA DE PADRE O MADRE",
    ),
    "parentHomeScreen": MessageLookupByLibrary.simpleMessage(
      "Inicio para padres",
    ),
    "parentInviteCodeTitle": MessageLookupByLibrary.simpleMessage(
      "Código para padre o madre",
    ),
    "parentInviteShareText": m190,
    "parentName": MessageLookupByLibrary.simpleMessage(
      "Padre o madre en Safini",
    ),
    "parentReviewsNext": MessageLookupByLibrary.simpleMessage(
      "Ahora las revisa tu padre o madre. Después llegan las monedas.",
    ),
    "parentSubtitle": MessageLookupByLibrary.simpleMessage(
      "Supervisa y premia",
    ),
    "parentVoiceInstruction": MessageLookupByLibrary.simpleMessage(
      "Audio de tu padre o madre",
    ),
    "parents": MessageLookupByLibrary.simpleMessage("Padres"),
    "parentsNote": MessageLookupByLibrary.simpleMessage("Nota del adulto"),
    "passwordHint": MessageLookupByLibrary.simpleMessage(
      "Escribe la contraseña",
    ),
    "passwordLabel": MessageLookupByLibrary.simpleMessage("Contraseña"),
    "passwordRequired": MessageLookupByLibrary.simpleMessage(
      "Escribe tu contraseña",
    ),
    "pause120": MessageLookupByLibrary.simpleMessage("2 horas"),
    "pause30": MessageLookupByLibrary.simpleMessage("30 minutos"),
    "pause60": MessageLookupByLibrary.simpleMessage("1 hora"),
    "pauseEnd": MessageLookupByLibrary.simpleMessage("Terminar la pausa"),
    "pauseOnBody": m191,
    "pauseSheetBody": MessageLookupByLibrary.simpleMessage(
      "Todas las apps se cierran al momento. Llamadas y mensajes siguen funcionando.",
    ),
    "pauseSheetTitle": m192,
    "pauseShort": MessageLookupByLibrary.simpleMessage("Pausar"),
    "pauseUntil": m193,
    "pauseVoice": MessageLookupByLibrary.simpleMessage("Pausar"),
    "pendingApproval": MessageLookupByLibrary.simpleMessage(
      "Pendiente de aprobar",
    ),
    "percentToNextLevel": m194,
    "phoneConnectedBody": MessageLookupByLibrary.simpleMessage(
      "Las tareas y los límites ya le llegan.",
    ),
    "phoneConnectedTitle": m195,
    "photoProofAsked": MessageLookupByLibrary.simpleMessage(
      "Se pidió una foto como prueba",
    ),
    "photoRequired": MessageLookupByLibrary.simpleMessage(
      "Esta tarea necesita una foto.",
    ),
    "photoUploadFailed": MessageLookupByLibrary.simpleMessage(
      "No se pudo subir la foto. Inténtalo de nuevo.",
    ),
    "pickAtLeastOneDay": MessageLookupByLibrary.simpleMessage(
      "Elige al menos un día.",
    ),
    "pillCheck": MessageLookupByLibrary.simpleMessage("Revisar"),
    "pillPaid": MessageLookupByLibrary.simpleMessage("Pagada"),
    "pillWaiting": MessageLookupByLibrary.simpleMessage("En espera"),
    "placesCardAction": MessageLookupByLibrary.simpleMessage(
      "Marcar el colegio",
    ),
    "placesCardBody": m196,
    "placesCardTitle": m197,
    "planAccountTitle": MessageLookupByLibrary.simpleMessage("Plan y cuenta"),
    "planLineAtTarget": m198,
    "planLineEase": m199,
    "planLineJump": m200,
    "planLineJumped": m201,
    "planLineStart": m202,
    "planLineStep": m203,
    "playVoice": MessageLookupByLibrary.simpleMessage("Reproducir"),
    "poolUsedOf": m204,
    "poolUsedUp": m205,
    "portuguese": MessageLookupByLibrary.simpleMessage("Portugués"),
    "priceLabel": MessageLookupByLibrary.simpleMessage("Precio"),
    "privacyPolicy": MessageLookupByLibrary.simpleMessage(
      "Política de privacidad",
    ),
    "privacyPolicyOpenFailed": MessageLookupByLibrary.simpleMessage(
      "No se pudo abrir la Política de privacidad.",
    ),
    "privacyPolicySubtitle": MessageLookupByLibrary.simpleMessage(
      "Cómo trata Safini los datos de la familia",
    ),
    "prizeAskReviewBody": m206,
    "prizeAskReviewTitle": m207,
    "prizeAsked": MessageLookupByLibrary.simpleMessage(
      "¡Pedido! Tu padre o madre lo verá.",
    ),
    "prizeBlurb": MessageLookupByLibrary.simpleMessage(
      "Tu padre o madre te lo da. Mientras, tus monedas quedan reservadas.",
    ),
    "prizeHoldExplainer": m208,
    "prizeIdeaBackpack": MessageLookupByLibrary.simpleMessage(
      "Una mochila nueva",
    ),
    "prizeIdeaBike": MessageLookupByLibrary.simpleMessage("Una bici nueva"),
    "prizeIdeaBook": MessageLookupByLibrary.simpleMessage("Un libro nuevo"),
    "prizeIdeaCinema": MessageLookupByLibrary.simpleMessage("Ir al cine"),
    "prizeIdeaIceCream": MessageLookupByLibrary.simpleMessage("Helado"),
    "prizeIdeaLego": MessageLookupByLibrary.simpleMessage("Set de Lego"),
    "prizeIdeaNewToy": MessageLookupByLibrary.simpleMessage("Un juguete nuevo"),
    "prizeIdeaPet": MessageLookupByLibrary.simpleMessage("Una mascota"),
    "prizeIdeaPizzaNight": MessageLookupByLibrary.simpleMessage(
      "Noche de pizza",
    ),
    "prizeIdeaVideoGame": MessageLookupByLibrary.simpleMessage(
      "Un videojuego nuevo",
    ),
    "prizeIdeasTitle": MessageLookupByLibrary.simpleMessage("Ideas"),
    "prizeLabel": MessageLookupByLibrary.simpleMessage("Regalo"),
    "prizeNameHint": MessageLookupByLibrary.simpleMessage("Helado"),
    "prizeNameLabel": MessageLookupByLibrary.simpleMessage("Nombre"),
    "prizeNoteHint": MessageLookupByLibrary.simpleMessage(
      "Solo los fines de semana",
    ),
    "prizeNoteLabel": MessageLookupByLibrary.simpleMessage("Nota"),
    "prizePriceLabel": MessageLookupByLibrary.simpleMessage("Precio"),
    "prizeWaiting": MessageLookupByLibrary.simpleMessage("En espera"),
    "prizeWaitingBody": MessageLookupByLibrary.simpleMessage(
      "Tu padre o madre lo verá. Tus monedas quedan reservadas hasta que responda.",
    ),
    "prizeWaitingForYou": m209,
    "prizesBody": m210,
    "prizesFootnote": MessageLookupByLibrary.simpleMessage(
      "Regalos de verdad de tu padre o madre. Ahorra, pídelo y te lo dan.",
    ),
    "prizesFor": m211,
    "prizesTab": MessageLookupByLibrary.simpleMessage("Regalos"),
    "proActivating": MessageLookupByLibrary.simpleMessage(
      "Pago recibido. Pro se activa en un minuto.",
    ),
    "proActiveTitle": MessageLookupByLibrary.simpleMessage(
      "Tu familia tiene Safini Pro",
    ),
    "proActiveUntil": m212,
    "proBuyOnWeb": MessageLookupByLibrary.simpleMessage("Gestionar cuenta"),
    "proFailed": MessageLookupByLibrary.simpleMessage(
      "La compra no se completó. Inténtalo de nuevo.",
    ),
    "proFeatureApps": MessageLookupByLibrary.simpleMessage(
      "Límites en todas las apps, no solo en cinco",
    ),
    "proFeatureChildren": MessageLookupByLibrary.simpleMessage(
      "Todos los hijos, no solo uno",
    ),
    "proFeatureFini": MessageLookupByLibrary.simpleMessage(
      "Fini lleva tu plan, paso a paso",
    ),
    "proFeatureParents": MessageLookupByLibrary.simpleMessage(
      "Espacio para otro adulto",
    ),
    "proFeaturePlaces": MessageLookupByLibrary.simpleMessage(
      "Hasta 10 lugares en el mapa, no solo uno",
    ),
    "proFeatureTasks": MessageLookupByLibrary.simpleMessage(
      "Tareas repetidas ilimitadas",
    ),
    "proHeadline": MessageLookupByLibrary.simpleMessage(
      "Un plan para toda la familia",
    ),
    "proLede": MessageLookupByLibrary.simpleMessage(
      "Lo comparten ambos padres y todos los hijos. Cancela cuando quieras.",
    ),
    "proLegal": MessageLookupByLibrary.simpleMessage(
      "El pago se carga a tu Apple ID. La suscripción se renueva automáticamente al mismo precio salvo que la canceles al menos 24 horas antes de que termine el periodo. Gestiónala o cancélala en los ajustes del App Store.",
    ),
    "proLegalTrial": MessageLookupByLibrary.simpleMessage(
      "No se cobra nada durante la prueba gratis. Cancela al menos 24 horas antes de que termine y no pagas nada; si no, la suscripción empieza al acabar la prueba.",
    ),
    "proLegalWeb": MessageLookupByLibrary.simpleMessage(
      "Pagas en safini.fun a través de Paddle, nuestro revendedor. La suscripción se renueva automáticamente al mismo precio hasta que la canceles. Gestiónala o cancélala en tu cuenta de Safini en safini.fun.",
    ),
    "proLockedBody": m213,
    "proLockedTitle": m214,
    "proManage": MessageLookupByLibrary.simpleMessage("Gestionar suscripción"),
    "proManageOnWeb": MessageLookupByLibrary.simpleMessage(
      "Gestionar en safini.fun",
    ),
    "proMonthly": MessageLookupByLibrary.simpleMessage("Mensual"),
    "proNothingToRestore": MessageLookupByLibrary.simpleMessage(
      "No hay suscripción a Safini Pro en este Apple ID.",
    ),
    "proPaidByOtherParent": MessageLookupByLibrary.simpleMessage(
      "Otro adulto de tu familia paga Safini Pro. Solo esa persona puede cambiarlo o cancelarlo.",
    ),
    "proPaymentIssue": MessageLookupByLibrary.simpleMessage(
      "Apple no pudo cobrar tu tarjeta. Actualízala para mantener Pro.",
    ),
    "proPending": MessageLookupByLibrary.simpleMessage(
      "Esperando aprobación. Pro se activa en cuanto se apruebe.",
    ),
    "proPerMonth": m215,
    "proPerYear": m216,
    "proRenewsOn": m217,
    "proRestore": MessageLookupByLibrary.simpleMessage("Restaurar compras"),
    "proRestored": MessageLookupByLibrary.simpleMessage(
      "Safini Pro restaurado.",
    ),
    "proSave": m218,
    "proSettingsFree": MessageLookupByLibrary.simpleMessage("Plan gratuito"),
    "proStartTrial": MessageLookupByLibrary.simpleMessage(
      "Empezar prueba gratis",
    ),
    "proStoreUnavailable": MessageLookupByLibrary.simpleMessage(
      "No se pudo conectar con el App Store.",
    ),
    "proSubscribe": MessageLookupByLibrary.simpleMessage("Suscribirse"),
    "proTerms": MessageLookupByLibrary.simpleMessage("Condiciones de uso"),
    "proTitle": MessageLookupByLibrary.simpleMessage("Safini Pro"),
    "proTrialDays": m219,
    "proTrialMonths": m220,
    "proTrialThen": m221,
    "proTrialUntil": m222,
    "proTrialWeeks": m223,
    "proTrialYears": m224,
    "proWebFailed": MessageLookupByLibrary.simpleMessage(
      "No se pudo abrir safini.fun. Inténtalo de nuevo.",
    ),
    "proWebLede": MessageLookupByLibrary.simpleMessage(
      "Tu plan y tus pagos se gestionan en tu cuenta de Safini. No se cerrará tu sesión. ¿Tienes un código promocional? Escríbelo abajo.",
    ),
    "proWelcome": MessageLookupByLibrary.simpleMessage(
      "¡Bienvenido a Safini Pro!",
    ),
    "proYearly": MessageLookupByLibrary.simpleMessage("Anual"),
    "profile": MessageLookupByLibrary.simpleMessage("Perfil"),
    "profileUpdated": MessageLookupByLibrary.simpleMessage("Guardado"),
    "promoAlreadyPro": MessageLookupByLibrary.simpleMessage(
      "Tu familia ya tiene Safini Pro.",
    ),
    "promoAlreadyUsed": MessageLookupByLibrary.simpleMessage(
      "Tu familia ya usó este código.",
    ),
    "promoApplied": MessageLookupByLibrary.simpleMessage(
      "Código aplicado. Tu familia tiene Safini Pro.",
    ),
    "promoApply": MessageLookupByLibrary.simpleMessage("Aplicar"),
    "promoDiscountApplied": MessageLookupByLibrary.simpleMessage(
      "Descuento aplicado. El nuevo precio ya está en tus planes.",
    ),
    "promoFailed": MessageLookupByLibrary.simpleMessage(
      "No se pudo comprobar el código. Inténtalo de nuevo.",
    ),
    "promoHint": MessageLookupByLibrary.simpleMessage("Escribe el código"),
    "promoInvalid": MessageLookupByLibrary.simpleMessage(
      "Este código no es válido.",
    ),
    "promoRedeemAppStore": MessageLookupByLibrary.simpleMessage(
      "Canjear un código de App Store",
    ),
    "promoTitle": MessageLookupByLibrary.simpleMessage("Código promocional"),
    "promoTooMany": MessageLookupByLibrary.simpleMessage(
      "Demasiados intentos. Espera unos minutos y vuelve a intentarlo.",
    ),
    "promoUsedUp": MessageLookupByLibrary.simpleMessage(
      "Este código ya se agotó.",
    ),
    "proofPhotoFailed": MessageLookupByLibrary.simpleMessage(
      "No se pudo cargar la foto",
    ),
    "pwAll": MessageLookupByLibrary.simpleMessage("Todos"),
    "pwChangesTitle": m225,
    "pwChargeMonth": m226,
    "pwChargeYear": m227,
    "pwClose": MessageLookupByLibrary.simpleMessage("Cerrar"),
    "pwCodeApplied": m228,
    "pwCompareTitle": MessageLookupByLibrary.simpleMessage(
      "Gratis vs Safini Pro",
    ),
    "pwDays": m229,
    "pwEyebrowPlan": m230,
    "pwFaqCancelA": MessageLookupByLibrary.simpleMessage(
      "En Ajustes del iPhone, en tu nombre y Suscripciones, con dos toques. Si cancelas antes de que acabe la prueba, no se te cobra nada.",
    ),
    "pwFaqCancelQ": MessageLookupByLibrary.simpleMessage("¿Cómo cancelo?"),
    "pwFaqCancelWebA": MessageLookupByLibrary.simpleMessage(
      "En tu cuenta de Safini en safini.fun, con dos toques. Safini Pro sigue activo hasta el final del periodo pagado.",
    ),
    "pwFaqKnowA": MessageLookupByLibrary.simpleMessage(
      "Sí. Ve el tiempo diario y gana tiempo extra con tareas, así se siente justo, no secreto.",
    ),
    "pwFaqKnowQ": MessageLookupByLibrary.simpleMessage(
      "¿Mi hijo verá los límites?",
    ),
    "pwFaqPartnerA": MessageLookupByLibrary.simpleMessage(
      "No. Ambos padres y todos los hijos comparten un solo Safini Pro.",
    ),
    "pwFaqPartnerQ": MessageLookupByLibrary.simpleMessage(
      "¿El otro adulto también tiene que pagar?",
    ),
    "pwFaqStopA": MessageLookupByLibrary.simpleMessage(
      "Safini vuelve al plan gratuito. Tus límites y tareas siguen funcionando; Fini deja de bajar el plan.",
    ),
    "pwFaqStopQ": MessageLookupByLibrary.simpleMessage("¿Y si dejo de pagar?"),
    "pwFaqTitle": MessageLookupByLibrary.simpleMessage("Preguntas de padres"),
    "pwFree": MessageLookupByLibrary.simpleMessage("Gratis"),
    "pwFreeFlag": m231,
    "pwIntroFor": m232,
    "pwMonths": m233,
    "pwNoTrial": MessageLookupByLibrary.simpleMessage("Sin prueba gratis"),
    "pwNoTrialMonthly": MessageLookupByLibrary.simpleMessage(
      "Sin prueba gratis, cobro mensual",
    ),
    "pwNowCard": MessageLookupByLibrary.simpleMessage(
      "al día ahora, según tu estimación",
    ),
    "pwPerMonth": m234,
    "pwPerWeek": m235,
    "pwPerYear": m236,
    "pwRemindBody": MessageLookupByLibrary.simpleMessage(
      "Te avisamos antes de que acabe la prueba.",
    ),
    "pwRowApps": MessageLookupByLibrary.simpleMessage("Apps con límite"),
    "pwRowChildren": MessageLookupByLibrary.simpleMessage("Hijos"),
    "pwRowFini": MessageLookupByLibrary.simpleMessage("Plan semanal de Fini"),
    "pwRowParent": MessageLookupByLibrary.simpleMessage("Segundo adulto"),
    "pwRowReport": MessageLookupByLibrary.simpleMessage("Informe del domingo"),
    "pwRowTasks": MessageLookupByLibrary.simpleMessage("Tareas que se repiten"),
    "pwSecured": MessageLookupByLibrary.simpleMessage("Protegido por Apple"),
    "pwSecuredWeb": MessageLookupByLibrary.simpleMessage(
      "Pago seguro con Paddle",
    ),
    "pwShortTitle": m237,
    "pwTargetCard": MessageLookupByLibrary.simpleMessage(
      "al día, más tiempo extra ganado con tareas",
    ),
    "pwTitlePlanTrial": m238,
    "pwTitleTrial": m239,
    "pwToday": m240,
    "pwTodayBody": MessageLookupByLibrary.simpleMessage(
      "Se desbloquean todas las funciones Pro. Fini empieza el plan.",
    ),
    "pwUnderIntroMonth": m241,
    "pwUnderIntroYear": m242,
    "pwUnderMonth": m243,
    "pwUnderTrialYear": m244,
    "pwUnderYear": m245,
    "pwYears": m246,
    "questsDone": MessageLookupByLibrary.simpleMessage("Misiones hechas"),
    "questsText": MessageLookupByLibrary.simpleMessage("Misiones"),
    "quietLost": m247,
    "quietLostBody": MessageLookupByLibrary.simpleMessage(
      "Comprueba que el teléfono está encendido y tiene internet.",
    ),
    "quietNoAccess": m248,
    "quietNoAccessBody": MessageLookupByLibrary.simpleMessage(
      "Abre Safini en el teléfono de tu hijo y activa el acceso que pida.",
    ),
    "quietNotConnected": m249,
    "quietNotConnectedBody": MessageLookupByLibrary.simpleMessage(
      "Abre Familia para conectarlo.",
    ),
    "quietNotUsed": m250,
    "quietNotUsedGirl": m251,
    "quietSignedOut": m252,
    "quietSignedOutBody": MessageLookupByLibrary.simpleMessage(
      "Los límites no funcionan hasta que se vuelva a iniciar sesión.",
    ),
    "rateApp": MessageLookupByLibrary.simpleMessage("Valorar Safini"),
    "readFor20Mins": MessageLookupByLibrary.simpleMessage("Leer 20 minutos"),
    "readyToSpend": MessageLookupByLibrary.simpleMessage(
      "¿Listo para gastar tus monedas?",
    ),
    "readyWhenYouAre": MessageLookupByLibrary.simpleMessage(
      "Listo cuando tú lo estés",
    ),
    "realWorldTasks": MessageLookupByLibrary.simpleMessage(
      "Tareas de la vida real",
    ),
    "reconnectCodeValid": MessageLookupByLibrary.simpleMessage(
      "Código para reconectar · válido 24 horas",
    ),
    "reconnectMovesProfile": m253,
    "reconnectWithCode": MessageLookupByLibrary.simpleMessage(
      "Reconectar con código",
    ),
    "recordVoiceInstruction": MessageLookupByLibrary.simpleMessage(
      "Grabar una instrucción de voz",
    ),
    "recordingVoice": MessageLookupByLibrary.simpleMessage("Grabando"),
    "redeemExplainer": m254,
    "redoNoteHint": MessageLookupByLibrary.simpleMessage(
      "¿Qué debe corregir? Opcional.",
    ),
    "reject": MessageLookupByLibrary.simpleMessage("Rechazar"),
    "remaining": MessageLookupByLibrary.simpleMessage("Pendiente"),
    "remainingTime": m255,
    "removeChild": MessageLookupByLibrary.simpleMessage(
      "Eliminar cuenta del hijo",
    ),
    "removeChildConfirmBody": m256,
    "removeChildConfirmTitle": m257,
    "removeChildDeletedSuccess": m258,
    "removeChildError": MessageLookupByLibrary.simpleMessage(
      "No se pudo eliminar esta cuenta. Inténtalo de nuevo.",
    ),
    "removeChildForbidden": MessageLookupByLibrary.simpleMessage(
      "No tienes permiso para eliminar esta cuenta.",
    ),
    "removeChildInProgress": MessageLookupByLibrary.simpleMessage(
      "Eliminando la cuenta…",
    ),
    "removeChildNetworkError": MessageLookupByLibrary.simpleMessage(
      "No se pudo conectar. Revisa tu conexión a internet e inténtalo de nuevo.",
    ),
    "removeChildNotFound": MessageLookupByLibrary.simpleMessage(
      "Este hijo ya no está en tu familia. La lista se actualizó.",
    ),
    "removeChildRefreshError": MessageLookupByLibrary.simpleMessage(
      "La cuenta se eliminó, pero la lista no se pudo actualizar. Actualízala de nuevo.",
    ),
    "removeChildUnauthorized": MessageLookupByLibrary.simpleMessage(
      "Tu sesión caducó. Vuelve a iniciar sesión para eliminar esta cuenta.",
    ),
    "removeFromFamily": MessageLookupByLibrary.simpleMessage(
      "Quitar de la familia",
    ),
    "removeLimit": MessageLookupByLibrary.simpleMessage("Quitar límite"),
    "removeParent": MessageLookupByLibrary.simpleMessage(
      "Quitar de la familia",
    ),
    "removeParentConfirmBody": MessageLookupByLibrary.simpleMessage(
      "¿Seguro que quieres quitar a este padre o madre de la familia?",
    ),
    "removeParentConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "¿Quitar a este adulto?",
    ),
    "removePrize": MessageLookupByLibrary.simpleMessage("Quitar regalo"),
    "removeVoice": MessageLookupByLibrary.simpleMessage("Quitar"),
    "repeatDaily": MessageLookupByLibrary.simpleMessage("Cada día"),
    "repeatDailyShort": MessageLookupByLibrary.simpleMessage("Diaria"),
    "repeatLabel": MessageLookupByLibrary.simpleMessage("Repetir"),
    "repeatOnce": MessageLookupByLibrary.simpleMessage("Una vez"),
    "repeatWeekly": MessageLookupByLibrary.simpleMessage("Algunos días"),
    "repeatWeeklyShort": MessageLookupByLibrary.simpleMessage("Semanal"),
    "rerecordVoice": MessageLookupByLibrary.simpleMessage("Volver a grabar"),
    "retakePhoto": MessageLookupByLibrary.simpleMessage("Repetir"),
    "retry": MessageLookupByLibrary.simpleMessage("Reintentar"),
    "reviewNoteHint": MessageLookupByLibrary.simpleMessage("Opcional"),
    "reviewTaskSheetTitle": MessageLookupByLibrary.simpleMessage(
      "Revisar tarea",
    ),
    "rewardBlurbAppTime": MessageLookupByLibrary.simpleMessage(
      "Se añade al momento. Úsalo hoy, caduca a medianoche.",
    ),
    "rewardBlurbAvatar": MessageLookupByLibrary.simpleMessage(
      "Póntelo en tu avatar. Es tuyo para siempre.",
    ),
    "rewardFieldLabel": MessageLookupByLibrary.simpleMessage("Premio"),
    "rewardStore": MessageLookupByLibrary.simpleMessage("Tienda de premios"),
    "rewardsForYou": MessageLookupByLibrary.simpleMessage("Premios para ti"),
    "roleLabel": MessageLookupByLibrary.simpleMessage("Rol"),
    "roleOwner": MessageLookupByLibrary.simpleMessage("Propietario"),
    "roleParent": MessageLookupByLibrary.simpleMessage("Padre o madre"),
    "roleSelectionSubtitle": MessageLookupByLibrary.simpleMessage(
      "¿Cómo usarás Safini?",
    ),
    "russian": MessageLookupByLibrary.simpleMessage("Ruso"),
    "sat": MessageLookupByLibrary.simpleMessage("SÁB"),
    "save": MessageLookupByLibrary.simpleMessage("Guardar"),
    "saveChanges": MessageLookupByLibrary.simpleMessage("Guardar cambios"),
    "saveForName": m259,
    "saveMyLook": MessageLookupByLibrary.simpleMessage("¡Guardar mi look!"),
    "savedForName": m260,
    "scopeEveryone": MessageLookupByLibrary.simpleMessage("Todos"),
    "screenTime": MessageLookupByLibrary.simpleMessage("Tiempo de pantalla"),
    "screenTimeAllApps": MessageLookupByLibrary.simpleMessage(
      "Hoy, en todas las apps",
    ),
    "screenTimeCap": MessageLookupByLibrary.simpleMessage(
      "Tiempo de pantalla diario",
    ),
    "screenTimeCapHint": MessageLookupByLibrary.simpleMessage(
      "En todas las apps controladas. Desactivado: solo límites por app.",
    ),
    "sectionAccount": MessageLookupByLibrary.simpleMessage("Cuenta"),
    "sectionAlerts": MessageLookupByLibrary.simpleMessage("Alertas"),
    "sectionApp": MessageLookupByLibrary.simpleMessage("App"),
    "seeAllApps": MessageLookupByLibrary.simpleMessage(
      "Ver todas las apps del teléfono",
    ),
    "seeAllRewards": MessageLookupByLibrary.simpleMessage("Ver todo"),
    "selectLanguage": MessageLookupByLibrary.simpleMessage("Elegir idioma"),
    "sendCodeToPhone": m261,
    "sendWish": MessageLookupByLibrary.simpleMessage("Enviar deseo"),
    "sentForApproval": MessageLookupByLibrary.simpleMessage(
      "Enviada para aprobar",
    ),
    "separateSpaceBody": MessageLookupByLibrary.simpleMessage(
      "El teléfono de tu hijo tiene una carpeta segura, un espacio privado, un perfil de trabajo o apps clonadas. Safini no puede ver ni limitar las apps que hay ahí.",
    ),
    "separateSpaceTime": m262,
    "separateSpaceTitle": MessageLookupByLibrary.simpleMessage(
      "Las apps de un espacio aparte no tienen límites",
    ),
    "setUpANewProfile": MessageLookupByLibrary.simpleMessage(
      "Crea un perfil nuevo",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("Ajustes"),
    "setupStepAppLock": MessageLookupByLibrary.simpleMessage(
      "Pon un PIN de bloqueo",
    ),
    "setupStepChild": MessageLookupByLibrary.simpleMessage("Añade a tu hijo"),
    "setupStepLimit": MessageLookupByLibrary.simpleMessage(
      "Fija un límite diario",
    ),
    "setupStepPhone": MessageLookupByLibrary.simpleMessage(
      "Conecta su teléfono",
    ),
    "setupStepPrize": MessageLookupByLibrary.simpleMessage("Añade un regalo"),
    "setupStepTask": MessageLookupByLibrary.simpleMessage("Crea una tarea"),
    "setupYourFamily": MessageLookupByLibrary.simpleMessage(
      "Configura tu familia",
    ),
    "shareApp": MessageLookupByLibrary.simpleMessage("Compartir Safini"),
    "shareAppFailed": MessageLookupByLibrary.simpleMessage(
      "No se pudo abrir el menú para compartir.",
    ),
    "shareAppMessage": MessageLookupByLibrary.simpleMessage(
      "Mira Safini. Los niños ganan tiempo de pantalla al completar tareas.",
    ),
    "shareAppSubtitle": MessageLookupByLibrary.simpleMessage(
      "Invita a tus amigos",
    ),
    "shareInviteLink": MessageLookupByLibrary.simpleMessage(
      "Compartir enlace de invitación",
    ),
    "showAllAppsCount": m263,
    "showFewerApps": MessageLookupByLibrary.simpleMessage("Ver menos"),
    "signInAction": MessageLookupByLibrary.simpleMessage("Entrar"),
    "signInError": MessageLookupByLibrary.simpleMessage(
      "No se pudo iniciar sesión. Inténtalo de nuevo.",
    ),
    "signedInSuccess": MessageLookupByLibrary.simpleMessage("Sesión iniciada"),
    "signingIn": MessageLookupByLibrary.simpleMessage("Entrando..."),
    "signoutAllow": MessageLookupByLibrary.simpleMessage("Permitir"),
    "signoutAskAgain": MessageLookupByLibrary.simpleMessage("Volver a pedir"),
    "signoutAskBody": MessageLookupByLibrary.simpleMessage(
      "Cerrar sesión desactiva tus límites, así que tu padre o madre tiene que decir que sí. Le enviamos una solicitud.",
    ),
    "signoutAskTitle": MessageLookupByLibrary.simpleMessage(
      "Pide permiso para cerrar sesión",
    ),
    "signoutDenied": MessageLookupByLibrary.simpleMessage(
      "Tu padre o madre dijo que no, así que sigues con la sesión iniciada.",
    ),
    "signoutEnded": MessageLookupByLibrary.simpleMessage(
      "Esta solicitud terminó. Vuelve a pedirlo si aún necesitas cerrar sesión.",
    ),
    "signoutKeep": MessageLookupByLibrary.simpleMessage("Mantener sesión"),
    "signoutReviewMeta": m264,
    "signoutReviewTitle": m265,
    "signoutTypeCode": MessageLookupByLibrary.simpleMessage(
      "O escribe el código que te diga tu padre o madre",
    ),
    "signoutWaiting": MessageLookupByLibrary.simpleMessage(
      "Esperando respuesta…",
    ),
    "signoutWrongCode": m266,
    "snowAwayBody": MessageLookupByLibrary.simpleMessage(
      "Fini quedó cubierto de nieve",
    ),
    "snowAwayTitle": MessageLookupByLibrary.simpleMessage(
      "Cuánto tiempo sin verte",
    ),
    "snowBackBody": MessageLookupByLibrary.simpleMessage(
      "Fini se despertó y te esperaba",
    ),
    "snowBackTitle": MessageLookupByLibrary.simpleMessage("¡Bien, has vuelto!"),
    "snowWipeBody": MessageLookupByLibrary.simpleMessage(
      "Pasa el dedo por la pantalla",
    ),
    "snowWipeTitle": MessageLookupByLibrary.simpleMessage("Quita la nieve"),
    "spanish": MessageLookupByLibrary.simpleMessage("Español"),
    "spendYourTimeCoins": MessageLookupByLibrary.simpleMessage(
      "Gasta tus Monedas de Tiempo",
    ),
    "splashGoodNight": MessageLookupByLibrary.simpleMessage("Buenas noches"),
    "splashTagline": MessageLookupByLibrary.simpleMessage(
      "Tiempo de pantalla sin peleas",
    ),
    "statCoins": MessageLookupByLibrary.simpleMessage("Monedas"),
    "statDayStreak": MessageLookupByLibrary.simpleMessage("Racha"),
    "statTasksDone": MessageLookupByLibrary.simpleMessage("Tareas hechas"),
    "statusActive": MessageLookupByLibrary.simpleMessage("ACTIVA"),
    "statusDone": MessageLookupByLibrary.simpleMessage("HECHO"),
    "statusPending": MessageLookupByLibrary.simpleMessage("PENDIENTE"),
    "step1of2": MessageLookupByLibrary.simpleMessage(
      "Paso 1 de 2 - puedes añadir más hijos después.",
    ),
    "step2of2": MessageLookupByLibrary.simpleMessage(
      "Paso 2 de 2 - el código vale 24 horas.",
    ),
    "steps": MessageLookupByLibrary.simpleMessage("Pasos"),
    "stepsChangeText": MessageLookupByLibrary.simpleMessage("+12 % vs. ayer"),
    "stepsToday": MessageLookupByLibrary.simpleMessage("Pasos de hoy"),
    "stopRecording": MessageLookupByLibrary.simpleMessage("Detener"),
    "store": MessageLookupByLibrary.simpleMessage("Tienda"),
    "storeAppTimeTab": MessageLookupByLibrary.simpleMessage("Tiempo de apps"),
    "storeAvatarTab": MessageLookupByLibrary.simpleMessage("Avatar"),
    "storeEmptyNow": MessageLookupByLibrary.simpleMessage("Aún no hay nada"),
    "storeSubtitle": MessageLookupByLibrary.simpleMessage(
      "Tus monedas, tú decides",
    ),
    "streakText": MessageLookupByLibrary.simpleMessage("Racha"),
    "sun": MessageLookupByLibrary.simpleMessage("DOM"),
    "supabaseConfigMissing": MessageLookupByLibrary.simpleMessage(
      "Falta la URL o la anon key de Supabase. Define SUPABASE_URL y SUPABASE_ANON_KEY al ejecutar la app.",
    ),
    "surname": MessageLookupByLibrary.simpleMessage("Apellido"),
    "switchToKidMode": MessageLookupByLibrary.simpleMessage(
      "Cambiar a modo niño / Cerrar sesión",
    ),
    "tabFamily": MessageLookupByLibrary.simpleMessage("Familia"),
    "tabFini": MessageLookupByLibrary.simpleMessage("Fini"),
    "tabLimits": MessageLookupByLibrary.simpleMessage("Límites"),
    "tabMe": MessageLookupByLibrary.simpleMessage("Yo"),
    "tabStore": MessageLookupByLibrary.simpleMessage("Tienda"),
    "tabTasks": MessageLookupByLibrary.simpleMessage("Tareas"),
    "tabToday": MessageLookupByLibrary.simpleMessage("Hoy"),
    "tagline": MessageLookupByLibrary.simpleMessage("Aprende. Gana. Juega."),
    "takePhoto": MessageLookupByLibrary.simpleMessage("Tomar foto"),
    "taskApprovedMessage": MessageLookupByLibrary.simpleMessage(
      "¡Tarea aprobada!",
    ),
    "taskChessSub": MessageLookupByLibrary.simpleMessage("Domina el tablero"),
    "taskChessTitle": MessageLookupByLibrary.simpleMessage("Clase de ajedrez"),
    "taskCount": m267,
    "taskCreatedMessage": MessageLookupByLibrary.simpleMessage(
      "¡Tarea creada!",
    ),
    "taskDeletedMessage": MessageLookupByLibrary.simpleMessage(
      "Tarea eliminada.",
    ),
    "taskDetailsHint": MessageLookupByLibrary.simpleMessage(
      "¿Cuándo cuenta como hecha? Opcional.",
    ),
    "taskDuolingoSub": MessageLookupByLibrary.simpleMessage(
      "¡Bono de racha diaria!",
    ),
    "taskDuolingoTitle": MessageLookupByLibrary.simpleMessage(
      "Completa Duolingo",
    ),
    "taskFieldLabel": MessageLookupByLibrary.simpleMessage("Tarea"),
    "taskFiniApproved": MessageLookupByLibrary.simpleMessage(
      "Aprobada por Fini",
    ),
    "taskFiniCheck": MessageLookupByLibrary.simpleMessage("Que lo revise Fini"),
    "taskFiniCheckSub": MessageLookupByLibrary.simpleMessage(
      "Fini revisa la tarea con el tiempo de apps de hoy y la foto, si la hay, y solo aprueba cuando está claro. Puedes deshacerlo durante 24 h.",
    ),
    "taskFiniCheckingTask": MessageLookupByLibrary.simpleMessage(
      "Fini está revisando",
    ),
    "taskFiniNoSignals": MessageLookupByLibrary.simpleMessage(
      "Fini: hoy no hay tiempo de app ni foto que revisar",
    ),
    "taskFiniSawApp": m268,
    "taskFiniSawPhoto": m269,
    "taskFiniUndo": MessageLookupByLibrary.simpleMessage("Deshacer"),
    "taskGroupSummary": m270,
    "taskIdeaBrushTeethDetails": MessageLookupByLibrary.simpleMessage(
      "Cepíllate dos minutos al despertar y envía una foto.",
    ),
    "taskIdeaBrushTeethTitle": MessageLookupByLibrary.simpleMessage(
      "Cepillarte los dientes por la mañana",
    ),
    "taskIdeaDuolingoDetails": MessageLookupByLibrary.simpleMessage(
      "Termina hoy al menos una lección en Duolingo.",
    ),
    "taskIdeaDuolingoTitle": MessageLookupByLibrary.simpleMessage(
      "Hacer una lección de Duolingo",
    ),
    "taskIdeaExerciseDetails": MessageLookupByLibrary.simpleMessage(
      "Muévete con energía al menos 20 minutos, dentro o fuera.",
    ),
    "taskIdeaExerciseTitle": MessageLookupByLibrary.simpleMessage(
      "Hacer ejercicio 20 minutos",
    ),
    "taskIdeaFeedPetDetails": MessageLookupByLibrary.simpleMessage(
      "Dale a la mascota su comida y agua fresca.",
    ),
    "taskIdeaFeedPetTitle": MessageLookupByLibrary.simpleMessage(
      "Dar de comer a la mascota",
    ),
    "taskIdeaHomeworkDetails": MessageLookupByLibrary.simpleMessage(
      "Haz los deberes para el próximo día de clase.",
    ),
    "taskIdeaHomeworkTitle": MessageLookupByLibrary.simpleMessage(
      "Terminar los deberes",
    ),
    "taskIdeaMakeBedDetails": MessageLookupByLibrary.simpleMessage(
      "Haz bien la cama al levantarte y envía una foto.",
    ),
    "taskIdeaMakeBedTitle": MessageLookupByLibrary.simpleMessage(
      "Hacer la cama",
    ),
    "taskIdeaPackSchoolBagDetails": MessageLookupByLibrary.simpleMessage(
      "Mete los libros y el material para el próximo día de clase.",
    ),
    "taskIdeaPackSchoolBagTitle": MessageLookupByLibrary.simpleMessage(
      "Preparar la mochila",
    ),
    "taskIdeaPracticeInstrumentDetails": MessageLookupByLibrary.simpleMessage(
      "Practica tu instrumento con atención al menos 20 minutos.",
    ),
    "taskIdeaPracticeInstrumentTitle": MessageLookupByLibrary.simpleMessage(
      "Practicar un instrumento",
    ),
    "taskIdeaPutAwayLaundryDetails": MessageLookupByLibrary.simpleMessage(
      "Dobla tu ropa limpia y guárdala en los cajones correctos.",
    ),
    "taskIdeaPutAwayLaundryTitle": MessageLookupByLibrary.simpleMessage(
      "Guardar la ropa limpia",
    ),
    "taskIdeaPutAwayToysDetails": MessageLookupByLibrary.simpleMessage(
      "Guarda cada juguete en su caja o en su estante.",
    ),
    "taskIdeaPutAwayToysTitle": MessageLookupByLibrary.simpleMessage(
      "Guardar los juguetes",
    ),
    "taskIdeaRead20Details": MessageLookupByLibrary.simpleMessage(
      "Lee un libro al menos 20 minutos sin usar otra app.",
    ),
    "taskIdeaRead20Title": MessageLookupByLibrary.simpleMessage(
      "Leer 20 minutos",
    ),
    "taskIdeaSetTableDetails": MessageLookupByLibrary.simpleMessage(
      "Pon los platos, vasos y cubiertos para la comida familiar.",
    ),
    "taskIdeaSetTableTitle": MessageLookupByLibrary.simpleMessage(
      "Poner la mesa",
    ),
    "taskIdeaSolvePuzzleDetails": MessageLookupByLibrary.simpleMessage(
      "Termina un rompecabezas, adivinanza o ejercicio de ajedrez para tu edad.",
    ),
    "taskIdeaSolvePuzzleTitle": MessageLookupByLibrary.simpleMessage(
      "Resolver un acertijo",
    ),
    "taskIdeaTidyRoomDetails": MessageLookupByLibrary.simpleMessage(
      "Pon cada cosa en su sitio y deja el suelo despejado.",
    ),
    "taskIdeaTidyRoomTitle": MessageLookupByLibrary.simpleMessage(
      "Ordenar tu cuarto",
    ),
    "taskIdeaWaterPlantsDetails": MessageLookupByLibrary.simpleMessage(
      "Revisa las plantas y riega las que lo necesiten.",
    ),
    "taskIdeaWaterPlantsTitle": MessageLookupByLibrary.simpleMessage(
      "Regar las plantas",
    ),
    "taskIdeasEmptyTitle": MessageLookupByLibrary.simpleMessage(
      "Aún no hay tareas",
    ),
    "taskIdeasHint": MessageLookupByLibrary.simpleMessage(
      "Toca una idea para ver los detalles y añádela.",
    ),
    "taskIdeasMoreTitle": MessageLookupByLibrary.simpleMessage("Más ideas"),
    "taskPuzzleSub": MessageLookupByLibrary.simpleMessage("Más poder mental"),
    "taskPuzzleTitle": MessageLookupByLibrary.simpleMessage("Acertijo lógico"),
    "taskReadingSub": MessageLookupByLibrary.simpleMessage("Abre tu mente"),
    "taskReadingTitle": MessageLookupByLibrary.simpleMessage("Lee 20 minutos"),
    "taskRejectedMessage": MessageLookupByLibrary.simpleMessage(
      "Tarea rechazada.",
    ),
    "taskRoomSub": MessageLookupByLibrary.simpleMessage("Tarea diaria"),
    "taskRoomTitle": MessageLookupByLibrary.simpleMessage("Ordena tu cuarto"),
    "taskScopeLine": m271,
    "taskStepsSub": MessageLookupByLibrary.simpleMessage("¡Sigue moviéndote!"),
    "taskStepsTitle": MessageLookupByLibrary.simpleMessage("Camina 5000 pasos"),
    "taskSubmittedForReview": MessageLookupByLibrary.simpleMessage(
      "Enviado a tu padre o madre",
    ),
    "taskTemplatesTitle": MessageLookupByLibrary.simpleMessage("Plantillas"),
    "taskTitleHint": MessageLookupByLibrary.simpleMessage("Regar las plantas"),
    "taskUpdatedMessage": MessageLookupByLibrary.simpleMessage(
      "¡Tarea actualizada!",
    ),
    "tasks": MessageLookupByLibrary.simpleMessage("Tareas"),
    "tasksAndRewards": MessageLookupByLibrary.simpleMessage("Tareas y premios"),
    "tasksLeftCoinsOnTable": m272,
    "theirNote": MessageLookupByLibrary.simpleMessage("Su nota"),
    "theyInstallSafini": MessageLookupByLibrary.simpleMessage(
      "Instala Safini, inicia sesión y escribe este código.",
    ),
    "thisWeek": MessageLookupByLibrary.simpleMessage("Esta semana"),
    "thu": MessageLookupByLibrary.simpleMessage("JUE"),
    "timeCoins": MessageLookupByLibrary.simpleMessage("Monedas de Tiempo"),
    "timeLeft": m273,
    "timeUsed": m274,
    "tip1": MessageLookupByLibrary.simpleMessage(
      "Pon tareas con sentido que enseñen responsabilidad",
    ),
    "tip2": MessageLookupByLibrary.simpleMessage(
      "Equilibra los premios de pantalla con actividades al aire libre",
    ),
    "tip3": MessageLookupByLibrary.simpleMessage(
      "Celebra los logros con tu hijo",
    ),
    "tip4": MessageLookupByLibrary.simpleMessage(
      "Ajusta las monedas según el esfuerzo",
    ),
    "tipsForParents": MessageLookupByLibrary.simpleMessage(
      "Consejos para padres",
    ),
    "toGo": m275,
    "todayOffline": MessageLookupByLibrary.simpleMessage("Sin conexión"),
    "todayOfflineBody": MessageLookupByLibrary.simpleMessage(
      "Tus tareas aparecerán cuando tengas internet. Desliza hacia abajo para reintentar.",
    ),
    "todaysQuests": MessageLookupByLibrary.simpleMessage("Misiones de hoy"),
    "tourChildFriendsBody": MessageLookupByLibrary.simpleMessage(
      "Añade a un amigo con su ID de Safini de 6 dígitos.",
    ),
    "tourChildFriendsTitle": MessageLookupByLibrary.simpleMessage("Tus amigos"),
    "tourChildMeBody": MessageLookupByLibrary.simpleMessage(
      "Tu avatar, nivel e insignias.",
    ),
    "tourChildMeTitle": MessageLookupByLibrary.simpleMessage("Tu espacio"),
    "tourChildStoreBody": MessageLookupByLibrary.simpleMessage(
      "Cambia monedas por tiempo de juego, ropa de avatar o regalos.",
    ),
    "tourChildStoreTitle": MessageLookupByLibrary.simpleMessage(
      "Gasta tus monedas",
    ),
    "tourChildTasksBody": MessageLookupByLibrary.simpleMessage(
      "Haz la tarea, mantén el botón y recibe monedas cuando tu padre revise.",
    ),
    "tourChildTasksTitle": MessageLookupByLibrary.simpleMessage("Tus tareas"),
    "tourChildTodayBody": MessageLookupByLibrary.simpleMessage(
      "Tu tiempo, monedas y siguiente tarea. Tus padres ven qué apps usas.",
    ),
    "tourChildTodayTitle": MessageLookupByLibrary.simpleMessage(
      "Tu página de hoy",
    ),
    "tourDone": MessageLookupByLibrary.simpleMessage("Entendido"),
    "tourNext": MessageLookupByLibrary.simpleMessage("Siguiente"),
    "tourParentAddBody": MessageLookupByLibrary.simpleMessage(
      "El «+» verde añade una tarea. Siempre está abajo a la derecha.",
    ),
    "tourParentAddTitle": MessageLookupByLibrary.simpleMessage("Añadir"),
    "tourParentFamilyBody": MessageLookupByLibrary.simpleMessage(
      "Añade un hijo, conecta su teléfono, invita al otro padre. Los ajustes también están aquí.",
    ),
    "tourParentFamilyTitle": MessageLookupByLibrary.simpleMessage("Familia"),
    "tourParentFiniBody": MessageLookupByLibrary.simpleMessage(
      "Elige un objetivo, como menos juegos. Fini baja el límite poco a poco y resume cada semana.",
    ),
    "tourParentFiniTitle": MessageLookupByLibrary.simpleMessage("Fini"),
    "tourParentGiftsBody": MessageLookupByLibrary.simpleMessage(
      "Regalos reales por los que ahorra: helado, cine, un paseo.",
    ),
    "tourParentGiftsTitle": MessageLookupByLibrary.simpleMessage("Regalos"),
    "tourParentLimitsBody": MessageLookupByLibrary.simpleMessage(
      "Tiempo al día y reglas por app. El «+» verde limita una app.",
    ),
    "tourParentLimitsTitle": MessageLookupByLibrary.simpleMessage("Límites"),
    "tourParentMapBody": MessageLookupByLibrary.simpleMessage(
      "Dónde está tu hijo ahora. Añade casa o escuela y te avisamos al llegar.",
    ),
    "tourParentMapTitle": MessageLookupByLibrary.simpleMessage("Mapa"),
    "tourParentReviewBody": MessageLookupByLibrary.simpleMessage(
      "Aquí esperan las tareas hechas y las peticiones. Acepta y las monedas van al niño.",
    ),
    "tourParentReviewTitle": MessageLookupByLibrary.simpleMessage(
      "Por revisar",
    ),
    "tourParentTasksBody": MessageLookupByLibrary.simpleMessage(
      "Tareas y deberes por monedas. El niño las marca, tú revisas.",
    ),
    "tourParentTasksTitle": MessageLookupByLibrary.simpleMessage("Tareas"),
    "tourParentTodayBody": MessageLookupByLibrary.simpleMessage(
      "Tiempo de pantalla, tareas y monedas de tu hijo de un vistazo.",
    ),
    "tourParentTodayTitle": MessageLookupByLibrary.simpleMessage("Hoy"),
    "tourReplay": MessageLookupByLibrary.simpleMessage("Ver consejos otra vez"),
    "tourSkip": MessageLookupByLibrary.simpleMessage("Saltar"),
    "tourStep": m276,
    "trialNoPayment": MessageLookupByLibrary.simpleMessage(
      "Nada que pagar ahora",
    ),
    "trialRemindBody": m277,
    "trialRemindEnds": MessageLookupByLibrary.simpleMessage(
      "La prueba acaba pronto",
    ),
    "trialRemindEndsSub": m278,
    "trialRemindReport": MessageLookupByLibrary.simpleMessage(
      "Informe del domingo",
    ),
    "trialRemindReportSub": MessageLookupByLibrary.simpleMessage(
      "La semana, objetivo a objetivo",
    ),
    "trialRemindTasks": m279,
    "trialRemindTasksSub": MessageLookupByLibrary.simpleMessage(
      "Aprueba tareas con un toque",
    ),
    "trialRemindTitle": MessageLookupByLibrary.simpleMessage(
      "Te avisamos 2 días antes de que acabe la prueba",
    ),
    "trialThenAllow": MessageLookupByLibrary.simpleMessage(
      "Luego toca Permitir",
    ),
    "trialTryBody": m280,
    "trialTryTitle": MessageLookupByLibrary.simpleMessage(
      "Queremos que pruebes Safini Pro gratis",
    ),
    "tryAgain": MessageLookupByLibrary.simpleMessage("Reintentar"),
    "tue": MessageLookupByLibrary.simpleMessage("MAR"),
    "turkish": MessageLookupByLibrary.simpleMessage("Turco"),
    "typeCodeFromOtherParent": MessageLookupByLibrary.simpleMessage(
      "Escribe el código del otro adulto",
    ),
    "typeCodeFromParent": MessageLookupByLibrary.simpleMessage(
      "Escribe el código de tu padre o madre",
    ),
    "typeItOnPhone": m281,
    "unitHour": MessageLookupByLibrary.simpleMessage("h"),
    "unitMinute": MessageLookupByLibrary.simpleMessage("min"),
    "unlockExtraTime": MessageLookupByLibrary.simpleMessage(
      "Desbloquear tiempo extra",
    ),
    "unlockOnceKeepForever": MessageLookupByLibrary.simpleMessage(
      "Desbloquéalo una vez, tuyo para siempre",
    ),
    "unlocked": MessageLookupByLibrary.simpleMessage("desbloqueado"),
    "updateCta": MessageLookupByLibrary.simpleMessage("Actualizar"),
    "updateDismiss": MessageLookupByLibrary.simpleMessage("Ahora no"),
    "updateHardBody": MessageLookupByLibrary.simpleMessage(
      "Esta versión ya no es compatible. Actualiza para continuar.",
    ),
    "updateHardTitle": MessageLookupByLibrary.simpleMessage(
      "Actualización necesaria",
    ),
    "updateSoftBody": MessageLookupByLibrary.simpleMessage(
      "Hay una versión nueva.",
    ),
    "updateSoftTitle": MessageLookupByLibrary.simpleMessage(
      "Actualización disponible",
    ),
    "usedLimit": m282,
    "usedNoLimit": m283,
    "usedOfLimit": m284,
    "usedOfLimitOver": m285,
    "usedTodayShort": m286,
    "uzbek": MessageLookupByLibrary.simpleMessage("Uzbeko"),
    "viewAsKid": MessageLookupByLibrary.simpleMessage("Ver como niño"),
    "viewPhoto": MessageLookupByLibrary.simpleMessage("Ver foto"),
    "voiceAttachFailed": MessageLookupByLibrary.simpleMessage(
      "No se pudo adjuntar la nota de voz. Inténtalo de nuevo.",
    ),
    "voiceInstructionLabel": MessageLookupByLibrary.simpleMessage(
      "Instrucción de voz",
    ),
    "voicePlaybackFailed": MessageLookupByLibrary.simpleMessage(
      "No se pudo reproducir la nota de voz.",
    ),
    "voiceSecondsLeft": m287,
    "waitingCount": m288,
    "waitingForParentCheck": MessageLookupByLibrary.simpleMessage(
      "Esperando la revisión de tu padre o madre",
    ),
    "waitingForPhone": m289,
    "wearLabel": MessageLookupByLibrary.simpleMessage("Ponerse"),
    "wed": MessageLookupByLibrary.simpleMessage("MIÉ"),
    "weekdayFri": MessageLookupByLibrary.simpleMessage("Vie"),
    "weekdayMon": MessageLookupByLibrary.simpleMessage("Lun"),
    "weekdaySat": MessageLookupByLibrary.simpleMessage("Sáb"),
    "weekdaySun": MessageLookupByLibrary.simpleMessage("Dom"),
    "weekdayThu": MessageLookupByLibrary.simpleMessage("Jue"),
    "weekdayTue": MessageLookupByLibrary.simpleMessage("Mar"),
    "weekdayWed": MessageLookupByLibrary.simpleMessage("Mié"),
    "weeklyScreenTime": MessageLookupByLibrary.simpleMessage(
      "Tiempo de pantalla semanal",
    ),
    "whereIsCode": MessageLookupByLibrary.simpleMessage(
      "¿Dónde está el código?",
    ),
    "whereIsCodeBody": MessageLookupByLibrary.simpleMessage(
      "Pide a tu madre o padre que abra Safini → Familia → Añadir hijo. Apunta la cámara al código QR o escribe el código de 4 caracteres, como K7PW.",
    ),
    "whereTheTimeWent": MessageLookupByLibrary.simpleMessage(
      "En qué se fue el tiempo",
    ),
    "whoAreWeSettingUp": MessageLookupByLibrary.simpleMessage(
      "¿A quién configuramos?",
    ),
    "whoSection": MessageLookupByLibrary.simpleMessage("Quién"),
    "winBannerHint": MessageLookupByLibrary.simpleMessage(
      "Compártelo con familia y amigos",
    ),
    "winFirstNote": MessageLookupByLibrary.simpleMessage(
      "¡La primera! Así empieza un hábito",
    ),
    "winFirstUnit": MessageLookupByLibrary.simpleMessage("tarea hecha"),
    "winShareButton": MessageLookupByLibrary.simpleMessage("Compartir"),
    "winShareShowName": MessageLookupByLibrary.simpleMessage(
      "Mostrar el nombre",
    ),
    "winShareShowNameHint": MessageLookupByLibrary.simpleMessage(
      "Solo el nombre. Sin foto ni lugar.",
    ),
    "winShareTitle": MessageLookupByLibrary.simpleMessage("Compartir el logro"),
    "winStreakNote": MessageLookupByLibrary.simpleMessage(
      "Una tarea hecha cada día",
    ),
    "winStreakUnit": m290,
    "winWeekNote": m291,
    "winWeekUnit": m292,
    "wishForSomething": MessageLookupByLibrary.simpleMessage("Pide un deseo"),
    "wishLabel": MessageLookupByLibrary.simpleMessage("Deseo"),
    "wishNameHint": MessageLookupByLibrary.simpleMessage("Un balón"),
    "wishPriceLabel": MessageLookupByLibrary.simpleMessage("Vale"),
    "wishReviewBody": m293,
    "wishReviewTitle": m294,
    "wishSent": MessageLookupByLibrary.simpleMessage(
      "Deseo enviado. Tu padre o madre lo verá.",
    ),
    "wishSheetBody": MessageLookupByLibrary.simpleMessage(
      "Di cuánto vale. Tu padre o madre puede añadirlo a tu tienda.",
    ),
    "wishSheetTitle": MessageLookupByLibrary.simpleMessage("¿Qué deseas?"),
    "wornLabel": MessageLookupByLibrary.simpleMessage("Puesto"),
    "worthCoins": m295,
    "yearsOld": m296,
    "youNeedMoreCoins": m297,
    "youSuffix": m298,
    "yourAccount": MessageLookupByLibrary.simpleMessage("Tu cuenta"),
    "yourAvatar": MessageLookupByLibrary.simpleMessage("Tu avatar"),
    "yourChildren": MessageLookupByLibrary.simpleMessage("TUS HIJOS"),
    "yourName": MessageLookupByLibrary.simpleMessage("Tu nombre"),
    "yourOwnPrize": MessageLookupByLibrary.simpleMessage("Tu propio regalo"),
    "yoursLabel": MessageLookupByLibrary.simpleMessage("Tuyo"),
  };
}
