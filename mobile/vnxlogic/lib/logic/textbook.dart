// Учебник логики для новичков: что такое логика, четыре закона, суждения,
// логический квадрат, силлогизм Аристотеля и его семь правил. Каждая глава
// заканчивается ссылкой на рубрику с задачами.

import 'core.dart';

/// Блок главы: обычный абзац, правило в рамке или пример.
enum BlockKind { text, rule, example }

class Block {
  const Block(this.kind, this.text, {this.title});

  const Block.text(Tr text) : this(BlockKind.text, text);
  const Block.rule(Tr title, Tr text)
    : this(BlockKind.rule, text, title: title);
  const Block.example(Tr text) : this(BlockKind.example, text);

  final BlockKind kind;
  final Tr text;
  final Tr? title;
}

class Chapter {
  const Chapter({
    required this.title,
    required this.blocks,
    this.practice,
    this.practiceAll = false,
  });

  final Tr title;
  final List<Block> blocks;

  /// Рубрика, где закрепить главу задачами.
  final Category? practice;

  /// Глава обо всех законах сразу — ведёт к списку рубрик.
  final bool practiceAll;
}

const textbook = <Chapter>[
  Chapter(
    title: Tr('Что такое логика', 'What logic is', 'Mantık nedir'),
    blocks: [
      Block.text(
        Tr(
          'Логика — наука о правильных рассуждениях. Она не говорит, что верно в мире, а проверяет, следует ли одно из другого: можно ли из того, что нам известно, сделать вот этот вывод.',
          'Logic is the study of correct reasoning. It does not say what is true in the world; it checks whether one thing follows from another — whether this conclusion can be drawn from what we know.',
          'Mantık, doğru akıl yürütmenin bilimidir. Dünyada neyin doğru olduğunu söylemez; bir şeyin başka bir şeyden çıkıp çıkmadığını — bildiklerimizden bu sonucun çıkarılıp çıkarılamayacağını denetler.',
        ),
      ),
      Block.text(
        Tr(
          'Основатель логики как науки — древнегреческий философ Аристотель (IV век до н. э.). Его сочинения о логике позже собрали под общим названием «Органон» — «орудие»: логика нужна, чтобы думать без ошибок в любой области.',
          'The founder of logic as a science is the ancient Greek philosopher Aristotle (4th century BC). His works on logic were later collected as the “Organon” — the “instrument”: logic is a tool for thinking without mistakes in any field.',
          'Bir bilim olarak mantığın kurucusu Antik Yunan filozofu Aristoteles’tir (MÖ 4. yüzyıl). Mantık üzerine yazdıkları sonradan “Organon” — “alet” — adıyla toplandı: mantık, her alanda hatasız düşünmenin aracıdır.',
        ),
      ),
      Block.rule(
        Tr(
          'Истинность и правильность',
          'Truth and validity',
          'Doğruluk ve geçerlilik',
        ),
        Tr(
          'Посылки бывают истинными или ложными, а рассуждение — правильным или неправильным. Правильное рассуждение из истинных посылок всегда даёт истинный вывод.',
          'Premises are true or false; reasoning is valid or invalid. Valid reasoning from true premises always gives a true conclusion.',
          'Öncüller doğru ya da yanlıştır; akıl yürütme ise geçerli ya da geçersiz. Doğru öncüllerden geçerli akıl yürütme her zaman doğru bir sonuç verir.',
        ),
      ),
      Block.example(
        Tr(
          '«Все кошки умеют летать. Мурка — кошка. Значит, Мурка умеет летать». Рассуждение правильное по форме, но первая посылка ложна — поэтому и вывод ложен.',
          '“All cats can fly. Murka is a cat. So Murka can fly.” The reasoning is valid in form, but the first premise is false — so is the conclusion.',
          '“Bütün kediler uçabilir. Tekir bir kedidir. O hâlde Tekir uçabilir.” Akıl yürütme biçim olarak geçerli, ama birinci öncül yanlış — sonuç da öyle.',
        ),
      ),
      Block.text(
        Tr(
          'Поэтому в задачах vnxLOGIC часто встречаются выдуманные существа — блорги, фрюшки, кузявки. Про них ничего не известно заранее, и рассуждать приходится только по форме.',
          'That is why vnxLOGIC puzzles often feature made-up creatures — blorgs, frushkas, kuzyavkas. Nothing is known about them in advance, so you can reason by form alone.',
          'Bu yüzden vnxLOGIC bulmacalarında sık sık uydurma yaratıklar geçer — blorglar, fruşkalar, kuzyavkalar. Onlar hakkında önceden hiçbir şey bilinmez, bu yüzden yalnızca biçime göre akıl yürütürsün.',
        ),
      ),
    ],
  ),
  Chapter(
    title: Tr(
      'Четыре закона логики',
      'The four laws of logic',
      'Mantığın dört ilkesi',
    ),
    practiceAll: true,
    blocks: [
      Block.text(
        Tr(
          'Любое правильное рассуждение подчиняется четырём законам. Первые три сформулировал Аристотель, четвёртый — немецкий философ Готфрид Лейбниц (рубеж XVII–XVIII веков).',
          'All correct reasoning obeys four laws. Aristotle formulated the first three; the fourth comes from the German philosopher Gottfried Leibniz (around 1700).',
          'Her doğru akıl yürütme dört ilkeye uyar. İlk üçünü Aristoteles koydu; dördüncüsü Alman filozof Gottfried Leibniz’den gelir (1700 civarı).',
        ),
      ),
      Block.rule(
        Tr(
          '1. Закон тождества: «А есть А»',
          '1. Law of identity: “A is A”',
          '1. Özdeşlik ilkesi: “A, A’dır”',
        ),
        Tr(
          'Понятие в рассуждении сохраняет один и тот же смысл от начала до конца. Ошибка — подмена понятия: «лук» в начале — овощ, а в конце — оружие.',
          'A term keeps the same meaning from start to finish. The mistake is equivocation: “bat” is an animal at the start and a club at the end.',
          'Bir terim baştan sona aynı anlamı korur. Hata kavram kaymasıdır: “ay” başta gökteki Ay, sonda takvimdeki ay.',
        ),
      ),
      Block.rule(
        Tr(
          '2. Закон противоречия: «неверно, что А и не-А»',
          '2. Law of non-contradiction: “not both A and not-A”',
          '2. Çelişmezlik ilkesi: “hem A hem A olmayan olamaz”',
        ),
        Tr(
          'Два противоположных утверждения об одном и том же, в одно время и в одном отношении, не могут быть оба истинными.',
          'Two opposite statements about the same thing, at the same time and in the same respect, cannot both be true.',
          'Aynı şey hakkında, aynı zamanda ve aynı bakımdan iki zıt önerme birlikte doğru olamaz.',
        ),
      ),
      Block.rule(
        Tr(
          '3. Закон исключённого третьего: «А или не-А»',
          '3. Law of excluded middle: “A or not-A”',
          '3. Üçüncü hâlin imkânsızlığı ilkesi: “ya A ya A olmayan”',
        ),
        Tr(
          'Из двух противоречащих утверждений одно обязательно истинно — третьего не дано.',
          'Of two contradictory statements one is necessarily true — there is no third option.',
          'İki çelişik önermeden biri zorunlu olarak doğrudur — üçüncü bir seçenek yoktur.',
        ),
      ),
      Block.rule(
        Tr(
          '4. Закон достаточного основания',
          '4. Law of sufficient reason',
          '4. Yeter sebep ilkesi',
        ),
        Tr(
          'Всякая мысль должна быть обоснована. Вывод принимаем, только если он следует из посылок.',
          'Every claim needs a sufficient ground. We accept a conclusion only if it follows from the premises.',
          'Her iddianın yeterli bir gerekçesi olmalı. Bir sonucu ancak öncüllerden çıkıyorsa kabul ederiz.',
        ),
      ),
      Block.text(
        Tr(
          'Каждому закону в тренировке посвящена своя рубрика: урок и задачи с разбором.',
          'Each law has its own rubric in Practice: a lesson and puzzles with explanations.',
          'Her ilkenin Alıştırma’da kendi bölümü var: bir ders ve açıklamalı bulmacalar.',
        ),
      ),
    ],
  ),
  Chapter(
    title: Tr(
      'Понятия и суждения',
      'Terms and statements',
      'Terimler ve önermeler',
    ),
    practice: Category.excludedMiddle,
    blocks: [
      Block.text(
        Tr(
          'Понятие называет предмет или класс предметов: «кошка», «студент», «рыба». Суждение что-то утверждает о понятии: «все рыбы плавают».',
          'A term names a thing or a class of things: “cat”, “student”, “fish”. A statement asserts something about a term: “all fish swim”.',
          'Terim bir şeyi ya da bir şeyler sınıfını adlandırır: “kedi”, “öğrenci”, “balık”. Önerme bir terim hakkında bir şey ileri sürer: “bütün balıklar yüzer”.',
        ),
      ),
      Block.text(
        Tr(
          'В суждении есть субъект S (о чём говорим) и предикат P (что утверждаем). Аристотель выделил четыре вида суждений — их обозначают латинскими буквами A, E, I, O.',
          'A statement has a subject S (what we talk about) and a predicate P (what we assert). Aristotle singled out four kinds of statements, marked with the Latin letters A, E, I, O.',
          'Bir önermenin öznesi S (neden söz ettiğimiz) ve yüklemi P (ne ileri sürdüğümüz) vardır. Aristoteles dört tür önerme ayırdı; bunlar Latince A, E, I, O harfleriyle gösterilir.',
        ),
      ),
      Block.rule(
        Tr(
          'A — общеутвердительное',
          'A — universal affirmative',
          'A — tümel olumlu',
        ),
        Tr(
          '«Все S — P». Все студенты — отличники.',
          '“All S are P.” All students are honours students.',
          '“Bütün S’ler P’dir.” Bütün öğrenciler başarılıdır.',
        ),
      ),
      Block.rule(
        Tr(
          'E — общеотрицательное',
          'E — universal negative',
          'E — tümel olumsuz',
        ),
        Tr(
          '«Ни один S не P». Ни один студент не отличник.',
          '“No S is P.” No student is an honours student.',
          '“Hiçbir S P değildir.” Hiçbir öğrenci başarılı değildir.',
        ),
      ),
      Block.rule(
        Tr(
          'I — частноутвердительное',
          'I — particular affirmative',
          'I — tikel olumlu',
        ),
        Tr(
          '«Некоторые S — P». Некоторые студенты — отличники.',
          '“Some S are P.” Some students are honours students.',
          '“Bazı S’ler P’dir.” Bazı öğrenciler başarılıdır.',
        ),
      ),
      Block.rule(
        Tr(
          'O — частноотрицательное',
          'O — particular negative',
          'O — tikel olumsuz',
        ),
        Tr(
          '«Некоторые S — не P». Некоторые студенты — не отличники.',
          '“Some S are not P.” Some students are not honours students.',
          '“Bazı S’ler P değildir.” Bazı öğrenciler başarılı değildir.',
        ),
      ),
      Block.example(
        Tr(
          'Буквы взяты из латинских слов: AffIrmo — «утверждаю» (A и I), nEgO — «отрицаю» (E и O).',
          'The letters come from Latin: AffIrmo, “I affirm” (A and I), and nEgO, “I deny” (E and O).',
          'Harfler Latinceden gelir: AffIrmo, “onaylıyorum” (A ve I) ve nEgO, “reddediyorum” (E ve O).',
        ),
      ),
    ],
  ),
  Chapter(
    title: Tr(
      'Логический квадрат',
      'The square of opposition',
      'Karşıtlık karesi',
    ),
    practice: Category.contradiction,
    blocks: [
      Block.text(
        Tr(
          'Четыре вида суждений об одних и тех же S и P связаны между собой. Эти связи рисуют в виде квадрата: A и E вверху, I и O внизу.',
          'The four kinds of statements about the same S and P are related. The relations are drawn as a square: A and E on top, I and O below.',
          'Aynı S ve P hakkındaki dört tür önerme birbiriyle ilişkilidir. Bu ilişkiler bir kare olarak çizilir: üstte A ve E, altta I ve O.',
        ),
      ),
      Block.rule(
        Tr(
          'Противоречие: A — O и E — I',
          'Contradiction: A — O and E — I',
          'Çelişiklik: A — O ve E — I',
        ),
        Tr(
          'Одно обязательно истинно, другое ложно. Чтобы опровергнуть «все студенты — отличники», достаточно одного неотличника.',
          'One is always true and the other false. To refute “all students are honours students”, one student who is not suffices.',
          'Biri her zaman doğru, öteki yanlıştır. “Bütün öğrenciler başarılıdır” önermesini çürütmek için başarılı olmayan tek bir öğrenci yeter.',
        ),
      ),
      Block.rule(
        Tr(
          'Противоположность: A — E',
          'Contraries: A — E',
          'Üst karşıtlık: A — E',
        ),
        Tr(
          'Оба не могут быть истинными, но могут быть оба ложными: если одни студенты отличники, а другие нет.',
          'They cannot both be true, but both can be false: when some students are honours students and others are not.',
          'İkisi birden doğru olamaz ama ikisi birden yanlış olabilir: bazı öğrenciler başarılı, bazıları değilse.',
        ),
      ),
      Block.rule(
        Tr(
          'Подпротивоположность: I — O',
          'Subcontraries: I — O',
          'Alt karşıtlık: I — O',
        ),
        Tr(
          'Могут быть оба истинными, но не могут быть оба ложными.',
          'They can both be true, but cannot both be false.',
          'İkisi birden doğru olabilir ama ikisi birden yanlış olamaz.',
        ),
      ),
      Block.rule(
        Tr(
          'Подчинение: A → I, E → O',
          'Subalternation: A → I, E → O',
          'Altıklık: A → I, E → O',
        ),
        Tr(
          'Из общего следует частное: если все студенты — отличники, то и некоторые — отличники.',
          'The particular follows from the universal: if all students are honours students, then some are.',
          'Tümelden tikel çıkar: bütün öğrenciler başarılıysa bazıları da başarılıdır.',
        ),
      ),
    ],
  ),
  Chapter(
    title: Tr(
      'Силлогизм Аристотеля',
      'Aristotle’s syllogism',
      'Aristoteles’in kıyası',
    ),
    practice: Category.sufficientReason,
    blocks: [
      Block.text(
        Tr(
          'Силлогизм — главное открытие Аристотеля в логике: вывод из двух посылок. В нём ровно три термина.',
          'The syllogism is Aristotle’s main discovery in logic: a conclusion from two premises. It has exactly three terms.',
          'Kıyas, Aristoteles’in mantıktaki en büyük buluşudur: iki öncülden bir sonuç. Tam olarak üç terimi vardır.',
        ),
      ),
      Block.example(
        Tr(
          'Все люди смертны.\nСократ — человек.\nЗначит, Сократ смертен.',
          'All humans are mortal.\nSocrates is a human.\nSo Socrates is mortal.',
          'Bütün insanlar ölümlüdür.\nSokrates bir insandır.\nO hâlde Sokrates ölümlüdür.',
        ),
      ),
      Block.rule(
        Tr('Три термина', 'Three terms', 'Üç terim'),
        Tr(
          'Меньший — о ком вывод («Сократ»). Больший — что о нём утверждается («смертен»). Средний — связывает их в посылках и в вывод не входит («люди»).',
          'The minor — whom the conclusion is about (“Socrates”). The major — what is said of it (“mortal”). The middle — links them in the premises and drops out of the conclusion (“humans”).',
          'Küçük terim — sonucun kimden söz ettiği (“Sokrates”). Büyük terim — ona ne yüklendiği (“ölümlü”). Orta terim — öncüllerde ikisini bağlar ve sonuçta yer almaz (“insanlar”).',
        ),
      ),
      Block.text(
        Tr(
          'Если средний термин не связывает остальные два, вывод не следует, как бы правдоподобно он ни звучал. Проверить это помогают семь правил из следующей главы.',
          'If the middle term does not link the other two, the conclusion does not follow, however plausible it sounds. The seven rules in the next chapter help to check this.',
          'Orta terim diğer ikisini bağlamıyorsa, ne kadar akla yatkın görünürse görünsün sonuç çıkmaz. Bunu denetlemeye bir sonraki bölümdeki yedi kural yardım eder.',
        ),
      ),
    ],
  ),
  Chapter(
    title: Tr(
      'Семь правил силлогизма',
      'Seven rules of the syllogism',
      'Kıyasın yedi kuralı',
    ),
    practice: Category.syllogism,
    blocks: [
      Block.text(
        Tr(
          'Термин распределён, если суждение говорит обо всём его объёме: в A распределён S, в E — оба, в I — ни один, в O — P. Например, «все кошки — животные» говорит обо всех кошках, но не обо всех животных.',
          'A term is distributed when the statement covers all of it: in A, S is; in E, both; in I, neither; in O, P. “All cats are animals” covers all cats but not all animals.',
          'Bir terim, önerme onun bütün kapsamından söz ediyorsa dağıtılmıştır: A’da S, E’de ikisi de, I’da hiçbiri, O’da P. “Bütün kediler hayvandır” bütün kedilerden söz eder ama bütün hayvanlardan değil.',
        ),
      ),
      Block.rule(
        Tr('Правило 1', 'Rule 1', '1. kural'),
        Tr(
          'В силлогизме ровно три термина. Слово в двух смыслах даёт четвёртый — «учетверение терминов». Проще: одно слово — один смысл, иначе понятий уже не три.',
          'A syllogism has exactly three terms. A word used in two senses adds a fourth — the “four-term fallacy”. Put simply: one word, one meaning — otherwise there are no longer three ideas.',
          'Bir kıyasta tam olarak üç terim vardır. İki anlamda kullanılan bir kelime dördüncüsünü ekler — “dört terim safsatası”. Kısacası: bir kelime, bir anlam — yoksa artık üç kavram yoktur.',
        ),
      ),
      Block.rule(
        Tr('Правило 2', 'Rule 2', '2. kural'),
        Tr(
          'Средний термин распределён хотя бы в одной посылке. Проще: общее слово первых двух фраз хотя бы раз должно значить «все».',
          'The middle term is distributed in at least one premise. Put simply: the word the first two lines share must mean “all” at least once.',
          'Orta terim en az bir öncülde dağıtılmıştır. Kısacası: ilk iki cümlenin ortak kelimesi en az bir kez “hepsi” demek olmalı.',
        ),
      ),
      Block.rule(
        Tr('Правило 3', 'Rule 3', '3. kural'),
        Tr(
          'Термин, не распределённый в посылке, не может быть распределён в выводе. Проще: если в первых фразах слово значит лишь часть, вывод не может говорить «все».',
          'A term not distributed in a premise cannot be distributed in the conclusion. Put simply: if a word means only “some” in the first lines, the conclusion cannot say “all”.',
          'Öncülde dağıtılmamış bir terim sonuçta dağıtılmış olamaz. Kısacası: ilk cümlelerde bir kelime yalnızca “bir kısmı” demekse sonuç “hepsi” diyemez.',
        ),
      ),
      Block.rule(
        Tr('Правило 4', 'Rule 4', '4. kural'),
        Tr(
          'Из двух отрицательных посылок вывод не следует. Проще: из двух «нет» вывода не будет.',
          'Nothing follows from two negative premises. Put simply: two “no”s lead nowhere.',
          'İki olumsuz öncülden sonuç çıkmaz. Kısacası: iki “hayır”dan sonuç çıkmaz.',
        ),
      ),
      Block.rule(
        Tr('Правило 5', 'Rule 5', '5. kural'),
        Tr(
          'Если одна посылка отрицательная, то и вывод отрицательный. И наоборот: из двух утвердительных посылок отрицательный вывод не следует. Проще: есть «не» в начале — будет «не» и в выводе; нет «не» в начале — нет и в выводе.',
          'If one premise is negative, the conclusion is negative. And conversely: two affirmative premises never give a negative conclusion. Put simply: a “not” above means a “not” in the conclusion; no “not” above, none in the conclusion.',
          'Öncüllerden biri olumsuzsa sonuç da olumsuzdur. Tersi de geçerli: iki olumlu öncül asla olumsuz bir sonuç vermez. Kısacası: yukarıda olumsuzluk varsa sonuçta da olur; yoksa sonuçta da olmaz.',
        ),
      ),
      Block.rule(
        Tr('Правило 6', 'Rule 6', '6. kural'),
        Tr(
          'Из двух частных посылок вывод не следует. Проще: из двух «некоторых» вывода нет.',
          'Nothing follows from two particular premises. Put simply: two “some”s lead nowhere.',
          'İki tikel öncülden sonuç çıkmaz. Kısacası: iki “bazı”dan sonuç çıkmaz.',
        ),
      ),
      Block.rule(
        Tr('Правило 7', 'Rule 7', '7. kural'),
        Tr(
          'Если одна посылка частная, то и вывод частный. Проще: есть «некоторые» в начале — и вывод только про «некоторых».',
          'If one premise is particular, the conclusion is particular. Put simply: a “some” above means the conclusion can only speak of “some”.',
          'Öncüllerden biri tikelse sonuç da tikeldir. Kısacası: yukarıda “bazı” varsa sonuç da yalnızca “bazı” diyebilir.',
        ),
      ),
      Block.example(
        Tr(
          '«Все кошки — млекопитающие. Все собаки — млекопитающие. Значит, все собаки — кошки». Средний термин «млекопитающие» ни разу не распределён — нарушено правило 2.',
          '“All cats are mammals. All dogs are mammals. So all dogs are cats.” The middle term “mammals” is never distributed — rule 2 is broken.',
          '“Bütün kediler memelidir. Bütün köpekler memelidir. O hâlde bütün köpekler kedidir.” Orta terim “memeliler” hiç dağıtılmamış — 2. kural bozuluyor.',
        ),
      ),
    ],
  ),
];
