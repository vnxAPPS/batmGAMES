// Уроки: перед задачами каждой рубрики — закон, объяснение, пример и
// типичная ошибка. Приложение учит, а не только проверяет.

import 'core.dart';

class Lesson {
  const Lesson({
    required this.title,
    required this.law,
    required this.body,
    required this.example,
    required this.mistake,
  });

  final Tr title;

  /// Формулировка закона.
  final Tr law;
  final List<Tr> body;
  final Tr example;
  final Tr mistake;
}

const lessons = <Category, Lesson>{
  Category.identity: Lesson(
    title: Tr('Закон тождества', 'Law of identity', 'Özdeşlik ilkesi'),
    law: Tr('А есть А', 'A is A', 'A, A’dır'),
    body: [
      Tr(
        'Всякое понятие в рассуждении должно сохранять один и тот же смысл от начала до конца.',
        'Every term in a piece of reasoning must keep the same meaning from beginning to end.',
        'Bir akıl yürütmedeki her terim baştan sona aynı anlamı korumalıdır.',
      ),
      Tr(
        'Слова многозначны: «лук», «ключ», «звезда». Пока рассуждение держит один смысл, всё в порядке. Как только смысл тихо меняется — вывод теряет опору.',
        'Words have many meanings: “bat”, “spring”, “star”. While reasoning keeps one meaning, all is well. Once the meaning quietly shifts, the conclusion loses its footing.',
        'Kelimelerin birçok anlamı vardır: “ay”, “dolu”, “yıldız”. Akıl yürütme tek bir anlamı koruduğu sürece her şey yolunda. Anlam sessizce kaydığı anda sonuç dayanağını kaybeder.',
      ),
    ],
    example: Tr(
      '«Все звёзды — раскалённые шары газа. Эта певица — звезда. Значит, она — шар газа». «Звезда» здесь в двух смыслах.',
      '“All stars are balls of hot gas. This singer is a star. So she is a ball of gas.” “Star” is used in two senses.',
      '“Bütün yıldızlar sıcak gaz toplarıdır. Bu şarkıcı bir yıldızdır. O hâlde o bir gaz topudur.” “Yıldız” iki anlamda kullanılmış.',
    ),
    mistake: Tr(
      'Подмена понятия: одно слово, два разных понятия. Ищите слово, которое повторяется, и спрашивайте: значит ли оно в обоих местах одно и то же?',
      'Equivocation: one word, two concepts. Find the repeated word and ask: does it mean the same thing in both places?',
      'Kavram kayması: tek kelime, iki kavram. Tekrarlanan kelimeyi bul ve sor: iki yerde de aynı şeyi mi anlatıyor?',
    ),
  ),
  Category.contradiction: Lesson(
    title: Tr(
      'Закон противоречия',
      'Law of non-contradiction',
      'Çelişmezlik ilkesi',
    ),
    law: Tr(
      'Неверно, что А и не-А',
      'Not both A and not-A',
      'Hem A hem A olmayan olamaz',
    ),
    body: [
      Tr(
        'Два противоположных утверждения об одном и том же, в одно и то же время и в одном и том же отношении не могут быть оба истинными.',
        'Two opposite statements about the same thing, at the same time and in the same respect, cannot both be true.',
        'Aynı şey hakkında, aynı zamanda ve aynı bakımdan iki zıt önerme birlikte doğru olamaz.',
      ),
      Tr(
        'Важно: «об одном и том же». «Некоторые студенты — отличники» и «некоторые студенты — не отличники» не противоречат друг другу: они о разных студентах.',
        'Note: “about the same thing”. “Some students are honours students” and “some students are not” do not contradict each other: they are about different students.',
        'Dikkat: “aynı şey hakkında”. “Bazı öğrenciler başarılıdır” ile “bazı öğrenciler başarılı değildir” çelişmez: farklı öğrencilerden söz ederler.',
      ),
    ],
    example: Tr(
      '«Все студенты сдали экзамен» и «некоторые студенты не сдали экзамен» — вместе истинными быть не могут.',
      '“All students passed” and “some students did not pass” cannot both be true.',
      '“Bütün öğrenciler geçti” ile “bazı öğrenciler geçemedi” birlikte doğru olamaz.',
    ),
    mistake: Tr(
      'Принимать за противоречие утверждения о разных предметах, разном времени или в разном смысле.',
      'Taking statements about different things, times or senses for a contradiction.',
      'Farklı şeyler, zamanlar ya da anlamlar hakkındaki önermeleri çelişki sanmak.',
    ),
  ),
  Category.excludedMiddle: Lesson(
    title: Tr(
      'Закон исключённого третьего',
      'Law of excluded middle',
      'Üçüncü hâlin imkânsızlığı ilkesi',
    ),
    law: Tr(
      'А или не-А — третьего не дано',
      'A or not-A — there is no third',
      'Ya A ya A olmayan — üçüncü bir hâl yok',
    ),
    body: [
      Tr(
        'Из двух противоречащих утверждений одно обязательно истинно. Отрицание утверждения истинно ровно тогда, когда само утверждение ложно.',
        'Of two contradictory statements one is necessarily true. The negation of a statement is true exactly when the statement is false.',
        'İki çelişik önermeden biri zorunlu olarak doğrudur. Bir önermenin değillemesi, tam da önerme yanlış olduğunda doğrudur.',
      ),
      Tr(
        'Отрицание «все S — P» — это «некоторые S — не P», а не «ни один S не P». «Все» и «ни один» могут быть ложны оба: закон говорит только о противоречащих утверждениях.',
        'The negation of “all S are P” is “some S are not P”, not “no S is P”. “All” and “none” can both be false: the law speaks only of contradictory statements.',
        '“Bütün S’ler P’dir” önermesinin değillemesi “bazı S’ler P değildir”dir, “hiçbir S P değildir” değil. “Bütün” ve “hiçbiri” ikisi birden yanlış olabilir: ilke yalnızca çelişik önermelerden söz eder.',
      ),
    ],
    example: Tr(
      'Отрицание «идёт дождь, и дует ветер» — «дождя нет или ветра нет».',
      'The negation of “it is raining and windy” is “it is not raining or not windy”.',
      '“Yağmur yağıyor ve rüzgâr esiyor” önermesinin değillemesi “yağmur yağmıyor ya da rüzgâr esmiyor”dur.',
    ),
    mistake: Tr(
      'Отрицать слишком сильно: на «все сдали» отвечать «никто не сдал», хотя достаточно «кто-то не сдал».',
      'Negating too strongly: answering “all passed” with “nobody passed”, when “someone did not pass” is enough.',
      'Fazla güçlü değillemek: “herkes geçti”ye “kimse geçmedi” diye cevap vermek; oysa “biri geçemedi” yeterli.',
    ),
  ),
  Category.sufficientReason: Lesson(
    title: Tr(
      'Закон достаточного основания',
      'Law of sufficient reason',
      'Yeter sebep ilkesi',
    ),
    law: Tr(
      'Всякая мысль должна быть обоснована',
      'Every claim must have a sufficient ground',
      'Her iddianın yeterli bir gerekçesi olmalı',
    ),
    body: [
      Tr(
        'Вывод принимается, только если он следует из посылок, то есть верен при любом положении дел, в котором верны посылки.',
        'A conclusion is accepted only if it follows from the premises — if it is true in every situation in which the premises are true.',
        'Bir sonuç ancak öncüllerden çıkıyorsa kabul edilir — öncüllerin doğru olduğu her durumda doğruysa.',
      ),
      Tr(
        'Правильные формы: «если A, то B; A — значит, B» и «если A, то B; не B — значит, не A». Неправильные: «если A, то B; B — значит, A» и «если A, то B; не A — значит, не B».',
        'Valid forms: “if A then B; A — so B” and “if A then B; not B — so not A”. Invalid: “if A then B; B — so A” and “if A then B; not A — so not B”.',
        'Geçerli biçimler: “A ise B; A — o hâlde B” ve “A ise B; B değil — o hâlde A değil”. Geçersiz: “A ise B; B — o hâlde A” ve “A ise B; A değil — o hâlde B değil”.',
      ),
    ],
    example: Tr(
      '«Если идёт дождь, асфальт мокрый. Асфальт мокрый». Шёл ли дождь? Нельзя сказать: асфальт могли полить.',
      '“If it rains, the pavement is wet. The pavement is wet.” Did it rain? Cannot tell: it may have been hosed.',
      '“Yağmur yağarsa kaldırım ıslak olur. Kaldırım ıslak.” Yağmur yağdı mı? Bilinemez: hortumla sulanmış olabilir.',
    ),
    mistake: Tr(
      'Принимать следствие за основание: раз есть следствие, значит, была именно эта причина.',
      'Taking a consequence for a ground: since the effect is here, this must have been the cause.',
      'Sonucu gerekçe sanmak: etki burada olduğuna göre sebep bu olmalı.',
    ),
  ),
  Category.follows: Lesson(
    title: Tr('Что следует', 'What follows', 'Ne çıkar'),
    law: Tr(
      'Ни больше, ни меньше сказанного',
      'No more and no less than what is said',
      'Söylenenden ne fazla ne eksik',
    ),
    body: [
      Tr(
        'Выбирайте только то, что обязательно верно, если верно условие. Пересказ условия другими словами — тоже следствие.',
        'Choose only what must be true if the statement is true. Restating it in other words also counts.',
        'Yalnızca önerme doğruysa kesinlikle doğru olması gerekeni seç. Aynı şeyi başka sözlerle söylemek de sayılır.',
      ),
      Tr(
        'Не следуют: догадки о причинах, подробности, которых нет в условии, и перевёрнутые правила — «если B, то A» вместо «если A, то B».',
        'What does not follow: guesses about causes, details that are not in the statement, and reversed rules — “if B then A” instead of “if A then B”.',
        'Çıkmayanlar: nedenler hakkında tahminler, önermede olmayan ayrıntılar ve ters çevrilmiş kurallar — “A ise B” yerine “B ise A”.',
      ),
      Tr(
        'Слова в задачах выдуманы нарочно: так рассуждаешь по форме, а не по знанию о мире.',
        'The words in the puzzles are made up on purpose: you reason by form, not by what you know about the world.',
        'Bulmacalardaki kelimeler bilerek uydurulmuştur: dünya hakkında bildiklerine göre değil, biçime göre akıl yürütürsün.',
      ),
    ],
    example: Tr(
      '«Кузявка любит и дождь, и снег». Следует: «кузявка любит снег». Не следует: «дождь она любит больше».',
      '“The kuzyavka loves both rain and snow.” Follows: “it loves snow”. Does not follow: “it loves rain more”.',
      '“Kuzyavka hem yağmuru hem karı sever.” Çıkar: “karı sever”. Çıkmaz: “yağmuru daha çok sever”.',
    ),
    mistake: Tr(
      'Выбирать то, что правдоподобно или «скорее всего так», вместо того, что так обязательно.',
      'Choosing what is plausible or “most likely”, instead of what must be so.',
      'Kesin olan yerine akla yatkın olanı ya da “büyük ihtimalle” olanı seçmek.',
    ),
  ),
  Category.syllogism: Lesson(
    title: Tr(
      'Правила силлогизма',
      'Rules of the syllogism',
      'Kıyasın kuralları',
    ),
    law: Tr(
      'Семь правил Аристотелевой силлогистики',
      'Seven rules of Aristotle’s syllogistic',
      'Aristoteles kıyasının yedi kuralı',
    ),
    body: [
      Tr(
        'Силлогизм — вывод из двух посылок с тремя терминами: меньшим (о ком вывод), большим (что о нём утверждается) и средним, который связывает их и в вывод не входит.',
        'A syllogism draws a conclusion from two premises with three terms: the minor (whom the conclusion is about), the major (what is said of it) and the middle term, which links them and drops out of the conclusion.',
        'Kıyas, üç terimli iki öncülden bir sonuç çıkarır: küçük terim (sonucun kimden söz ettiği), büyük terim (ona ne yüklendiği) ve ikisini bağlayıp sonuçta yer almayan orta terim.',
      ),
      Tr(
        'Термин распределён, если суждение говорит обо всём его объёме: в «все S — P» распределён S, в «ни один S не P» — оба, в «некоторые S — P» — ни один, в «некоторые S — не P» — P.',
        'A term is distributed when the statement covers all of it: in “all S are P” S is, in “no S is P” both are, in “some S are P” neither is, in “some S are not P” P is.',
        'Bir terim, önerme onun bütün kapsamından söz ediyorsa dağıtılmıştır: “bütün S’ler P’dir” önermesinde S, “hiçbir S P değildir” önermesinde ikisi de, “bazı S’ler P’dir” önermesinde hiçbiri, “bazı S’ler P değildir” önermesinde P dağıtılmıştır.',
      ),
      Tr(
        'Правила терминов: 1) терминов ровно три; 2) средний распределён хотя бы в одной посылке; 3) термин, не распределённый в посылке, не распределён и в выводе. Правила посылок: 4) из двух отрицательных вывода нет; 5) вывод отрицательный тогда и только тогда, когда одна посылка отрицательная; 6) из двух частных вывода нет; 7) если посылка частная, вывод частный.',
        'Rules of terms: 1) exactly three terms; 2) the middle is distributed in at least one premise; 3) a term undistributed in a premise is not distributed in the conclusion. Rules of premises: 4) nothing follows from two negatives; 5) the conclusion is negative exactly when one premise is; 6) nothing follows from two particulars; 7) a particular premise gives a particular conclusion.',
        'Terim kuralları: 1) tam olarak üç terim; 2) orta terim en az bir öncülde dağıtılmış; 3) öncülde dağıtılmamış terim sonuçta dağıtılmaz. Öncül kuralları: 4) iki olumsuz öncülden sonuç çıkmaz; 5) sonuç, ancak öncüllerden biri olumsuzsa olumsuzdur; 6) iki tikel öncülden sonuç çıkmaz; 7) tikel öncül tikel sonuç verir.',
      ),
    ],
    example: Tr(
      '«Все люди смертны. Сократ — человек. Значит, Сократ смертен». Средний термин «люди» распределён в первой посылке, все правила соблюдены.',
      '“All humans are mortal. Socrates is a human. So Socrates is mortal.” The middle term “humans” is distributed in the first premise; every rule holds.',
      '“Bütün insanlar ölümlüdür. Sokrates bir insandır. O hâlde Sokrates ölümlüdür.” Orta terim “insanlar” birinci öncülde dağıtılmış; bütün kurallara uyuluyor.',
    ),
    mistake: Tr(
      'Нераспределённый средний термин: «все кошки — млекопитающие, все собаки — млекопитающие, значит, собаки — кошки».',
      'An undistributed middle: “all cats are mammals, all dogs are mammals, so dogs are cats”.',
      'Dağıtılmamış orta terim: “bütün kediler memelidir, bütün köpekler memelidir, o hâlde köpekler kedidir”.',
    ),
  ),
  Category.knights: Lesson(
    title: Tr(
      'Рыцари и лжецы',
      'Knights and knaves',
      'Şövalyeler ve yalancılar',
    ),
    law: Tr(
      'Рыцарь всегда прав, лжец всегда лжёт',
      'Knights always tell the truth, knaves always lie',
      'Şövalyeler hep doğruyu söyler, yalancılar hep yalan',
    ),
    body: [
      Tr(
        'Задачи на все законы сразу. Предположите, что персонаж — рыцарь, и проверьте, не возникнет ли противоречия. Возникло — значит, он лжец.',
        'Puzzles on all the laws at once. Suppose a character is a knight and check whether a contradiction appears. If it does, he is a knave.',
        'Bütün ilkelere birden bulmacalar. Bir kişinin şövalye olduğunu varsay ve çelişki çıkıp çıkmadığına bak. Çıkıyorsa o bir yalancıdır.',
      ),
      Tr(
        'Каждый либо рыцарь, либо лжец (исключённое третье), и никто не может быть обоими (противоречие).',
        'Everyone is either a knight or a knave (excluded middle), and no one is both (non-contradiction).',
        'Herkes ya şövalyedir ya yalancı (üçüncü hâlin imkânsızlığı) ve kimse ikisi birden değildir (çelişmezlik).',
      ),
    ],
    example: Tr(
      'Аня говорит: «Я лжец». Рыцарь так сказать не может (это ложь), лжец — тоже (это правда). Такого жителя на острове нет.',
      'Anna says: “I am a knave.” A knight cannot say it (it is false), nor can a knave (it is true). No islander can say this.',
      'Ayşe diyor ki: “Ben yalancıyım.” Bunu şövalye söyleyemez (yanlış olurdu), yalancı da söyleyemez (doğru olurdu). Adada hiç kimse bunu söyleyemez.',
    ),
    mistake: Tr(
      'Проверить одно предположение и остановиться. Нужно убедиться, что подходящая раскладка единственная.',
      'Checking one assumption and stopping. Make sure the fitting assignment is the only one.',
      'Tek bir varsayımı denemek ve durmak. Uyan çözümün tek olduğundan emin ol.',
    ),
  ),
  Category.author: Lesson(
    title: Tr('Вопросы автора', 'Author’s questions', 'Yazarın soruları'),
    law: Tr(
      'Задачи от автора vnxLOGIC',
      'Puzzles from the author of vnxLOGIC',
      'vnxLOGIC yazarından bulmacalar',
    ),
    body: [
      Tr(
        'Подборка задач автора приложения.',
        'A selection of puzzles by the author of the app.',
        'Uygulamanın yazarından seçme bulmacalar.',
      ),
    ],
    example: Tr('—', '—', '—'),
    mistake: Tr('—', '—', '—'),
  ),
};
