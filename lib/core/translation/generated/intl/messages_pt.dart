// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a pt locale. All the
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
  String get localeName => 'pt';

  static String m0(name) => "Adicionar para ${name}";

  static String m1(name) => "Adicionar à lista de ${name}";

  static String m2(age, gender) => "${age} anos • ${gender}";

  static String m3(age) => "Idade: ${age}";

  static String m4(app, minutes) => "${app} · ${minutes} min";

  static String m5(minutes) => "${minutes} min";

  static String m6(coins) => "Aprovar · pagar ${coins}";

  static String m7(name) => "Aprovada por ${name}";

  static String m8(when) => "Aprovada · ${when}";

  static String m9(name) => "${name} pediu para refazer";

  static String m10(time) => "${time} por dia em média";

  static String m11(count) =>
      "${Intl.plural(count, one: '1 moeda', other: '${count} moedas')}";

  static String m12(count) =>
      "${Intl.plural(count, one: '1 tarefa feita', other: '${count} tarefas feitas')}";

  static String m13(time) => "Os apps gerenciados estão pausados até ${time}.";

  static String m14(time) => "Reinicia: ${time}";

  static String m15(name) => "Progresso de ${name}";

  static String m16(done, total, coins) =>
      "${done} de ${total} feitas hoje · ${coins} moedas esperando";

  static String m17(name) => "O resto, ${name} pede a você";

  static String m18(name) => "O que ${name} pode usar";

  static String m19(time) => "${time} todo dia";

  static String m20(count) =>
      "${Intl.plural(count, zero: 'Nenhum ainda', one: '1 app', other: '${count} apps')}";

  static String m21(name, time) => "${name} está pedindo · há ${time}";

  static String m22(name) => "${name} está pedindo · agora";

  static String m23(app, name) => "${name} pede ${app}";

  static String m24(count) => "Pede para abrir · ${count}";

  static String m25(name) => "Como vai funcionar o celular de ${name}?";

  static String m26(name) =>
      "Ligações, mensageiros e apps da escola ficam abertos. O resto só com sua permissão: ${name} vai pedir.";

  static String m27(coins, minutes, name, wait) =>
      "Sem resposta em ${wait} min, ${name} pode abrir por ${minutes} min por ${coins}.";

  static String m28(coins, minutes) =>
      "Pode abrir por ${minutes} min por ${coins}";

  static String m29(wait, name, coins) =>
      "Sem resposta em ${wait} min, ${name} poderá abrir por ${coins}";

  static String m30(wait) => "Sem resposta em ${wait} minutos";

  static String m31(name) =>
      "Jogos e apps novos no celular de ${name} ficam fechados até você liberar. ${name} pede e você responde com um toque.";

  static String m32(date) => "Ativo desde ${date}";

  static String m33(time) => "${time} por dia";

  static String m34(name) =>
      "Hoje tudo funciona como antes no celular de ${name}. Conte as novas regras, por exemplo:";

  static String m35(step, total) => "Passo ${step} de ${total}";

  static String m36(name) =>
      "Abrir agora todos os apps do telefone de ${name}? Se ativar de novo, começa no dia seguinte.";

  static String m37(name) =>
      "Para ativar, atualize o Safini no celular de ${name}.";

  static String m38(time) => "${time} nesta semana";

  static String m39(name) => "O que ${name} usou nesta semana";

  static String m40(time) => "Limite atual: ${time} por dia";

  static String m41(name) => "O código de ${name} está pronto";

  static String m42(count) =>
      "${Intl.plural(count, one: '${count} moeda', other: '${count} moedas')}";

  static String m43(count) =>
      "${Intl.plural(count, one: '1 moeda', other: '${count} moedas')}";

  static String m44(count) =>
      "${Intl.plural(count, one: '1 moeda', other: '${count} moedas')}";

  static String m45(count) =>
      "${Intl.plural(count, one: 'Prêmio de ${count} moeda', other: 'Prêmio de ${count} moedas')}";

  static String m46(name) => "${name} · tempo diário";

  static String m47(time) => "Limite diário · ${time}";

  static String m48(name) => "Editar ${name}";

  static String m49(date, time) => "Expira: ${date}, ${time}";

  static String m50(name) => "Tudo o que o Fini fez por ${name}";

  static String m51(name) => "Adicionar meta para ${name}";

  static String m52(time) => "Liberar ${time} por dia";

  static String m53(time) =>
      "O Fini não sabe o que é. Até você escolher, apps novos dividem ${time} por dia.";

  static String m54(time) => "Divide os ${time} por dia.";

  static String m55(name, minutes) => "${name} pede mais ${minutes} minutos";

  static String m56(app, time) => "Baixar ${app} para ${time} por dia?";

  static String m57(app, time) => "Aumentar ${app} para ${time} por dia?";

  static String m58(goal) => "${goal}: o tempo de hoje acabou.";

  static String m59(app) => "App novo: ${app}. Onde ele entra?";

  static String m60(app, category) => "Colocar ${app} em ${category}?";

  static String m61(app, time) => "${app}: ${time} por dia só dele";

  static String m62(app) => "Bloqueou ${app}";

  static String m63(minutes) => "Deu ${minutes} min extras";

  static String m64(app, time) => "Definiu ${app} em ${time} por dia";

  static String m65(name) => "Enviou um recado para ${name}";

  static String m66(app, category) => "${app} → ${category}";

  static String m67(app, category) => "Adicionou ${app} a ${category}";

  static String m68(app) => "Desbloqueou ${app}";

  static String m69(minutes) => "Dar ${minutes} min";

  static String m70(name) => "Agora vamos conectar o celular de ${name}.";

  static String m71(name) =>
      "O Fini começa quando o celular de ${name} estiver conectado.";

  static String m72(category) => "Não é ${category}";

  static String m73(name) => "Pausar o Fini para ${name}";

  static String m74(child) => "A semana de ${child}";

  static String m75(name) => "Religar o Fini para ${name}";

  static String m76(minutes) =>
      "Até ${minutes} min por dia se a criança se esforçou";

  static String m77(name) =>
      "Escolha uma meta para ${name} e eu cuido do resto.";

  static String m78(name) =>
      "Estou cuidando de ${name}. Próximo passinho na segunda.";

  static String m79(name) =>
      "Estou pausado para ${name}. Todas as regras continuam iguais.";

  static String m80(count) =>
      "${Intl.plural(count, one: '1 coisa precisa de você.', other: '${count} coisas precisam de você.')}";

  static String m81(name) => "Vou sugerir mudanças para ${name}; você decide.";

  static String m82(on, total) => "${on} de ${total} ligados";

  static String m83(count) =>
      "${Intl.plural(count, zero: 'Nada ainda hoje', one: '1 coisa hoje', other: '${count} coisas hoje')}";

  static String m84(count) =>
      "${Intl.plural(count, one: 'Teste grátis · falta ${count} dia', other: 'Teste grátis · faltam ${count} dias')}";

  static String m85(app, used, needed) =>
      "${app}: ${used} hoje, a tarefa pedia ${needed}.";

  static String m86(count) =>
      "${Intl.plural(count, one: '1 prêmio', other: '${count} prêmios')}";

  static String m87(name) => "Remover ${name}?";

  static String m88(count) =>
      "${Intl.plural(count, one: '1 tarefa hoje', other: '${count} tarefas hoje')}";

  static String m89(done, total) => "${done} de ${total}";

  static String m90(length) =>
      "É mais fácil avaliar o Safini Pro depois de algumas semanas reais em casa do que pelo preço. Então ele é seu grátis por ${length}, e depois você decide.";

  static String m91(length) => "Pegar ${length} grátis";

  static String m92(target) => "Ir para ${target} agora";

  static String m93(time) => "${time} por dia";

  static String m94(target) => "Na meta: ${target} por dia. Mantenho assim.";

  static String m95(target) =>
      "No iPhone não vejo o tempo dos apps, então a meta vale como definida: ${target} por dia, sem passos.";

  static String m96(target) =>
      "Começa amanhã com ${target}. Espere alguma resistência nos primeiros dias.";

  static String m97(current, next, weeks) =>
      "O limite de hoje é ${current}. Na próxima segunda vai para ${next}, a meta em ${weeks} semanas.";

  static String m98(start, target, weeks) =>
      "Hoje cerca de ${start} por dia. Um passinho toda segunda, ${target} em ${weeks} semanas.";

  static String m99(name) =>
      "Começo a observar quando o celular de ${name} conectar.";

  static String m100(seen, total, name) =>
      "Observando: dia ${seen} de ${total}. Depois o plano começa pelo que ${name} realmente usa.";

  static String m101(from, to) => "Telas desligadas ${from}-${to}";

  static String m102(n) => "sem ${n}";

  static String m103(from, to) => "${from}-${to}";

  static String m104(name) => "Limitar ${name}?";

  static String m105(name) => "${name} agora está bloqueado";

  static String m106(count) =>
      "${Intl.plural(count, zero: 'Nenhum app', one: '1 app', other: '${count} apps')}";

  static String m107(name) =>
      "Quando ${name} abrir o Safini no celular, os apps instalados aparecem aqui.";

  static String m108(name) =>
      "A Apple não deixa o Safini ler a lista de apps do iPhone de ${name}, então ainda não dá para escolher limites nesta tela.";

  static String m109(date) => "Última sincronização ${date}";

  static String m110(name) => "Tudo instalado no celular de ${name}";

  static String m111(name) => "Olá, ${name}!";

  static String m112(date) => "até ${date}";

  static String m113(date) => "Apps de diversão até ${date}";

  static String m114(count) =>
      "${Intl.plural(count, one: '1 meta', other: '${count} metas')}";

  static String m115(band) =>
      "O Fini preencheu para ${band} anos. Mude o que quiser, é um toque.";

  static String m116(count, name) =>
      "${Intl.plural(count, one: 'Um plano devolve a ${name} cerca de 1 hora por semana para sono, escola e amigos.', other: 'Um plano devolve a ${name} cerca de ${count} horas por semana para sono, escola e amigos.')}";

  static String m117(name) =>
      "\"Agora\" é o seu palpite. O Fini usa os números reais de ${name} quando o celular conectar.";

  static String m118(name) =>
      "Tarefas concluídas dão moedas. Você aprova com um toque e ${name} gasta em minutos ou presentes.";

  static String m119(name) => "${name} ganha tempo extra";

  static String m120(name) =>
      "Instale o Safini no celular de ${name} e escaneie o código. O plano começa na hora.";

  static String m121(name) => "Conecte o celular de ${name}";

  static String m122(name) => "Qual celular ${name} usa?";

  static String m123(name) =>
      "O Fini baixa um pouco o limite toda segunda, para ${name} se adaptar. Comece suave; dá para acelerar em qualquer semana.";

  static String m124(count) =>
      "${Intl.plural(count, one: 'Um passinho toda segunda, 1 semana', other: 'Um passinho toda segunda, ${count} semanas')}";

  static String m125(count) =>
      "${Intl.plural(count, one: 'Passos maiores, 1 semana', other: 'Passos maiores, ${count} semanas')}";

  static String m126(name) => "Plano de ${name}";

  static String m127(time, date) => "${time} por dia até ${date}";

  static String m128(time) => "${time} por dia a partir de amanhã";

  static String m129(from, to, goals) => "${from} → ${to} por dia · ${goals}";

  static String m130(name) => "${name} · hoje";

  static String m131(name, time) => "${name} chega a ${time} por dia";

  static String m132(band) => "Limites para ${band} anos";

  static String m133(from, to) => "Passos de segunda, de ${from} para ${to}";

  static String m134(name) =>
      "Um palpite basta. O Fini mede o número real quando o celular de ${name} conectar.";

  static String m135(name) =>
      "Quanto tempo ${name} passa nas telas em dia de aula?";

  static String m136(name) => "Defina as metas de ${name}";

  static String m137(step, total) => "${step} de ${total}";

  static String m138(time, name) => "Com ${time} por dia, ${name} vai passar";

  static String m139(now, age, target, freed) =>
      "Pela sua resposta: ${now} por dia dos ${age} aos 18. Um plano de ${target} por dia libera ${freed} por dia, 7 dias por semana.";

  static String m140(count) =>
      "${Intl.plural(count, one: '1 semana', other: '${count} semanas')}";

  static String m141(years) => "${years} anos";

  static String m142(name) =>
      "Escolha um app do catálogo do Safini. ${name} vincula o app instalado correspondente na configuração do Tempo de Uso no iPhone.";

  static String m143(apps) => "${apps} · acabou o tempo de hoje";

  static String m144(minutes) => "Pedir ${minutes} ao responsável";

  static String m145(parent, minutes) => "${parent} disse sim: +${minutes}";

  static String m146(minutes) => "Sim: +${minutes}. Suas tarefas estão feitas.";

  static String m147(limit) =>
      "O plano da sua família é ${limit} de jogos por dia.";

  static String m148(limit) => "O plano da sua família é ${limit} por dia.";

  static String m149(limit) =>
      "O plano da sua família é ${limit} de rolagem por dia.";

  static String m150(time) => "+${time} com moedas";

  static String m151(name, time) => "${name} ainda tem ${time} hoje";

  static String m152(time) => "Volta às ${time}";

  static String m153(time) => "${time} por dia";

  static String m154(time) => "Faltam ${time} hoje";

  static String m155(step, total) => "${step} de ${total}";

  static String m156(name, time) => "${name} usou ${time} hoje";

  static String m157(time) => "Telas descansando até ${time}";

  static String m158(time) => "Hora do jantar até ${time}";

  static String m159(time) => "Hora da escola até ${time}";

  static String m160(name) => "Apps de ${name}";

  static String m161(level) => "Herói nível ${level}";

  static String m162(level) => "Nível ${level}";

  static String m163(name) => "Celular de ${name} · hoje";

  static String m164(time) => "Aqui desde ${time}";

  static String m165(child) =>
      "Primeiro conecte o celular de ${child} ao Safini.";

  static String m166(time) => "Sem conexão desde ${time}";

  static String m167(child) =>
      "Ative a localização para ver onde está o celular de ${child}. ${child} vai precisar permitir e sempre verá que está ativa.";

  static String m168(child) =>
      "A localização está desligada no celular de ${child}.";

  static String m169(child) =>
      "Esperando ${child} permitir a localização no celular.";

  static String m170(name) => "Excluir “${name}”?";

  static String m171(meters) => "Raio: ${meters} m";

  static String m172(child) =>
      "Você recebe um aviso quando ${child} chegar ou sair.";

  static String m173(count) =>
      "${Intl.plural(count, one: '${count} minuto', other: '${count} minutos')}";

  static String m174(minutes) => "Faltam ${minutes} min";

  static String m175(minutes) => "Faltam ${minutes} min hoje";

  static String m176(minutes) =>
      "${Intl.plural(minutes, one: 'Falta 1 minuto', other: 'Faltam ${minutes} minutos')}";

  static String m177(count) =>
      "${Intl.plural(count, one: 'Falta 1 moeda', other: 'Faltam ${count} moedas')}";

  static String m178(app) => "A maior parte em ${app}";

  static String m179(count) =>
      "${Intl.plural(count, one: 'Sequência de 1 dia', other: 'Sequência de ${count} dias')}";

  static String m180(name) => "O que você quer mudar para ${name}?";

  static String m181(from, to) =>
      "Das ${from} às ${to}, os apps ficam fechados.";

  static String m182(name) =>
      "Quando o celular de ${name} conectar, eu aprendo como é um dia normal. Nada muda ainda.";

  static String m183(age) =>
      "Não sabe? Estes são os pontos de partida que sugerimos para ${age} anos. Você pode mudar quando quiser.";

  static String m184(day) => "Dia ${day}";

  static String m185(name) =>
      "Onde você quer chegar. O Fini leva ${name} até lá passo a passo.";

  static String m186(total) => "de ${total}";

  static String m187(name, coins) => "${name} · pago ${coins}";

  static String m188(name) => "Instale o Safini no celular de ${name}";

  static String m189(link, code) =>
      "Abra este link no seu celular para conectá-lo ao Safini: ${link}\nSe pedir um código, escolha \"Sou criança\" e digite ${code}.";

  static String m190(link, code) =>
      "Entre na nossa família no Safini: ${link}\nSe pedir um código, digite ${code}. O convite vale por 24 horas.";

  static String m191(name) =>
      "${name}: os apps estão fechados. Ligações e mensagens funcionam.";

  static String m192(name) => "${name}: pausa de quanto tempo?";

  static String m193(time) => "Em pausa até ${time}";

  static String m194(percent) => "${percent}% para o próximo nível";

  static String m195(name) => "O celular de ${name} está conectado!";

  static String m196(child) =>
      "Marque a escola no mapa. Você recebe um aviso quando ${child} chegar ou sair.";

  static String m197(child) => "Saiba quando ${child} chegar à escola";

  static String m198(to) => "A meta vale como definida: ${to} por dia.";

  static String m199(from, to) =>
      "${from} acabou todo dia na semana passada. Aliviar para ${to} por uma semana?";

  static String m200(to) =>
      "O limite nunca acabou na semana passada. Ir para ${to} por dia agora?";

  static String m201(to) => "Pulou para a meta: ${to} por dia.";

  static String m202(to) =>
      "O plano começou em ${to} por dia, depois de observar.";

  static String m203(from, to, target) =>
      "Passo de segunda: de ${from} para ${to} por dia, rumo a ${target}.";

  static String m204(used, limit) => "${used} de ${limit} hoje";

  static String m205(limit) => "${limit} esgotado hoje";

  static String m206(coins) =>
      "${coins} reservadas. Marque como entregue quando der.";

  static String m207(name, prize) => "${name} pediu ${prize}";

  static String m208(name) =>
      "Quando ${name} pede um presente, as moedas ficam reservadas. Marque como entregue quando der, ou recuse e as moedas voltam.";

  static String m209(name) => "${name} pediu";

  static String m210(name) =>
      "Presentes de verdade para ${name} juntar moedas. Você entrega.";

  static String m211(name) => "Presentes de ${name}";

  static String m212(date) => "Ativo até ${date}";

  static String m213(name) =>
      "O Safini Pro terminou. O plano grátis cobre um filho, então os limites de apps, o tempo diário e as tarefas repetidas de ${name} estão pausados. Nada foi apagado: com o Pro, tudo volta como estava.";

  static String m214(name) => "Os limites de ${name} estão pausados";

  static String m215(price) => "${price} por mês";

  static String m216(price) => "${price} por ano";

  static String m217(date) => "Renova em ${date}";

  static String m218(percent) => "Economize ${percent}%";

  static String m219(count) =>
      "${Intl.plural(count, one: '${count} dia grátis', other: '${count} dias grátis')}";

  static String m220(count) =>
      "${Intl.plural(count, one: '${count} mês grátis', other: '${count} meses grátis')}";

  static String m221(trial, price) => "${trial}, depois ${price}";

  static String m222(date) => "Teste grátis até ${date}";

  static String m223(count) =>
      "${Intl.plural(count, one: '${count} semana grátis', other: '${count} semanas grátis')}";

  static String m224(count) =>
      "${Intl.plural(count, one: '${count} ano grátis', other: '${count} anos grátis')}";

  static String m225(name) => "O que muda para ${name}";

  static String m226(price) =>
      "${price} pelo mês. Cancele antes e você não paga nada.";

  static String m227(price) =>
      "${price} pelo ano. Cancele antes e você não paga nada.";

  static String m228(code) => "Código ${code} aplicado";

  static String m229(count) =>
      "${Intl.plural(count, one: '1 dia', other: '${count} dias')}";

  static String m230(name, target, date) =>
      "Plano de ${name} · ${target} por dia até ${date}";

  static String m231(length) => "${length} grátis";

  static String m232(length) => "${length} com desconto";

  static String m233(count) =>
      "${Intl.plural(count, one: '1 mês', other: '${count} meses')}";

  static String m234(price) => "${price} por mês";

  static String m235(price) => "Só ${price} por semana";

  static String m236(price) => "${price} por ano";

  static String m237(length) => "Noites mais tranquilas, grátis por ${length}";

  static String m238(length) => "Comece o plano grátis por ${length}";

  static String m239(length) => "Teste o Safini Pro grátis por ${length}";

  static String m240(date) => "Hoje, ${date}";

  static String m241(first, length, price) =>
      "${first} por ${length}, depois ${price} por mês. Cancele quando quiser.";

  static String m242(first, length, price) =>
      "${first} por ${length}, depois ${price} por ano. Cancele quando quiser.";

  static String m243(price) => "${price} por mês. Cancele quando quiser.";

  static String m244(length, price) =>
      "${length} grátis, depois ${price} por ano. Cancele quando quiser.";

  static String m245(price) => "${price} por ano. Cancele quando quiser.";

  static String m246(count) =>
      "${Intl.plural(count, one: '1 ano', other: '${count} anos')}";

  static String m247(name) => "Sem contato com o celular de ${name}";

  static String m248(name) => "O Safini não vê o tempo no celular de ${name}";

  static String m249(name) =>
      "O celular de ${name} não está conectado ao Safini";

  static String m250(name) => "${name} ainda não usou o celular hoje";

  static String m251(name) => "${name} ainda não usou o celular hoje";

  static String m252(name) => "O Safini foi desconectado no celular de ${name}";

  static String m253(name) =>
      "Digite no celular novo de ${name}, em \"Sou criança\". Moedas, tarefas e histórico vão junto, e o celular antigo deixa de ter limites.";

  static String m254(cost, time) =>
      "A criança pode gastar ${cost} moedas para liberar ${time} além do limite diário.";

  static String m255(minutes) => "Faltam ${minutes} min";

  static String m256(name) =>
      "Isso exclui para sempre a conta de ${name} e todos os dados, incluindo tarefas, moedas e configurações de apps. Não dá para desfazer.";

  static String m257(name) => "Remover a conta de ${name}?";

  static String m258(name) => "A conta de ${name} foi excluída para sempre.";

  static String m259(name) => "Salvar para ${name}";

  static String m260(name) => "Salvo para ${name}";

  static String m261(name) => "Enviar para o celular de ${name}";

  static String m262(time) => "Hoje foram cerca de ${time} nesse espaço";

  static String m263(count) => "Mostrar todos os ${count} apps";

  static String m264(code) => "Código ${code} · os limites desligam";

  static String m265(name) => "${name} quer sair";

  static String m266(count) =>
      "${Intl.plural(count, one: 'Código errado. Resta 1 tentativa.', other: 'Código errado. Restam ${count} tentativas.')}";

  static String m267(count) =>
      "${Intl.plural(count, one: '1 tarefa', other: '${count} tarefas')}";

  static String m268(app, used, needed) =>
      "Fini: ${app}, ${used} de ${needed} hoje";

  static String m269(note) => "Fini: ${note}";

  static String m270(tasks, coins) => "${tasks} · ${coins}";

  static String m271(scope, tasks) => "${scope} · ${tasks}";

  static String m272(tasks, coins) => "${tasks} · ${coins}";

  static String m273(time) => "Faltam ${time}";

  static String m274(time) => "${time} usado";

  static String m275(count) => "Faltam ${count}";

  static String m276(step, total) => "${step} de ${total}";

  static String m277(name) =>
      "Sem cobranças surpresa. Ative as notificações para receber o aviso e os pedidos de tarefa de ${name}.";

  static String m278(date) => "${date}, 2 dias antes";

  static String m279(name) => "${name} pede tempo";

  static String m280(name, length) =>
      "O Fini cuida do plano de ${name} grátis por ${length}. Se não ajudar em casa, você não paga nada.";

  static String m281(name) =>
      "Digite no celular de ${name}, em \"Sou criança\".";

  static String m282(used, limit) => "${used} usado / ${limit} limite";

  static String m283(used) => "${used} · sem limite";

  static String m284(used, limit) => "${used} de ${limit}";

  static String m285(used, limit) => "${used} de ${limit} · passou";

  static String m286(time) => "${time} hoje";

  static String m287(seconds) => "Faltam ${seconds}s";

  static String m288(count) =>
      "${Intl.plural(count, one: '1 aguardando', other: '${count} aguardando')}";

  static String m289(name) => "Aguardando o celular de ${name}…";

  static String m290(count) =>
      "${Intl.plural(count, one: 'dia seguido', other: 'dias seguidos')}";

  static String m291(coins) =>
      "${Intl.plural(coins, one: '${coins} moeda ganha', other: '${coins} moedas ganhas')}";

  static String m292(count) =>
      "${Intl.plural(count, one: 'tarefa nesta semana', other: 'tarefas nesta semana')}";

  static String m293(name) => "Defina um preço e ele entra na loja de ${name}.";

  static String m294(name, prize) => "${name} deseja ${prize}";

  static String m295(name, coins) => "${name} · vale ${coins}";

  static String m296(age) =>
      "${Intl.plural(age, one: '1 ano', other: '${age} anos')}";

  static String m297(count) =>
      "${Intl.plural(count, one: 'Falta 1 moeda.', other: 'Faltam ${count} moedas.')}";

  static String m298(name) => "${name} (você)";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "achievements": MessageLookupByLibrary.simpleMessage("Conquistas"),
    "activeTasks": MessageLookupByLibrary.simpleMessage("Tarefas ativas"),
    "addAChild": MessageLookupByLibrary.simpleMessage("Adicionar criança"),
    "addAPrize": MessageLookupByLibrary.simpleMessage("Adicionar presente"),
    "addAnApp": MessageLookupByLibrary.simpleMessage("Adicionar um app"),
    "addAnAppLimit": MessageLookupByLibrary.simpleMessage(
      "Adicionar limite de app",
    ),
    "addAnotherApp": MessageLookupByLibrary.simpleMessage(
      "Adicionar outro app",
    ),
    "addAnotherChild": MessageLookupByLibrary.simpleMessage(
      "Adicionar outro filho",
    ),
    "addAppAction": MessageLookupByLibrary.simpleMessage("Adicionar app"),
    "addChild": MessageLookupByLibrary.simpleMessage("Adicionar criança"),
    "addLimitAction": MessageLookupByLibrary.simpleMessage("Adicionar limite"),
    "addPhoto": MessageLookupByLibrary.simpleMessage("Adicionar foto"),
    "addPrizeFor": m0,
    "addShort": MessageLookupByLibrary.simpleMessage("Adicionar"),
    "addToEveryonesList": MessageLookupByLibrary.simpleMessage(
      "Adicionar para todos",
    ),
    "addToList": m1,
    "addToStore": MessageLookupByLibrary.simpleMessage("Adicionar à loja"),
    "admin": MessageLookupByLibrary.simpleMessage("Admin"),
    "ageAndGender": m2,
    "ageFieldLabel": MessageLookupByLibrary.simpleMessage("Idade"),
    "ageLabel": m3,
    "ageMustBeInteger": MessageLookupByLibrary.simpleMessage(
      "A idade deve ser um número inteiro.",
    ),
    "ageRange": MessageLookupByLibrary.simpleMessage(
      "A idade deve ser entre 0 e 18.",
    ),
    "ageRequired": MessageLookupByLibrary.simpleMessage(
      "A idade é obrigatória.",
    ),
    "alertDigestSubtitle": MessageLookupByLibrary.simpleMessage(
      "Toda noite, e no domingo a semana inteira",
    ),
    "alertDigestTitle": MessageLookupByLibrary.simpleMessage(
      "Resumo do dia e da semana",
    ),
    "alertLimitsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Quando o tempo de uma criança acaba",
    ),
    "alertLimitsTitle": MessageLookupByLibrary.simpleMessage("Limite atingido"),
    "alertSaveFailed": MessageLookupByLibrary.simpleMessage(
      "Não foi possível salvar. Verifique a conexão e tente de novo.",
    ),
    "alertSubmissionsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Aviso assim que uma tarefa é enviada",
    ),
    "alertSubmissionsTitle": MessageLookupByLibrary.simpleMessage(
      "Novos envios",
    ),
    "alertsAlwaysOn": MessageLookupByLibrary.simpleMessage(
      "Alertas sobre a proteção no celular da criança ficam sempre ativos.",
    ),
    "allAppsButton": MessageLookupByLibrary.simpleMessage("Todos os apps"),
    "allCaughtUp": MessageLookupByLibrary.simpleMessage("Tudo em dia"),
    "allDoneToday": MessageLookupByLibrary.simpleMessage("Tudo feito hoje"),
    "allDoneTodayBody": MessageLookupByLibrary.simpleMessage(
      "Todas as tarefas foram aprovadas e as moedas estão na sua carteira.",
    ),
    "allTasks": MessageLookupByLibrary.simpleMessage("Todas as tarefas"),
    "alwaysAllowedNoRedemption": MessageLookupByLibrary.simpleMessage(
      "Sempre liberado · sem moedas",
    ),
    "appLimits": MessageLookupByLibrary.simpleMessage("Limites de apps"),
    "appLimitsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Defina limites diários de tela",
    ),
    "appLock": MessageLookupByLibrary.simpleMessage("Bloqueio do app"),
    "appLockChange": MessageLookupByLibrary.simpleMessage("Mudar PIN"),
    "appLockChanged": MessageLookupByLibrary.simpleMessage("PIN atualizado"),
    "appLockConfirmNewPin": MessageLookupByLibrary.simpleMessage(
      "Digite o novo PIN de novo",
    ),
    "appLockConfirmPin": MessageLookupByLibrary.simpleMessage("Digite de novo"),
    "appLockCreatePin": MessageLookupByLibrary.simpleMessage(
      "Escolha um PIN de 4 dígitos",
    ),
    "appLockCurrentPin": MessageLookupByLibrary.simpleMessage(
      "Digite seu PIN atual",
    ),
    "appLockDisabled": MessageLookupByLibrary.simpleMessage(
      "Bloqueio desativado",
    ),
    "appLockEnabled": MessageLookupByLibrary.simpleMessage("Bloqueio ativado"),
    "appLockEnterPin": MessageLookupByLibrary.simpleMessage("Digite seu PIN"),
    "appLockForgot": MessageLookupByLibrary.simpleMessage(
      "Saia e entre de novo. Isso apaga o PIN deste celular.",
    ),
    "appLockForgotAction": MessageLookupByLibrary.simpleMessage(
      "Esqueceu a senha?",
    ),
    "appLockInvalidPin": MessageLookupByLibrary.simpleMessage("Use 4 dígitos"),
    "appLockLockout": MessageLookupByLibrary.simpleMessage(
      "Muitas tentativas. Aguarde um pouco.",
    ),
    "appLockMismatch": MessageLookupByLibrary.simpleMessage(
      "Os PINs não conferem. Tente de novo.",
    ),
    "appLockNewPin": MessageLookupByLibrary.simpleMessage(
      "Escolha um novo PIN",
    ),
    "appLockOff": MessageLookupByLibrary.simpleMessage("Desativado"),
    "appLockOffHint": MessageLookupByLibrary.simpleMessage(
      "Um PIN de 4 dígitos fica só neste celular. Saia da conta para redefinir.",
    ),
    "appLockOn": MessageLookupByLibrary.simpleMessage("Ativado"),
    "appLockSignOut": MessageLookupByLibrary.simpleMessage("Sair"),
    "appLockSignOutFailed": MessageLookupByLibrary.simpleMessage(
      "Não foi possível sair. Tente de novo.",
    ),
    "appLockStorageError": MessageLookupByLibrary.simpleMessage(
      "Não foi possível salvar o PIN neste celular.",
    ),
    "appLockSubtitle": MessageLookupByLibrary.simpleMessage(
      "Pedir um PIN ao abrir o Safini",
    ),
    "appLockWrongPin": MessageLookupByLibrary.simpleMessage(
      "Esse PIN não confere",
    ),
    "appName": MessageLookupByLibrary.simpleMessage("SAFINI"),
    "appRuleChildChanged": MessageLookupByLibrary.simpleMessage(
      "A criança selecionada mudou. Feche esta regra e abra de novo.",
    ),
    "appTimeItem": m4,
    "appTimeMinutes": m5,
    "appTimeTab": MessageLookupByLibrary.simpleMessage("Tempo de app"),
    "approve": MessageLookupByLibrary.simpleMessage("Aprovar"),
    "approvePayCoins": m6,
    "approvedBy": m7,
    "approvedLabel": MessageLookupByLibrary.simpleMessage("Aprovada"),
    "approvedTaskConflict": MessageLookupByLibrary.simpleMessage(
      "Tarefas aprovadas não podem ser editadas nem excluídas.",
    ),
    "approvedWhen": m8,
    "apps": MessageLookupByLibrary.simpleMessage("Apps"),
    "arabic": MessageLookupByLibrary.simpleMessage("Árabe"),
    "askForPrize": MessageLookupByLibrary.simpleMessage("Pedir"),
    "askForSomethingNew": MessageLookupByLibrary.simpleMessage(
      "Peça algo novo e seu responsável pode adicionar à loja.",
    ),
    "askForThis": MessageLookupByLibrary.simpleMessage("Desbloquear agora"),
    "askParentToDeleteAccount": MessageLookupByLibrary.simpleMessage(
      "Para apagar sua conta, peça a um responsável.",
    ),
    "askToRedo": MessageLookupByLibrary.simpleMessage("Pedir para refazer"),
    "askedToRedoBy": m9,
    "askedToRedoLabel": MessageLookupByLibrary.simpleMessage(
      "Pediu para refazer",
    ),
    "avatarItem": MessageLookupByLibrary.simpleMessage("Item de avatar"),
    "avatarItemsTab": MessageLookupByLibrary.simpleMessage("Itens de avatar"),
    "avatarTabAccessories": MessageLookupByLibrary.simpleMessage("Acessórios"),
    "avatarTabCharacters": MessageLookupByLibrary.simpleMessage("Personagens"),
    "avatarTabHead": MessageLookupByLibrary.simpleMessage("Cabeça"),
    "avatarTabVehicles": MessageLookupByLibrary.simpleMessage("Veículos"),
    "averagePerDay": m10,
    "backToSignIn": MessageLookupByLibrary.simpleMessage("Voltar ao login"),
    "badgeCoins": m11,
    "badgeTasksDone": m12,
    "badges": MessageLookupByLibrary.simpleMessage("Medalhas"),
    "blockCompletely": MessageLookupByLibrary.simpleMessage(
      "Bloquear totalmente",
    ),
    "blockSegment": MessageLookupByLibrary.simpleMessage("Bloquear"),
    "bothParentsSee": MessageLookupByLibrary.simpleMessage(
      "Todos os adultos convidados veem as mesmas tarefas e podem aprová-las.",
    ),
    "budgetCardHint": MessageLookupByLibrary.simpleMessage(
      "Para todos os apps com limite, no total",
    ),
    "budgetCardTitle": MessageLookupByLibrary.simpleMessage("Tempo por dia"),
    "budgetEnabled": MessageLookupByLibrary.simpleMessage("Ativado"),
    "budgetExplanation": MessageLookupByLibrary.simpleMessage(
      "Quando o orçamento acaba, os apps gerenciados pausam. Os limites por app continuam valendo. Telefone, Mensagens e apps sem regras do Safini continuam disponíveis.",
    ),
    "budgetMinutesError": MessageLookupByLibrary.simpleMessage(
      "Digite um número inteiro de 0 a 1440.",
    ),
    "budgetMinutesHint": MessageLookupByLibrary.simpleMessage(
      "0 minutos pausa os apps gerenciados.",
    ),
    "budgetNoFreeTime": MessageLookupByLibrary.simpleMessage("Sem tempo livre"),
    "budgetOffExplanation": MessageLookupByLibrary.simpleMessage(
      "Só os limites por app valem. O uso de hoje é mantido.",
    ),
    "budgetPaused": MessageLookupByLibrary.simpleMessage(
      "Os apps gerenciados estão pausados até o reinício diário.",
    ),
    "budgetPausedUntil": m13,
    "budgetRemaining": MessageLookupByLibrary.simpleMessage("Restante"),
    "budgetResetAt": m14,
    "budgetScope": MessageLookupByLibrary.simpleMessage(
      "Para apps gerenciados pelo Safini",
    ),
    "budgetUnavailable": MessageLookupByLibrary.simpleMessage(
      "Informações do orçamento indisponíveis. Puxe para atualizar.",
    ),
    "budgetUsageUnknown": MessageLookupByLibrary.simpleMessage(
      "Relatórios de uso no iPhone chegam em breve.",
    ),
    "budgetUsedToday": MessageLookupByLibrary.simpleMessage("Usado hoje"),
    "buyIt": MessageLookupByLibrary.simpleMessage("Comprar!"),
    "buyMoreTime": MessageLookupByLibrary.simpleMessage("Comprar mais tempo"),
    "buysLabel": MessageLookupByLibrary.simpleMessage("Compra"),
    "canBuyExtraTime": MessageLookupByLibrary.simpleMessage(
      "Pode comprar tempo extra",
    ),
    "canBuyExtraTimeHint": MessageLookupByLibrary.simpleMessage(
      "Desligado: o limite diário é final",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Cancelar"),
    "catAll": MessageLookupByLibrary.simpleMessage("Todas"),
    "catFitness": MessageLookupByLibrary.simpleMessage("Exercício"),
    "catHealth": MessageLookupByLibrary.simpleMessage("Saúde"),
    "catHome": MessageLookupByLibrary.simpleMessage("Casa"),
    "catLearn": MessageLookupByLibrary.simpleMessage("Aprender"),
    "catLogic": MessageLookupByLibrary.simpleMessage("Lógica"),
    "catOther": MessageLookupByLibrary.simpleMessage("Outra"),
    "catOutdoor": MessageLookupByLibrary.simpleMessage("Ao ar livre"),
    "catSchool": MessageLookupByLibrary.simpleMessage("Escola"),
    "categoryAll": MessageLookupByLibrary.simpleMessage("Todas"),
    "categoryFitness": MessageLookupByLibrary.simpleMessage("Exercício"),
    "categoryLearn": MessageLookupByLibrary.simpleMessage("Aprender"),
    "categoryLogic": MessageLookupByLibrary.simpleMessage("Lógica"),
    "changeAvatar": MessageLookupByLibrary.simpleMessage("Mudar avatar"),
    "changeLanguage": MessageLookupByLibrary.simpleMessage("Mudar idioma"),
    "changeOutfit": MessageLookupByLibrary.simpleMessage(
      "Mude roupa, cabelo e mais",
    ),
    "childCodeSub": MessageLookupByLibrary.simpleMessage(
      "Ele está no celular deles, no Safini",
    ),
    "childCodeTitle": MessageLookupByLibrary.simpleMessage(
      "Digite o código dos seus pais",
    ),
    "childInviteCodeTitle": MessageLookupByLibrary.simpleMessage(
      "Código para criança",
    ),
    "childProgressTitle": m15,
    "childTasksSubtitle": m16,
    "childUpdatedSuccess": MessageLookupByLibrary.simpleMessage(
      "Perfil da criança atualizado.",
    ),
    "chooseFromLibrary": MessageLookupByLibrary.simpleMessage(
      "Escolher da galeria",
    ),
    "chooseTaskBody": MessageLookupByLibrary.simpleMessage(
      "Comece com uma rotina pronta ou crie a sua.",
    ),
    "chooseTaskTitle": MessageLookupByLibrary.simpleMessage("Criar uma tarefa"),
    "chooseYourRole": MessageLookupByLibrary.simpleMessage("Escolha seu papel"),
    "cleanTheRoom": MessageLookupByLibrary.simpleMessage("Arrumar o quarto"),
    "close": MessageLookupByLibrary.simpleMessage("Fechar"),
    "closedModeAccept": MessageLookupByLibrary.simpleMessage("Aceitar"),
    "closedModeAllow": MessageLookupByLibrary.simpleMessage("Liberado"),
    "closedModeAllowedNote": m17,
    "closedModeAllowedTitle": m18,
    "closedModeAlways": m19,
    "closedModeAlwaysOpen": MessageLookupByLibrary.simpleMessage(
      "Sempre abertos",
    ),
    "closedModeAnswers": MessageLookupByLibrary.simpleMessage("Apps liberados"),
    "closedModeAppCount": m20,
    "closedModeAskedAgo": m21,
    "closedModeAskedNow": m22,
    "closedModeAsksFor": m23,
    "closedModeAsksSection": m24,
    "closedModeAsksTitle": MessageLookupByLibrary.simpleMessage(
      "Esperando resposta",
    ),
    "closedModeBlock": MessageLookupByLibrary.simpleMessage("Fechado"),
    "closedModeChangeLater": MessageLookupByLibrary.simpleMessage(
      "Você pode mudar isso quando quiser em Limites.",
    ),
    "closedModeChildMessage": MessageLookupByLibrary.simpleMessage(
      "“A partir de amanhã, jogos e apps são combinados com a gente. Se precisar de um, toque em Pedir na tela.”",
    ),
    "closedModeChoiceTitle": m25,
    "closedModeClosedBody": m26,
    "closedModeClosedTitle": MessageLookupByLibrary.simpleMessage(
      "Com permissão",
    ),
    "closedModeDone": MessageLookupByLibrary.simpleMessage("Pronto"),
    "closedModeEssentialsNote": MessageLookupByLibrary.simpleMessage(
      "Os apps coloridos ficam abertos. Toque para fechar. Chamadas e mensagens sempre funcionam.",
    ),
    "closedModeEssentialsTitle": MessageLookupByLibrary.simpleMessage(
      "O que fica aberto?",
    ),
    "closedModeFallbackNote": m27,
    "closedModeFallbackOff": MessageLookupByLibrary.simpleMessage(
      "Espera sua resposta",
    ),
    "closedModeFallbackOn": m28,
    "closedModeFallbackShort": m29,
    "closedModeFallbackTitle": m30,
    "closedModeFilterAll": MessageLookupByLibrary.simpleMessage("Todos"),
    "closedModeFilterLimit": MessageLookupByLibrary.simpleMessage("Limite"),
    "closedModeFiniGames": MessageLookupByLibrary.simpleMessage(
      "Jogos: 1 h por dia para todos",
    ),
    "closedModeFiniSuggests": MessageLookupByLibrary.simpleMessage(
      "Fini sugere",
    ),
    "closedModeForToday": MessageLookupByLibrary.simpleMessage("O dia todo"),
    "closedModeGotIt": MessageLookupByLibrary.simpleMessage("Entendi"),
    "closedModeNewBadge": MessageLookupByLibrary.simpleMessage("Novo"),
    "closedModeNewBody": m31,
    "closedModeNewPoints": MessageLookupByLibrary.simpleMessage(
      "Ligações e mensageiros sempre abertos\nOrganiza os apps em 2 minutos\nDesliga quando quiser",
    ),
    "closedModeNext": MessageLookupByLibrary.simpleMessage("Próximo"),
    "closedModeNo": MessageLookupByLibrary.simpleMessage("Não"),
    "closedModeNotNow": MessageLookupByLibrary.simpleMessage("Agora não"),
    "closedModeOff": MessageLookupByLibrary.simpleMessage("Desligado"),
    "closedModeOnRequest": MessageLookupByLibrary.simpleMessage("A pedido"),
    "closedModeOnSince": m32,
    "closedModeOpenBody": MessageLookupByLibrary.simpleMessage(
      "Os apps funcionam, e jogos e redes ganham um limite diário.",
    ),
    "closedModeOpenTitle": MessageLookupByLibrary.simpleMessage(
      "Tudo aberto, Fini limita",
    ),
    "closedModeOtherApps": MessageLookupByLibrary.simpleMessage("Outros apps"),
    "closedModePerDay": m33,
    "closedModeRecommended": MessageLookupByLibrary.simpleMessage(
      "Recomendado até 12 anos",
    ),
    "closedModeSave": MessageLookupByLibrary.simpleMessage("Salvar"),
    "closedModeSaveFailed": MessageLookupByLibrary.simpleMessage(
      "Não foi possível salvar. Verifique a internet e tente de novo.",
    ),
    "closedModeStartsBody": m34,
    "closedModeStartsTitle": MessageLookupByLibrary.simpleMessage(
      "Começa amanhã",
    ),
    "closedModeStepOf": m35,
    "closedModeSubtitle": MessageLookupByLibrary.simpleMessage(
      "O essencial aberto, o resto a pedido",
    ),
    "closedModeTileAllowed": MessageLookupByLibrary.simpleMessage("permitidos"),
    "closedModeTileNoAnswer": MessageLookupByLibrary.simpleMessage(
      "sem resposta",
    ),
    "closedModeTileOpen": MessageLookupByLibrary.simpleMessage("abertos"),
    "closedModeTry": MessageLookupByLibrary.simpleMessage("Experimentar"),
    "closedModeTurnOff": MessageLookupByLibrary.simpleMessage("Desativar"),
    "closedModeTurnOffAsk": m36,
    "closedModeUpdateChild": m37,
    "closedModeUsuallyNeeded": MessageLookupByLibrary.simpleMessage(
      "Normalmente necessários",
    ),
    "closedModeWeekEmpty": MessageLookupByLibrary.simpleMessage(
      "Ainda sem uso. Você pode organizar os apps depois em Limites.",
    ),
    "closedModeWeekTime": m38,
    "closedModeWeekTitle": m39,
    "closedModeWeekWasLimit": m40,
    "closedModeWeekWasPaused": MessageLookupByLibrary.simpleMessage(
      "Pausado no momento",
    ),
    "codeCopied": MessageLookupByLibrary.simpleMessage("Código copiado"),
    "codeIsReady": m41,
    "coinCount": m42,
    "coinCountShort": m43,
    "coins": MessageLookupByLibrary.simpleMessage("Moedas"),
    "coinsCount": m44,
    "coinsPaidAfterApproval": MessageLookupByLibrary.simpleMessage(
      "As moedas só são pagas depois que você aprova. Tarefas repetidas voltam no dia seguinte.",
    ),
    "coinsReward": m45,
    "coinsText": MessageLookupByLibrary.simpleMessage("Moedas"),
    "comingSoon": MessageLookupByLibrary.simpleMessage("Em breve!"),
    "comingSoonSubtitle": MessageLookupByLibrary.simpleMessage(
      "Estamos adicionando mais coisas legais. Volte depois!",
    ),
    "completeDailyQuests": MessageLookupByLibrary.simpleMessage(
      "Complete suas missões diárias para ganhar mais moedas!",
    ),
    "completed": MessageLookupByLibrary.simpleMessage("Concluídas"),
    "continueAction": MessageLookupByLibrary.simpleMessage("Continuar"),
    "copy": MessageLookupByLibrary.simpleMessage("Copiar"),
    "copyCode": MessageLookupByLibrary.simpleMessage("Copiar código"),
    "costsLabel": MessageLookupByLibrary.simpleMessage("Custa"),
    "createAnInviteCode": MessageLookupByLibrary.simpleMessage(
      "Criar código de convite",
    ),
    "createChildButton": MessageLookupByLibrary.simpleMessage("Criar perfil"),
    "createChildInviteCode": MessageLookupByLibrary.simpleMessage(
      "Criar código para criança",
    ),
    "createChildProfileSubtitle": MessageLookupByLibrary.simpleMessage(
      "Preencha os dados abaixo para adicionar uma criança à família.",
    ),
    "createChildProfileTitle": MessageLookupByLibrary.simpleMessage(
      "Criar perfil da criança",
    ),
    "createFamilyAction": MessageLookupByLibrary.simpleMessage(
      "Criar uma família",
    ),
    "createFamilySubtitle": MessageLookupByLibrary.simpleMessage(
      "Crie um espaço da família e convide outros",
    ),
    "createOrJoinFamily": MessageLookupByLibrary.simpleMessage(
      "Crie uma família ou entre com um código de convite.",
    ),
    "createParentInviteCode": MessageLookupByLibrary.simpleMessage(
      "Criar código para responsável",
    ),
    "createTaskAddButton": MessageLookupByLibrary.simpleMessage(
      "Adicionar tarefa",
    ),
    "createTaskCategoryDailyChore": MessageLookupByLibrary.simpleMessage(
      "Tarefa diária",
    ),
    "createTaskCategoryEducational": MessageLookupByLibrary.simpleMessage(
      "Educativa",
    ),
    "createTaskCategoryHobby": MessageLookupByLibrary.simpleMessage("Hobby"),
    "createTaskCategoryOther": MessageLookupByLibrary.simpleMessage("Outra"),
    "createTaskCategoryTitle": MessageLookupByLibrary.simpleMessage(
      "Categoria",
    ),
    "createTaskNameHint": MessageLookupByLibrary.simpleMessage(
      "ex.: Arrume seu quarto",
    ),
    "createTaskNameLabel": MessageLookupByLibrary.simpleMessage(
      "Nome da tarefa",
    ),
    "createTaskPickEmojiLabel": MessageLookupByLibrary.simpleMessage(
      "Escolha um emoji",
    ),
    "createTaskRewardLabel": MessageLookupByLibrary.simpleMessage(
      "Prêmio (Moedas de Tempo)",
    ),
    "createTaskSaveButton": MessageLookupByLibrary.simpleMessage("Salvar"),
    "createTaskSheetTitle": MessageLookupByLibrary.simpleMessage("Nova tarefa"),
    "customizeAvatar": MessageLookupByLibrary.simpleMessage(
      "Personalizar avatar",
    ),
    "dailyAllowanceFor": m46,
    "dailyChore": MessageLookupByLibrary.simpleMessage("Tarefa diária"),
    "dailyLimit": MessageLookupByLibrary.simpleMessage("Limite diário"),
    "dailyLimitAppRuleMeaning": MessageLookupByLibrary.simpleMessage(
      "O limite próprio de um app pode pará-lo antes.",
    ),
    "dailyLimitAvailableMeaning": MessageLookupByLibrary.simpleMessage(
      "Telefone, Mensagens e apps sem regras do Safini continuam disponíveis.",
    ),
    "dailyLimitSharedMeaning": MessageLookupByLibrary.simpleMessage(
      "Um único tempo compartilhado vale para todos os apps gerenciados pelo Safini.",
    ),
    "dailyLimitValue": m47,
    "dateToday": MessageLookupByLibrary.simpleMessage("Hoje"),
    "dateTomorrow": MessageLookupByLibrary.simpleMessage("Amanhã"),
    "dateYesterday": MessageLookupByLibrary.simpleMessage("Ontem"),
    "dayStreak": MessageLookupByLibrary.simpleMessage("Sequência de dias"),
    "deleteAccount": MessageLookupByLibrary.simpleMessage("Excluir conta"),
    "deleteAccountConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "Excluir conta?",
    ),
    "deleteAccountFailed": MessageLookupByLibrary.simpleMessage(
      "Sua sessão expirou. Entre de novo antes de excluir a conta.",
    ),
    "deleteAccountParentConfirmBody": MessageLookupByLibrary.simpleMessage(
      "Sua conta e seus dados pessoais serão excluídos para sempre. Se você for o único responsável, a família e toda a atividade das crianças também serão excluídas. Não dá para desfazer.",
    ),
    "deleteAccountRetry": MessageLookupByLibrary.simpleMessage(
      "A exclusão da conta está indisponível no momento. Tente de novo.",
    ),
    "deleteTaskBody": MessageLookupByLibrary.simpleMessage(
      "Não dá para desfazer.",
    ),
    "deleteTaskButton": MessageLookupByLibrary.simpleMessage("Excluir"),
    "deleteTaskTitle": MessageLookupByLibrary.simpleMessage("Excluir tarefa?"),
    "deletingAccount": MessageLookupByLibrary.simpleMessage(
      "Excluindo sua conta…",
    ),
    "detailsFieldLabel": MessageLookupByLibrary.simpleMessage("Detalhes"),
    "detailsSection": MessageLookupByLibrary.simpleMessage("Detalhes"),
    "displayNameFallback": MessageLookupByLibrary.simpleMessage(
      "Este responsável",
    ),
    "doHomework": MessageLookupByLibrary.simpleMessage("Fazer a lição de casa"),
    "doThisNext": MessageLookupByLibrary.simpleMessage("Faça agora"),
    "doneAction": MessageLookupByLibrary.simpleMessage("Pronto"),
    "doneTaskSheetTitle": MessageLookupByLibrary.simpleMessage("Tarefa feita"),
    "doneToday": MessageLookupByLibrary.simpleMessage("Feito hoje"),
    "earnMoreCoins": MessageLookupByLibrary.simpleMessage("Ganhe mais moedas"),
    "earnedToday": MessageLookupByLibrary.simpleMessage("Ganho hoje"),
    "edit": MessageLookupByLibrary.simpleMessage("Editar"),
    "editChild": MessageLookupByLibrary.simpleMessage("Editar criança"),
    "editMyProfile": MessageLookupByLibrary.simpleMessage("Editar meu perfil"),
    "editName": m48,
    "editPrize": MessageLookupByLibrary.simpleMessage("Editar presente"),
    "editProfile": MessageLookupByLibrary.simpleMessage("Editar perfil"),
    "editProfileSubtitle": MessageLookupByLibrary.simpleMessage(
      "Atualize os dados da criança abaixo.",
    ),
    "editTaskSheetTitle": MessageLookupByLibrary.simpleMessage("Editar tarefa"),
    "educational": MessageLookupByLibrary.simpleMessage("Educativa"),
    "emailHint": MessageLookupByLibrary.simpleMessage("voce@exemplo.com"),
    "emailLabel": MessageLookupByLibrary.simpleMessage("E-mail"),
    "emailRequired": MessageLookupByLibrary.simpleMessage(
      "Digite um e-mail válido",
    ),
    "emailSignInDescription": MessageLookupByLibrary.simpleMessage(
      "Use o e-mail e a senha de uma conta Safini existente.",
    ),
    "emailSignInTitle": MessageLookupByLibrary.simpleMessage(
      "Entrar com e-mail",
    ),
    "emptyActiveBody": MessageLookupByLibrary.simpleMessage(
      "Adicione uma com o botão abaixo.",
    ),
    "emptyDoneBody": MessageLookupByLibrary.simpleMessage(
      "Tarefas aprovadas aparecem aqui.",
    ),
    "emptyNoActiveTasks": MessageLookupByLibrary.simpleMessage(
      "Nenhuma tarefa ativa",
    ),
    "emptyNothingPaidYet": MessageLookupByLibrary.simpleMessage(
      "Nada pago ainda",
    ),
    "emptyNothingToReview": MessageLookupByLibrary.simpleMessage(
      "Nada para revisar",
    ),
    "emptyReviewBody": MessageLookupByLibrary.simpleMessage(
      "Novos envios aparecem aqui.",
    ),
    "enforcementActive": MessageLookupByLibrary.simpleMessage(
      "Os limites de apps estão ativos",
    ),
    "enforcementAttention": MessageLookupByLibrary.simpleMessage(
      "Os limites de apps precisam de atenção no celular da criança.",
    ),
    "enforcementNotConfigured": MessageLookupByLibrary.simpleMessage(
      "Configure os limites de apps no celular da criança.",
    ),
    "enforcementOffline": MessageLookupByLibrary.simpleMessage(
      "O aparelho da criança está offline ou parou de enviar dados. Verifique o celular.",
    ),
    "enforcementSignedOut": MessageLookupByLibrary.simpleMessage(
      "A criança saiu do Safini no celular. Os limites estão desligados até ela entrar de novo.",
    ),
    "enforcementUnknown": MessageLookupByLibrary.simpleMessage(
      "Não foi possível verificar a proteção. Toque para tentar de novo.",
    ),
    "english": MessageLookupByLibrary.simpleMessage("Inglês"),
    "equipped": MessageLookupByLibrary.simpleMessage("EM USO"),
    "everyAppSetUp": MessageLookupByLibrary.simpleMessage(
      "Todos os apps já estão configurados",
    ),
    "everythingIsWithParent": MessageLookupByLibrary.simpleMessage(
      "Está tudo com seu responsável",
    ),
    "everythingSent": MessageLookupByLibrary.simpleMessage("Tudo enviado"),
    "expiresLabel": m49,
    "expiresTonight": MessageLookupByLibrary.simpleMessage(
      "Use hoje, expira à meia-noite.",
    ),
    "extraAccessory": MessageLookupByLibrary.simpleMessage("Acessório"),
    "extraBackpack": MessageLookupByLibrary.simpleMessage("Mochila"),
    "extraHair": MessageLookupByLibrary.simpleMessage("Cabelo"),
    "extraHead": MessageLookupByLibrary.simpleMessage("Cabeça"),
    "extraOutfit": MessageLookupByLibrary.simpleMessage("Roupa"),
    "extraVehicle": MessageLookupByLibrary.simpleMessage("Veículo"),
    "extrasFootnote": MessageLookupByLibrary.simpleMessage(
      "Extras custam moedas uma vez só. Nada aqui muda suas tarefas.",
    ),
    "extrasSection": MessageLookupByLibrary.simpleMessage("Extras"),
    "faceSection": MessageLookupByLibrary.simpleMessage("Rosto"),
    "family": MessageLookupByLibrary.simpleMessage("Família"),
    "familyAdmin": MessageLookupByLibrary.simpleMessage("Admin da família"),
    "familyDecisionSubtitle": MessageLookupByLibrary.simpleMessage(
      "Crie o espaço da sua família e convide seus filhos para ganhar tempo de tela.",
    ),
    "familyLabel": MessageLookupByLibrary.simpleMessage("Família"),
    "finiActAlone": MessageLookupByLibrary.simpleMessage("Fini age sozinho"),
    "finiActAloneSub": MessageLookupByLibrary.simpleMessage(
      "Desligado: Fini pergunta antes de cada passo",
    ),
    "finiActivity": MessageLookupByLibrary.simpleMessage("Atividade"),
    "finiActivityEmpty": MessageLookupByLibrary.simpleMessage(
      "Nada ainda. O que o Fini fizer aparece aqui, com Desfazer.",
    ),
    "finiActivitySub": m50,
    "finiAddGoal": MessageLookupByLibrary.simpleMessage("Adicionar meta"),
    "finiAddGoalFor": m51,
    "finiAllSet": MessageLookupByLibrary.simpleMessage(
      "Tudo pronto! Ótimo começo.",
    ),
    "finiAllowApp": m52,
    "finiAlwaysAsks": MessageLookupByLibrary.simpleMessage(
      "Sempre pergunta a você",
    ),
    "finiAppCantSort": m53,
    "finiAppCategoryEducation": MessageLookupByLibrary.simpleMessage(
      "Aprendizado",
    ),
    "finiAppCategoryGames": MessageLookupByLibrary.simpleMessage("Jogos"),
    "finiAppCategoryOther": MessageLookupByLibrary.simpleMessage("Sem limite"),
    "finiAppCategoryShortVideo": MessageLookupByLibrary.simpleMessage(
      "Vídeos curtos",
    ),
    "finiAppCategorySocial": MessageLookupByLibrary.simpleMessage(
      "Redes sociais",
    ),
    "finiAppCategoryVideo": MessageLookupByLibrary.simpleMessage("Vídeo"),
    "finiAppSortedBlocked": MessageLookupByLibrary.simpleMessage(
      "Esse tempo está bloqueado por enquanto, então o app também.",
    ),
    "finiAppSortedShares": m54,
    "finiApprove": MessageLookupByLibrary.simpleMessage("Aprovar"),
    "finiAskApprove": MessageLookupByLibrary.simpleMessage(
      "Aprovar esta tarefa?",
    ),
    "finiAskCoins": MessageLookupByLibrary.simpleMessage(
      "Moedas além do prêmio da tarefa",
    ),
    "finiAskGeneric": MessageLookupByLibrary.simpleMessage(
      "O Fini tem uma sugestão",
    ),
    "finiAskGrant": m55,
    "finiAskLimit": m56,
    "finiAskRaise": MessageLookupByLibrary.simpleMessage(
      "Aumentar qualquer limite",
    ),
    "finiAskRaiseLimit": m57,
    "finiAskReason": m58,
    "finiAskReject": MessageLookupByLibrary.simpleMessage("Recusar uma tarefa"),
    "finiAskSortApp": m59,
    "finiAskSortedApp": m60,
    "finiAskUnblock": MessageLookupByLibrary.simpleMessage(
      "Desbloquear um app",
    ),
    "finiDayEarlier": MessageLookupByLibrary.simpleMessage("Antes"),
    "finiDayToday": MessageLookupByLibrary.simpleMessage("Hoje"),
    "finiDidAllowApp": m61,
    "finiDidApprove": MessageLookupByLibrary.simpleMessage(
      "Aprovou uma tarefa",
    ),
    "finiDidBlock": m62,
    "finiDidGoal": MessageLookupByLibrary.simpleMessage("Preparou uma meta"),
    "finiDidGrant": m63,
    "finiDidLimit": m64,
    "finiDidMessage": m65,
    "finiDidMoveApp": m66,
    "finiDidReject": MessageLookupByLibrary.simpleMessage(
      "Devolveu uma tarefa",
    ),
    "finiDidSortApp": m67,
    "finiDidTasks": MessageLookupByLibrary.simpleMessage(
      "Sugeriu novas tarefas",
    ),
    "finiDidUnblock": m68,
    "finiDone": MessageLookupByLibrary.simpleMessage("Pronto"),
    "finiGive": m69,
    "finiGoalsHeader": MessageLookupByLibrary.simpleMessage("Metas"),
    "finiIosNote": MessageLookupByLibrary.simpleMessage(
      "Os limites funcionam; planos passo a passo precisam de Android por enquanto.",
    ),
    "finiIosSoonBody": MessageLookupByLibrary.simpleMessage(
      "Os planos semanais com o Fini ainda não estão no iPhone. Até lá, limites diários e tarefas já funcionam.",
    ),
    "finiIosSoonTitle": MessageLookupByLibrary.simpleMessage(
      "O Fini chega em breve ao modo criança do iPhone",
    ),
    "finiKeepWithPro": MessageLookupByLibrary.simpleMessage(
      "Continuar com o Fini Pro",
    ),
    "finiNeedsProBody": MessageLookupByLibrary.simpleMessage(
      "Seus limites e tarefas já funcionam. Comece o teste grátis e o Fini baixa o plano toda segunda.",
    ),
    "finiNeedsProTitle": MessageLookupByLibrary.simpleMessage(
      "O Fini cuida do plano com o Safini Pro",
    ),
    "finiNeedsYou": MessageLookupByLibrary.simpleMessage("Precisa de você"),
    "finiNeverNames": MessageLookupByLibrary.simpleMessage(
      "Nunca o nome ou fotos da criança",
    ),
    "finiNewApp": MessageLookupByLibrary.simpleMessage("App novo"),
    "finiNextAppLock": MessageLookupByLibrary.simpleMessage(
      "Defina um PIN para só você abrir o Safini.",
    ),
    "finiNextChild": MessageLookupByLibrary.simpleMessage(
      "Primeiro, vamos adicionar a criança.",
    ),
    "finiNextLimit": MessageLookupByLibrary.simpleMessage(
      "Quanto tempo de tela por dia é suficiente?",
    ),
    "finiNextPhone": m70,
    "finiNextPrize": MessageLookupByLibrary.simpleMessage(
      "Adicione um presente que valha juntar moedas.",
    ),
    "finiNextTask": MessageLookupByLibrary.simpleMessage(
      "Adicione a primeira tarefa. Tarefas dão moedas.",
    ),
    "finiNoChild": MessageLookupByLibrary.simpleMessage(
      "Adicione a criança para conhecer o Fini.",
    ),
    "finiNotAGame": MessageLookupByLibrary.simpleMessage("Não é jogo"),
    "finiNotConnected": m71,
    "finiNotInCategory": m72,
    "finiNotNow": MessageLookupByLibrary.simpleMessage("Agora não"),
    "finiNotToday": MessageLookupByLibrary.simpleMessage("Hoje não"),
    "finiOnItsOwn": MessageLookupByLibrary.simpleMessage("Sozinho"),
    "finiPauseFor": m73,
    "finiPauseNote": MessageLookupByLibrary.simpleMessage(
      "Pausar mantém todas as regras como estão.",
    ),
    "finiPausedBody": MessageLookupByLibrary.simpleMessage(
      "O teste grátis acabou. Todos os limites continuam como estão.",
    ),
    "finiPausedTitle": MessageLookupByLibrary.simpleMessage(
      "O Fini está descansando. Suas regras continuam valendo.",
    ),
    "finiPickGoal": MessageLookupByLibrary.simpleMessage("Escolha uma meta"),
    "finiPromise": MessageLookupByLibrary.simpleMessage(
      "Nunca afrouxo um limite sem o seu ok.",
    ),
    "finiReportOverline": MessageLookupByLibrary.simpleMessage(
      "Relatório de domingo",
    ),
    "finiReportTitle": m74,
    "finiResultAccepted": MessageLookupByLibrary.simpleMessage(
      "Você disse sim",
    ),
    "finiResultDismissed": MessageLookupByLibrary.simpleMessage(
      "Você disse não",
    ),
    "finiResultRefused": MessageLookupByLibrary.simpleMessage(
      "Não permitido, não rodou",
    ),
    "finiResultUndone": MessageLookupByLibrary.simpleMessage("Desfeito"),
    "finiResumeFor": m75,
    "finiRuleLower": MessageLookupByLibrary.simpleMessage(
      "Baixar o limite aos poucos",
    ),
    "finiRuleLowerSub": MessageLookupByLibrary.simpleMessage(
      "Toda segunda, como no plano",
    ),
    "finiRulePhoto": MessageLookupByLibrary.simpleMessage(
      "Conferir fotos das tarefas",
    ),
    "finiRulePhotoSub": MessageLookupByLibrary.simpleMessage(
      "Aprova uma foto nítida; se não, pergunta a você",
    ),
    "finiRuleSort": MessageLookupByLibrary.simpleMessage(
      "Organizar apps novos",
    ),
    "finiRuleSortSub": MessageLookupByLibrary.simpleMessage(
      "Um jogo novo entra logo no limite de jogos",
    ),
    "finiRuleTime": MessageLookupByLibrary.simpleMessage("Dar tempo bônus"),
    "finiRuleTimeSub": m76,
    "finiRuleUsage": MessageLookupByLibrary.simpleMessage(
      "Conferir tarefas feitas em apps",
    ),
    "finiRuleUsageSub": MessageLookupByLibrary.simpleMessage(
      "10 minutos no Duolingo e as moedas chegam sozinhas",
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
      "Teste o Safini Pro grátis",
    ),
    "finiUndo": MessageLookupByLibrary.simpleMessage("Desfazer"),
    "finiUsageProof": m85,
    "finiWhatItCanDo": MessageLookupByLibrary.simpleMessage(
      "O que o Fini pode fazer",
    ),
    "finiWhatItLookedAt": MessageLookupByLibrary.simpleMessage(
      "O que ele analisou",
    ),
    "finiWhyAdmin": MessageLookupByLibrary.simpleMessage(
      "Para o Safini continuar ligado. Seu responsável fica sabendo se for desligado.",
    ),
    "finiWhyAutostart": MessageLookupByLibrary.simpleMessage(
      "Seu celular fecha apps sozinho. A inicialização automática deixa o Safini voltar.",
    ),
    "finiWhyBackgroundLocation": MessageLookupByLibrary.simpleMessage(
      "O Safini usa a localização em segundo plano, mesmo fechado ou sem uso, para que seu responsável sempre veja onde você está.",
    ),
    "finiWhyBattery": MessageLookupByLibrary.simpleMessage(
      "Seu celular coloca apps para dormir. Sem isso, os limites param de funcionar.",
    ),
    "finiWhyLocation": MessageLookupByLibrary.simpleMessage(
      "O Safini coleta a localização deste celular e a compartilha com seu responsável. Assim ele vê onde você está, mesmo com o Safini fechado ou sem uso.",
    ),
    "finiWhyLocationOn": MessageLookupByLibrary.simpleMessage(
      "A localização está desligada neste celular e ele não vê onde você está.",
    ),
    "finiWhyOverlay": MessageLookupByLibrary.simpleMessage(
      "Assim posso pausar um app quando o tempo acaba.",
    ),
    "finiWhyUsage": MessageLookupByLibrary.simpleMessage(
      "Assim vejo qual app está aberto e posso contar o tempo.",
    ),
    "footerText": MessageLookupByLibrary.simpleMessage(
      "Tempo de tela seguro para crianças espertas",
    ),
    "free": MessageLookupByLibrary.simpleMessage("GRÁTIS"),
    "freeLimitApps": MessageLookupByLibrary.simpleMessage(
      "O plano gratuito limita cinco apps por criança. Com o Safini Pro você limita todos.",
    ),
    "freeLimitChildren": MessageLookupByLibrary.simpleMessage(
      "O plano gratuito tem uma criança. Com o Safini Pro você adiciona todas as crianças da família.",
    ),
    "freeLimitParents": MessageLookupByLibrary.simpleMessage(
      "O plano gratuito tem um responsável. Com o Safini Pro um segundo responsável pode entrar na família.",
    ),
    "freeLimitPlaces": MessageLookupByLibrary.simpleMessage(
      "O plano gratuito tem um lugar por criança. Com o Safini Pro são até 10.",
    ),
    "freeLimitSeePro": MessageLookupByLibrary.simpleMessage("Ver Safini Pro"),
    "freeLimitTasks": MessageLookupByLibrary.simpleMessage(
      "O plano gratuito repete cinco tarefas por criança. Com o Safini Pro todas podem repetir.",
    ),
    "freeLimitTitle": MessageLookupByLibrary.simpleMessage(
      "Esse é o limite do plano gratuito",
    ),
    "freeLimitWeb": MessageLookupByLibrary.simpleMessage(
      "Os planos são gerenciados na sua conta Safini.",
    ),
    "french": MessageLookupByLibrary.simpleMessage("Francês"),
    "fri": MessageLookupByLibrary.simpleMessage("SEX"),
    "friends": MessageLookupByLibrary.simpleMessage("Amigos"),
    "friendsAdd": MessageLookupByLibrary.simpleMessage("Adicionar amigo"),
    "friendsAddHint": MessageLookupByLibrary.simpleMessage(
      "Digite o ID Safini de 6 dígitos.",
    ),
    "friendsAddTitle": MessageLookupByLibrary.simpleMessage("Adicionar amigo"),
    "friendsAlready": MessageLookupByLibrary.simpleMessage(
      "Vocês já são amigos.",
    ),
    "friendsCopied": MessageLookupByLibrary.simpleMessage("ID copiado"),
    "friendsCopy": MessageLookupByLibrary.simpleMessage("Copiar"),
    "friendsEmptyBody": MessageLookupByLibrary.simpleMessage(
      "Peça o ID Safini de um amigo e adicione aqui.",
    ),
    "friendsEmptyTitle": MessageLookupByLibrary.simpleMessage(
      "Nenhum amigo ainda",
    ),
    "friendsError": MessageLookupByLibrary.simpleMessage(
      "Não foi possível carregar os amigos. Puxe para tentar de novo.",
    ),
    "friendsInvalid": MessageLookupByLibrary.simpleMessage(
      "Digite os 6 dígitos.",
    ),
    "friendsNotFound": MessageLookupByLibrary.simpleMessage(
      "Ninguém tem esse ID.",
    ),
    "friendsPrizes": m86,
    "friendsRemove": MessageLookupByLibrary.simpleMessage("Remover"),
    "friendsRemoveBody": MessageLookupByLibrary.simpleMessage(
      "Você pode adicionar de novo com o ID.",
    ),
    "friendsRemoveTitle": m87,
    "friendsRowSubtitle": MessageLookupByLibrary.simpleMessage(
      "Veja como seus amigos estão indo",
    ),
    "friendsSortLevel": MessageLookupByLibrary.simpleMessage("Por nível"),
    "friendsSortRecent": MessageLookupByLibrary.simpleMessage("Recentes"),
    "friendsTasksToday": m88,
    "friendsYourId": MessageLookupByLibrary.simpleMessage("Seu ID Safini"),
    "friendsYourIdHint": MessageLookupByLibrary.simpleMessage(
      "Um amigo digita isto para adicionar você.",
    ),
    "friendsYourself": MessageLookupByLibrary.simpleMessage(
      "Esse é o seu próprio ID.",
    ),
    "genderBoy": MessageLookupByLibrary.simpleMessage("Menino"),
    "genderGirl": MessageLookupByLibrary.simpleMessage("Menina"),
    "genderOptional": MessageLookupByLibrary.simpleMessage("Gênero (opcional)"),
    "genericErrorRetry": MessageLookupByLibrary.simpleMessage(
      "Algo deu errado. Tente de novo.",
    ),
    "german": MessageLookupByLibrary.simpleMessage("Alemão"),
    "gettingStartedCount": m89,
    "gettingStartedHide": MessageLookupByLibrary.simpleMessage("Ocultar"),
    "gettingStartedTitle": MessageLookupByLibrary.simpleMessage(
      "Primeiros passos",
    ),
    "giftApplied": MessageLookupByLibrary.simpleMessage(
      "Safini Pro ativado. Aproveite!",
    ),
    "giftBody": m90,
    "giftNoThanks": MessageLookupByLibrary.simpleMessage("Não, obrigado"),
    "giftRemind": MessageLookupByLibrary.simpleMessage(
      "Avisamos 2 dias antes de terminar",
    ),
    "giftRowAll": MessageLookupByLibrary.simpleMessage(
      "Todos os filhos, todos os apps",
    ),
    "giftRowAllSub": MessageLookupByLibrary.simpleMessage(
      "Sem limites do plano grátis enquanto testa",
    ),
    "giftRowFree": MessageLookupByLibrary.simpleMessage("Nada a pagar"),
    "giftRowFreeSub": MessageLookupByLibrary.simpleMessage(
      "Sem cartão. Simplesmente termina, não renova",
    ),
    "giftRowPlan": MessageLookupByLibrary.simpleMessage(
      "O Fini cuida do plano semanal",
    ),
    "giftRowPlanSub": MessageLookupByLibrary.simpleMessage(
      "Tarefas, prêmios e tempo de tela, prontos para você",
    ),
    "giftTake": m91,
    "giftTitle": MessageLookupByLibrary.simpleMessage(
      "Espere, temos um presente",
    ),
    "goToMyFamily": MessageLookupByLibrary.simpleMessage(
      "Ir para minha família",
    ),
    "goToTasks": MessageLookupByLibrary.simpleMessage("Ir para tarefas"),
    "goalADayTogether": MessageLookupByLibrary.simpleMessage(
      "por dia, todos juntos",
    ),
    "goalAdded": MessageLookupByLibrary.simpleMessage("Adicionada"),
    "goalBedtime": MessageLookupByLibrary.simpleMessage("Hora de dormir"),
    "goalDinner": MessageLookupByLibrary.simpleMessage("Jantar sem telas"),
    "goalFrom": MessageLookupByLibrary.simpleMessage("De"),
    "goalGames": MessageLookupByLibrary.simpleMessage("Menos jogos"),
    "goalGamesSub": MessageLookupByLibrary.simpleMessage(
      "Roblox, Minecraft, Brawl Stars…",
    ),
    "goalHomework": MessageLookupByLibrary.simpleMessage("Lição primeiro"),
    "goalHomeworkDetail": MessageLookupByLibrary.simpleMessage(
      "Os jogos ficam fechados até uma tarefa de estudo ser aprovada.",
    ),
    "goalHomeworkSub": MessageLookupByLibrary.simpleMessage(
      "Jogos liberam depois da lição",
    ),
    "goalJumpNote": MessageLookupByLibrary.simpleMessage(
      "Pula o resto dos passos. Espere alguma resistência nos primeiros dias.",
    ),
    "goalJumpNow": m92,
    "goalLearning": MessageLookupByLibrary.simpleMessage(
      "Apps educativos livres",
    ),
    "goalLearningDetail": MessageLookupByLibrary.simpleMessage(
      "Apps educativos nunca contam para um limite.",
    ),
    "goalLearningSub": MessageLookupByLibrary.simpleMessage(
      "Duolingo nunca conta",
    ),
    "goalMinutesADay": m93,
    "goalNoMoreThan": MessageLookupByLibrary.simpleMessage("No máximo"),
    "goalPlanAtTarget": m94,
    "goalPlanIphone": m95,
    "goalPlanNow": m96,
    "goalPlanStepping": m97,
    "goalPlanText": m98,
    "goalPlanWaitingPhone": m99,
    "goalPlanWatching": MessageLookupByLibrary.simpleMessage(
      "Vou observar 3 dias de uso primeiro e depois planejar os passos.",
    ),
    "goalPlanWatchingDays": m100,
    "goalPoolNote": MessageLookupByLibrary.simpleMessage(
      "O Fini coloca apps nesta meta conforme vai conhecendo.",
    ),
    "goalRemove": MessageLookupByLibrary.simpleMessage("Remover meta"),
    "goalRemoveNote": MessageLookupByLibrary.simpleMessage(
      "Os limites que ele já definiu continuam como estão.",
    ),
    "goalSchool": MessageLookupByLibrary.simpleMessage("Horário da escola"),
    "goalScreensOff": m101,
    "goalScrolling": MessageLookupByLibrary.simpleMessage("Menos rolagem"),
    "goalScrollingSub": MessageLookupByLibrary.simpleMessage(
      "TikTok, Shorts, Reels",
    ),
    "goalThePlan": MessageLookupByLibrary.simpleMessage("O plano"),
    "goalUntil": MessageLookupByLibrary.simpleMessage("Até"),
    "goalVideo": MessageLookupByLibrary.simpleMessage("Menos vídeo"),
    "goalVideoSub": MessageLookupByLibrary.simpleMessage(
      "YouTube, sem Shorts · em breve",
    ),
    "goalWeekN": m102,
    "goalWeekNow": MessageLookupByLibrary.simpleMessage("agora"),
    "goalWeekendExtra": MessageLookupByLibrary.simpleMessage(
      "Extra no fim de semana",
    ),
    "goalWeekendExtraSub": MessageLookupByLibrary.simpleMessage(
      "+30 min sábado e domingo",
    ),
    "goalWindow": m103,
    "goalWindowDays": MessageLookupByLibrary.simpleMessage("Dias"),
    "goodAfternoon": MessageLookupByLibrary.simpleMessage("Boa tarde"),
    "goodEvening": MessageLookupByLibrary.simpleMessage("Boa noite"),
    "goodMorning": MessageLookupByLibrary.simpleMessage("Bom dia"),
    "goodNight": MessageLookupByLibrary.simpleMessage("Boa noite"),
    "googleClientIdMissing": MessageLookupByLibrary.simpleMessage(
      "Falta o Google Web Client ID. Defina GOOGLE_WEB_CLIENT_ID (cliente Web OAuth do Google Cloud).",
    ),
    "gotIt": MessageLookupByLibrary.simpleMessage("Entendi"),
    "holdToMarkDone": MessageLookupByLibrary.simpleMessage(
      "Segure para marcar como feita",
    ),
    "home": MessageLookupByLibrary.simpleMessage("Início"),
    "howDailyLimitWorks": MessageLookupByLibrary.simpleMessage(
      "Como funciona o limite diário",
    ),
    "iconSection": MessageLookupByLibrary.simpleMessage("Ícone"),
    "imAKid": MessageLookupByLibrary.simpleMessage("Sou criança!"),
    "imAParent": MessageLookupByLibrary.simpleMessage("Sou mãe ou pai"),
    "inTheFamilySince": MessageLookupByLibrary.simpleMessage(
      "Na família desde",
    ),
    "indonesian": MessageLookupByLibrary.simpleMessage("Indonésio"),
    "installedAppsAddBody": MessageLookupByLibrary.simpleMessage(
      "Adicione aos limites deste celular. Você ajusta o limite diário em seguida.",
    ),
    "installedAppsAddTitle": m104,
    "installedAppsAlwaysAllowed": MessageLookupByLibrary.simpleMessage(
      "Sempre liberado",
    ),
    "installedAppsAlwaysAllowedInfo": MessageLookupByLibrary.simpleMessage(
      "Telefone, Mensagens e Configurações ficam sempre liberados para a criança conseguir falar com você.",
    ),
    "installedAppsBlockCompletely": MessageLookupByLibrary.simpleMessage(
      "Bloquear totalmente",
    ),
    "installedAppsBlockedSnack": m105,
    "installedAppsCount": m106,
    "installedAppsEmptyBody": m107,
    "installedAppsEmptyTitle": MessageLookupByLibrary.simpleMessage(
      "Nenhum app sincronizado ainda",
    ),
    "installedAppsIosBody": m108,
    "installedAppsIosTitle": MessageLookupByLibrary.simpleMessage(
      "Apps de iPhone não aparecem aqui",
    ),
    "installedAppsLastSynced": m109,
    "installedAppsLimited": MessageLookupByLibrary.simpleMessage("Limitado"),
    "installedAppsNoMatch": MessageLookupByLibrary.simpleMessage(
      "Nenhum app corresponde à busca.",
    ),
    "installedAppsNotControllable": MessageLookupByLibrary.simpleMessage(
      "O Safini ainda não consegue limitar este app.",
    ),
    "installedAppsSearchHint": MessageLookupByLibrary.simpleMessage(
      "Buscar apps instalados",
    ),
    "installedAppsSetLimit": MessageLookupByLibrary.simpleMessage(
      "Definir limite diário",
    ),
    "installedAppsSubtitle": m110,
    "installedAppsTapHint": MessageLookupByLibrary.simpleMessage(
      "Toque em um app que você conhece para limitar ou bloquear.",
    ),
    "installedAppsTitle": MessageLookupByLibrary.simpleMessage(
      "Apps instalados",
    ),
    "interviewBadNumber": MessageLookupByLibrary.simpleMessage(
      "Digite seu número com o código do país, por exemplo +55 11 91234 5678.",
    ),
    "interviewBodyFree": MessageLookupByLibrary.simpleMessage(
      "Compartilhe sua experiência com o Safini em uma ligação de 5 minutos. Deixe seu WhatsApp e entraremos em contato. Como agradecimento, você ganha 1 mês de Safini Pro grátis.",
    ),
    "interviewBodyPro": MessageLookupByLibrary.simpleMessage(
      "Compartilhe sua experiência com o Safini em uma ligação de 5 minutos. Deixe seu WhatsApp e entraremos em contato. Como agradecimento, adicionamos 1 mês ao seu Safini Pro.",
    ),
    "interviewHi": m111,
    "interviewHiNoName": MessageLookupByLibrary.simpleMessage("Olá!"),
    "interviewNotNow": MessageLookupByLibrary.simpleMessage("Agora não"),
    "interviewSend": MessageLookupByLibrary.simpleMessage("Enviar"),
    "interviewThanksBody": MessageLookupByLibrary.simpleMessage(
      "Em breve mandamos mensagem no WhatsApp. Seu mês de Pro vem logo depois da ligação.",
    ),
    "interviewThanksTitle": MessageLookupByLibrary.simpleMessage("Obrigado!"),
    "introAge": MessageLookupByLibrary.simpleMessage("Idade"),
    "introBadgeBold": MessageLookupByLibrary.simpleMessage("Firme"),
    "introBadgeGentle": MessageLookupByLibrary.simpleMessage("Suave"),
    "introBadgeRecommended": MessageLookupByLibrary.simpleMessage(
      "Recomendado",
    ),
    "introBuildMyPlan": MessageLookupByLibrary.simpleMessage(
      "Montar meu plano",
    ),
    "introBuildPlanFor": MessageLookupByLibrary.simpleMessage("Montar o plano"),
    "introBuilding": MessageLookupByLibrary.simpleMessage(
      "O Fini está montando o plano",
    ),
    "introByDate": m112,
    "introEarnHow": MessageLookupByLibrary.simpleMessage(
      "Tarefas dão moedas, moedas compram minutos.",
    ),
    "introEarnRule": MessageLookupByLibrary.simpleMessage(
      "Até 30 minutos por dia",
    ),
    "introEarnTitle": MessageLookupByLibrary.simpleMessage("Ganhe tempo extra"),
    "introEnterAsChild": MessageLookupByLibrary.simpleMessage(
      "Entrar como criança",
    ),
    "introFiniHello": MessageLookupByLibrary.simpleMessage(
      "Oi, eu sou o Fini. Três perguntas rápidas e monto um plano do jeito da sua família.",
    ),
    "introFourToSix": MessageLookupByLibrary.simpleMessage("De 4 a 6 horas"),
    "introFromTomorrow": MessageLookupByLibrary.simpleMessage(
      "a partir de amanhã",
    ),
    "introFunAppsBy": m113,
    "introFunAppsNow": MessageLookupByLibrary.simpleMessage(
      "Apps de diversão a partir de amanhã",
    ),
    "introGoalCount": m114,
    "introGoalsSub": m115,
    "introGoodNews": MessageLookupByLibrary.simpleMessage("A BOA NOTÍCIA"),
    "introGoodNewsBody": m116,
    "introGuessNote": m117,
    "introHaveAccount": MessageLookupByLibrary.simpleMessage("Já tenho conta"),
    "introHonest": MessageLookupByLibrary.simpleMessage(
      "Vamos ser sinceros por um instante",
    ),
    "introHowDailyBody": m118,
    "introHowDailyTitle": m119,
    "introHowDailyWhen": MessageLookupByLibrary.simpleMessage("TODO DIA"),
    "introHowMondayBody": MessageLookupByLibrary.simpleMessage(
      "Os limites baixam um pouco a cada semana. Você recebe um resumo curto todo domingo.",
    ),
    "introHowMondayTitle": MessageLookupByLibrary.simpleMessage(
      "O Fini dá um passinho",
    ),
    "introHowMondayWhen": MessageLookupByLibrary.simpleMessage("TODA SEGUNDA"),
    "introHowSub": MessageLookupByLibrary.simpleMessage(
      "Você configura uma vez. Depois leva cerca de um minuto por dia.",
    ),
    "introHowTitle": MessageLookupByLibrary.simpleMessage(
      "Como o plano funciona",
    ),
    "introHowTodayBody": m120,
    "introHowTodayTitle": m121,
    "introHowTodayWhen": MessageLookupByLibrary.simpleMessage(
      "HOJE · 2 MINUTOS",
    ),
    "introImAChild": MessageLookupByLibrary.simpleMessage("Sou criança"),
    "introImParent": MessageLookupByLibrary.simpleMessage("Sou responsável"),
    "introInCharge": MessageLookupByLibrary.simpleMessage(
      "Quem manda é sempre você. Mude um limite ou dê tempo extra com um toque.",
    ),
    "introIphoneBetaBadge": MessageLookupByLibrary.simpleMessage("Beta"),
    "introIphoneBetaBody": MessageLookupByLibrary.simpleMessage(
      "Tarefas e limites de apps já funcionam no iPhone, então você pode testar o Safini agora. Alguns recursos podem faltar por enquanto.",
    ),
    "introIphoneBetaPro": MessageLookupByLibrary.simpleMessage(
      "Safini Pro para iPhone chega em breve.",
    ),
    "introIphoneBetaStayTuned": MessageLookupByLibrary.simpleMessage(
      "Fique de olho: avisaremos quando estiver pronto.",
    ),
    "introIphoneBetaTitle": MessageLookupByLibrary.simpleMessage(
      "O modo criança no iPhone está em beta",
    ),
    "introKidPhoneBody": MessageLookupByLibrary.simpleMessage(
      "Vamos configurar o modo criança para esse celular.",
    ),
    "introKidPhoneNotYours": MessageLookupByLibrary.simpleMessage(
      "Escolha o celular do seu filho, não o seu",
    ),
    "introKidPhoneTitle": m122,
    "introKidPhoneTitleNoName": MessageLookupByLibrary.simpleMessage(
      "Qual celular seu filho usa?",
    ),
    "introMakePlan": MessageLookupByLibrary.simpleMessage(
      "Fazer um plano para meu filho",
    ),
    "introNeverCount": MessageLookupByLibrary.simpleMessage(
      "Ligações, mensagens, mapas e apps educativos como o Duolingo nunca contam.",
    ),
    "introNow": MessageLookupByLibrary.simpleMessage("Agora"),
    "introOverSix": MessageLookupByLibrary.simpleMessage("Mais de 6 horas"),
    "introPaceBody": m123,
    "introPaceGentle": MessageLookupByLibrary.simpleMessage("Suave"),
    "introPaceGentleSub": m124,
    "introPaceNow": MessageLookupByLibrary.simpleMessage("Já"),
    "introPaceNowSub": MessageLookupByLibrary.simpleMessage(
      "A partir de amanhã. A primeira semana pode ser agitada",
    ),
    "introPaceSteady": MessageLookupByLibrary.simpleMessage("Constante"),
    "introPaceSteadySub": m125,
    "introPaceTitle": MessageLookupByLibrary.simpleMessage(
      "Em que ritmo o Fini deve ir?",
    ),
    "introPainHint": MessageLookupByLibrary.simpleMessage(
      "Escolha tudo o que se aplica",
    ),
    "introPainSub": MessageLookupByLibrary.simpleMessage(
      "Escolha tudo o que se aplica. Cada um vira uma meta que o Fini cuida.",
    ),
    "introPainTitle": MessageLookupByLibrary.simpleMessage(
      "O que está mais difícil agora?",
    ),
    "introPlanCardTitle": m126,
    "introPlanHeadline": m127,
    "introPlanHeadlineNow": m128,
    "introPlanReady": MessageLookupByLibrary.simpleMessage(
      "O plano está pronto",
    ),
    "introPlanSub": MessageLookupByLibrary.simpleMessage(
      "Um passinho toda segunda. Veja o que cada meta faz.",
    ),
    "introPlanSummary": m129,
    "introPreviewCoins": MessageLookupByLibrary.simpleMessage("+15 moedas"),
    "introPreviewHomework": MessageLookupByLibrary.simpleMessage(
      "Lição feita ✓",
    ),
    "introPreviewToday": m130,
    "introPreviewUsed": MessageLookupByLibrary.simpleMessage(
      "1h15 de 2h usados",
    ),
    "introReaches": m131,
    "introRowAge": m132,
    "introRowAgeNote": MessageLookupByLibrary.simpleMessage("carregados"),
    "introRowAnswers": MessageLookupByLibrary.simpleMessage(
      "Lendo suas respostas",
    ),
    "introRowSort": MessageLookupByLibrary.simpleMessage(
      "Separando apps por meta",
    ),
    "introRowSteps": m133,
    "introSaveBody": MessageLookupByLibrary.simpleMessage(
      "Criamos sua família a partir dele, então nada precisa ser preenchido duas vezes.",
    ),
    "introSavePlan": MessageLookupByLibrary.simpleMessage("Salvar o plano"),
    "introSaveTitle": MessageLookupByLibrary.simpleMessage(
      "Salve o plano na sua conta",
    ),
    "introScreenTimeBody": m134,
    "introScreenTimeHint": MessageLookupByLibrary.simpleMessage(
      "Pode ser aproximado. O Fini verá o número real depois.",
    ),
    "introScreenTimeTitle": m135,
    "introSeePlan": MessageLookupByLibrary.simpleMessage("Ver o plano"),
    "introSetGoals": m136,
    "introSettingUp": MessageLookupByLibrary.simpleMessage(
      "Configurando o plano…",
    ),
    "introSetupFailed": MessageLookupByLibrary.simpleMessage(
      "O plano está salvo neste celular. Verifique a conexão e tente de novo.",
    ),
    "introStepOf": m137,
    "introTruthLead": m138,
    "introTruthMath": m139,
    "introTruthTail": MessageLookupByLibrary.simpleMessage(
      "nas telas, dia e noite, antes de fazer 18.",
    ),
    "introTwoToFour": MessageLookupByLibrary.simpleMessage("De 2 a 4 horas"),
    "introUnderTwo": MessageLookupByLibrary.simpleMessage("Menos de 2 horas"),
    "introWeekCount": m140,
    "introWelcomeBody": MessageLookupByLibrary.simpleMessage(
      "As crianças ganham o tempo de tela com tarefas de verdade. Você define as regras uma vez e o Fini aplica todo dia.",
    ),
    "introWelcomeTitle": MessageLookupByLibrary.simpleMessage(
      "Tempo de tela sem brigas.",
    ),
    "introWhoTitle": MessageLookupByLibrary.simpleMessage(
      "Para quem é o plano?",
    ),
    "introWhoUsesPhone": MessageLookupByLibrary.simpleMessage(
      "Quem vai usar este celular?",
    ),
    "introWindowHow": MessageLookupByLibrary.simpleMessage(
      "Ligações e mensagens com a família continuam funcionando.",
    ),
    "introYears": m141,
    "inviteAParent": MessageLookupByLibrary.simpleMessage(
      "Convidar responsável",
    ),
    "inviteAParentBody": MessageLookupByLibrary.simpleMessage(
      "A pessoa instala o Safini, entra e digita este código.",
    ),
    "inviteAlreadyChild": MessageLookupByLibrary.simpleMessage(
      "Este celular já está conectado como celular de criança.",
    ),
    "inviteAlreadyParent": MessageLookupByLibrary.simpleMessage(
      "Esta conta já está em uma família e não pode entrar em outra.",
    ),
    "inviteChildBody": MessageLookupByLibrary.simpleMessage(
      "Este será o celular de uma criança. Um responsável vai definir limites de tempo de tela e tarefas para ele.",
    ),
    "inviteChildOrRefresh": MessageLookupByLibrary.simpleMessage(
      "Convide uma criança ou atualize depois de vincular um familiar.",
    ),
    "inviteChildTitle": MessageLookupByLibrary.simpleMessage(
      "Conectar este celular à sua família?",
    ),
    "inviteCodeCaption": MessageLookupByLibrary.simpleMessage(
      "Código de convite",
    ),
    "inviteCodeCopied": MessageLookupByLibrary.simpleMessage("Código copiado"),
    "inviteCodeValid": MessageLookupByLibrary.simpleMessage(
      "Código de convite · vale 24 horas",
    ),
    "inviteConnectAction": MessageLookupByLibrary.simpleMessage(
      "Conectar este celular",
    ),
    "inviteExpired": MessageLookupByLibrary.simpleMessage(
      "Este convite expirou ou já foi usado. Peça um novo.",
    ),
    "inviteFailed": MessageLookupByLibrary.simpleMessage(
      "Não foi possível usar o convite agora. Tente de novo daqui a pouco.",
    ),
    "inviteFamilyFull": MessageLookupByLibrary.simpleMessage(
      "Esta família precisa do Safini Pro para adicionar outro responsável. Avise quem convidou você.",
    ),
    "inviteJoinAction": MessageLookupByLibrary.simpleMessage(
      "Entrar na família",
    ),
    "inviteNotNow": MessageLookupByLibrary.simpleMessage("Agora não"),
    "inviteParentBody": MessageLookupByLibrary.simpleMessage(
      "Você verá as crianças, as tarefas e o tempo de tela delas, e poderá mudar as regras.",
    ),
    "inviteParentOnChildLink": MessageLookupByLibrary.simpleMessage(
      "Esta conta é de um responsável. Abra o link no celular da criança.",
    ),
    "inviteParentTitle": MessageLookupByLibrary.simpleMessage(
      "Entrar nesta família como responsável?",
    ),
    "inviteSignInAction": MessageLookupByLibrary.simpleMessage(
      "Entrar para continuar",
    ),
    "invited": MessageLookupByLibrary.simpleMessage("Convidado"),
    "iosAppCatalogBody": m142,
    "iosAppCatalogNoMatch": MessageLookupByLibrary.simpleMessage(
      "Nenhum app corresponde à busca.",
    ),
    "iosAppCatalogSearchHint": MessageLookupByLibrary.simpleMessage(
      "Buscar no catálogo",
    ),
    "iosInventoryAllow": MessageLookupByLibrary.simpleMessage(
      "Compartilhar apps instalados",
    ),
    "iosInventoryCached": MessageLookupByLibrary.simpleMessage(
      "Esta é a última lista sincronizada. Abra o Safini no iPhone da criança para atualizar o acesso.",
    ),
    "iosInventoryEmpty": MessageLookupByLibrary.simpleMessage(
      "Este iPhone não informou apps instalados.",
    ),
    "iosInventoryNotInstalled": MessageLookupByLibrary.simpleMessage(
      "Não instalado neste iPhone",
    ),
    "iosInventoryPermission": MessageLookupByLibrary.simpleMessage(
      "Permita o acesso aos dados dos apps para compartilhar a lista com seu responsável.",
    ),
    "iosInventoryPrivacy": MessageLookupByLibrary.simpleMessage(
      "Com sua permissão, o Safini compartilha nomes e identificadores dos apps com seu responsável. Relatórios de uso ficam neste iPhone.",
    ),
    "iosInventorySetup": MessageLookupByLibrary.simpleMessage(
      "Configure o compartilhamento de apps no iPhone da criança para ver a lista completa. O catálogo abaixo não mostra quais apps estão instalados.",
    ),
    "iosInventoryTitle": MessageLookupByLibrary.simpleMessage(
      "Apps instalados",
    ),
    "iosInventoryUnavailable": MessageLookupByLibrary.simpleMessage(
      "Compartilhar apps instalados exige iOS 26.4 ou posterior. Disponível na UE com uma Conta Apple da região UE.",
    ),
    "iosScreenTimeAllow": MessageLookupByLibrary.simpleMessage(
      "Permitir Tempo de Uso",
    ),
    "iosScreenTimeChoose": MessageLookupByLibrary.simpleMessage(
      "Para cada regra, escolha o app correspondente no seletor da Apple. Selecione exatamente um app, não uma categoria. Para mudar um vínculo salvo, revogue o acesso do Safini ao Tempo de Uso em Ajustes e autorize de novo.",
    ),
    "iosScreenTimeDone": MessageLookupByLibrary.simpleMessage("Pronto"),
    "iosScreenTimeErrorCanceled": MessageLookupByLibrary.simpleMessage(
      "O acesso ao Tempo de Uso foi cancelado.",
    ),
    "iosScreenTimeErrorGeneric": MessageLookupByLibrary.simpleMessage(
      "Não foi possível liberar o Tempo de Uso. Tente de novo.",
    ),
    "iosScreenTimeErrorInvalidAccount": MessageLookupByLibrary.simpleMessage(
      "Esta Conta Apple não pode liberar o Tempo de Uso. Verifique a Conta Apple e os ajustes de Tempo de Uso e tente de novo.",
    ),
    "iosScreenTimeErrorNetwork": MessageLookupByLibrary.simpleMessage(
      "Não foi possível falar com a Apple para confirmar o acesso. Verifique a conexão e tente de novo.",
    ),
    "iosScreenTimeErrorRestricted": MessageLookupByLibrary.simpleMessage(
      "O Tempo de Uso está restrito neste aparelho. Um responsável ou perfil de gerenciamento o desativou.",
    ),
    "iosScreenTimeErrorSelection": MessageLookupByLibrary.simpleMessage(
      "Escolha exatamente um app que ainda não esteja vinculado. Não marque categorias nem sites.",
    ),
    "iosScreenTimeErrorUnavailable": MessageLookupByLibrary.simpleMessage(
      "O Tempo de Uso não está disponível. Ative-o em Ajustes e tente de novo.",
    ),
    "iosScreenTimeFamily": MessageLookupByLibrary.simpleMessage(
      "Permita o Tempo de Uso neste iPhone ou iPad e confirme o pedido de autorização da Apple. O Compartilhamento Familiar não é necessário. Quem usa o aparelho pode revogar o acesso ou remover o Safini.",
    ),
    "iosScreenTimeLinked": MessageLookupByLibrary.simpleMessage(
      "Vinculado neste aparelho",
    ),
    "iosScreenTimeLocalUsage": MessageLookupByLibrary.simpleMessage(
      "Veja o uso real no Tempo de Uso do aparelho da criança.",
    ),
    "iosScreenTimeLocalUsageShort": MessageLookupByLibrary.simpleMessage(
      "Uso no aparelho da criança",
    ),
    "iosScreenTimeNoRules": MessageLookupByLibrary.simpleMessage(
      "Seu responsável pode adicionar regras em Limites.",
    ),
    "iosScreenTimeNotSetUp": MessageLookupByLibrary.simpleMessage(
      "O Tempo de Uso não está configurado no iPhone da criança, então os limites não funcionam. Abra o Safini nele e permita o Tempo de Uso.",
    ),
    "iosScreenTimeOff": MessageLookupByLibrary.simpleMessage(
      "A configuração precisa de atenção",
    ),
    "iosScreenTimeOn": MessageLookupByLibrary.simpleMessage(
      "Monitoramento configurado",
    ),
    "iosScreenTimeParent": MessageLookupByLibrary.simpleMessage(
      "Tempo de Uso do iOS · último status",
    ),
    "iosScreenTimePrivacy": MessageLookupByLibrary.simpleMessage(
      "Os relatórios de uso ficam neste aparelho. O Safini sincroniza regras e status de proteção, não seu histórico de uso.",
    ),
    "iosScreenTimeReport": MessageLookupByLibrary.simpleMessage(
      "Ver relatório de atividade",
    ),
    "iosScreenTimeRetry": MessageLookupByLibrary.simpleMessage(
      "Não foi possível atualizar o Tempo de Uso. Verifique a conexão e as permissões e tente de novo. Os limites salvos continuam valendo.",
    ),
    "iosScreenTimeSelect": MessageLookupByLibrary.simpleMessage(
      "Escolher o app",
    ),
    "iosScreenTimeSetup": MessageLookupByLibrary.simpleMessage(
      "Configurar Tempo de Uso",
    ),
    "iosScreenTimeSync": MessageLookupByLibrary.simpleMessage(
      "Sincronizar regras e status",
    ),
    "iosScreenTimeSyncHint": MessageLookupByLibrary.simpleMessage(
      "Abra o Safini neste aparelho para receber novas regras. Os limites salvos continuam com o Safini fechado. Minutos ganhos expiram à meia-noite da família; os limites valem para este aparelho.",
    ),
    "iosScreenTimeWeek": MessageLookupByLibrary.simpleMessage("7 dias"),
    "iosSetAppLimits": MessageLookupByLibrary.simpleMessage(
      "Definir limites de apps",
    ),
    "iosUsageSharingBody": MessageLookupByLibrary.simpleMessage(
      "Seus pais veem mais ou menos quanto você usa os apps com limite. Você pode desativar quando quiser e o que foi compartilhado é apagado.",
    ),
    "iosUsageSharingTitle": MessageLookupByLibrary.simpleMessage(
      "Compartilhar meu tempo nos apps com meus pais",
    ),
    "iosUsageSoonBody": MessageLookupByLibrary.simpleMessage(
      "Os limites diários de apps já funcionam no iPhone, então você já pode definir.",
    ),
    "iosUsageSoonTitle": MessageLookupByLibrary.simpleMessage(
      "Relatórios de uso no iPhone chegam em breve",
    ),
    "joinFamilyAction": MessageLookupByLibrary.simpleMessage(
      "Entrar com código",
    ),
    "joinFamilySubtitle": MessageLookupByLibrary.simpleMessage(
      "Use um código de convite do outro responsável",
    ),
    "kazakh": MessageLookupByLibrary.simpleMessage("Cazaque"),
    "keepHolding": MessageLookupByLibrary.simpleMessage("Continue segurando…"),
    "kidAppBlocked": MessageLookupByLibrary.simpleMessage("Bloqueado"),
    "kidAppBlockedBody": MessageLookupByLibrary.simpleMessage(
      "Seu responsável desligou este app",
    ),
    "kidAppTimesUp": MessageLookupByLibrary.simpleMessage("Acabou o tempo"),
    "kidAskAppsUp": m143,
    "kidAskButton": m144,
    "kidAskDeclined": MessageLookupByLibrary.simpleMessage(
      "Hoje não. Seu tempo volta amanhã.",
    ),
    "kidAskGrantedBy": m145,
    "kidAskGrantedFini": m146,
    "kidAskOnceADay": MessageLookupByLibrary.simpleMessage(
      "Você pode pedir uma vez por dia.",
    ),
    "kidAskPending": MessageLookupByLibrary.simpleMessage(
      "Pedido! Um responsável vai responder logo.",
    ),
    "kidAskPlanGames": m147,
    "kidAskPlanOther": m148,
    "kidAskPlanScrolling": m149,
    "kidAskTitleGames": MessageLookupByLibrary.simpleMessage(
      "Quer mais tempo de jogo?",
    ),
    "kidAskTitleOther": MessageLookupByLibrary.simpleMessage(
      "Quer mais tempo?",
    ),
    "kidAskTitleScrolling": MessageLookupByLibrary.simpleMessage(
      "Quer mais tempo de rolagem?",
    ),
    "kidBonusFromCoins": m150,
    "kidBudgetShared": MessageLookupByLibrary.simpleMessage(
      "Dividido entre os apps que seu responsável gerencia",
    ),
    "kidGetMoreInStore": MessageLookupByLibrary.simpleMessage(
      "Pegue mais tempo na Loja",
    ),
    "kidHasLeftToday": m151,
    "kidHelloGo": MessageLookupByLibrary.simpleMessage("Vamos lá"),
    "kidHelloParent": MessageLookupByLibrary.simpleMessage(
      "Seu responsável pode ver quais apps você usa",
    ),
    "kidHelloSpend": MessageLookupByLibrary.simpleMessage(
      "Gaste moedas em tempo de tela e presentes",
    ),
    "kidHelloTasks": MessageLookupByLibrary.simpleMessage(
      "Faça tarefas, ganhe moedas",
    ),
    "kidHelloTitle": MessageLookupByLibrary.simpleMessage("Oi! Eu sou o Fini."),
    "kidScreenTimeBackAt": m152,
    "kidScreenTimeDaily": m153,
    "kidScreenTimeLeft": m154,
    "kidScreenTimeUp": MessageLookupByLibrary.simpleMessage(
      "Sem tempo livre hoje",
    ),
    "kidSetupAlmost": MessageLookupByLibrary.simpleMessage("Quase lá!"),
    "kidSetupAutostartDone": MessageLookupByLibrary.simpleMessage(
      "Pronto, está ativado",
    ),
    "kidSetupBadge": MessageLookupByLibrary.simpleMessage("Celular da criança"),
    "kidSetupBatteryLink": MessageLookupByLibrary.simpleMessage(
      "O Safini fecha sozinho?",
    ),
    "kidSetupGo": MessageLookupByLibrary.simpleMessage("Me leve lá"),
    "kidSetupHintAdmin": MessageLookupByLibrary.simpleMessage(
      "Role para baixo e toque em Ativar.",
    ),
    "kidSetupHintAutostart": MessageLookupByLibrary.simpleMessage(
      "Encontre o Safini, ative a inicialização automática e volte aqui.",
    ),
    "kidSetupHintBackgroundLocation": MessageLookupByLibrary.simpleMessage(
      "Abra Localização e escolha “Permitir o tempo todo”.",
    ),
    "kidSetupHintBattery": MessageLookupByLibrary.simpleMessage(
      "Toque em Permitir.",
    ),
    "kidSetupHintList": MessageLookupByLibrary.simpleMessage(
      "Encontre o Safini na lista e ative.",
    ),
    "kidSetupHintLocation": MessageLookupByLibrary.simpleMessage(
      "Toque em Permitir quando o celular pedir.",
    ),
    "kidSetupHintLocationOn": MessageLookupByLibrary.simpleMessage(
      "Ative Localização nas Configurações.",
    ),
    "kidSetupSkip": MessageLookupByLibrary.simpleMessage("Pular por agora"),
    "kidSetupStepOf": m155,
    "kidSubtitle": MessageLookupByLibrary.simpleMessage("Ganhe moedas e jogue"),
    "kidUsedToday": m156,
    "kidWindowBedtime": m157,
    "kidWindowDinner": m158,
    "kidWindowSchool": m159,
    "kidWindowSub": MessageLookupByLibrary.simpleMessage(
      "Os apps descansam até lá. Telefone e mensagens continuam funcionando.",
    ),
    "kidsApps": m160,
    "kidsEarnTimeCoins": MessageLookupByLibrary.simpleMessage(
      "As crianças ganham Moedas de Tempo para liberar minutos extras nesses apps.",
    ),
    "kyrgyz": MessageLookupByLibrary.simpleMessage("Quirguiz"),
    "laneActive": MessageLookupByLibrary.simpleMessage("Ativas"),
    "laneDone": MessageLookupByLibrary.simpleMessage("Feitas"),
    "laneToReview": MessageLookupByLibrary.simpleMessage("Para revisar"),
    "lastSevenDays": MessageLookupByLibrary.simpleMessage("Últimos 7 dias"),
    "lessons": MessageLookupByLibrary.simpleMessage("Lições"),
    "lessonsChangeText": MessageLookupByLibrary.simpleMessage("+1 hoje"),
    "levelHero": m161,
    "levelShort": MessageLookupByLibrary.simpleMessage("Nível"),
    "levelValue": m162,
    "limitCounted": MessageLookupByLibrary.simpleMessage("Conta para o limite"),
    "limitThisApp": MessageLookupByLibrary.simpleMessage("Limitar este app"),
    "limitsAutostartStep": MessageLookupByLibrary.simpleMessage(
      "Ative a inicialização automática",
    ),
    "limitsBackgroundLocationStep": MessageLookupByLibrary.simpleMessage(
      "Localização o tempo todo",
    ),
    "limitsBattery": MessageLookupByLibrary.simpleMessage(
      "Configurações de bateria",
    ),
    "limitsBatteryHint": MessageLookupByLibrary.simpleMessage(
      "No Samsung, permita uso de bateria sem restrição. No Xiaomi, ative também a inicialização automática. Não coloque o Safini em listas de apps em suspensão.",
    ),
    "limitsBatteryStep": MessageLookupByLibrary.simpleMessage(
      "Manter o Safini ativo",
    ),
    "limitsDeviceAdmin": MessageLookupByLibrary.simpleMessage(
      "Impedir desinstalação",
    ),
    "limitsDeviceAdminHint": MessageLookupByLibrary.simpleMessage(
      "Impede que os limites sejam apagados; o responsável é avisado se for desligado.",
    ),
    "limitsFootnote": MessageLookupByLibrary.simpleMessage(
      "Quando o limite diário acaba, o app para de abrir e mostra a tela do Safini.",
    ),
    "limitsLocationOnStep": MessageLookupByLibrary.simpleMessage(
      "Ative a localização",
    ),
    "limitsLocationStep": MessageLookupByLibrary.simpleMessage(
      "Compartilhar localização",
    ),
    "limitsNotYetEnforced": MessageLookupByLibrary.simpleMessage(
      "O bloqueio começa quando o Safini estiver configurado no celular da criança.",
    ),
    "limitsOverlayAccess": MessageLookupByLibrary.simpleMessage(
      "Sobrepor a outros apps",
    ),
    "limitsPools": MessageLookupByLibrary.simpleMessage("Orçamentos do Fini"),
    "limitsRetry": MessageLookupByLibrary.simpleMessage("Verificar e conectar"),
    "limitsSetupError": MessageLookupByLibrary.simpleMessage(
      "Não foi possível conectar os limites. Verifique a conexão e tente de novo.",
    ),
    "limitsSubtitle": m163,
    "limitsUsageAccess": MessageLookupByLibrary.simpleMessage("Acesso ao uso"),
    "lockedLabel": MessageLookupByLibrary.simpleMessage("Bloqueado"),
    "loginBack": MessageLookupByLibrary.simpleMessage("Voltar"),
    "loginSubtitle": MessageLookupByLibrary.simpleMessage(
      "Entre para continuar",
    ),
    "loginTitle": MessageLookupByLibrary.simpleMessage("Entrar"),
    "loginWithApple": MessageLookupByLibrary.simpleMessage(
      "Continuar com Apple",
    ),
    "loginWithEmail": MessageLookupByLibrary.simpleMessage("Entrar com e-mail"),
    "loginWithGoogle": MessageLookupByLibrary.simpleMessage(
      "Continuar com Google",
    ),
    "logout": MessageLookupByLibrary.simpleMessage("Sair"),
    "logoutConfirmBody": MessageLookupByLibrary.simpleMessage(
      "Tem certeza que quer sair?",
    ),
    "logoutConfirmTitle": MessageLookupByLibrary.simpleMessage("Sair?"),
    "lookCloser": MessageLookupByLibrary.simpleMessage("Ver de perto"),
    "manageAll": MessageLookupByLibrary.simpleMessage("Gerenciar tudo"),
    "manualBlockHint": MessageLookupByLibrary.simpleMessage(
      "Pause este app, inclusive o tempo comprado.",
    ),
    "mapAddPlace": MessageLookupByLibrary.simpleMessage("Adicionar um lugar"),
    "mapAddZoneTitle": MessageLookupByLibrary.simpleMessage("Novo lugar"),
    "mapHereSince": m164,
    "mapLoadFailed": MessageLookupByLibrary.simpleMessage(
      "Não foi possível carregar o mapa. Verifique a conexão.",
    ),
    "mapMyLocation": MessageLookupByLibrary.simpleMessage("Minha localização"),
    "mapMyLocationDenied": MessageLookupByLibrary.simpleMessage(
      "Permita a localização ao Safini para ver onde você está.",
    ),
    "mapMyLocationOff": MessageLookupByLibrary.simpleMessage(
      "Ative a localização no celular para ver onde você está.",
    ),
    "mapMyLocationUnknown": MessageLookupByLibrary.simpleMessage(
      "Não foi possível encontrar onde você está. Tente de novo em um minuto.",
    ),
    "mapNoPhone": m165,
    "mapNoPoints": MessageLookupByLibrary.simpleMessage(
      "Ainda não há lugares neste dia.",
    ),
    "mapOffline": m166,
    "mapPlaceHere": MessageLookupByLibrary.simpleMessage("Escolher este lugar"),
    "mapPlaceMove": MessageLookupByLibrary.simpleMessage(
      "Mova o mapa até o marcador ficar no lugar certo.",
    ),
    "mapSaveFailed": MessageLookupByLibrary.simpleMessage(
      "Não foi possível salvar. Verifique a conexão e tente de novo.",
    ),
    "mapSharing": MessageLookupByLibrary.simpleMessage(
      "Compartilhar localização",
    ),
    "mapSharingOff": m167,
    "mapTitle": MessageLookupByLibrary.simpleMessage("Mapa"),
    "mapToday": MessageLookupByLibrary.simpleMessage("Hoje"),
    "mapTurnedOff": m168,
    "mapUnavailable": MessageLookupByLibrary.simpleMessage(
      "O mapa não está disponível nesta versão do Safini.",
    ),
    "mapWaiting": m169,
    "mapZoneDelete": MessageLookupByLibrary.simpleMessage("Excluir lugar"),
    "mapZoneDeleteAsk": m170,
    "mapZoneName": MessageLookupByLibrary.simpleMessage("Nome"),
    "mapZoneNameHint": MessageLookupByLibrary.simpleMessage("Casa, Escola…"),
    "mapZoneRadius": m171,
    "mapZones": MessageLookupByLibrary.simpleMessage("Zonas seguras"),
    "mapZonesFull": MessageLookupByLibrary.simpleMessage(
      "Você pode adicionar até 10 lugares.",
    ),
    "mapZonesHint": m172,
    "markGiven": MessageLookupByLibrary.simpleMessage("Entregue"),
    "markItDone": MessageLookupByLibrary.simpleMessage("Marcar como feita"),
    "micPermissionDenied": MessageLookupByLibrary.simpleMessage(
      "O microfone está desligado. Ative em Configurações para gravar uma instrução de voz.",
    ),
    "minuteCount": m173,
    "minutes": MessageLookupByLibrary.simpleMessage("Minutos"),
    "minutesLeftShort": m174,
    "minutesLeftToday": m175,
    "minutesPerPurchase": MessageLookupByLibrary.simpleMessage(
      "Minutos por compra",
    ),
    "minutesRemainingLong": m176,
    "mon": MessageLookupByLibrary.simpleMessage("SEG"),
    "monitor": MessageLookupByLibrary.simpleMessage("Acompanhar"),
    "moreCoinsNeeded": m177,
    "mostOfItIn": m178,
    "myAvatar": MessageLookupByLibrary.simpleMessage("Meu avatar"),
    "myFamily": MessageLookupByLibrary.simpleMessage("Minha família"),
    "myProfile": MessageLookupByLibrary.simpleMessage("Meu perfil"),
    "myQuests": MessageLookupByLibrary.simpleMessage("Minhas missões"),
    "myUsageToday": MessageLookupByLibrary.simpleMessage("Meu uso hoje"),
    "nDayStreak": m179,
    "name": MessageLookupByLibrary.simpleMessage("Nome"),
    "nameHintExample": MessageLookupByLibrary.simpleMessage("Lucas"),
    "nameYourFamily": MessageLookupByLibrary.simpleMessage(
      "Dê um nome que toda a família reconheça. Você pode convidar pessoas depois de criar.",
    ),
    "navBack": MessageLookupByLibrary.simpleMessage("Voltar"),
    "needsPhotoProof": MessageLookupByLibrary.simpleMessage("Precisa de foto"),
    "needsYourReview": MessageLookupByLibrary.simpleMessage(
      "Precisa da sua revisão",
    ),
    "networkError": MessageLookupByLibrary.simpleMessage(
      "Erro de rede. Verifique sua conexão.",
    ),
    "newBtn": MessageLookupByLibrary.simpleMessage("Nova"),
    "newCustomTask": MessageLookupByLibrary.simpleMessage(
      "Nova tarefa personalizada",
    ),
    "newSubmissionsLandHere": MessageLookupByLibrary.simpleMessage(
      "Novos envios aparecem aqui.",
    ),
    "newTask": MessageLookupByLibrary.simpleMessage("Nova tarefa"),
    "nicknameLabel": MessageLookupByLibrary.simpleMessage("Apelido"),
    "nicknameRequired": MessageLookupByLibrary.simpleMessage(
      "O apelido é obrigatório.",
    ),
    "nicknameTooLong": MessageLookupByLibrary.simpleMessage(
      "O apelido pode ter no máximo 80 caracteres.",
    ),
    "noChildYetBody": MessageLookupByLibrary.simpleMessage(
      "Adicione uma criança e o dia dela aparece aqui.",
    ),
    "noChildrenFoundYet": MessageLookupByLibrary.simpleMessage(
      "Nenhuma criança ainda",
    ),
    "noChildrenYet": MessageLookupByLibrary.simpleMessage(
      "Nenhuma criança ainda",
    ),
    "noChildrenYetBody": MessageLookupByLibrary.simpleMessage(
      "Adicione uma e ela recebe um código de pareamento.",
    ),
    "noCodeAskParent": MessageLookupByLibrary.simpleMessage(
      "Sem código? Peça ao seu responsável para abrir o Safini e depois Minha família.",
    ),
    "noCodeAskThem": MessageLookupByLibrary.simpleMessage(
      "Sem código? Peça para abrirem o Safini e depois Minha família.",
    ),
    "noCosmeticsYet": MessageLookupByLibrary.simpleMessage("Nenhum item ainda"),
    "noDailyLimit": MessageLookupByLibrary.simpleMessage("Sem limite diário"),
    "noFamilySetupYet": MessageLookupByLibrary.simpleMessage(
      "Nenhuma família ainda",
    ),
    "noFreeTime": MessageLookupByLibrary.simpleMessage("Sem tempo livre"),
    "noLimitLabel": MessageLookupByLibrary.simpleMessage("Sem limite"),
    "noLimitsSet": MessageLookupByLibrary.simpleMessage("Sem limites"),
    "noOverallDailyBudget": MessageLookupByLibrary.simpleMessage("Desligado"),
    "noPrizesYet": MessageLookupByLibrary.simpleMessage(
      "Nenhum presente ainda. Faça um pedido e seu responsável pode adicionar.",
    ),
    "noQuestsInCategory": MessageLookupByLibrary.simpleMessage(
      "Nenhuma missão nesta categoria",
    ),
    "noScreenTimeCap": MessageLookupByLibrary.simpleMessage("Sem teto geral"),
    "noTasksYet": MessageLookupByLibrary.simpleMessage(
      "Ainda não há tarefas para este dia.",
    ),
    "notEnoughCoins": MessageLookupByLibrary.simpleMessage(
      "Moedas insuficientes!",
    ),
    "notPairedYet": MessageLookupByLibrary.simpleMessage("Ainda não pareado"),
    "notRecorded": MessageLookupByLibrary.simpleMessage("Não registrado"),
    "notSet": MessageLookupByLibrary.simpleMessage("Não definido"),
    "notThisTime": MessageLookupByLibrary.simpleMessage("Desta vez não"),
    "notUsedLastSevenDays": MessageLookupByLibrary.simpleMessage(
      "Não usado nos últimos 7 dias",
    ),
    "notYet": MessageLookupByLibrary.simpleMessage("Ainda não"),
    "noteForParent": MessageLookupByLibrary.simpleMessage("Recado"),
    "noteFromParent": MessageLookupByLibrary.simpleMessage(
      "Recado do seu responsável",
    ),
    "nothingForToday": MessageLookupByLibrary.simpleMessage("Nada para hoje"),
    "nothingForTodayBody": MessageLookupByLibrary.simpleMessage(
      "Ainda não há tarefas. Aproveite o dia.",
    ),
    "nothingHereYet": MessageLookupByLibrary.simpleMessage("Nada aqui ainda"),
    "nothingInStore": MessageLookupByLibrary.simpleMessage(
      "Nada na loja ainda.",
    ),
    "nothingLeft": MessageLookupByLibrary.simpleMessage("Nada pendente"),
    "nothingSentWithTask": MessageLookupByLibrary.simpleMessage(
      "Nada foi enviado com esta tarefa",
    ),
    "notificationsEmpty": MessageLookupByLibrary.simpleMessage(
      "Nada por aqui ainda. Tudo o que o Safini enviar aparecerá aqui.",
    ),
    "notificationsOffBody": MessageLookupByLibrary.simpleMessage(
      "Ative nas configurações do celular para receber esses alertas.",
    ),
    "notificationsOffTitle": MessageLookupByLibrary.simpleMessage(
      "As notificações do Safini estão desativadas",
    ),
    "notificationsReadAll": MessageLookupByLibrary.simpleMessage(
      "Marcar tudo como lido",
    ),
    "notificationsTitle": MessageLookupByLibrary.simpleMessage("Notificações"),
    "obADayAtMost": MessageLookupByLibrary.simpleMessage("por dia, no máximo"),
    "obAge16Plus": MessageLookupByLibrary.simpleMessage("16+"),
    "obAndroid": MessageLookupByLibrary.simpleMessage("Android"),
    "obAnyStudyTask": MessageLookupByLibrary.simpleMessage(
      "Qualquer tarefa de estudo que você aprovar",
    ),
    "obChangeLimits": MessageLookupByLibrary.simpleMessage("Mudar os limites"),
    "obChildName": MessageLookupByLibrary.simpleMessage("Nome da criança"),
    "obGoalsSub": MessageLookupByLibrary.simpleMessage(
      "Escolha quantos quiser.",
    ),
    "obGoalsTitle": m180,
    "obHiWho": MessageLookupByLibrary.simpleMessage(
      "Oi, eu sou o Fini! Quem vamos ajudar?",
    ),
    "obHomeworkGate": MessageLookupByLibrary.simpleMessage(
      "Jogos liberam depois desta tarefa",
    ),
    "obInCharge": MessageLookupByLibrary.simpleMessage(
      "Quem manda é você. Nunca afrouxo um limite nem desbloqueio um app sem perguntar.",
    ),
    "obIphone": MessageLookupByLibrary.simpleMessage("iPhone"),
    "obPlanHomeworkBody": MessageLookupByLibrary.simpleMessage(
      "Os jogos ficam fechados até você aprovar uma tarefa de estudo.",
    ),
    "obPlanHomeworkTitle": MessageLookupByLibrary.simpleMessage(
      "Todo dia: lição primeiro",
    ),
    "obPlanMondayBody": MessageLookupByLibrary.simpleMessage(
      "Cerca de um quarto a menos por semana, até cada limite chegar ao que você definiu.",
    ),
    "obPlanMondayTitle": MessageLookupByLibrary.simpleMessage(
      "Toda segunda: um passinho",
    ),
    "obPlanNightBody": m181,
    "obPlanNightTitle": MessageLookupByLibrary.simpleMessage(
      "Toda noite: telas desligadas",
    ),
    "obPlanTitle": MessageLookupByLibrary.simpleMessage(
      "Este é meu plano. Sem cortes bruscos, então menos brigas.",
    ),
    "obPlanWatchBody": m182,
    "obPlanWatchTitle": MessageLookupByLibrary.simpleMessage(
      "Primeiros 3 dias: eu observo",
    ),
    "obScreensOff": MessageLookupByLibrary.simpleMessage("Telas desligadas"),
    "obSkip": MessageLookupByLibrary.simpleMessage("Pular"),
    "obSoundsGood": MessageLookupByLibrary.simpleMessage("Parece bom"),
    "obStartTrial": MessageLookupByLibrary.simpleMessage(
      "Começar 7 dias grátis",
    ),
    "obSuggested": m183,
    "obTheirPhone": MessageLookupByLibrary.simpleMessage("Celular dela"),
    "obTrialDay": m184,
    "obTrialDay12Body": MessageLookupByLibrary.simpleMessage(
      "Avisamos antes do teste acabar",
    ),
    "obTrialDay14Body": MessageLookupByLibrary.simpleMessage(
      "Continue com o Safini Pro. Ou o Fini pausa e suas regras continuam como estão.",
    ),
    "obTrialLead": MessageLookupByLibrary.simpleMessage("Presente para você"),
    "obTrialSub": MessageLookupByLibrary.simpleMessage(
      "Sem cartão. O Fini cuida do plano, você só acompanha.",
    ),
    "obTrialTitle": MessageLookupByLibrary.simpleMessage(
      "7 dias de Fini grátis",
    ),
    "obTrialTodayBody": MessageLookupByLibrary.simpleMessage(
      "Todos os recursos do Fini, para cada criança",
    ),
    "obTuneSub": m185,
    "obTuneTitle": MessageLookupByLibrary.simpleMessage(
      "Defina os limites que você quer",
    ),
    "ofTotal": m186,
    "offMeansAlwaysAllowed": MessageLookupByLibrary.simpleMessage(
      "Desligado: sempre liberado",
    ),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "on": MessageLookupByLibrary.simpleMessage("ATIVO"),
    "openOneFromList": MessageLookupByLibrary.simpleMessage(
      "Abra um da lista para mudar o limite.",
    ),
    "outfitsAndItems": MessageLookupByLibrary.simpleMessage("Roupas e itens"),
    "overallDailyBudget": MessageLookupByLibrary.simpleMessage(
      "Orçamento diário geral",
    ),
    "paceGentle": MessageLookupByLibrary.simpleMessage("Suave"),
    "paceNow": MessageLookupByLibrary.simpleMessage("Já"),
    "paceSteady": MessageLookupByLibrary.simpleMessage("Constante"),
    "paidCoinsTo": m187,
    "paidOutNice": MessageLookupByLibrary.simpleMessage("Pago. Mandou bem!"),
    "pairOrTypeCode": MessageLookupByLibrary.simpleMessage(
      "ou digite o código",
    ),
    "pairScanWithCamera": MessageLookupByLibrary.simpleMessage(
      "Abra a câmera no celular da criança e aponte para o código",
    ),
    "pairStepAllow": MessageLookupByLibrary.simpleMessage(
      "Permita o acesso ao tempo de tela quando pedir",
    ),
    "pairStepInstall": m188,
    "pairStepTap": MessageLookupByLibrary.simpleMessage(
      "Toque em \"Sou criança\" e digite o código",
    ),
    "paired": MessageLookupByLibrary.simpleMessage("Pareado"),
    "pairingCodeCaption": MessageLookupByLibrary.simpleMessage(
      "Código de pareamento",
    ),
    "pairingShareText": m189,
    "parentAccount": MessageLookupByLibrary.simpleMessage(
      "CONTA DO RESPONSÁVEL",
    ),
    "parentHomeScreen": MessageLookupByLibrary.simpleMessage("Início dos pais"),
    "parentInviteCodeTitle": MessageLookupByLibrary.simpleMessage(
      "Código para responsável",
    ),
    "parentInviteShareText": m190,
    "parentName": MessageLookupByLibrary.simpleMessage("Responsável no Safini"),
    "parentReviewsNext": MessageLookupByLibrary.simpleMessage(
      "Agora seu responsável revisa. As moedas chegam depois.",
    ),
    "parentSubtitle": MessageLookupByLibrary.simpleMessage(
      "Acompanhe e recompense",
    ),
    "parentVoiceInstruction": MessageLookupByLibrary.simpleMessage(
      "Áudio do seu responsável",
    ),
    "parents": MessageLookupByLibrary.simpleMessage("Responsáveis"),
    "parentsNote": MessageLookupByLibrary.simpleMessage(
      "Recado do responsável",
    ),
    "passwordHint": MessageLookupByLibrary.simpleMessage("Digite a senha"),
    "passwordLabel": MessageLookupByLibrary.simpleMessage("Senha"),
    "passwordRequired": MessageLookupByLibrary.simpleMessage(
      "Digite sua senha",
    ),
    "pause120": MessageLookupByLibrary.simpleMessage("2 horas"),
    "pause30": MessageLookupByLibrary.simpleMessage("30 minutos"),
    "pause60": MessageLookupByLibrary.simpleMessage("1 hora"),
    "pauseEnd": MessageLookupByLibrary.simpleMessage("Encerrar a pausa"),
    "pauseOnBody": m191,
    "pauseSheetBody": MessageLookupByLibrary.simpleMessage(
      "Todos os apps fecham na hora. Ligações e mensagens continuam.",
    ),
    "pauseSheetTitle": m192,
    "pauseShort": MessageLookupByLibrary.simpleMessage("Pausar"),
    "pauseUntil": m193,
    "pauseVoice": MessageLookupByLibrary.simpleMessage("Pausar"),
    "pendingApproval": MessageLookupByLibrary.simpleMessage(
      "Aguardando aprovação",
    ),
    "percentToNextLevel": m194,
    "phoneConnectedBody": MessageLookupByLibrary.simpleMessage(
      "Tarefas e limites já chegam nele.",
    ),
    "phoneConnectedTitle": m195,
    "photoProofAsked": MessageLookupByLibrary.simpleMessage(
      "Foi pedida uma foto como prova",
    ),
    "photoRequired": MessageLookupByLibrary.simpleMessage(
      "Esta tarefa precisa de uma foto.",
    ),
    "photoUploadFailed": MessageLookupByLibrary.simpleMessage(
      "Não foi possível enviar a foto. Tente de novo.",
    ),
    "pickAtLeastOneDay": MessageLookupByLibrary.simpleMessage(
      "Escolha pelo menos um dia.",
    ),
    "pillCheck": MessageLookupByLibrary.simpleMessage("Revisar"),
    "pillPaid": MessageLookupByLibrary.simpleMessage("Paga"),
    "pillWaiting": MessageLookupByLibrary.simpleMessage("Aguardando"),
    "placesCardAction": MessageLookupByLibrary.simpleMessage("Marcar a escola"),
    "placesCardBody": m196,
    "placesCardTitle": m197,
    "planAccountTitle": MessageLookupByLibrary.simpleMessage("Plano e conta"),
    "planLineAtTarget": m198,
    "planLineEase": m199,
    "planLineJump": m200,
    "planLineJumped": m201,
    "planLineStart": m202,
    "planLineStep": m203,
    "playVoice": MessageLookupByLibrary.simpleMessage("Tocar"),
    "poolUsedOf": m204,
    "poolUsedUp": m205,
    "portuguese": MessageLookupByLibrary.simpleMessage("Português"),
    "priceLabel": MessageLookupByLibrary.simpleMessage("Preço"),
    "privacyPolicy": MessageLookupByLibrary.simpleMessage(
      "Política de Privacidade",
    ),
    "privacyPolicyOpenFailed": MessageLookupByLibrary.simpleMessage(
      "Não foi possível abrir a Política de Privacidade.",
    ),
    "privacyPolicySubtitle": MessageLookupByLibrary.simpleMessage(
      "Como o Safini trata os dados da família",
    ),
    "prizeAskReviewBody": m206,
    "prizeAskReviewTitle": m207,
    "prizeAsked": MessageLookupByLibrary.simpleMessage(
      "Pedido! Seu responsável vai ver.",
    ),
    "prizeBlurb": MessageLookupByLibrary.simpleMessage(
      "Seu responsável entrega para você. Até lá, suas moedas ficam reservadas.",
    ),
    "prizeHoldExplainer": m208,
    "prizeIdeaBackpack": MessageLookupByLibrary.simpleMessage(
      "Uma mochila nova",
    ),
    "prizeIdeaBike": MessageLookupByLibrary.simpleMessage("Uma bicicleta nova"),
    "prizeIdeaBook": MessageLookupByLibrary.simpleMessage("Um livro novo"),
    "prizeIdeaCinema": MessageLookupByLibrary.simpleMessage("Ida ao cinema"),
    "prizeIdeaIceCream": MessageLookupByLibrary.simpleMessage("Sorvete"),
    "prizeIdeaLego": MessageLookupByLibrary.simpleMessage("Kit de Lego"),
    "prizeIdeaNewToy": MessageLookupByLibrary.simpleMessage(
      "Um brinquedo novo",
    ),
    "prizeIdeaPet": MessageLookupByLibrary.simpleMessage("Um pet"),
    "prizeIdeaPizzaNight": MessageLookupByLibrary.simpleMessage(
      "Noite da pizza",
    ),
    "prizeIdeaVideoGame": MessageLookupByLibrary.simpleMessage(
      "Um videogame novo",
    ),
    "prizeIdeasTitle": MessageLookupByLibrary.simpleMessage("Ideias"),
    "prizeLabel": MessageLookupByLibrary.simpleMessage("Presente"),
    "prizeNameHint": MessageLookupByLibrary.simpleMessage("Sorvete"),
    "prizeNameLabel": MessageLookupByLibrary.simpleMessage("Nome"),
    "prizeNoteHint": MessageLookupByLibrary.simpleMessage(
      "Só nos fins de semana",
    ),
    "prizeNoteLabel": MessageLookupByLibrary.simpleMessage("Recado"),
    "prizePriceLabel": MessageLookupByLibrary.simpleMessage("Preço"),
    "prizeWaiting": MessageLookupByLibrary.simpleMessage("Aguardando"),
    "prizeWaitingBody": MessageLookupByLibrary.simpleMessage(
      "Seu responsável vai ver. Suas moedas ficam reservadas até a resposta.",
    ),
    "prizeWaitingForYou": m209,
    "prizesBody": m210,
    "prizesFootnote": MessageLookupByLibrary.simpleMessage(
      "Presentes de verdade do seu responsável. Junte moedas, peça e ele entrega.",
    ),
    "prizesFor": m211,
    "prizesTab": MessageLookupByLibrary.simpleMessage("Presentes"),
    "proActivating": MessageLookupByLibrary.simpleMessage(
      "Pagamento recebido. O Pro liga em um minuto.",
    ),
    "proActiveTitle": MessageLookupByLibrary.simpleMessage(
      "Sua família tem Safini Pro",
    ),
    "proActiveUntil": m212,
    "proBuyOnWeb": MessageLookupByLibrary.simpleMessage("Gerenciar conta"),
    "proFailed": MessageLookupByLibrary.simpleMessage(
      "A compra não foi concluída. Tente de novo.",
    ),
    "proFeatureApps": MessageLookupByLibrary.simpleMessage(
      "Limites em todos os apps, não só cinco",
    ),
    "proFeatureChildren": MessageLookupByLibrary.simpleMessage(
      "Todas as crianças, não só uma",
    ),
    "proFeatureFini": MessageLookupByLibrary.simpleMessage(
      "O Fini cuida do seu plano, passo a passo",
    ),
    "proFeatureParents": MessageLookupByLibrary.simpleMessage(
      "Espaço para um segundo responsável",
    ),
    "proFeaturePlaces": MessageLookupByLibrary.simpleMessage(
      "Até 10 lugares no mapa, não só um",
    ),
    "proFeatureTasks": MessageLookupByLibrary.simpleMessage(
      "Tarefas repetidas ilimitadas",
    ),
    "proHeadline": MessageLookupByLibrary.simpleMessage(
      "Um plano para a família toda",
    ),
    "proLede": MessageLookupByLibrary.simpleMessage(
      "Os dois responsáveis e todas as crianças compartilham. Cancele quando quiser.",
    ),
    "proLegal": MessageLookupByLibrary.simpleMessage(
      "O pagamento é cobrado no seu ID Apple. A assinatura renova automaticamente pelo mesmo preço, a menos que você cancele pelo menos 24 horas antes do fim do período. Gerencie ou cancele nos ajustes da App Store.",
    ),
    "proLegalTrial": MessageLookupByLibrary.simpleMessage(
      "Nada é cobrado durante o teste grátis. Cancele pelo menos 24 horas antes do fim e você não paga nada; caso contrário, a assinatura começa quando o teste acabar.",
    ),
    "proLegalWeb": MessageLookupByLibrary.simpleMessage(
      "Você paga em safini.fun via Paddle, nosso revendedor. A assinatura renova automaticamente pelo mesmo preço até você cancelar. Gerencie ou cancele na sua conta Safini em safini.fun.",
    ),
    "proLockedBody": m213,
    "proLockedTitle": m214,
    "proManage": MessageLookupByLibrary.simpleMessage("Gerenciar assinatura"),
    "proManageOnWeb": MessageLookupByLibrary.simpleMessage(
      "Gerenciar em safini.fun",
    ),
    "proMonthly": MessageLookupByLibrary.simpleMessage("Mensal"),
    "proNothingToRestore": MessageLookupByLibrary.simpleMessage(
      "Nenhuma assinatura Safini Pro neste ID Apple.",
    ),
    "proPaidByOtherParent": MessageLookupByLibrary.simpleMessage(
      "Outro responsável da família paga o Safini Pro. Só ele pode mudar ou cancelar.",
    ),
    "proPaymentIssue": MessageLookupByLibrary.simpleMessage(
      "A Apple não conseguiu cobrar seu cartão. Atualize para manter o Pro.",
    ),
    "proPending": MessageLookupByLibrary.simpleMessage(
      "Aguardando aprovação. O Pro liga assim que for aprovado.",
    ),
    "proPerMonth": m215,
    "proPerYear": m216,
    "proRenewsOn": m217,
    "proRestore": MessageLookupByLibrary.simpleMessage("Restaurar compras"),
    "proRestored": MessageLookupByLibrary.simpleMessage(
      "Safini Pro restaurado.",
    ),
    "proSave": m218,
    "proSettingsFree": MessageLookupByLibrary.simpleMessage("Plano gratuito"),
    "proStartTrial": MessageLookupByLibrary.simpleMessage(
      "Começar teste grátis",
    ),
    "proStoreUnavailable": MessageLookupByLibrary.simpleMessage(
      "Não foi possível acessar a App Store.",
    ),
    "proSubscribe": MessageLookupByLibrary.simpleMessage("Assinar"),
    "proTerms": MessageLookupByLibrary.simpleMessage("Termos de Uso"),
    "proTitle": MessageLookupByLibrary.simpleMessage("Safini Pro"),
    "proTrialDays": m219,
    "proTrialMonths": m220,
    "proTrialThen": m221,
    "proTrialUntil": m222,
    "proTrialWeeks": m223,
    "proTrialYears": m224,
    "proWebFailed": MessageLookupByLibrary.simpleMessage(
      "Não foi possível abrir safini.fun. Tente de novo.",
    ),
    "proWebLede": MessageLookupByLibrary.simpleMessage(
      "Seu plano e pagamentos são gerenciados na sua conta Safini. Você continua conectado. Tem um código promocional? Digite abaixo.",
    ),
    "proWelcome": MessageLookupByLibrary.simpleMessage(
      "Boas-vindas ao Safini Pro!",
    ),
    "proYearly": MessageLookupByLibrary.simpleMessage("Anual"),
    "profile": MessageLookupByLibrary.simpleMessage("Perfil"),
    "profileUpdated": MessageLookupByLibrary.simpleMessage("Salvo"),
    "promoAlreadyPro": MessageLookupByLibrary.simpleMessage(
      "Sua família já tem Safini Pro.",
    ),
    "promoAlreadyUsed": MessageLookupByLibrary.simpleMessage(
      "Sua família já usou este código.",
    ),
    "promoApplied": MessageLookupByLibrary.simpleMessage(
      "Código aplicado. Sua família tem Safini Pro.",
    ),
    "promoApply": MessageLookupByLibrary.simpleMessage("Aplicar"),
    "promoDiscountApplied": MessageLookupByLibrary.simpleMessage(
      "Desconto aplicado. O novo preço já está nos seus planos.",
    ),
    "promoFailed": MessageLookupByLibrary.simpleMessage(
      "Não foi possível verificar o código. Tente de novo.",
    ),
    "promoHint": MessageLookupByLibrary.simpleMessage("Digite o código"),
    "promoInvalid": MessageLookupByLibrary.simpleMessage(
      "Este código não é válido.",
    ),
    "promoRedeemAppStore": MessageLookupByLibrary.simpleMessage(
      "Resgatar um código da App Store",
    ),
    "promoTitle": MessageLookupByLibrary.simpleMessage("Código promocional"),
    "promoTooMany": MessageLookupByLibrary.simpleMessage(
      "Muitas tentativas. Aguarde alguns minutos e tente de novo.",
    ),
    "promoUsedUp": MessageLookupByLibrary.simpleMessage(
      "Este código já se esgotou.",
    ),
    "proofPhotoFailed": MessageLookupByLibrary.simpleMessage(
      "Não foi possível carregar a foto",
    ),
    "pwAll": MessageLookupByLibrary.simpleMessage("Todos"),
    "pwChangesTitle": m225,
    "pwChargeMonth": m226,
    "pwChargeYear": m227,
    "pwClose": MessageLookupByLibrary.simpleMessage("Fechar"),
    "pwCodeApplied": m228,
    "pwCompareTitle": MessageLookupByLibrary.simpleMessage(
      "Grátis x Safini Pro",
    ),
    "pwDays": m229,
    "pwEyebrowPlan": m230,
    "pwFaqCancelA": MessageLookupByLibrary.simpleMessage(
      "Nos Ajustes do iPhone, no seu nome e em Assinaturas, em dois toques. Cancele antes do fim do teste e você nunca é cobrado.",
    ),
    "pwFaqCancelQ": MessageLookupByLibrary.simpleMessage("Como cancelo?"),
    "pwFaqCancelWebA": MessageLookupByLibrary.simpleMessage(
      "Na sua conta Safini em safini.fun, em dois toques. O Safini Pro continua ativo até o fim do período pago.",
    ),
    "pwFaqKnowA": MessageLookupByLibrary.simpleMessage(
      "Sim. Ele vê o tempo diário e ganha tempo extra com tarefas, então parece justo, não secreto.",
    ),
    "pwFaqKnowQ": MessageLookupByLibrary.simpleMessage(
      "Meu filho vai ver os limites?",
    ),
    "pwFaqPartnerA": MessageLookupByLibrary.simpleMessage(
      "Não. Os dois responsáveis e todas as crianças compartilham um único Safini Pro.",
    ),
    "pwFaqPartnerQ": MessageLookupByLibrary.simpleMessage(
      "O outro responsável também precisa pagar?",
    ),
    "pwFaqStopA": MessageLookupByLibrary.simpleMessage(
      "O Safini volta ao plano gratuito. Seus limites e tarefas continuam funcionando; o Fini para de baixar o plano.",
    ),
    "pwFaqStopQ": MessageLookupByLibrary.simpleMessage(
      "E se eu parar de pagar?",
    ),
    "pwFaqTitle": MessageLookupByLibrary.simpleMessage("Perguntas dos pais"),
    "pwFree": MessageLookupByLibrary.simpleMessage("Grátis"),
    "pwFreeFlag": m231,
    "pwIntroFor": m232,
    "pwMonths": m233,
    "pwNoTrial": MessageLookupByLibrary.simpleMessage("Sem teste grátis"),
    "pwNoTrialMonthly": MessageLookupByLibrary.simpleMessage(
      "Sem teste grátis, cobrança mensal",
    ),
    "pwNowCard": MessageLookupByLibrary.simpleMessage(
      "por dia hoje, pelo seu palpite",
    ),
    "pwPerMonth": m234,
    "pwPerWeek": m235,
    "pwPerYear": m236,
    "pwRemindBody": MessageLookupByLibrary.simpleMessage(
      "Avisamos antes do teste acabar.",
    ),
    "pwRowApps": MessageLookupByLibrary.simpleMessage("Apps com limite"),
    "pwRowChildren": MessageLookupByLibrary.simpleMessage("Crianças"),
    "pwRowFini": MessageLookupByLibrary.simpleMessage("Plano semanal do Fini"),
    "pwRowParent": MessageLookupByLibrary.simpleMessage("Segundo responsável"),
    "pwRowReport": MessageLookupByLibrary.simpleMessage("Relatório de domingo"),
    "pwRowTasks": MessageLookupByLibrary.simpleMessage("Tarefas repetidas"),
    "pwSecured": MessageLookupByLibrary.simpleMessage("Protegido pela Apple"),
    "pwSecuredWeb": MessageLookupByLibrary.simpleMessage(
      "Pagamento seguro via Paddle",
    ),
    "pwShortTitle": m237,
    "pwTargetCard": MessageLookupByLibrary.simpleMessage(
      "por dia, tempo extra ganho com tarefas",
    ),
    "pwTitlePlanTrial": m238,
    "pwTitleTrial": m239,
    "pwToday": m240,
    "pwTodayBody": MessageLookupByLibrary.simpleMessage(
      "Todos os recursos Pro são liberados. O Fini começa o plano.",
    ),
    "pwUnderIntroMonth": m241,
    "pwUnderIntroYear": m242,
    "pwUnderMonth": m243,
    "pwUnderTrialYear": m244,
    "pwUnderYear": m245,
    "pwYears": m246,
    "questsDone": MessageLookupByLibrary.simpleMessage("Missões feitas"),
    "questsText": MessageLookupByLibrary.simpleMessage("Missões"),
    "quietLost": m247,
    "quietLostBody": MessageLookupByLibrary.simpleMessage(
      "Veja se o celular está ligado e com internet.",
    ),
    "quietNoAccess": m248,
    "quietNoAccessBody": MessageLookupByLibrary.simpleMessage(
      "Abra o Safini no celular da criança e ative o acesso que ele pedir.",
    ),
    "quietNotConnected": m249,
    "quietNotConnectedBody": MessageLookupByLibrary.simpleMessage(
      "Abra Família para conectar.",
    ),
    "quietNotUsed": m250,
    "quietNotUsedGirl": m251,
    "quietSignedOut": m252,
    "quietSignedOutBody": MessageLookupByLibrary.simpleMessage(
      "Os limites não funcionam até alguém entrar de novo.",
    ),
    "rateApp": MessageLookupByLibrary.simpleMessage("Avaliar o Safini"),
    "readFor20Mins": MessageLookupByLibrary.simpleMessage("Ler por 20 min"),
    "readyToSpend": MessageLookupByLibrary.simpleMessage(
      "Pronto para gastar suas moedas?",
    ),
    "readyWhenYouAre": MessageLookupByLibrary.simpleMessage(
      "Pronto quando você estiver",
    ),
    "realWorldTasks": MessageLookupByLibrary.simpleMessage(
      "Tarefas da vida real",
    ),
    "reconnectCodeValid": MessageLookupByLibrary.simpleMessage(
      "Código para reconectar · vale 24 horas",
    ),
    "reconnectMovesProfile": m253,
    "reconnectWithCode": MessageLookupByLibrary.simpleMessage(
      "Reconectar com código",
    ),
    "recordVoiceInstruction": MessageLookupByLibrary.simpleMessage(
      "Gravar instrução de voz",
    ),
    "recordingVoice": MessageLookupByLibrary.simpleMessage("Gravando"),
    "redeemExplainer": m254,
    "redoNoteHint": MessageLookupByLibrary.simpleMessage(
      "O que precisa corrigir? Opcional.",
    ),
    "reject": MessageLookupByLibrary.simpleMessage("Recusar"),
    "remaining": MessageLookupByLibrary.simpleMessage("Faltam"),
    "remainingTime": m255,
    "removeChild": MessageLookupByLibrary.simpleMessage(
      "Remover conta da criança",
    ),
    "removeChildConfirmBody": m256,
    "removeChildConfirmTitle": m257,
    "removeChildDeletedSuccess": m258,
    "removeChildError": MessageLookupByLibrary.simpleMessage(
      "Não foi possível excluir esta conta. Tente de novo.",
    ),
    "removeChildForbidden": MessageLookupByLibrary.simpleMessage(
      "Você não tem permissão para excluir esta conta.",
    ),
    "removeChildInProgress": MessageLookupByLibrary.simpleMessage(
      "Removendo a conta…",
    ),
    "removeChildNetworkError": MessageLookupByLibrary.simpleMessage(
      "Não foi possível conectar. Verifique a internet e tente de novo.",
    ),
    "removeChildNotFound": MessageLookupByLibrary.simpleMessage(
      "Esta criança não está mais na sua família. A lista foi atualizada.",
    ),
    "removeChildRefreshError": MessageLookupByLibrary.simpleMessage(
      "A conta foi excluída, mas a lista não foi atualizada. Atualize de novo.",
    ),
    "removeChildUnauthorized": MessageLookupByLibrary.simpleMessage(
      "Sua sessão expirou. Entre de novo para excluir esta conta.",
    ),
    "removeFromFamily": MessageLookupByLibrary.simpleMessage(
      "Remover da família",
    ),
    "removeLimit": MessageLookupByLibrary.simpleMessage("Remover limite"),
    "removeParent": MessageLookupByLibrary.simpleMessage("Remover da família"),
    "removeParentConfirmBody": MessageLookupByLibrary.simpleMessage(
      "Tem certeza que quer remover este responsável da família?",
    ),
    "removeParentConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "Remover responsável?",
    ),
    "removePrize": MessageLookupByLibrary.simpleMessage("Remover presente"),
    "removeVoice": MessageLookupByLibrary.simpleMessage("Remover"),
    "repeatDaily": MessageLookupByLibrary.simpleMessage("Todo dia"),
    "repeatDailyShort": MessageLookupByLibrary.simpleMessage("Diária"),
    "repeatLabel": MessageLookupByLibrary.simpleMessage("Repetir"),
    "repeatOnce": MessageLookupByLibrary.simpleMessage("Uma vez"),
    "repeatWeekly": MessageLookupByLibrary.simpleMessage("Alguns dias"),
    "repeatWeeklyShort": MessageLookupByLibrary.simpleMessage("Semanal"),
    "rerecordVoice": MessageLookupByLibrary.simpleMessage("Gravar de novo"),
    "retakePhoto": MessageLookupByLibrary.simpleMessage("Tirar de novo"),
    "retry": MessageLookupByLibrary.simpleMessage("Tentar de novo"),
    "reviewNoteHint": MessageLookupByLibrary.simpleMessage("Opcional"),
    "reviewTaskSheetTitle": MessageLookupByLibrary.simpleMessage(
      "Revisar tarefa",
    ),
    "rewardBlurbAppTime": MessageLookupByLibrary.simpleMessage(
      "Entra na hora. Use hoje, expira à meia-noite.",
    ),
    "rewardBlurbAvatar": MessageLookupByLibrary.simpleMessage(
      "Use no seu avatar. É seu para sempre.",
    ),
    "rewardFieldLabel": MessageLookupByLibrary.simpleMessage("Prêmio"),
    "rewardStore": MessageLookupByLibrary.simpleMessage("Loja de prêmios"),
    "rewardsForYou": MessageLookupByLibrary.simpleMessage("Prêmios para você"),
    "roleLabel": MessageLookupByLibrary.simpleMessage("Papel"),
    "roleOwner": MessageLookupByLibrary.simpleMessage("Dono"),
    "roleParent": MessageLookupByLibrary.simpleMessage("Responsável"),
    "roleSelectionSubtitle": MessageLookupByLibrary.simpleMessage(
      "Como você vai usar o Safini?",
    ),
    "russian": MessageLookupByLibrary.simpleMessage("Russo"),
    "sat": MessageLookupByLibrary.simpleMessage("SÁB"),
    "save": MessageLookupByLibrary.simpleMessage("Salvar"),
    "saveChanges": MessageLookupByLibrary.simpleMessage("Salvar alterações"),
    "saveForName": m259,
    "saveMyLook": MessageLookupByLibrary.simpleMessage("Salvar meu visual!"),
    "savedForName": m260,
    "scopeEveryone": MessageLookupByLibrary.simpleMessage("Todos"),
    "screenTime": MessageLookupByLibrary.simpleMessage("Tempo de tela"),
    "screenTimeAllApps": MessageLookupByLibrary.simpleMessage(
      "Hoje, em todos os apps",
    ),
    "screenTimeCap": MessageLookupByLibrary.simpleMessage(
      "Tempo de tela diário",
    ),
    "screenTimeCapHint": MessageLookupByLibrary.simpleMessage(
      "Em todos os apps controlados. Desligado: só limites por app.",
    ),
    "sectionAccount": MessageLookupByLibrary.simpleMessage("Conta"),
    "sectionAlerts": MessageLookupByLibrary.simpleMessage("Alertas"),
    "sectionApp": MessageLookupByLibrary.simpleMessage("App"),
    "seeAllApps": MessageLookupByLibrary.simpleMessage(
      "Ver todos os apps deste celular",
    ),
    "seeAllRewards": MessageLookupByLibrary.simpleMessage("Ver tudo"),
    "selectLanguage": MessageLookupByLibrary.simpleMessage("Escolher idioma"),
    "sendCodeToPhone": m261,
    "sendWish": MessageLookupByLibrary.simpleMessage("Enviar pedido"),
    "sentForApproval": MessageLookupByLibrary.simpleMessage(
      "Enviada para aprovação",
    ),
    "separateSpaceBody": MessageLookupByLibrary.simpleMessage(
      "O celular da criança tem uma pasta segura, um espaço privado, um perfil de trabalho ou apps clonados. O Safini não consegue ver nem limitar os apps de lá.",
    ),
    "separateSpaceTime": m262,
    "separateSpaceTitle": MessageLookupByLibrary.simpleMessage(
      "Apps em um espaço separado não têm limite",
    ),
    "setUpANewProfile": MessageLookupByLibrary.simpleMessage(
      "Crie um novo perfil",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("Configurações"),
    "setupStepAppLock": MessageLookupByLibrary.simpleMessage(
      "Defina um PIN de bloqueio",
    ),
    "setupStepChild": MessageLookupByLibrary.simpleMessage(
      "Adicione a criança",
    ),
    "setupStepLimit": MessageLookupByLibrary.simpleMessage(
      "Defina um limite diário",
    ),
    "setupStepPhone": MessageLookupByLibrary.simpleMessage(
      "Conecte o celular dela",
    ),
    "setupStepPrize": MessageLookupByLibrary.simpleMessage(
      "Adicione um presente",
    ),
    "setupStepTask": MessageLookupByLibrary.simpleMessage("Crie uma tarefa"),
    "setupYourFamily": MessageLookupByLibrary.simpleMessage(
      "Configure sua família",
    ),
    "shareApp": MessageLookupByLibrary.simpleMessage("Compartilhar o Safini"),
    "shareAppFailed": MessageLookupByLibrary.simpleMessage(
      "Não foi possível abrir o menu de compartilhamento.",
    ),
    "shareAppMessage": MessageLookupByLibrary.simpleMessage(
      "Conheça o Safini. As crianças ganham tempo de tela ao completar tarefas.",
    ),
    "shareAppSubtitle": MessageLookupByLibrary.simpleMessage(
      "Convide seus amigos",
    ),
    "shareInviteLink": MessageLookupByLibrary.simpleMessage(
      "Compartilhar link de convite",
    ),
    "showAllAppsCount": m263,
    "showFewerApps": MessageLookupByLibrary.simpleMessage("Mostrar menos"),
    "signInAction": MessageLookupByLibrary.simpleMessage("Entrar"),
    "signInError": MessageLookupByLibrary.simpleMessage(
      "Não foi possível entrar. Tente de novo.",
    ),
    "signedInSuccess": MessageLookupByLibrary.simpleMessage("Login feito"),
    "signingIn": MessageLookupByLibrary.simpleMessage("Entrando..."),
    "signoutAllow": MessageLookupByLibrary.simpleMessage("Permitir"),
    "signoutAskAgain": MessageLookupByLibrary.simpleMessage("Pedir de novo"),
    "signoutAskBody": MessageLookupByLibrary.simpleMessage(
      "Sair desliga seus limites, então seu responsável precisa dizer sim. Enviamos um pedido.",
    ),
    "signoutAskTitle": MessageLookupByLibrary.simpleMessage(
      "Peça ao responsável para sair",
    ),
    "signoutDenied": MessageLookupByLibrary.simpleMessage(
      "Seu responsável disse não, então você continua conectado.",
    ),
    "signoutEnded": MessageLookupByLibrary.simpleMessage(
      "Este pedido terminou. Peça de novo se ainda precisar sair.",
    ),
    "signoutKeep": MessageLookupByLibrary.simpleMessage("Manter conectado"),
    "signoutReviewMeta": m264,
    "signoutReviewTitle": m265,
    "signoutTypeCode": MessageLookupByLibrary.simpleMessage(
      "Ou digite o código que seu responsável disser",
    ),
    "signoutWaiting": MessageLookupByLibrary.simpleMessage(
      "Aguardando resposta…",
    ),
    "signoutWrongCode": m266,
    "snowAwayBody": MessageLookupByLibrary.simpleMessage(
      "O Fini ficou coberto de neve",
    ),
    "snowAwayTitle": MessageLookupByLibrary.simpleMessage("Quanto tempo!"),
    "snowBackBody": MessageLookupByLibrary.simpleMessage(
      "O Fini acordou e estava esperando você",
    ),
    "snowBackTitle": MessageLookupByLibrary.simpleMessage("Oba, você voltou!"),
    "snowWipeBody": MessageLookupByLibrary.simpleMessage(
      "Passe o dedo pela tela",
    ),
    "snowWipeTitle": MessageLookupByLibrary.simpleMessage("Limpe a neve"),
    "spanish": MessageLookupByLibrary.simpleMessage("Espanhol"),
    "spendYourTimeCoins": MessageLookupByLibrary.simpleMessage(
      "Gaste suas Moedas de Tempo",
    ),
    "splashGoodNight": MessageLookupByLibrary.simpleMessage("Boa noite"),
    "splashTagline": MessageLookupByLibrary.simpleMessage(
      "Tempo de tela sem brigas",
    ),
    "statCoins": MessageLookupByLibrary.simpleMessage("Moedas"),
    "statDayStreak": MessageLookupByLibrary.simpleMessage("Sequência"),
    "statTasksDone": MessageLookupByLibrary.simpleMessage("Tarefas feitas"),
    "statusActive": MessageLookupByLibrary.simpleMessage("ATIVA"),
    "statusDone": MessageLookupByLibrary.simpleMessage("FEITO"),
    "statusPending": MessageLookupByLibrary.simpleMessage("PENDENTE"),
    "step1of2": MessageLookupByLibrary.simpleMessage(
      "Passo 1 de 2 - você pode adicionar mais crianças depois.",
    ),
    "step2of2": MessageLookupByLibrary.simpleMessage(
      "Passo 2 de 2 - o código vale por 24 horas.",
    ),
    "steps": MessageLookupByLibrary.simpleMessage("Passos"),
    "stepsChangeText": MessageLookupByLibrary.simpleMessage("+12% vs. ontem"),
    "stepsToday": MessageLookupByLibrary.simpleMessage("Passos hoje"),
    "stopRecording": MessageLookupByLibrary.simpleMessage("Parar"),
    "store": MessageLookupByLibrary.simpleMessage("Loja"),
    "storeAppTimeTab": MessageLookupByLibrary.simpleMessage("Tempo de app"),
    "storeAvatarTab": MessageLookupByLibrary.simpleMessage("Avatar"),
    "storeEmptyNow": MessageLookupByLibrary.simpleMessage(
      "Ainda não há nada aqui",
    ),
    "storeSubtitle": MessageLookupByLibrary.simpleMessage(
      "Suas moedas, sua escolha",
    ),
    "streakText": MessageLookupByLibrary.simpleMessage("Sequência"),
    "sun": MessageLookupByLibrary.simpleMessage("DOM"),
    "supabaseConfigMissing": MessageLookupByLibrary.simpleMessage(
      "Faltam a URL ou a anon key do Supabase. Defina SUPABASE_URL e SUPABASE_ANON_KEY ao rodar o app.",
    ),
    "surname": MessageLookupByLibrary.simpleMessage("Sobrenome"),
    "switchToKidMode": MessageLookupByLibrary.simpleMessage(
      "Mudar para modo criança / Sair",
    ),
    "tabFamily": MessageLookupByLibrary.simpleMessage("Família"),
    "tabFini": MessageLookupByLibrary.simpleMessage("Fini"),
    "tabLimits": MessageLookupByLibrary.simpleMessage("Limites"),
    "tabMe": MessageLookupByLibrary.simpleMessage("Eu"),
    "tabStore": MessageLookupByLibrary.simpleMessage("Loja"),
    "tabTasks": MessageLookupByLibrary.simpleMessage("Tarefas"),
    "tabToday": MessageLookupByLibrary.simpleMessage("Hoje"),
    "tagline": MessageLookupByLibrary.simpleMessage("Aprenda. Ganhe. Jogue."),
    "takePhoto": MessageLookupByLibrary.simpleMessage("Tirar foto"),
    "taskApprovedMessage": MessageLookupByLibrary.simpleMessage(
      "Tarefa aprovada!",
    ),
    "taskChessSub": MessageLookupByLibrary.simpleMessage("Domine o tabuleiro"),
    "taskChessTitle": MessageLookupByLibrary.simpleMessage("Aula de xadrez"),
    "taskCount": m267,
    "taskCreatedMessage": MessageLookupByLibrary.simpleMessage(
      "Tarefa criada!",
    ),
    "taskDeletedMessage": MessageLookupByLibrary.simpleMessage(
      "Tarefa excluída.",
    ),
    "taskDetailsHint": MessageLookupByLibrary.simpleMessage(
      "Quando conta como feita? Opcional.",
    ),
    "taskDuolingoSub": MessageLookupByLibrary.simpleMessage(
      "Bônus de sequência diária!",
    ),
    "taskDuolingoTitle": MessageLookupByLibrary.simpleMessage(
      "Faça o Duolingo",
    ),
    "taskFieldLabel": MessageLookupByLibrary.simpleMessage("Tarefa"),
    "taskFiniApproved": MessageLookupByLibrary.simpleMessage(
      "Aprovada pelo Fini",
    ),
    "taskFiniCheck": MessageLookupByLibrary.simpleMessage(
      "Deixar o Fini conferir",
    ),
    "taskFiniCheckSub": MessageLookupByLibrary.simpleMessage(
      "O Fini lê a tarefa com o tempo de apps de hoje e a foto, se houver, e só aprova quando está claro. Dá para desfazer em 24 h.",
    ),
    "taskFiniCheckingTask": MessageLookupByLibrary.simpleMessage(
      "O Fini está conferindo",
    ),
    "taskFiniNoSignals": MessageLookupByLibrary.simpleMessage(
      "Fini: sem tempo de app ou foto para conferir hoje",
    ),
    "taskFiniSawApp": m268,
    "taskFiniSawPhoto": m269,
    "taskFiniUndo": MessageLookupByLibrary.simpleMessage("Desfazer"),
    "taskGroupSummary": m270,
    "taskIdeaBrushTeethDetails": MessageLookupByLibrary.simpleMessage(
      "Escove por dois minutos ao acordar e envie uma foto.",
    ),
    "taskIdeaBrushTeethTitle": MessageLookupByLibrary.simpleMessage(
      "Escovar os dentes de manhã",
    ),
    "taskIdeaDuolingoDetails": MessageLookupByLibrary.simpleMessage(
      "Termine pelo menos uma lição no Duolingo hoje.",
    ),
    "taskIdeaDuolingoTitle": MessageLookupByLibrary.simpleMessage(
      "Fazer uma lição no Duolingo",
    ),
    "taskIdeaExerciseDetails": MessageLookupByLibrary.simpleMessage(
      "Mexa-se bastante por pelo menos 20 minutos, dentro ou fora de casa.",
    ),
    "taskIdeaExerciseTitle": MessageLookupByLibrary.simpleMessage(
      "Exercitar-se por 20 minutos",
    ),
    "taskIdeaFeedPetDetails": MessageLookupByLibrary.simpleMessage(
      "Dê ao pet a comida certa e água fresca.",
    ),
    "taskIdeaFeedPetTitle": MessageLookupByLibrary.simpleMessage(
      "Alimentar o pet",
    ),
    "taskIdeaHomeworkDetails": MessageLookupByLibrary.simpleMessage(
      "Faça a lição de casa do próximo dia de aula.",
    ),
    "taskIdeaHomeworkTitle": MessageLookupByLibrary.simpleMessage(
      "Terminar a lição de casa",
    ),
    "taskIdeaMakeBedDetails": MessageLookupByLibrary.simpleMessage(
      "Arrume a cama direitinho ao levantar e envie uma foto.",
    ),
    "taskIdeaMakeBedTitle": MessageLookupByLibrary.simpleMessage(
      "Arrumar a cama",
    ),
    "taskIdeaPackSchoolBagDetails": MessageLookupByLibrary.simpleMessage(
      "Coloque os livros e materiais do próximo dia de aula.",
    ),
    "taskIdeaPackSchoolBagTitle": MessageLookupByLibrary.simpleMessage(
      "Arrumar a mochila",
    ),
    "taskIdeaPracticeInstrumentDetails": MessageLookupByLibrary.simpleMessage(
      "Pratique seu instrumento com foco por pelo menos 20 minutos.",
    ),
    "taskIdeaPracticeInstrumentTitle": MessageLookupByLibrary.simpleMessage(
      "Praticar um instrumento",
    ),
    "taskIdeaPutAwayLaundryDetails": MessageLookupByLibrary.simpleMessage(
      "Dobre suas roupas limpas e guarde nas gavetas certas.",
    ),
    "taskIdeaPutAwayLaundryTitle": MessageLookupByLibrary.simpleMessage(
      "Guardar a roupa limpa",
    ),
    "taskIdeaPutAwayToysDetails": MessageLookupByLibrary.simpleMessage(
      "Guarde cada brinquedo na caixa ou na prateleira.",
    ),
    "taskIdeaPutAwayToysTitle": MessageLookupByLibrary.simpleMessage(
      "Guardar os brinquedos",
    ),
    "taskIdeaRead20Details": MessageLookupByLibrary.simpleMessage(
      "Leia um livro por pelo menos 20 minutos sem usar outro app.",
    ),
    "taskIdeaRead20Title": MessageLookupByLibrary.simpleMessage(
      "Ler por 20 minutos",
    ),
    "taskIdeaSetTableDetails": MessageLookupByLibrary.simpleMessage(
      "Coloque pratos, copos e talheres para a refeição da família.",
    ),
    "taskIdeaSetTableTitle": MessageLookupByLibrary.simpleMessage("Pôr a mesa"),
    "taskIdeaSolvePuzzleDetails": MessageLookupByLibrary.simpleMessage(
      "Termine um quebra-cabeça, charada ou exercício de xadrez para a sua idade.",
    ),
    "taskIdeaSolvePuzzleTitle": MessageLookupByLibrary.simpleMessage(
      "Resolver um desafio",
    ),
    "taskIdeaTidyRoomDetails": MessageLookupByLibrary.simpleMessage(
      "Coloque cada coisa no lugar e deixe o chão livre.",
    ),
    "taskIdeaTidyRoomTitle": MessageLookupByLibrary.simpleMessage(
      "Arrumar o quarto",
    ),
    "taskIdeaWaterPlantsDetails": MessageLookupByLibrary.simpleMessage(
      "Olhe as plantas e regue as que precisam.",
    ),
    "taskIdeaWaterPlantsTitle": MessageLookupByLibrary.simpleMessage(
      "Regar as plantas",
    ),
    "taskIdeasEmptyTitle": MessageLookupByLibrary.simpleMessage(
      "Nenhuma tarefa ainda",
    ),
    "taskIdeasHint": MessageLookupByLibrary.simpleMessage(
      "Toque em uma ideia para ver os detalhes e depois adicione.",
    ),
    "taskIdeasMoreTitle": MessageLookupByLibrary.simpleMessage("Mais ideias"),
    "taskPuzzleSub": MessageLookupByLibrary.simpleMessage("Turbine o cérebro"),
    "taskPuzzleTitle": MessageLookupByLibrary.simpleMessage(
      "Quebra-cabeça lógico",
    ),
    "taskReadingSub": MessageLookupByLibrary.simpleMessage("Abra a mente"),
    "taskReadingTitle": MessageLookupByLibrary.simpleMessage("Leia por 20 min"),
    "taskRejectedMessage": MessageLookupByLibrary.simpleMessage(
      "Tarefa recusada.",
    ),
    "taskRoomSub": MessageLookupByLibrary.simpleMessage("Tarefa diária"),
    "taskRoomTitle": MessageLookupByLibrary.simpleMessage("Arrume seu quarto"),
    "taskScopeLine": m271,
    "taskStepsSub": MessageLookupByLibrary.simpleMessage(
      "Continue se mexendo!",
    ),
    "taskStepsTitle": MessageLookupByLibrary.simpleMessage("Ande 5.000 passos"),
    "taskSubmittedForReview": MessageLookupByLibrary.simpleMessage(
      "Enviado ao seu responsável",
    ),
    "taskTemplatesTitle": MessageLookupByLibrary.simpleMessage("Modelos"),
    "taskTitleHint": MessageLookupByLibrary.simpleMessage("Regar as plantas"),
    "taskUpdatedMessage": MessageLookupByLibrary.simpleMessage(
      "Tarefa atualizada!",
    ),
    "tasks": MessageLookupByLibrary.simpleMessage("Tarefas"),
    "tasksAndRewards": MessageLookupByLibrary.simpleMessage(
      "Tarefas e prêmios",
    ),
    "tasksLeftCoinsOnTable": m272,
    "theirNote": MessageLookupByLibrary.simpleMessage("Recado"),
    "theyInstallSafini": MessageLookupByLibrary.simpleMessage(
      "A pessoa instala o Safini, entra e digita este código.",
    ),
    "thisWeek": MessageLookupByLibrary.simpleMessage("Esta semana"),
    "thu": MessageLookupByLibrary.simpleMessage("QUI"),
    "timeCoins": MessageLookupByLibrary.simpleMessage("Moedas de Tempo"),
    "timeLeft": m273,
    "timeUsed": m274,
    "tip1": MessageLookupByLibrary.simpleMessage(
      "Crie tarefas com propósito que ensinem responsabilidade",
    ),
    "tip2": MessageLookupByLibrary.simpleMessage(
      "Equilibre os prêmios de tela com atividades ao ar livre",
    ),
    "tip3": MessageLookupByLibrary.simpleMessage(
      "Comemore as conquistas com seu filho",
    ),
    "tip4": MessageLookupByLibrary.simpleMessage(
      "Ajuste as moedas ao nível de esforço",
    ),
    "tipsForParents": MessageLookupByLibrary.simpleMessage("Dicas para pais"),
    "toGo": m275,
    "todayOffline": MessageLookupByLibrary.simpleMessage("Sem conexão"),
    "todayOfflineBody": MessageLookupByLibrary.simpleMessage(
      "Suas tarefas aparecem quando você estiver online. Puxe para baixo para tentar de novo.",
    ),
    "todaysQuests": MessageLookupByLibrary.simpleMessage("Missões de hoje"),
    "tourChildFriendsBody": MessageLookupByLibrary.simpleMessage(
      "Adicione um amigo pelo ID Safini de 6 dígitos.",
    ),
    "tourChildFriendsTitle": MessageLookupByLibrary.simpleMessage(
      "Seus amigos",
    ),
    "tourChildMeBody": MessageLookupByLibrary.simpleMessage(
      "Seu avatar, nível e medalhas.",
    ),
    "tourChildMeTitle": MessageLookupByLibrary.simpleMessage("Seu espaço"),
    "tourChildStoreBody": MessageLookupByLibrary.simpleMessage(
      "Troque moedas por tempo de jogo, roupas do avatar ou presentes.",
    ),
    "tourChildStoreTitle": MessageLookupByLibrary.simpleMessage(
      "Gaste suas moedas",
    ),
    "tourChildTasksBody": MessageLookupByLibrary.simpleMessage(
      "Faça a tarefa, segure o botão e ganhe moedas quando seus pais conferirem.",
    ),
    "tourChildTasksTitle": MessageLookupByLibrary.simpleMessage("Suas tarefas"),
    "tourChildTodayBody": MessageLookupByLibrary.simpleMessage(
      "Seu tempo, moedas e próxima tarefa. Seus pais veem quais apps você usa.",
    ),
    "tourChildTodayTitle": MessageLookupByLibrary.simpleMessage(
      "Sua página de hoje",
    ),
    "tourDone": MessageLookupByLibrary.simpleMessage("Entendi"),
    "tourNext": MessageLookupByLibrary.simpleMessage("Próximo"),
    "tourParentAddBody": MessageLookupByLibrary.simpleMessage(
      "O «+» verde adiciona uma tarefa. Fica sempre no canto inferior direito.",
    ),
    "tourParentAddTitle": MessageLookupByLibrary.simpleMessage("Adicionar"),
    "tourParentFamilyBody": MessageLookupByLibrary.simpleMessage(
      "Adicione a criança, conecte o celular, convide o outro responsável. As configurações ficam aqui.",
    ),
    "tourParentFamilyTitle": MessageLookupByLibrary.simpleMessage("Família"),
    "tourParentFiniBody": MessageLookupByLibrary.simpleMessage(
      "Escolha uma meta, como menos jogos. Fini baixa o limite aos poucos e mostra o resumo toda semana.",
    ),
    "tourParentFiniTitle": MessageLookupByLibrary.simpleMessage("Fini"),
    "tourParentGiftsBody": MessageLookupByLibrary.simpleMessage(
      "Presentes de verdade para juntar moedas: sorvete, cinema, passeio.",
    ),
    "tourParentGiftsTitle": MessageLookupByLibrary.simpleMessage("Presentes"),
    "tourParentLimitsBody": MessageLookupByLibrary.simpleMessage(
      "Tempo por dia e regras por app. O «+» verde limita um app.",
    ),
    "tourParentLimitsTitle": MessageLookupByLibrary.simpleMessage("Limites"),
    "tourParentMapBody": MessageLookupByLibrary.simpleMessage(
      "Onde a criança está agora. Adicione casa ou escola e receba um aviso na chegada.",
    ),
    "tourParentMapTitle": MessageLookupByLibrary.simpleMessage("Mapa"),
    "tourParentReviewBody": MessageLookupByLibrary.simpleMessage(
      "Tarefas feitas e pedidos esperam aqui. Aceite e as moedas vão para a criança.",
    ),
    "tourParentReviewTitle": MessageLookupByLibrary.simpleMessage(
      "Para conferir",
    ),
    "tourParentTasksBody": MessageLookupByLibrary.simpleMessage(
      "Tarefas e lições por moedas. A criança marca, você confere.",
    ),
    "tourParentTasksTitle": MessageLookupByLibrary.simpleMessage("Tarefas"),
    "tourParentTodayBody": MessageLookupByLibrary.simpleMessage(
      "Tempo de tela, tarefas e moedas da criança num só lugar.",
    ),
    "tourParentTodayTitle": MessageLookupByLibrary.simpleMessage("Hoje"),
    "tourReplay": MessageLookupByLibrary.simpleMessage("Mostrar dicas de novo"),
    "tourSkip": MessageLookupByLibrary.simpleMessage("Pular tour"),
    "tourStep": m276,
    "trialNoPayment": MessageLookupByLibrary.simpleMessage(
      "Nenhum pagamento agora",
    ),
    "trialRemindBody": m277,
    "trialRemindEnds": MessageLookupByLibrary.simpleMessage(
      "O teste acaba em breve",
    ),
    "trialRemindEndsSub": m278,
    "trialRemindReport": MessageLookupByLibrary.simpleMessage(
      "Relatório de domingo",
    ),
    "trialRemindReportSub": MessageLookupByLibrary.simpleMessage(
      "A semana, meta por meta",
    ),
    "trialRemindTasks": m279,
    "trialRemindTasksSub": MessageLookupByLibrary.simpleMessage(
      "Aprove tarefas com um toque",
    ),
    "trialRemindTitle": MessageLookupByLibrary.simpleMessage(
      "Avisamos 2 dias antes do teste acabar",
    ),
    "trialThenAllow": MessageLookupByLibrary.simpleMessage(
      "Depois toque em Permitir",
    ),
    "trialTryBody": m280,
    "trialTryTitle": MessageLookupByLibrary.simpleMessage(
      "Queremos que você teste o Safini Pro grátis",
    ),
    "tryAgain": MessageLookupByLibrary.simpleMessage("Tentar de novo"),
    "tue": MessageLookupByLibrary.simpleMessage("TER"),
    "turkish": MessageLookupByLibrary.simpleMessage("Turco"),
    "typeCodeFromOtherParent": MessageLookupByLibrary.simpleMessage(
      "Digite o código do outro responsável",
    ),
    "typeCodeFromParent": MessageLookupByLibrary.simpleMessage(
      "Digite o código do seu responsável",
    ),
    "typeItOnPhone": m281,
    "unitHour": MessageLookupByLibrary.simpleMessage("h"),
    "unitMinute": MessageLookupByLibrary.simpleMessage("min"),
    "unlockExtraTime": MessageLookupByLibrary.simpleMessage(
      "Desbloquear tempo extra",
    ),
    "unlockOnceKeepForever": MessageLookupByLibrary.simpleMessage(
      "Desbloqueie uma vez, é seu para sempre",
    ),
    "unlocked": MessageLookupByLibrary.simpleMessage("desbloqueado"),
    "updateCta": MessageLookupByLibrary.simpleMessage("Atualizar"),
    "updateDismiss": MessageLookupByLibrary.simpleMessage("Agora não"),
    "updateHardBody": MessageLookupByLibrary.simpleMessage(
      "Esta versão não é mais suportada. Atualize para continuar.",
    ),
    "updateHardTitle": MessageLookupByLibrary.simpleMessage(
      "Atualização necessária",
    ),
    "updateSoftBody": MessageLookupByLibrary.simpleMessage(
      "Uma nova versão está pronta.",
    ),
    "updateSoftTitle": MessageLookupByLibrary.simpleMessage(
      "Atualização disponível",
    ),
    "usedLimit": m282,
    "usedNoLimit": m283,
    "usedOfLimit": m284,
    "usedOfLimitOver": m285,
    "usedTodayShort": m286,
    "uzbek": MessageLookupByLibrary.simpleMessage("Uzbeque"),
    "viewAsKid": MessageLookupByLibrary.simpleMessage("Ver como criança"),
    "viewPhoto": MessageLookupByLibrary.simpleMessage("Ver foto"),
    "voiceAttachFailed": MessageLookupByLibrary.simpleMessage(
      "Não foi possível anexar o áudio. Tente de novo.",
    ),
    "voiceInstructionLabel": MessageLookupByLibrary.simpleMessage(
      "Instrução de voz",
    ),
    "voicePlaybackFailed": MessageLookupByLibrary.simpleMessage(
      "Não foi possível tocar o áudio.",
    ),
    "voiceSecondsLeft": m287,
    "waitingCount": m288,
    "waitingForParentCheck": MessageLookupByLibrary.simpleMessage(
      "Esperando seu responsável conferir",
    ),
    "waitingForPhone": m289,
    "wearLabel": MessageLookupByLibrary.simpleMessage("Usar"),
    "wed": MessageLookupByLibrary.simpleMessage("QUA"),
    "weekdayFri": MessageLookupByLibrary.simpleMessage("Sex"),
    "weekdayMon": MessageLookupByLibrary.simpleMessage("Seg"),
    "weekdaySat": MessageLookupByLibrary.simpleMessage("Sáb"),
    "weekdaySun": MessageLookupByLibrary.simpleMessage("Dom"),
    "weekdayThu": MessageLookupByLibrary.simpleMessage("Qui"),
    "weekdayTue": MessageLookupByLibrary.simpleMessage("Ter"),
    "weekdayWed": MessageLookupByLibrary.simpleMessage("Qua"),
    "weeklyScreenTime": MessageLookupByLibrary.simpleMessage(
      "Tempo de tela semanal",
    ),
    "whereIsCode": MessageLookupByLibrary.simpleMessage("Onde está o código?"),
    "whereIsCodeBody": MessageLookupByLibrary.simpleMessage(
      "Peça a um responsável para abrir o Safini → Família → Adicionar criança. Aponte a câmera para o QR code ou digite o código de 4 caracteres, como K7PW.",
    ),
    "whereTheTimeWent": MessageLookupByLibrary.simpleMessage(
      "Onde o tempo foi parar",
    ),
    "whoAreWeSettingUp": MessageLookupByLibrary.simpleMessage(
      "Quem vamos configurar?",
    ),
    "whoSection": MessageLookupByLibrary.simpleMessage("Quem"),
    "winBannerHint": MessageLookupByLibrary.simpleMessage(
      "Compartilhe com a família e os amigos",
    ),
    "winFirstNote": MessageLookupByLibrary.simpleMessage(
      "A primeira! É assim que nasce um hábito",
    ),
    "winFirstUnit": MessageLookupByLibrary.simpleMessage("tarefa feita"),
    "winShareButton": MessageLookupByLibrary.simpleMessage("Compartilhar"),
    "winShareShowName": MessageLookupByLibrary.simpleMessage("Mostrar o nome"),
    "winShareShowNameHint": MessageLookupByLibrary.simpleMessage(
      "Só o primeiro nome. Sem foto, sem local.",
    ),
    "winShareTitle": MessageLookupByLibrary.simpleMessage(
      "Compartilhar a conquista",
    ),
    "winStreakNote": MessageLookupByLibrary.simpleMessage(
      "Uma tarefa feita todo dia",
    ),
    "winStreakUnit": m290,
    "winWeekNote": m291,
    "winWeekUnit": m292,
    "wishForSomething": MessageLookupByLibrary.simpleMessage("Faça um pedido"),
    "wishLabel": MessageLookupByLibrary.simpleMessage("Desejo"),
    "wishNameHint": MessageLookupByLibrary.simpleMessage("Uma bola de futebol"),
    "wishPriceLabel": MessageLookupByLibrary.simpleMessage("Vale"),
    "wishReviewBody": m293,
    "wishReviewTitle": m294,
    "wishSent": MessageLookupByLibrary.simpleMessage(
      "Pedido enviado. Seu responsável vai ver.",
    ),
    "wishSheetBody": MessageLookupByLibrary.simpleMessage(
      "Diga quanto vale. Seu responsável pode adicionar à sua loja.",
    ),
    "wishSheetTitle": MessageLookupByLibrary.simpleMessage(
      "O que você deseja?",
    ),
    "wornLabel": MessageLookupByLibrary.simpleMessage("Em uso"),
    "worthCoins": m295,
    "yearsOld": m296,
    "youNeedMoreCoins": m297,
    "youSuffix": m298,
    "yourAccount": MessageLookupByLibrary.simpleMessage("Sua conta"),
    "yourAvatar": MessageLookupByLibrary.simpleMessage("Seu avatar"),
    "yourChildren": MessageLookupByLibrary.simpleMessage("SEUS FILHOS"),
    "yourName": MessageLookupByLibrary.simpleMessage("Seu nome"),
    "yourOwnPrize": MessageLookupByLibrary.simpleMessage(
      "Seu próprio presente",
    ),
    "yoursLabel": MessageLookupByLibrary.simpleMessage("Seu"),
  };
}
