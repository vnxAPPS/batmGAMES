// Банк вопросов vnxLOGIC: только логика — четыре закона и рыцари с лжецами.
// Все задачи свои; ответы вычисляются (Question.verify, test/bank_test.dart).
//
// Задачи с фигурами, числами и шифрами — в mobile/vnx_puzzles (для
// расширенной версии vnxMATH).

import 'questions.dart';

// ── Понятия ─────────────────────────────────────────────────────────────────

const _student = Term(
  'студент',
  'студенты',
  'student',
  'students',
  'öğrenci',
  'öğrenciler',
);
const _honours = Term(
  'отличник',
  'отличники',
  'honours student',
  'honours students',
  'başarılı öğrenci',
  'başarılı öğrenciler',
  'başarılı',
);
const _cat = Term('кот', 'коты', 'cat', 'cats', 'kedi', 'kediler');
const _vegetarian = Term(
  'вегетарианец',
  'вегетарианцы',
  'vegetarian',
  'vegetarians',
  'vejetaryen',
  'vejetaryenler',
);
const _poet = Term('поэт', 'поэты', 'poet', 'poets', 'şair', 'şairler');
const _dreamer = Term(
  'мечтатель',
  'мечтатели',
  'dreamer',
  'dreamers',
  'hayalperest',
  'hayalperestler',
);

// Выдуманные существа: чтобы рассуждать по форме, а не по знанию мира.
const _blorg = Term('блорг', 'блорги', 'blorg', 'blorgs', 'blorg', 'blorglar');
const _fewn = Term('фьюн', 'фьюны', 'fewn', 'fewns', 'fyun', 'fyunlar');
const _zipp = Term('зипп', 'зиппы', 'zipp', 'zipps', 'zip', 'zipler');
const _trolk = Term('тролк', 'тролки', 'trolk', 'trolks', 'trolk', 'trolklar');
const _murk = Term('мурк', 'мурки', 'murk', 'murks', 'murk', 'murklar');
const _glim = Term('глим', 'глимы', 'glim', 'glims', 'glim', 'glimler');

CatSentence _c(Quant q, int x, int y, List<Term> t) =>
    CatSentence(Stmt(q, x, y), t);

// ── Закон тождества: подмена понятия ───────────────────────────────────────
//
// Понятия в моделях: 0 — о ком вывод, 1 — слово в первом смысле, 2 — то же
// слово во втором смысле, 3 — свойство.

const _identity = <Question>[
  EquivocationQuestion(
    id: 'id-onion',
    difficulty: 1,
    terms: 4,
    split: 2,
    merged: 1,
    lines: [
      Tr('Лук — овощ.', 'A bat is a mammal.', 'Ay gökyüzünde parlar.'),
      Tr(
        'Робин Гуд стрелял из лука.',
        'Tom swung a bat at the ball.',
        'Ocak bir aydır.',
      ),
      Tr(
        'Значит, Робин Гуд стрелял из овоща.',
        'So Tom swung a mammal.',
        'O hâlde Ocak gökyüzünde parlar.',
      ),
    ],
    model: [Stmt(Quant.all, 1, 3), Stmt(Quant.all, 0, 2)],
    conclusion: Stmt(Quant.all, 0, 3),
    flaw: Flaw.equivocation,
    explanation: Tr(
      'Слово «лук» употреблено в двух смыслах: овощ и оружие. По закону тождества понятие должно сохранять один смысл на протяжении всего рассуждения.',
      '“Bat” is used in two senses: the animal and the club. By the law of identity a term must keep one meaning throughout the reasoning.',
      '“Ay” iki anlamda kullanılmış: gökteki Ay ve takvimdeki ay. Özdeşlik ilkesine göre bir terim akıl yürütme boyunca tek bir anlamı korumalıdır.',
    ),
  ),
  EquivocationQuestion(
    id: 'id-mouse',
    difficulty: 1,
    terms: 4,
    split: 2,
    merged: 1,
    lines: [
      Tr('Мышь — грызун.', 'A mouse is a rodent.', 'Fare bir kemirgendir.'),
      Tr(
        'К компьютеру подключена мышь.',
        'A mouse is plugged into the computer.',
        'Fare bilgisayara takılı.',
      ),
      Tr(
        'Значит, к компьютеру подключён грызун.',
        'So a rodent is plugged into the computer.',
        'O hâlde bir kemirgen bilgisayara takılı.',
      ),
    ],
    model: [Stmt(Quant.all, 1, 3), Stmt(Quant.all, 0, 2)],
    conclusion: Stmt(Quant.all, 0, 3),
    flaw: Flaw.equivocation,
    explanation: Tr(
      'Первая «мышь» — животное, вторая — устройство. Это два разных понятия под одним словом: вывод держится только на подмене.',
      'The first “mouse” is an animal, the second a device. Two different concepts share one word: the conclusion rests on the swap.',
      'İlk “fare” bir hayvan, ikincisi bir cihaz. İki farklı kavram aynı kelimeyi paylaşıyor: sonuç bu kaymaya dayanıyor.',
    ),
  ),
  EquivocationQuestion(
    id: 'id-whales',
    difficulty: 1,
    terms: 4,
    lines: [
      Tr(
        'Все киты — млекопитающие.',
        'All whales are mammals.',
        'Bütün balinalar memelidir.',
      ),
      Tr(
        'Все млекопитающие дышат воздухом.',
        'All mammals breathe air.',
        'Bütün memeliler hava solur.',
      ),
      Tr(
        'Значит, все киты дышат воздухом.',
        'So all whales breathe air.',
        'O hâlde bütün balinalar hava solur.',
      ),
    ],
    model: [Stmt(Quant.all, 0, 1), Stmt(Quant.all, 1, 3)],
    conclusion: Stmt(Quant.all, 0, 3),
    flaw: Flaw.none,
    explanation: Tr(
      'Слово «млекопитающие» в обеих посылках означает одно и то же, и вывод следует: киты входят в млекопитающих, а те — в дышащих воздухом.',
      '“Mammals” means the same in both premises, and the conclusion follows: whales are among mammals, and mammals among air-breathers.',
      '“Memeli” iki öncülde de aynı anlamda ve sonuç çıkıyor: balinalar memelilerin arasında, memeliler de hava soluyanların arasında.',
    ),
  ),
  EquivocationQuestion(
    id: 'id-star',
    difficulty: 2,
    terms: 4,
    split: 2,
    merged: 1,
    lines: [
      Tr(
        'Звёзды светят собственным светом.',
        'Stars shine with their own light.',
        'Yıldızlar kendi ışıklarıyla parlar.',
      ),
      Tr(
        'Эта певица — звезда.',
        'This singer is a star.',
        'Bu şarkıcı bir yıldız.',
      ),
      Tr(
        'Значит, эта певица светит собственным светом.',
        'So this singer shines with her own light.',
        'O hâlde bu şarkıcı kendi ışığıyla parlar.',
      ),
    ],
    model: [Stmt(Quant.all, 1, 3), Stmt(Quant.all, 0, 2)],
    conclusion: Stmt(Quant.all, 0, 3),
    flaw: Flaw.equivocation,
    explanation: Tr(
      'В первой посылке «звезда» — небесное тело, во второй — знаменитость. Средний термин раздвоился, и связи между посылками нет.',
      'In the first premise a “star” is a celestial body, in the second a celebrity. The middle term splits in two, so the premises do not connect.',
      'Birinci öncülde “yıldız” bir gök cismi, ikincisinde ünlü biri. Orta terim ikiye bölünüyor, bu yüzden öncüller birbirine bağlanmıyor.',
    ),
  ),
  EquivocationQuestion(
    id: 'id-power',
    difficulty: 2,
    terms: 4,
    split: 2,
    merged: 1,
    lines: [
      Tr('Знание — сила.', 'Knowledge is power.', 'Bilgi güçtür.'),
      Tr(
        'Сила измеряется в ньютонах.',
        'Power is measured in watts.',
        'Güç vatla ölçülür.',
      ),
      Tr(
        'Значит, знание измеряется в ньютонах.',
        'So knowledge is measured in watts.',
        'O hâlde bilgi vatla ölçülür.',
      ),
    ],
    model: [Stmt(Quant.all, 0, 1), Stmt(Quant.all, 2, 3)],
    conclusion: Stmt(Quant.all, 0, 3),
    flaw: Flaw.equivocation,
    explanation: Tr(
      '«Сила» в первой посылке — влияние, возможность действовать; во второй — физическая величина. Понятие подменено.',
      '“Power” in the first premise means influence; in the second it is a physical quantity. The concept has been swapped.',
      'Birinci öncülde “güç” etki demek, ikincisinde fiziksel bir büyüklük. Kavram değiştirilmiş.',
    ),
  ),
  EquivocationQuestion(
    id: 'id-milk',
    difficulty: 2,
    terms: 4,
    lines: [
      Tr(
        'Все кошки любят молоко.',
        'All cats like milk.',
        'Bütün kediler sütü sever.',
      ),
      Tr(
        'Мой сосед любит молоко.',
        'My neighbour likes milk.',
        'Komşum sütü sever.',
      ),
      Tr(
        'Значит, мой сосед — кошка.',
        'So my neighbour is a cat.',
        'O hâlde komşum bir kedidir.',
      ),
    ],
    model: [Stmt(Quant.all, 3, 1), Stmt(Quant.all, 0, 1)],
    conclusion: Stmt(Quant.all, 0, 3),
    flaw: Flaw.nonSequitur,
    explanation: Tr(
      'Слова здесь не меняют смысла — ошибка в форме. Молоко любят не только кошки, поэтому из любви к молоку не следует, что сосед — кошка.',
      'No word changes meaning here — the flaw is in the form. Cats are not the only ones who like milk, so liking milk does not make the neighbour a cat.',
      'Burada hiçbir kelime anlam değiştirmiyor — hata biçimde. Sütü yalnızca kediler sevmez, bu yüzden sütü sevmek komşuyu kedi yapmaz.',
    ),
  ),
  EquivocationQuestion(
    id: 'id-spring',
    difficulty: 3,
    terms: 4,
    split: 2,
    merged: 1,
    lines: [
      Tr(
        'Ключ открывает замок.',
        'A spring stretches when you pull it.',
        'Dolu gökten yağar.',
      ),
      Tr(
        'Этот родник — ключ.',
        'This stream begins at a spring.',
        'Bu bardak dolu.',
      ),
      Tr(
        'Значит, этот родник открывает замок.',
        'So this stream begins at something that stretches when pulled.',
        'O hâlde bu bardak gökten yağar.',
      ),
    ],
    model: [Stmt(Quant.all, 1, 3), Stmt(Quant.all, 0, 2)],
    conclusion: Stmt(Quant.all, 0, 3),
    flaw: Flaw.equivocation,
    explanation: Tr(
      '«Ключ» — и инструмент для замка, и источник воды. Рассуждение выглядит правильным только потому, что два понятия названы одним словом.',
      'A “spring” is both a coil and a water source. The reasoning only looks valid because two concepts carry the same name.',
      '“Dolu” hem gökten yağan buz taneleri hem de “boş olmayan” demek. Akıl yürütme yalnızca iki kavram aynı adı taşıdığı için geçerli görünüyor.',
    ),
  ),
  EquivocationQuestion(
    id: 'id-sharks',
    difficulty: 3,
    terms: 4,
    lines: [
      Tr(
        'Ни одна рыба не дышит лёгкими.',
        'No fish breathes with lungs.',
        'Hiçbir balık akciğerle solumaz.',
      ),
      Tr(
        'Все акулы — рыбы.',
        'All sharks are fish.',
        'Bütün köpekbalıkları balıktır.',
      ),
      Tr(
        'Значит, ни одна акула не дышит лёгкими.',
        'So no shark breathes with lungs.',
        'O hâlde hiçbir köpekbalığı akciğerle solumaz.',
      ),
    ],
    model: [Stmt(Quant.no, 1, 3), Stmt(Quant.all, 0, 1)],
    conclusion: Stmt(Quant.no, 0, 3),
    flaw: Flaw.none,
    explanation: Tr(
      '«Рыбы» в обеих посылках — одно понятие. Акулы входят в рыб, а ни одна рыба не дышит лёгкими — значит, и акулы тоже.',
      '“Fish” is one concept in both premises. Sharks are fish, and no fish breathes with lungs — so neither does any shark.',
      '“Balık” iki öncülde de tek bir kavram. Köpekbalıkları balıktır ve hiçbir balık akciğerle solumaz — o hâlde hiçbir köpekbalığı da solumaz.',
    ),
  ),
  EquivocationQuestion(
    id: 'id-champions',
    difficulty: 3,
    terms: 4,
    lines: [
      Tr(
        'Некоторые студенты — спортсмены.',
        'Some students are athletes.',
        'Bazı öğrenciler sporcudur.',
      ),
      Tr(
        'Некоторые спортсмены — чемпионы.',
        'Some athletes are champions.',
        'Bazı sporcular şampiyondur.',
      ),
      Tr(
        'Значит, некоторые студенты — чемпионы.',
        'So some students are champions.',
        'O hâlde bazı öğrenciler şampiyondur.',
      ),
    ],
    model: [Stmt(Quant.some, 0, 1), Stmt(Quant.some, 1, 3)],
    conclusion: Stmt(Quant.some, 0, 3),
    flaw: Flaw.nonSequitur,
    explanation: Tr(
      'Смысл слов не меняется, но вывод не обоснован: спортсмены-студенты и спортсмены-чемпионы могут быть разными людьми.',
      'No word changes meaning, but the conclusion is unfounded: the student athletes and the champion athletes may be different people.',
      'Hiçbir kelime anlam değiştirmiyor ama sonuç temelsiz: sporcu öğrenciler ile şampiyon sporcular farklı kişiler olabilir.',
    ),
  ),
];

// ── Закон противоречия: могут ли оба быть истинными ────────────────────────

final _contradiction = <Question>[
  PairQuestion(
    id: 'nc-all-somenot',
    difficulty: 1,
    bothFalse: false,
    possible: false,
    a: _c(Quant.all, 0, 1, const [_student, _honours]),
    b: _c(Quant.someNot, 0, 1, const [_student, _honours]),
    explanation: const Tr(
      '«Все» и «некоторые — не» говорят о студентах противоположное. По закону противоречия два противоречащих утверждения не могут быть истинны вместе.',
      '“All” and “some are not” say opposite things about the students. By the law of non-contradiction, two contradictory statements cannot both be true.',
      '“Bütün” ve “bazıları değil” öğrenciler hakkında zıt şeyler söylüyor. Çelişmezlik ilkesine göre iki çelişik önerme birlikte doğru olamaz.',
    ),
  ),
  const PairQuestion(
    id: 'nc-rain',
    difficulty: 1,
    bothFalse: false,
    possible: false,
    a: PropSentence(
      V('rain'),
      Tr(
        'Сейчас здесь идёт дождь.',
        'It is raining here now.',
        'Şu an burada yağmur yağıyor.',
      ),
    ),
    b: PropSentence(
      Not(V('rain')),
      Tr(
        'Сейчас здесь не идёт дождь.',
        'It is not raining here now.',
        'Şu an burada yağmur yağmıyor.',
      ),
    ),
    explanation: Tr(
      'Утверждение и его отрицание об одном и том же, в одно время и в одном месте, не могут быть истинны вместе — это и есть закон противоречия.',
      'A statement and its negation about the same thing, at the same time and place, cannot both be true — that is the law of non-contradiction.',
      'Aynı şey hakkında, aynı zamanda ve aynı yerde bir önerme ile onun değillemesi birlikte doğru olamaz — bu çelişmezlik ilkesidir.',
    ),
  ),
  const PairQuestion(
    id: 'nc-door',
    difficulty: 1,
    bothFalse: false,
    possible: false,
    a: PropSentence(
      V('open'),
      Tr(
        'Эта дверь сейчас открыта.',
        'This door is open now.',
        'Bu kapı şu an açık.',
      ),
    ),
    b: PropSentence(
      Not(V('open')),
      Tr(
        'Эта дверь сейчас закрыта.',
        'This door is closed now.',
        'Bu kapı şu an kapalı.',
      ),
    ),
    explanation: Tr(
      '«Закрыта» здесь значит «не открыта». Об одной двери в один момент нельзя истинно сказать и то, и другое.',
      'Here “closed” means “not open”. You cannot truly say both about one door at one moment.',
      'Burada “kapalı”, “açık değil” demek. Bir kapı için aynı anda ikisini birden doğru olarak söyleyemezsin.',
    ),
  ),
  PairQuestion(
    id: 'nc-some-somenot',
    difficulty: 2,
    bothFalse: false,
    possible: true,
    a: _c(Quant.some, 0, 1, const [_student, _honours]),
    b: _c(Quant.someNot, 0, 1, const [_student, _honours]),
    explanation: const Tr(
      'Это не противоречие: одни студенты могут быть отличниками, а другие — нет. Утверждения говорят о разных студентах.',
      'This is no contradiction: some students may be honours students and others not. The statements speak about different students.',
      'Bu bir çelişki değil: bazı öğrenciler başarılı olabilir, bazıları olmayabilir. Önermeler farklı öğrencilerden söz ediyor.',
    ),
  ),
  PairQuestion(
    id: 'nc-all-no',
    difficulty: 2,
    bothFalse: false,
    possible: false,
    a: _c(Quant.all, 0, 1, const [_cat, _vegetarian]),
    b: _c(Quant.no, 0, 1, const [_cat, _vegetarian]),
    explanation: const Tr(
      'Если все коты — вегетарианцы, то не может быть, что ни один кот не вегетарианец: коты существуют. Вместе эти утверждения не истинны.',
      'If all cats are vegetarians, it cannot be that no cat is one: cats exist. These statements are never true together.',
      'Bütün kediler vejetaryense hiçbir kedinin vejetaryen olmaması mümkün değil: kediler var. Bu önermeler hiçbir zaman birlikte doğru olmaz.',
    ),
  ),
  const PairQuestion(
    id: 'nc-match',
    difficulty: 2,
    bothFalse: false,
    possible: false,
    a: PropSentence(
      Imp(V('rain'), V('cancel')),
      Tr(
        'Если пойдёт дождь, матч отменят.',
        'If it rains, the match will be called off.',
        'Yağmur yağarsa maç iptal edilecek.',
      ),
    ),
    b: PropSentence(
      And(V('rain'), Not(V('cancel'))),
      Tr(
        'Дождь пошёл, а матч не отменили.',
        'It rained, and the match was not called off.',
        'Yağmur yağdı ve maç iptal edilmedi.',
      ),
    ),
    explanation: Tr(
      'Второе утверждение описывает ровно тот случай, когда первое ложно: условие выполнено, а следствия нет. Вместе они истинны быть не могут.',
      'The second statement describes exactly the case in which the first is false: the condition holds, the consequence does not. They cannot both be true.',
      'İkinci önerme tam da birincinin yanlış olduğu durumu anlatıyor: koşul gerçekleşmiş, sonuç gerçekleşmemiş. İkisi birlikte doğru olamaz.',
    ),
  ),
  const PairQuestion(
    id: 'nc-or',
    difficulty: 3,
    bothFalse: false,
    possible: true,
    a: PropSentence(
      Or(V('a'), V('b')),
      Tr(
        'На встречу придёт Аня или Боря.',
        'Anna or Boris will come to the meeting.',
        'Toplantıya Ayşe ya da Burak gelecek.',
      ),
    ),
    b: PropSentence(
      Not(V('a')),
      Tr(
        'Аня на встречу не придёт.',
        'Anna will not come to the meeting.',
        'Ayşe toplantıya gelmeyecek.',
      ),
    ),
    explanation: Tr(
      'Противоречия нет: оба утверждения истинны, если придёт Боря. Звучит как спор, но второе лишь уточняет первое.',
      'No contradiction: both are true if Boris comes. It sounds like a dispute, but the second only narrows the first.',
      'Çelişki yok: Burak gelirse ikisi de doğrudur. Tartışma gibi duruyor ama ikincisi yalnızca birinciyi daraltıyor.',
    ),
  ),
  PairQuestion(
    id: 'nc-converse',
    difficulty: 3,
    bothFalse: false,
    possible: true,
    a: _c(Quant.all, 0, 1, const [_poet, _dreamer]),
    b: _c(Quant.someNot, 1, 0, const [_poet, _dreamer]),
    explanation: const Tr(
      'Оба могут быть истинны: все поэты — мечтатели, а среди мечтателей есть и не поэты. Утверждения о разных понятиях не противоречат друг другу.',
      'Both can be true: all poets are dreamers, and some dreamers are not poets. Statements about different subjects do not contradict each other.',
      'İkisi de doğru olabilir: bütün şairler hayalperesttir ve bazı hayalperestler şair değildir. Farklı özneler hakkındaki önermeler birbiriyle çelişmez.',
    ),
  ),
];

// ── Закон исключённого третьего ────────────────────────────────────────────

final _excludedMiddle = <Question>[
  PairQuestion(
    id: 'em-all-somenot',
    difficulty: 1,
    bothFalse: true,
    possible: false,
    a: _c(Quant.all, 0, 1, const [_student, _honours]),
    b: _c(Quant.someNot, 0, 1, const [_student, _honours]),
    explanation: const Tr(
      'Это противоречащие утверждения: если неверно, что все студенты — отличники, значит, некоторые — не отличники. Третьего не дано — одно из двух истинно.',
      'These contradict each other: if it is false that all students are honours students, then some are not. There is no third option — one of them is true.',
      'Bunlar birbiriyle çelişir: bütün öğrencilerin başarılı olduğu yanlışsa bazıları başarılı değildir. Üçüncü bir seçenek yok — biri doğrudur.',
    ),
  ),
  const PairQuestion(
    id: 'em-even',
    difficulty: 1,
    bothFalse: true,
    possible: false,
    a: PropSentence(
      V('even'),
      Tr('Число 7 — чётное.', 'The number 7 is even.', '7 sayısı çifttir.'),
    ),
    b: PropSentence(
      Not(V('even')),
      Tr('Число 7 — нечётное.', 'The number 7 is odd.', '7 sayısı tektir.'),
    ),
    explanation: Tr(
      'Целое число либо чётное, либо нечётное — третьего не дано. Значит, одно из утверждений истинно (здесь — второе).',
      'A whole number is either even or odd — there is no third option. So one of the statements is true (here, the second).',
      'Bir tam sayı ya çifttir ya tektir — üçüncü bir seçenek yok. Demek ki önermelerden biri doğrudur (burada ikincisi).',
    ),
  ),
  PairQuestion(
    id: 'em-all-no',
    difficulty: 2,
    bothFalse: true,
    possible: true,
    a: _c(Quant.all, 0, 1, const [_student, _honours]),
    b: _c(Quant.no, 0, 1, const [_student, _honours]),
    explanation: const Tr(
      'Могут: если одни студенты — отличники, а другие — нет, ложны оба. «Все» и «ни один» — противоположности, но не противоречие: закон исключённого третьего к ним не относится.',
      'Yes: if some students are honours students and others are not, both are false. “All” and “none” are contraries, not contradictories — the law of excluded middle does not apply to them.',
      'Evet: bazı öğrenciler başarılıysa, bazıları değilse ikisi de yanlıştır. “Bütün” ve “hiçbiri” karşıttır, çelişik değil — üçüncü hâlin imkânsızlığı ilkesi onlara uygulanmaz.',
    ),
  ),
  PairQuestion(
    id: 'em-some-somenot',
    difficulty: 2,
    bothFalse: true,
    possible: false,
    a: _c(Quant.some, 0, 1, const [_cat, _vegetarian]),
    b: _c(Quant.someNot, 0, 1, const [_cat, _vegetarian]),
    explanation: const Tr(
      'Не могут: коты существуют, и каждый либо вегетарианец, либо нет. Значит, хотя бы одно из утверждений истинно.',
      'No: cats exist, and each cat either is a vegetarian or is not. So at least one of the statements is true.',
      'Hayır: kediler var ve her kedi ya vejetaryendir ya değildir. Demek ki önermelerden en az biri doğrudur.',
    ),
  ),
  const PairQuestion(
    id: 'em-match',
    difficulty: 3,
    bothFalse: true,
    possible: false,
    a: PropSentence(
      Imp(V('rain'), V('cancel')),
      Tr(
        'Если пойдёт дождь, матч отменят.',
        'If it rains, the match will be called off.',
        'Yağmur yağarsa maç iptal edilecek.',
      ),
    ),
    b: PropSentence(
      And(V('rain'), Not(V('cancel'))),
      Tr(
        'Дождь пошёл, а матч не отменили.',
        'It rained, and the match was not called off.',
        'Yağmur yağdı ve maç iptal edilmedi.',
      ),
    ),
    explanation: Tr(
      'Второе утверждение — точное отрицание первого. Из утверждения и его отрицания одно всегда истинно, поэтому оба ложными быть не могут.',
      'The second statement is the exact negation of the first. Of a statement and its negation one is always true, so they cannot both be false.',
      'İkinci önerme birincinin tam değillemesi. Bir önerme ile değillemesinden biri her zaman doğrudur, bu yüzden ikisi birlikte yanlış olamaz.',
    ),
  ),
  NegationQuestion(
    id: 'neg-all',
    difficulty: 1,
    statement: _c(Quant.all, 0, 1, const [_student, _honours]),
    choices: [
      _c(Quant.no, 0, 1, const [_student, _honours]),
      _c(Quant.someNot, 0, 1, const [_student, _honours]),
      _c(Quant.some, 0, 1, const [_student, _honours]),
      _c(Quant.all, 1, 0, const [_student, _honours]),
    ],
    explanation: const Tr(
      'Чтобы «все студенты — отличники» было ложно, достаточно одного студента-неотличника: «некоторые студенты — не отличники». «Ни один» — слишком сильное утверждение.',
      'For “all students are honours students” to be false, one student who is not suffices: “some students are not”. “None” claims far too much.',
      '“Bütün öğrenciler başarılıdır” önermesinin yanlış olması için başarılı olmayan tek bir öğrenci yeter: “bazı öğrenciler başarılı değildir”. “Hiçbiri” çok fazlasını iddia eder.',
    ),
  ),
  NegationQuestion(
    id: 'neg-some',
    difficulty: 2,
    statement: _c(Quant.some, 0, 1, const [_cat, _vegetarian]),
    choices: [
      _c(Quant.someNot, 0, 1, const [_cat, _vegetarian]),
      _c(Quant.some, 1, 0, const [_cat, _vegetarian]),
      _c(Quant.no, 0, 1, const [_cat, _vegetarian]),
      _c(Quant.all, 0, 1, const [_cat, _vegetarian]),
    ],
    explanation: const Tr(
      '«Некоторые коты — вегетарианцы» ложно, только если таких котов нет вовсе: «ни один кот не вегетарианец».',
      '“Some cats are vegetarians” is false only if there are no such cats at all: “no cat is a vegetarian”.',
      '“Bazı kediler vejetaryendir” ancak hiç böyle kedi yoksa yanlıştır: “hiçbir kedi vejetaryen değildir”.',
    ),
  ),
  const NegationQuestion(
    id: 'neg-and',
    difficulty: 2,
    statement: PropSentence(
      And(V('rain'), V('wind')),
      Tr(
        'Идёт дождь, и дует ветер.',
        'It is raining and the wind is blowing.',
        'Yağmur yağıyor ve rüzgâr esiyor.',
      ),
    ),
    choices: [
      PropSentence(
        And(Not(V('rain')), Not(V('wind'))),
        Tr(
          'Дождя нет, и ветра нет.',
          'There is no rain and no wind.',
          'Ne yağmur var ne rüzgâr.',
        ),
      ),
      PropSentence(
        Or(Not(V('rain')), Not(V('wind'))),
        Tr(
          'Дождя нет или ветра нет.',
          'Either there is no rain or there is no wind.',
          'Yağmur yok ya da rüzgâr yok.',
        ),
      ),
      PropSentence(
        And(V('rain'), Not(V('wind'))),
        Tr(
          'Дождь идёт, а ветра нет.',
          'It is raining but there is no wind.',
          'Yağmur yağıyor ama rüzgâr yok.',
        ),
      ),
      PropSentence(
        Not(V('wind')),
        Tr('Ветра нет.', 'There is no wind.', 'Rüzgâr yok.'),
      ),
    ],
    explanation: Tr(
      '«A и B» ложно, когда не выполнено хотя бы одно: «не A или не B». Остальные варианты описывают лишь отдельные случаи.',
      '“A and B” is false when at least one fails: “not A or not B”. The other options describe only particular cases.',
      '“A ve B”, en az biri gerçekleşmediğinde yanlıştır: “A değil ya da B değil”. Diğer seçenekler yalnızca özel durumları anlatıyor.',
    ),
  ),
  const NegationQuestion(
    id: 'neg-or',
    difficulty: 2,
    statement: PropSentence(
      Or(V('a'), V('b')),
      Tr(
        'Придёт Аня или Боря.',
        'Anna or Boris will come.',
        'Ayşe ya da Burak gelecek.',
      ),
    ),
    choices: [
      PropSentence(
        Or(Not(V('a')), Not(V('b'))),
        Tr(
          'Аня не придёт или Боря не придёт.',
          'Anna will not come or Boris will not come.',
          'Ayşe gelmeyecek ya da Burak gelmeyecek.',
        ),
      ),
      PropSentence(
        Or(And(V('a'), Not(V('b'))), And(Not(V('a')), V('b'))),
        Tr(
          'Придёт кто-то один из них.',
          'Exactly one of them will come.',
          'İkisinden tam olarak biri gelecek.',
        ),
      ),
      PropSentence(
        And(Not(V('a')), Not(V('b'))),
        Tr(
          'Не придёт ни Аня, ни Боря.',
          'Neither Anna nor Boris will come.',
          'Ne Ayşe ne de Burak gelecek.',
        ),
      ),
      PropSentence(
        And(V('a'), V('b')),
        Tr('Придут оба.', 'Both will come.', 'İkisi de gelecek.'),
      ),
    ],
    explanation: Tr(
      '«A или B» ложно, только когда ложны оба: «ни A, ни B».',
      '“A or B” is false only when both are false: “neither A nor B”.',
      '“A ya da B” ancak ikisi de yanlış olduğunda yanlıştır: “ne A ne B”.',
    ),
  ),
  const NegationQuestion(
    id: 'neg-if',
    difficulty: 3,
    statement: PropSentence(
      Imp(V('exam'), V('grant')),
      Tr(
        'Если сдашь сессию на отлично, получишь повышенную стипендию.',
        'If you pass every exam with top marks, you will get a higher grant.',
        'Bütün sınavları pekiyiyle geçersen daha yüksek burs alırsın.',
      ),
    ),
    choices: [
      PropSentence(
        Imp(Not(V('exam')), Not(V('grant'))),
        Tr(
          'Если не сдашь на отлично, не получишь повышенную стипендию.',
          'If you do not get top marks, you will not get a higher grant.',
          'Pekiyi alamazsan daha yüksek burs alamazsın.',
        ),
      ),
      PropSentence(
        And(V('exam'), Not(V('grant'))),
        Tr(
          'Сдашь на отлично, но повышенную стипендию не получишь.',
          'You will get top marks but no higher grant.',
          'Pekiyi alırsın ama daha yüksek burs almazsın.',
        ),
      ),
      PropSentence(
        And(Not(V('exam')), V('grant')),
        Tr(
          'Получишь повышенную стипендию, не сдав на отлично.',
          'You will get a higher grant without top marks.',
          'Pekiyi almadan daha yüksek burs alırsın.',
        ),
      ),
      PropSentence(
        Not(V('exam')),
        Tr(
          'Не сдашь на отлично.',
          'You will not get top marks.',
          'Pekiyi almayacaksın.',
        ),
      ),
    ],
    explanation: Tr(
      'Обещание «если A, то B» нарушено только в одном случае: A случилось, а B — нет. Остальные варианты обещанию не противоречат.',
      'The promise “if A then B” is broken in one case only: A happened and B did not. The other options do not contradict the promise.',
      '“A ise B” sözü yalnızca bir durumda bozulur: A oldu, B olmadı. Diğer seçenekler sözle çelişmiyor.',
    ),
  ),
  NegationQuestion(
    id: 'neg-no',
    difficulty: 3,
    statement: _c(Quant.no, 0, 1, const [_poet, _dreamer]),
    choices: [
      _c(Quant.all, 0, 1, const [_poet, _dreamer]),
      _c(Quant.no, 1, 0, const [_poet, _dreamer]),
      _c(Quant.some, 0, 1, const [_poet, _dreamer]),
      _c(Quant.someNot, 0, 1, const [_poet, _dreamer]),
    ],
    explanation: const Tr(
      '«Ни один поэт не мечтатель» опровергает один поэт-мечтатель: «некоторые поэты — мечтатели». «Ни один мечтатель не поэт» — то же самое, что исходное утверждение.',
      '“No poet is a dreamer” is refuted by one dreaming poet: “some poets are dreamers”. “No dreamer is a poet” says the same as the original.',
      '“Hiçbir şair hayalperest değildir” önermesini hayalperest tek bir şair çürütür: “bazı şairler hayalperesttir”. “Hiçbir hayalperest şair değildir” ise asıl önermeyle aynı şeyi söylüyor.',
    ),
  ),
];

// ── Закон достаточного основания: следует ли вывод ─────────────────────────

const _rain = V('rain');
const _wet = V('wet');

final _sufficientReason = <Question>[
  const InferenceQuestion(
    id: 'sr-ponens',
    difficulty: 1,
    given: [
      PropSentence(
        Imp(_rain, _wet),
        Tr(
          'Если идёт дождь, асфальт мокрый.',
          'If it rains, the pavement is wet.',
          'Yağmur yağarsa kaldırım ıslak olur.',
        ),
      ),
      PropSentence(
        _rain,
        Tr('Идёт дождь.', 'It is raining.', 'Yağmur yağıyor.'),
      ),
    ],
    conclusion: PropSentence(
      _wet,
      Tr('Асфальт мокрый.', 'The pavement is wet.', 'Kaldırım ıslak.'),
    ),
    verdict: Verdict.yes,
    explanation: Tr(
      'Условие выполнено — значит, выполнено и следствие. Это правильная форма вывода (modus ponens).',
      'The condition holds, so the consequence holds. This is a valid form of inference (modus ponens).',
      'Koşul gerçekleşti, demek ki sonuç da gerçekleşir. Bu geçerli bir çıkarım biçimidir (modus ponens).',
    ),
  ),
  const InferenceQuestion(
    id: 'sr-keys',
    difficulty: 1,
    given: [
      PropSentence(
        Or(V('bag'), V('coat')),
        Tr(
          'Ключи в сумке или в куртке.',
          'The keys are in the bag or in the coat.',
          'Anahtarlar çantada ya da montta.',
        ),
      ),
      PropSentence(
        Not(V('bag')),
        Tr(
          'В сумке ключей нет.',
          'The keys are not in the bag.',
          'Anahtarlar çantada değil.',
        ),
      ),
    ],
    conclusion: PropSentence(
      V('coat'),
      Tr('Ключи в куртке.', 'The keys are in the coat.', 'Anahtarlar montta.'),
    ),
    verdict: Verdict.yes,
    explanation: Tr(
      'Из двух вариантов один отпал — остаётся второй. Основание для вывода достаточное.',
      'Of two options one is ruled out — the other remains. The grounds are sufficient.',
      'İki seçenekten biri elendi — geriye diğeri kalıyor. Gerekçe yeterli.',
    ),
  ),
  const InferenceQuestion(
    id: 'sr-light',
    difficulty: 1,
    given: [
      PropSentence(
        Imp(V('on'), V('light')),
        Tr(
          'Если включить лампу, в комнате станет светло.',
          'If the lamp is switched on, the room gets light.',
          'Lamba açıksa oda aydınlık olur.',
        ),
      ),
      PropSentence(
        V('on'),
        Tr('Лампу включили.', 'The lamp was switched on.', 'Lamba açıldı.'),
      ),
    ],
    conclusion: PropSentence(
      Not(V('light')),
      Tr('В комнате темно.', 'The room is dark.', 'Oda karanlık.'),
    ),
    verdict: Verdict.no,
    explanation: Tr(
      'Из посылок следует обратное: в комнате светло. Значит, утверждение «в комнате темно» ложно.',
      'The premises imply the opposite: the room is light. So “the room is dark” is false.',
      'Öncüller tersini gerektiriyor: oda aydınlık. O hâlde “oda karanlık” yanlıştır.',
    ),
  ),
  const InferenceQuestion(
    id: 'sr-tollens',
    difficulty: 2,
    given: [
      PropSentence(
        Imp(_rain, _wet),
        Tr(
          'Если идёт дождь, асфальт мокрый.',
          'If it rains, the pavement is wet.',
          'Yağmur yağarsa kaldırım ıslak olur.',
        ),
      ),
      PropSentence(
        Not(_wet),
        Tr('Асфальт сухой.', 'The pavement is dry.', 'Kaldırım kuru.'),
      ),
    ],
    conclusion: PropSentence(
      Not(_rain),
      Tr('Дождя нет.', 'It is not raining.', 'Yağmur yağmıyor.'),
    ),
    verdict: Verdict.yes,
    explanation: Tr(
      'Если бы шёл дождь, асфальт был бы мокрым. Он сухой — значит, дождя нет (modus tollens).',
      'If it were raining, the pavement would be wet. It is dry — so it is not raining (modus tollens).',
      'Yağmur yağsaydı kaldırım ıslak olurdu. Kuru — demek ki yağmur yağmıyor (modus tollens).',
    ),
  ),
  const InferenceQuestion(
    id: 'sr-affirm',
    difficulty: 2,
    given: [
      PropSentence(
        Imp(_rain, _wet),
        Tr(
          'Если идёт дождь, асфальт мокрый.',
          'If it rains, the pavement is wet.',
          'Yağmur yağarsa kaldırım ıslak olur.',
        ),
      ),
      PropSentence(
        _wet,
        Tr('Асфальт мокрый.', 'The pavement is wet.', 'Kaldırım ıslak.'),
      ),
    ],
    conclusion: PropSentence(
      _rain,
      Tr('Идёт дождь.', 'It is raining.', 'Yağmur yağıyor.'),
    ),
    verdict: Verdict.cannotTell,
    explanation: Tr(
      'Асфальт мог намокнуть и по другой причине — например, его полили. Следствие не даёт достаточного основания для причины.',
      'The pavement may be wet for another reason — someone may have hosed it. The consequence is no sufficient ground for the cause.',
      'Kaldırım başka bir nedenle ıslak olabilir — biri hortumla sulamış olabilir. Sonuç, sebep için yeterli gerekçe değildir.',
    ),
  ),
  const InferenceQuestion(
    id: 'sr-deny',
    difficulty: 2,
    given: [
      PropSentence(
        Imp(V('alarm'), V('time')),
        Tr(
          'Если Аня поставит будильник, она проснётся вовремя.',
          'If Anna sets an alarm, she will wake up on time.',
          'Ayşe alarm kurarsa zamanında uyanır.',
        ),
      ),
      PropSentence(
        Not(V('alarm')),
        Tr(
          'Аня не поставила будильник.',
          'Anna did not set an alarm.',
          'Ayşe alarm kurmadı.',
        ),
      ),
    ],
    conclusion: PropSentence(
      Not(V('time')),
      Tr(
        'Аня проснётся не вовремя.',
        'Anna will not wake up on time.',
        'Ayşe zamanında uyanmayacak.',
      ),
    ),
    verdict: Verdict.cannotTell,
    explanation: Tr(
      'Без будильника Аня всё равно может проснуться вовремя. Посылки об этом случае ничего не говорят.',
      'Without an alarm Anna may still wake up on time. The premises say nothing about that case.',
      'Alarm olmadan da Ayşe zamanında uyanabilir. Öncüller bu durum hakkında bir şey söylemiyor.',
    ),
  ),
  const InferenceQuestion(
    id: 'sr-chain-back',
    difficulty: 3,
    given: [
      PropSentence(
        Imp(V('learn'), V('pass')),
        Tr(
          'Если Боря выучит билеты, он сдаст экзамен.',
          'If Boris learns the material, he will pass the exam.',
          'Burak konuyu öğrenirse sınavı geçer.',
        ),
      ),
      PropSentence(
        Imp(V('pass'), V('sea')),
        Tr(
          'Если Боря сдаст экзамен, он поедет на море.',
          'If Boris passes the exam, he will go to the seaside.',
          'Burak sınavı geçerse denize gider.',
        ),
      ),
      PropSentence(
        Not(V('sea')),
        Tr(
          'Боря не поехал на море.',
          'Boris did not go to the seaside.',
          'Burak denize gitmedi.',
        ),
      ),
    ],
    conclusion: PropSentence(
      Not(V('learn')),
      Tr(
        'Боря не выучил билеты.',
        'Boris did not learn the material.',
        'Burak konuyu öğrenmedi.',
      ),
    ),
    verdict: Verdict.yes,
    explanation: Tr(
      'Выучил бы — сдал бы, сдал бы — поехал бы. Не поехал — значит, не сдал, а значит, и не выучил.',
      'Had he learned, he would have passed; had he passed, he would have gone. He did not go — so he did not pass, and so he did not learn.',
      'Öğrenseydi geçerdi; geçseydi giderdi. Gitmedi — demek ki geçmedi, demek ki öğrenmedi.',
    ),
  ),
  InferenceQuestion(
    id: 'sr-syl-chain',
    difficulty: 1,
    given: [
      _c(Quant.all, 0, 1, const [_blorg, _fewn, _zipp]),
      _c(Quant.all, 1, 2, const [_blorg, _fewn, _zipp]),
    ],
    conclusion: _c(Quant.all, 0, 2, const [_blorg, _fewn, _zipp]),
    verdict: Verdict.yes,
    explanation: const Tr(
      'Блорги входят в фьюнов, а фьюны — в зиппов. Значит, и все блорги — зиппы.',
      'Blorgs are inside fewns, and fewns are inside zipps. So all blorgs are zipps.',
      'Blorglar fyunların içinde, fyunlar da ziplerin içinde. O hâlde bütün blorglar ziptir.',
    ),
  ),
  InferenceQuestion(
    id: 'sr-syl-converse',
    difficulty: 1,
    given: [
      _c(Quant.all, 0, 1, const [_trolk, _murk]),
    ],
    conclusion: _c(Quant.all, 1, 0, const [_trolk, _murk]),
    verdict: Verdict.cannotTell,
    explanation: const Tr(
      '«Все тролки — мурки» не значит, что все мурки — тролки: мурков может быть больше.',
      '“All trolks are murks” does not mean all murks are trolks: there may be more murks.',
      '“Bütün trolklar murktur”, bütün murkların trolk olduğu anlamına gelmez: murklar daha fazla olabilir.',
    ),
  ),
  InferenceQuestion(
    id: 'sr-syl-some-all',
    difficulty: 2,
    given: [
      _c(Quant.some, 0, 1, const [_glim, _blorg, _fewn]),
      _c(Quant.all, 1, 2, const [_glim, _blorg, _fewn]),
    ],
    conclusion: _c(Quant.some, 0, 2, const [_glim, _blorg, _fewn]),
    verdict: Verdict.yes,
    explanation: const Tr(
      'Возьмём глима, который блорг. Все блорги — фьюны, значит, он и фьюн. Такой глим есть.',
      'Take a glim that is a blorg. All blorgs are fewns, so it is a fewn too. Such a glim exists.',
      'Blorg olan bir glim al. Bütün blorglar fyundur, demek ki o da bir fyundur. Böyle bir glim var.',
    ),
  ),
  InferenceQuestion(
    id: 'sr-syl-some-middle',
    difficulty: 2,
    given: [
      _c(Quant.all, 0, 1, const [_fewn, _trolk, _murk]),
      _c(Quant.some, 1, 2, const [_fewn, _trolk, _murk]),
    ],
    conclusion: _c(Quant.some, 0, 2, const [_fewn, _trolk, _murk]),
    verdict: Verdict.cannotTell,
    explanation: const Tr(
      'Мурки могут оказаться среди тех тролков, что не фьюны. А могут и совпасть с фьюнами. Наверняка не сказать.',
      'The murks may be among the trolks that are not fewns — or they may overlap with the fewns. You cannot tell for sure.',
      'Murklar, fyun olmayan trolkların arasında olabilir — ya da fyunlarla kesişebilir. Kesin bir şey söylenemez.',
    ),
  ),
  InferenceQuestion(
    id: 'sr-syl-false',
    difficulty: 2,
    given: [
      _c(Quant.all, 0, 1, const [_murk, _zipp, _trolk]),
      _c(Quant.all, 1, 2, const [_murk, _zipp, _trolk]),
    ],
    conclusion: _c(Quant.someNot, 0, 2, const [_murk, _zipp, _trolk]),
    verdict: Verdict.no,
    explanation: const Tr(
      'Все мурки — зиппы, все зиппы — тролки, значит, все мурки — тролки. Мурка, который не тролк, быть не может.',
      'All murks are zipps and all zipps are trolks, so all murks are trolks. A murk that is not a trolk cannot exist.',
      'Bütün murklar ziptir ve bütün zipler trolktur, demek ki bütün murklar trolktur. Trolk olmayan bir murk olamaz.',
    ),
  ),
  InferenceQuestion(
    id: 'sr-syl-some-not',
    difficulty: 3,
    given: [
      _c(Quant.all, 0, 1, const [_blorg, _glim, _zipp]),
      _c(Quant.someNot, 2, 1, const [_blorg, _glim, _zipp]),
    ],
    conclusion: _c(Quant.someNot, 2, 0, const [_blorg, _glim, _zipp]),
    verdict: Verdict.yes,
    explanation: const Tr(
      'Есть зипп, который не глим. Все блорги — глимы, значит, этот зипп и не блорг.',
      'There is a zipp that is not a glim. All blorgs are glims, so that zipp is not a blorg either.',
      'Glim olmayan bir zip var. Bütün blorglar glimdir, demek ki o zip blorg da değildir.',
    ),
  ),
  InferenceQuestion(
    id: 'sr-syl-no-some',
    difficulty: 3,
    given: [
      _c(Quant.no, 0, 1, const [_trolk, _fewn, _murk]),
      _c(Quant.some, 1, 2, const [_trolk, _fewn, _murk]),
    ],
    conclusion: _c(Quant.someNot, 2, 0, const [_trolk, _fewn, _murk]),
    verdict: Verdict.yes,
    explanation: const Tr(
      'Есть мурк, который фьюн. Ни один тролк не фьюн, значит, этот мурк точно не тролк.',
      'There is a murk that is a fewn. No trolk is a fewn, so that murk is not a trolk.',
      'Fyun olan bir murk var. Hiçbir trolk fyun değildir, demek ki o murk trolk değildir.',
    ),
  ),
];

// ── Правила силлогизма ─────────────────────────────────────────────────────
//
// Понятия: 0 — меньший термин (субъект вывода), 1 — средний, 2 — больший
// (предикат вывода); 3 — средний во втором смысле (учетверение терминов).

Tr _t(String ru, String en, String tr) => Tr(ru, en, tr);

final _syllogisms = <Question>[
  SyllogismRuleQuestion(
    id: 'sy-socrates',
    difficulty: 1,
    terms: 3,
    choices: const [3, 0, 2, 4],
    lines: [
      _t(
        'Все люди смертны.',
        'All humans are mortal.',
        'Bütün insanlar ölümlüdür.',
      ),
      _t('Сократ — человек.', 'Socrates is a human.', 'Sokrates bir insandır.'),
      _t(
        'Значит, Сократ смертен.',
        'So Socrates is mortal.',
        'O hâlde Sokrates ölümlüdür.',
      ),
    ],
    major: const Stmt(Quant.all, 1, 2),
    minor: const Stmt(Quant.all, 0, 1),
    conclusion: const Stmt(Quant.all, 0, 2),
    explanation: _t(
      'Классический пример Аристотеля. Общее слово — «люди»; первая фраза говорит обо всех людях, поэтому Сократ точно попадает к смертным. Все семь правил соблюдены — вывод верен.',
      'Aristotle’s classic example. The shared word is “humans”; the first line speaks of all humans, so Socrates surely lands among the mortals. All seven rules hold — the conclusion is valid.',
      'Aristoteles’in klasik örneği. Ortak kelime “insanlar”; ilk cümle bütün insanlardan söz ediyor, bu yüzden Sokrates kesinlikle ölümlüler arasına giriyor. Yedi kuralın hepsine uyuluyor — sonuç geçerli.',
    ),
  ),
  SyllogismRuleQuestion(
    id: 'sy-sharks',
    difficulty: 1,
    terms: 3,
    choices: const [4, 2, 0, 5],
    lines: [
      _t(
        'Ни одна рыба не дышит лёгкими.',
        'No fish breathes with lungs.',
        'Hiçbir balık akciğerle solumaz.',
      ),
      _t(
        'Все акулы — рыбы.',
        'All sharks are fish.',
        'Bütün köpekbalıkları balıktır.',
      ),
      _t(
        'Значит, ни одна акула не дышит лёгкими.',
        'So no shark breathes with lungs.',
        'O hâlde hiçbir köpekbalığı akciğerle solumaz.',
      ),
    ],
    major: const Stmt(Quant.no, 1, 2),
    minor: const Stmt(Quant.all, 0, 1),
    conclusion: const Stmt(Quant.no, 0, 2),
    explanation: _t(
      'Первая фраза с «не» — и вывод с «не», так и должно быть (правило 5). Общее слово «рыбы» взято целиком: «ни одна рыба» — это про всех рыб. Акулы — рыбы, значит, лёгкими не дышат. Вывод верен.',
      'The first line is negative and so is the conclusion — as it should be (rule 5). The shared word “fish” is taken as a whole: “no fish” is about all fish. Sharks are fish, so they don’t breathe with lungs. The conclusion is valid.',
      'İlk cümle olumsuz, sonuç da olumsuz — olması gerektiği gibi (5. kural). Ortak kelime “balık” bütünüyle alınmış: “hiçbir balık” bütün balıklardan söz ediyor. Köpekbalıkları balıktır, yani akciğerle solumazlar. Sonuç geçerli.',
    ),
  ),
  SyllogismRuleQuestion(
    id: 'sy-mammals',
    difficulty: 1,
    terms: 3,
    choices: const [2, 4, 7, 0],
    lines: [
      _t(
        'Все кошки — млекопитающие.',
        'All cats are mammals.',
        'Bütün kediler memelidir.',
      ),
      _t(
        'Все собаки — млекопитающие.',
        'All dogs are mammals.',
        'Bütün köpekler memelidir.',
      ),
      _t(
        'Значит, все собаки — кошки.',
        'So all dogs are cats.',
        'O hâlde bütün köpekler kedidir.',
      ),
    ],
    major: const Stmt(Quant.all, 2, 1),
    minor: const Stmt(Quant.all, 0, 1),
    conclusion: const Stmt(Quant.all, 0, 2),
    explanation: _t(
      'Общее слово — «млекопитающие». Но обе фразы говорят лишь, что кошки и собаки — среди млекопитающих, а не что они и есть все млекопитающие. Кошки и собаки могут быть разными частями этой большой группы — связи между ними нет (правило 2).',
      'The shared word is “mammals”. But both lines only say that cats and dogs are among the mammals, not that they are all of them. Cats and dogs can be different parts of that big group — there is no link between them (rule 2).',
      'Ortak kelime “memeliler”. Ama iki cümle de yalnızca kedilerin ve köpeklerin memeliler arasında olduğunu söylüyor, bütün memeliler olduklarını değil. Kediler ve köpekler bu büyük grubun farklı parçaları olabilir — aralarında bağ yok (2. kural).',
    ),
  ),
  SyllogismRuleQuestion(
    id: 'sy-whales-lungs',
    difficulty: 1,
    terms: 3,
    choices: const [0, 4, 6, 2],
    lines: [
      _t(
        'Ни одна рыба не дышит лёгкими.',
        'No fish breathes with lungs.',
        'Hiçbir balık akciğerle solumaz.',
      ),
      _t(
        'Ни один кит не рыба.',
        'No whale is a fish.',
        'Hiçbir balina balık değildir.',
      ),
      _t(
        'Значит, ни один кит не дышит лёгкими.',
        'So no whale breathes with lungs.',
        'O hâlde hiçbir balina akciğerle solumaz.',
      ),
    ],
    major: const Stmt(Quant.no, 1, 2),
    minor: const Stmt(Quant.no, 0, 1),
    conclusion: const Stmt(Quant.no, 0, 2),
    explanation: _t(
      'Обе первые фразы с «не»: рыбы не дышат лёгкими, киты — не рыбы. Из двух «нет» ничего не следует (правило 4). И правда: киты дышат лёгкими.',
      'Both first lines are negative: fish don’t breathe with lungs, whales aren’t fish. Two “no”s lead nowhere (rule 4). And indeed, whales do breathe with lungs.',
      'İlk iki cümle de olumsuz: balıklar akciğerle solumaz, balinalar balık değildir. İki “hayır”dan sonuç çıkmaz (4. kural). Gerçekten de balinalar akciğerle solur.',
    ),
  ),
  SyllogismRuleQuestion(
    id: 'sy-bees',
    difficulty: 2,
    terms: 3,
    choices: const [7, 6, 0, 3],
    lines: [
      _t(
        'Все пчёлы делают мёд.',
        'All bees make honey.',
        'Bütün arılar bal yapar.',
      ),
      _t(
        'Некоторые насекомые — пчёлы.',
        'Some insects are bees.',
        'Bazı böcekler arıdır.',
      ),
      _t(
        'Значит, некоторые насекомые делают мёд.',
        'So some insects make honey.',
        'O hâlde bazı böcekler bal yapar.',
      ),
    ],
    major: const Stmt(Quant.all, 1, 2),
    minor: const Stmt(Quant.some, 0, 1),
    conclusion: const Stmt(Quant.some, 0, 2),
    explanation: _t(
      'Вторая фраза — про «некоторых» насекомых, и вывод тоже про «некоторых» — так и надо (правило 7). Общее слово «пчёлы» взято целиком: «все пчёлы». Вывод верен.',
      'The second line is about “some” insects, and so is the conclusion — just right (rule 7). The shared word “bees” is taken as a whole: “all bees”. The conclusion is valid.',
      'İkinci cümle “bazı” böceklerden söz ediyor, sonuç da öyle — tam olması gerektiği gibi (7. kural). Ortak kelime “arılar” bütünüyle alınmış: “bütün arılar”. Sonuç geçerli.',
    ),
  ),
  SyllogismRuleQuestion(
    id: 'sy-rabbits',
    difficulty: 2,
    terms: 3,
    choices: const [2, 5, 4, 0],
    lines: [
      _t(
        'Ни один хищник не питается только травой.',
        'No predator lives on grass alone.',
        'Hiçbir yırtıcı yalnızca otla beslenmez.',
      ),
      _t(
        'Все кролики питаются только травой.',
        'All rabbits live on grass alone.',
        'Bütün tavşanlar yalnızca otla beslenir.',
      ),
      _t(
        'Значит, все кролики — хищники.',
        'So all rabbits are predators.',
        'O hâlde bütün tavşanlar yırtıcıdır.',
      ),
    ],
    major: const Stmt(Quant.no, 2, 1),
    minor: const Stmt(Quant.all, 0, 1),
    conclusion: const Stmt(Quant.all, 0, 2),
    explanation: _t(
      'Первая фраза с «не», а вывод — без «не». Так нельзя (правило 5). Из этих фраз следует обратное: ни один кролик не хищник.',
      'The first line is negative, but the conclusion isn’t. That is not allowed (rule 5). These lines lead to the opposite: no rabbit is a predator.',
      'İlk cümle olumsuz ama sonuç olumlu. Bu olmaz (5. kural). Bu cümlelerden tersi çıkar: hiçbir tavşan yırtıcı değildir.',
    ),
  ),
  SyllogismRuleQuestion(
    id: 'sy-students',
    difficulty: 2,
    terms: 3,
    choices: const [4, 6, 5, 0],
    lines: [
      _t(
        'Некоторые студенты — спортсмены.',
        'Some students are athletes.',
        'Bazı öğrenciler sporcudur.',
      ),
      _t(
        'Некоторые спортсмены — отличники.',
        'Some athletes are honours students.',
        'Bazı sporcular başarılı öğrencidir.',
      ),
      _t(
        'Значит, некоторые студенты — отличники.',
        'So some students are honours students.',
        'O hâlde bazı öğrenciler başarılı öğrencidir.',
      ),
    ],
    major: const Stmt(Quant.some, 1, 2),
    minor: const Stmt(Quant.some, 0, 1),
    conclusion: const Stmt(Quant.some, 0, 2),
    explanation: _t(
      'Обе первые фразы — только про «некоторых»: из них вывода не будет (правило 6). Спортсмены-студенты и спортсмены-отличники могут оказаться совсем разными людьми.',
      'Both first lines speak only of “some”: nothing follows from them (rule 6). The athletes who are students and the athletes who are top students can be completely different people.',
      'İlk iki cümle de yalnızca “bazıları”ndan söz ediyor: bunlardan sonuç çıkmaz (6. kural). Öğrenci olan sporcularla başarılı öğrenci olan sporcular bambaşka kişiler olabilir.',
    ),
  ),
  SyllogismRuleQuestion(
    id: 'sy-poets',
    difficulty: 2,
    terms: 3,
    choices: const [0, 7, 2, 4],
    lines: [
      _t(
        'Все поэты — мечтатели.',
        'All poets are dreamers.',
        'Bütün şairler hayalperesttir.',
      ),
      _t(
        'Некоторые мечтатели — лентяи.',
        'Some dreamers are idlers.',
        'Bazı hayalperestler tembeldir.',
      ),
      _t(
        'Значит, некоторые поэты — лентяи.',
        'So some poets are idlers.',
        'O hâlde bazı şairler tembeldir.',
      ),
    ],
    major: const Stmt(Quant.some, 1, 2),
    minor: const Stmt(Quant.all, 0, 1),
    conclusion: const Stmt(Quant.some, 0, 2),
    explanation: _t(
      'Общее слово — «мечтатели», но оно нигде не значит «все мечтатели»: поэты лишь среди мечтателей, а лентяи — среди «некоторых» из них (правило 2). Лентяи могут оказаться мечтателями, которые вовсе не поэты.',
      'The shared word is “dreamers”, but it never means “all dreamers”: poets are just among the dreamers, and the lazy ones are among “some” of them (rule 2). The lazy ones may be dreamers who are not poets at all.',
      'Ortak kelime “hayalperestler”, ama hiçbir yerde “bütün hayalperestler” demek değil: şairler yalnızca hayalperestler arasında, tembeller de onların “bazıları” arasında (2. kural). Tembeller, hiç şair olmayan hayalperestler olabilir.',
    ),
  ),
  SyllogismRuleQuestion(
    id: 'sy-birds',
    difficulty: 2,
    terms: 3,
    choices: const [6, 7, 2, 0],
    lines: [
      _t(
        'Все птицы откладывают яйца.',
        'All birds lay eggs.',
        'Bütün kuşlar yumurtlar.',
      ),
      _t(
        'Некоторые животные — птицы.',
        'Some animals are birds.',
        'Bazı hayvanlar kuştur.',
      ),
      _t(
        'Значит, все животные откладывают яйца.',
        'So all animals lay eggs.',
        'O hâlde bütün hayvanlar yumurtlar.',
      ),
    ],
    major: const Stmt(Quant.all, 1, 2),
    minor: const Stmt(Quant.some, 0, 1),
    conclusion: const Stmt(Quant.all, 0, 2),
    explanation: _t(
      'Вторая фраза — про «некоторых» животных, а вывод — сразу про всех. Если в начале «некоторые», то и вывод может сказать только «некоторые» (правило 7): «некоторые животные откладывают яйца».',
      'The second line is about “some” animals, but the conclusion jumps to all of them. If a line says “some”, the conclusion can only say “some” too (rule 7): “some animals lay eggs”.',
      'İkinci cümle “bazı” hayvanlardan söz ediyor ama sonuç birden hepsinden söz ediyor. Cümlelerden biri “bazı” diyorsa sonuç da yalnızca “bazı” diyebilir (7. kural): “bazı hayvanlar yumurtlar”.',
    ),
  ),
  SyllogismRuleQuestion(
    id: 'sy-cats-animals',
    difficulty: 3,
    terms: 3,
    choices: const [5, 3, 4, 0],
    lines: [
      _t(
        'Все кошки — животные.',
        'All cats are animals.',
        'Bütün kediler hayvandır.',
      ),
      _t(
        'Ни одна собака не кошка.',
        'No dog is a cat.',
        'Hiçbir köpek kedi değildir.',
      ),
      _t(
        'Значит, ни одна собака не животное.',
        'So no dog is an animal.',
        'O hâlde hiçbir köpek hayvan değildir.',
      ),
    ],
    major: const Stmt(Quant.all, 1, 2),
    minor: const Stmt(Quant.no, 0, 1),
    conclusion: const Stmt(Quant.no, 0, 2),
    explanation: _t(
      'В выводе «животные» — это все животные («ни одна собака не животное» — ни одно из всех животных). А первая фраза «все кошки — животные» говорит лишь о части животных. Вывод взял больше, чем было дано (правило 3).',
      'In the conclusion “animals” means all animals (“no dog is an animal” — not one of all the animals). But the first line “all cats are animals” speaks only of some animals. The conclusion took more than it was given (rule 3).',
      'Sonuçta “hayvanlar” bütün hayvanlar demek (“hiçbir köpek hayvan değildir” — bütün hayvanlardan hiçbiri). Oysa ilk cümle “bütün kediler hayvandır” yalnızca hayvanların bir kısmından söz ediyor. Sonuç, verilenden fazlasını aldı (3. kural).',
    ),
  ),
  SyllogismRuleQuestion(
    id: 'sy-water',
    difficulty: 3,
    terms: 3,
    choices: const [2, 0, 3, 6],
    lines: [
      _t(
        'Все киты — млекопитающие.',
        'All whales are mammals.',
        'Bütün balinalar memelidir.',
      ),
      _t(
        'Все киты живут в воде.',
        'All whales live in water.',
        'Bütün balinalar suda yaşar.',
      ),
      _t(
        'Значит, все, кто живёт в воде, — млекопитающие.',
        'So everyone who lives in water is a mammal.',
        'O hâlde suda yaşayan her canlı memelidir.',
      ),
    ],
    major: const Stmt(Quant.all, 1, 2),
    minor: const Stmt(Quant.all, 1, 0),
    conclusion: const Stmt(Quant.all, 0, 2),
    explanation: _t(
      'Вывод говорит обо всех, кто живёт в воде. А вторая фраза «все киты живут в воде» — лишь о части тех, кто живёт в воде: там живут и рыбы. Вывод взял больше, чем было дано (правило 3).',
      'The conclusion speaks of everyone who lives in water. But the second line “all whales live in water” is about only some of those who live in water — fish live there too. The conclusion took more than it was given (rule 3).',
      'Sonuç suda yaşayan bütün canlılardan söz ediyor. Oysa ikinci cümle “bütün balinalar suda yaşar” suda yaşayanların yalnızca bir kısmından söz ediyor — orada balıklar da yaşar. Sonuç, verilenden fazlasını aldı (3. kural).',
    ),
  ),
  SyllogismRuleQuestion(
    id: 'sy-cowards',
    difficulty: 3,
    terms: 3,
    choices: const [5, 6, 0, 3],
    lines: [
      _t(
        'Ни один трус не герой.',
        'No coward is a hero.',
        'Hiçbir korkak kahraman değildir.',
      ),
      _t(
        'Некоторые солдаты — трусы.',
        'Some soldiers are cowards.',
        'Bazı askerler korkaktır.',
      ),
      _t(
        'Значит, некоторые солдаты — не герои.',
        'So some soldiers are not heroes.',
        'O hâlde bazı askerler kahraman değildir.',
      ),
    ],
    major: const Stmt(Quant.no, 1, 2),
    minor: const Stmt(Quant.some, 0, 1),
    conclusion: const Stmt(Quant.someNot, 0, 2),
    explanation: _t(
      'Первая фраза с «не» — и вывод с «не»; вторая — про «некоторых» — и вывод про «некоторых». Общее слово «трусы» взято целиком: «ни один трус». Все правила соблюдены.',
      'The first line is negative and so is the conclusion; the second is about “some”, and so is the conclusion. The shared word “cowards” is taken as a whole: “no coward”. All rules hold.',
      'İlk cümle olumsuz, sonuç da olumsuz; ikincisi “bazı” diyor, sonuç da “bazı” diyor. Ortak kelime “korkaklar” bütünüyle alınmış: “hiçbir korkak”. Bütün kurallara uyuluyor.',
    ),
  ),
  SyllogismRuleQuestion(
    id: 'sy-stars',
    difficulty: 3,
    terms: 4,
    choices: const [2, 1, 0, 7],
    lines: [
      _t(
        'Звёзды — раскалённые газовые шары.',
        'Stars are balls of hot gas.',
        'Yıldızlar sıcak gaz toplarıdır.',
      ),
      _t(
        'Эта актриса — звезда.',
        'This actress is a star.',
        'Bu oyuncu bir yıldızdır.',
      ),
      _t(
        'Значит, эта актриса — газовый шар.',
        'So this actress is a ball of gas.',
        'O hâlde bu oyuncu bir gaz topudur.',
      ),
    ],
    major: const Stmt(Quant.all, 1, 2),
    minor: const Stmt(Quant.all, 0, 3),
    conclusion: const Stmt(Quant.all, 0, 2),
    explanation: _t(
      '«Звезда» здесь в двух смыслах: небесное тело и знаменитость. Понятий получилось не три, а четыре (правило 1) — слово подменили, а это нарушение закона тождества.',
      '“Star” is used in two meanings here: a body in the sky and a celebrity. That makes four ideas instead of three (rule 1) — the word was swapped, which breaks the law of identity.',
      '“Yıldız” burada iki anlamda: gökteki cisim ve ünlü kişi. Üç değil dört kavram çıktı (1. kural) — kelime değiştirildi, bu da özdeşlik ilkesini bozar.',
    ),
  ),
];

// ── Рыцари и лжецы ─────────────────────────────────────────────────────────

const _anna = Tr('Аня', 'Anna', 'Ayşe');
const _boris = Tr('Боря', 'Boris', 'Burak');
const _vika = Tr('Вика', 'Vika', 'Ceren');

const _two = [
  (Tr('Только Аня', 'Only Anna', 'Yalnızca Ayşe'), [true, false]),
  (Tr('Только Боря', 'Only Boris', 'Yalnızca Burak'), [false, true]),
  (Tr('Оба', 'Both', 'İkisi de'), [true, true]),
  (Tr('Никто', 'Neither', 'Hiçbiri'), [false, false]),
];

const _knights = <Question>[
  KnightsQuestion(
    id: 'kn-both-honest',
    difficulty: 1,
    people: [_anna, _boris],
    choices: _two,
    answer: 0,
    claims: [
      Claim(
        0,
        Knave(1),
        Tr(
          'Аня: «Боря — лжец».',
          'Anna: “Boris is a knave.”',
          'Ayşe: “Burak yalancı.”',
        ),
      ),
      Claim(
        1,
        Both(Knight(0), Knight(1)),
        Tr(
          'Боря: «Мы оба рыцари».',
          'Boris: “We are both knights.”',
          'Burak: “İkimiz de şövalyeyiz.”',
        ),
      ),
    ],
    explanation: Tr(
      'Если бы Боря был рыцарем, рыцарем была бы и Аня — но она называет его лжецом. Значит, Боря лжёт, а Аня сказала правду.',
      'If Boris were a knight, Anna would be one too — yet she calls him a knave. So Boris lies, and Anna tells the truth.',
      'Burak şövalye olsaydı Ayşe de şövalye olurdu — oysa Ayşe ona yalancı diyor. Demek ki Burak yalan söylüyor, Ayşe doğruyu söyledi.',
    ),
  ),
  KnightsQuestion(
    id: 'kn-both-liars',
    difficulty: 1,
    people: [_anna, _boris],
    choices: _two,
    answer: 1,
    claims: [
      Claim(
        0,
        Both(Knave(0), Knave(1)),
        Tr(
          'Аня: «Мы с Борей оба лжецы».',
          'Anna: “Boris and I are both knaves.”',
          'Ayşe: “Burak da ben de yalancıyız.”',
        ),
      ),
    ],
    explanation: Tr(
      'Рыцарь не назовёт себя лжецом, значит, Аня лжёт. Тогда «мы оба лжецы» — ложь, и Боря рыцарь.',
      'A knight would never call herself a knave, so Anna lies. Then “Boris and I are both knaves” is false — and since Anna is a knave, Boris is a knight.',
      'Bir şövalye kendine asla yalancı demez, demek ki Ayşe yalan söylüyor. O zaman “ikimiz de yalancıyız” yanlış ve Burak bir şövalye.',
    ),
  ),
  KnightsQuestion(
    id: 'kn-at-least-one',
    difficulty: 2,
    people: [_anna, _boris],
    choices: _two,
    answer: 0,
    claims: [
      Claim(
        0,
        SomeKnave(),
        Tr(
          'Аня: «Хотя бы один из нас лжец».',
          'Anna: “At least one of us is a knave.”',
          'Ayşe: “En az birimiz yalancı.”',
        ),
      ),
    ],
    explanation: Tr(
      'Если Аня лжёт, её слова были бы правдой — противоречие. Значит, Аня рыцарь, и лжец среди них — Боря.',
      'If Anna were a knave, her words would be true — a contradiction. So Anna is a knight, and the knave is Boris.',
      'Ayşe yalan söyleseydi sözleri doğru olurdu — çelişki. Demek ki Ayşe şövalye, yalancı ise Burak.',
    ),
  ),
  KnightsQuestion(
    id: 'kn-same-type',
    difficulty: 2,
    people: [_anna, _boris],
    choices: _two,
    answer: 1,
    claims: [
      Claim(
        0,
        SameKind(0, 1),
        Tr(
          'Аня: «Мы с Борей одного типа».',
          'Anna: “Boris and I are of the same kind.”',
          'Ayşe: “Burak’la aynı türdeniz.”',
        ),
      ),
      Claim(
        1,
        Knave(0),
        Tr(
          'Боря: «Аня — лжец».',
          'Boris: “Anna is a knave.”',
          'Burak: “Ayşe yalancı.”',
        ),
      ),
    ],
    explanation: Tr(
      'Слова Бори и Ани противоречат друг другу, значит, они разного типа — и Аня солгала. Боря рыцарь.',
      'Their words contradict each other, so they are of different kinds — and Anna lied. Boris is a knight.',
      'Sözleri birbiriyle çelişiyor, demek ki farklı türdenler — ve Ayşe yalan söyledi. Burak şövalye.',
    ),
  ),
  KnightsQuestion(
    id: 'kn-exactly-one',
    difficulty: 2,
    people: [_anna, _boris],
    choices: _two,
    answer: 3,
    claims: [
      Claim(
        0,
        KnightCount(1),
        Tr(
          'Аня: «Ровно один из нас рыцарь».',
          'Anna: “Exactly one of us is a knight.”',
          'Ayşe: “Tam olarak birimiz şövalye.”',
        ),
      ),
      Claim(
        1,
        Knight(0),
        Tr(
          'Боря: «Аня говорит правду».',
          'Boris: “Anna is telling the truth.”',
          'Burak: “Ayşe doğru söylüyor.”',
        ),
      ),
    ],
    explanation: Tr(
      'Боря и Аня одного типа: он подтверждает её слова. Тогда рыцарей либо двое, либо ни одного — «ровно один» ложно. Значит, оба лжецы.',
      'Boris and Anna are of the same kind: he backs her words. So there are two knights or none — “exactly one” is false. Both are knaves.',
      'Burak ile Ayşe aynı türden: Burak onun sözlerini destekliyor. Demek ki ya iki şövalye var ya hiç yok — “tam olarak biri” yanlış. İkisi de yalancı.',
    ),
  ),
  KnightsQuestion(
    id: 'kn-same-backed',
    difficulty: 2,
    people: [_anna, _boris],
    choices: _two,
    answer: 2,
    claims: [
      Claim(
        0,
        SameKind(0, 1),
        Tr(
          'Аня: «Мы с Борей одного типа».',
          'Anna: “Boris and I are of the same kind.”',
          'Ayşe: “Burak’la aynı türdeniz.”',
        ),
      ),
      Claim(
        1,
        Knight(0),
        Tr(
          'Боря: «Аня — рыцарь».',
          'Boris: “Anna is a knight.”',
          'Burak: “Ayşe şövalye.”',
        ),
      ),
    ],
    explanation: Tr(
      'Если Аня лжёт, то они разного типа, и Боря — рыцарь; но рыцарь не назвал бы лжеца рыцарем. Значит, Аня рыцарь, а Боря одного с ней типа.',
      'If Anna lied, they would differ and Boris would be a knight; but a knight would not call a knave a knight. So Anna is a knight, and Boris, being of the same kind, is one too.',
      'Ayşe yalan söyleseydi farklı türden olurlardı ve Burak şövalye olurdu; ama bir şövalye bir yalancıya şövalye demez. Demek ki Ayşe şövalye, Burak da onunla aynı türden.',
    ),
  ),
  KnightsQuestion(
    id: 'kn-three-mirror',
    difficulty: 3,
    people: [_anna, _boris, _vika],
    answer: 0,
    claims: [
      Claim(
        0,
        Both(Knave(1), Knave(2)),
        Tr(
          'Аня: «Боря и Вика — оба лжецы».',
          'Anna: “Boris and Vika are both knaves.”',
          'Ayşe: “Burak da Ceren de yalancı.”',
        ),
      ),
      Claim(
        1,
        Knave(0),
        Tr(
          'Боря: «Аня лжёт».',
          'Boris: “Anna is lying.”',
          'Burak: “Ayşe yalan söylüyor.”',
        ),
      ),
      Claim(
        2,
        Knight(0),
        Tr(
          'Вика: «Аня говорит правду».',
          'Vika: “Anna is telling the truth.”',
          'Ceren: “Ayşe doğru söylüyor.”',
        ),
      ),
    ],
    choices: [
      (Tr('Только Боря', 'Only Boris', 'Yalnızca Burak'), [false, true, false]),
      (Tr('Только Аня', 'Only Anna', 'Yalnızca Ayşe'), [true, false, false]),
      (Tr('Аня и Вика', 'Anna and Vika', 'Ayşe ve Ceren'), [true, false, true]),
      (Tr('Никто', 'No one', 'Hiç kimse'), [false, false, false]),
    ],
    explanation: Tr(
      'Вика заодно с Аней, Боря против. Если Аня рыцарь, то рыцарь и Вика — но Аня назвала Вику лжецом. Значит, Аня и Вика лгут, а Боря прав.',
      'Vika backs Anna; Boris opposes her. If Anna were a knight, Vika would be one too — but Anna called Vika a knave. So Anna and Vika lie, and Boris tells the truth.',
      'Ceren Ayşe’yi destekliyor, Burak ona karşı çıkıyor. Ayşe şövalye olsaydı Ceren de şövalye olurdu — ama Ayşe Ceren’e yalancı dedi. Demek ki Ayşe ile Ceren yalan söylüyor, Burak haklı.',
    ),
  ),
  KnightsQuestion(
    id: 'kn-three-chain',
    difficulty: 3,
    people: [_anna, _boris, _vika],
    answer: 0,
    claims: [
      Claim(
        0,
        Knave(2),
        Tr(
          'Аня: «Вика — лжец».',
          'Anna: “Vika is a knave.”',
          'Ayşe: “Ceren yalancı.”',
        ),
      ),
      Claim(
        1,
        SameKind(0, 2),
        Tr(
          'Боря: «Аня и Вика одного типа».',
          'Boris: “Anna and Vika are of the same kind.”',
          'Burak: “Ayşe ile Ceren aynı türden.”',
        ),
      ),
      Claim(
        2,
        Knight(1),
        Tr(
          'Вика: «Боря — рыцарь».',
          'Vika: “Boris is a knight.”',
          'Ceren: “Burak şövalye.”',
        ),
      ),
    ],
    choices: [
      (Tr('Только Аня', 'Only Anna', 'Yalnızca Ayşe'), [true, false, false]),
      (Tr('Только Вика', 'Only Vika', 'Yalnızca Ceren'), [false, false, true]),
      (
        Tr('Боря и Вика', 'Boris and Vika', 'Burak ve Ceren'),
        [false, true, true],
      ),
      (Tr('Все трое', 'All three', 'Üçü de'), [true, true, true]),
    ],
    explanation: Tr(
      'Аня и Вика разного типа: одна называет другую лжецом. Значит, Боря солгал, а Вика, которая за него ручается, тоже лжёт. Рыцарь — Аня.',
      'Anna and Vika are of different kinds, since one calls the other a knave. So Boris lied, and Vika, who vouches for him, lies too. Anna is the knight.',
      'Ayşe ile Ceren farklı türden, çünkü biri ötekine yalancı diyor. Demek ki Burak yalan söyledi, ona kefil olan Ceren de yalan söylüyor. Şövalye Ayşe.',
    ),
  ),
  KnightsQuestion(
    id: 'kn-three-both',
    difficulty: 3,
    people: [_anna, _boris, _vika],
    answer: 1,
    claims: [
      Claim(
        0,
        Knave(2),
        Tr(
          'Аня: «Вика — лжец».',
          'Anna: “Vika is a knave.”',
          'Ayşe: “Ceren yalancı.”',
        ),
      ),
      Claim(
        1,
        Both(Knight(0), Knight(2)),
        Tr(
          'Боря: «Аня и Вика — обе рыцари».',
          'Boris: “Anna and Vika are both knights.”',
          'Burak: “Ayşe de Ceren de şövalye.”',
        ),
      ),
      Claim(
        2,
        Knave(1),
        Tr(
          'Вика: «Боря — лжец».',
          'Vika: “Boris is a knave.”',
          'Ceren: “Burak yalancı.”',
        ),
      ),
    ],
    choices: [
      (Tr('Только Аня', 'Only Anna', 'Yalnızca Ayşe'), [true, false, false]),
      (Tr('Только Вика', 'Only Vika', 'Yalnızca Ceren'), [false, false, true]),
      (
        Tr('Аня и Боря', 'Anna and Boris', 'Ayşe ve Burak'),
        [true, true, false],
      ),
      (Tr('Никто', 'No one', 'Hiç kimse'), [false, false, false]),
    ],
    explanation: Tr(
      'Аня и Вика разного типа, поэтому обе рыцарями быть не могут — Боря солгал. Вика назвала его лжецом и сказала правду, значит, она рыцарь, а Аня лжёт.',
      'Anna calls Vika a knave, so the two are of different kinds and cannot both be knights — Boris lied. Vika called him a knave and told the truth, so she is a knight and Anna lies.',
      'Ayşe ile Ceren farklı türden, bu yüzden ikisi birden şövalye olamaz — Burak yalan söyledi. Ceren ona yalancı dedi ve doğruyu söyledi; demek ki Ceren şövalye, Ayşe yalan söylüyor.',
    ),
  ),
  KnightsQuestion(
    id: 'kn-three-someone',
    difficulty: 3,
    people: [_anna, _boris, _vika],
    answer: 0,
    claims: [
      Claim(
        0,
        SomeKnave(),
        Tr(
          'Аня: «Хотя бы один из нас троих лжец».',
          'Anna: “At least one of the three of us is a knave.”',
          'Ayşe: “Üçümüzden en az biri yalancı.”',
        ),
      ),
      Claim(
        1,
        Knight(2),
        Tr(
          'Боря: «Вика — рыцарь».',
          'Boris: “Vika is a knight.”',
          'Burak: “Ceren şövalye.”',
        ),
      ),
      Claim(
        2,
        Knave(0),
        Tr(
          'Вика: «Аня — лжец».',
          'Vika: “Anna is a knave.”',
          'Ceren: “Ayşe yalancı.”',
        ),
      ),
    ],
    choices: [
      (Tr('Только Аня', 'Only Anna', 'Yalnızca Ayşe'), [true, false, false]),
      (
        Tr('Боря и Вика', 'Boris and Vika', 'Burak ve Ceren'),
        [false, true, true],
      ),
      (Tr('Все трое', 'All three', 'Üçü de'), [true, true, true]),
      (Tr('Только Вика', 'Only Vika', 'Yalnızca Ceren'), [false, false, true]),
    ],
    explanation: Tr(
      'Лжец не может сказать «среди нас есть лжец» — это была бы правда. Значит, Аня рыцарь. Тогда Вика солгала, а Боря, ручаясь за Вику, тоже лжёт.',
      'A knave cannot say “at least one of us is a knave” — from a knave, that would be true. So Anna is a knight. Then Vika lied, and Boris, vouching for Vika, lies too.',
      'Bir yalancı “birimiz yalancı” diyemez — bu doğru olurdu. Demek ki Ayşe şövalye. O zaman Ceren yalan söyledi, Ceren’e kefil olan Burak da yalan söylüyor.',
    ),
  ),
];

// ── Что обязательно следует ────────────────────────────────────────────────
//
// Формат классического теста на логику: условие о выдуманных существах и
// три вывода, из которых обязательно следует один. Слова и задачи свои.

PropSentence _p(F f, String ru, String en, String tr) =>
    PropSentence(f, Tr(ru, en, tr));
CatSentence _w(
  Quant q,
  int x,
  int y,
  List<Term> t,
  String ru,
  String en,
  String tr,
) => CatSentence(Stmt(q, x, y), t, Tr(ru, en, tr));

F _xor(F a, F b) => And(Or(a, b), Not(And(a, b)));

const _frushka = [
  Term('фрюшка', 'фрюшки', 'frushka', 'frushkas', 'fruşka', 'fruşkalar'),
  Term(
    'свистун',
    'свистуны',
    'whistler',
    'whistlers',
    'ıslık çalan',
    'ıslık çalanlar',
  ),
];
const _drambus = [
  Term(
    'пойманный драмбус',
    'пойманные драмбусы',
    'caught drambus',
    'caught drambuses',
    'yakalanmış drambus',
    'yakalanmış drambuslar',
  ),
  Term('драмбус', 'драмбусы', 'drambus', 'drambuses', 'drambus', 'drambuslar'),
  Term(
    'крапчатый',
    'крапчатые',
    'speckled one',
    'speckled ones',
    'benekli',
    'benekliler',
  ),
];
const _vilyushka = [
  Term(
    'вилюшка',
    'вилюшки',
    'vilyushka',
    'vilyushkas',
    'vilyuşka',
    'vilyuşkalar',
  ),
  Term(
    'кривохвостая',
    'кривохвостые',
    'crooked tail',
    'crooked tails',
    'çarpık kuyruklu',
    'çarpık kuyruklular',
  ),
];
const _bublyuk = [
  Term('бублюк', 'бублюки', 'bublyuk', 'bublyuks', 'bublük', 'bublükler'),
  Term(
    'носящий шляпу',
    'носящие шляпу',
    'hat wearer',
    'hat wearers',
    'şapka giyen',
    'şapka giyenler',
  ),
  Term(
    'получивший пирожок',
    'получившие пирожок',
    'pie getter',
    'pie getters',
    'poğaça alan',
    'poğaça alanlar',
  ),
];
const _bzyuk = [
  Term('бзюк', 'бзюки', 'bzyuk', 'bzyuks', 'bzük', 'bzükler'),
  Term('пловец', 'пловцы', 'swimmer', 'swimmers', 'yüzücü', 'yüzücüler'),
  Term(
    'не пловец',
    'не пловцы',
    'non-swimmer',
    'non-swimmers',
    'yüzemeyen',
    'yüzemeyenler',
  ),
];
const _shell = [
  Term(
    'найденная ракушка',
    'найденные ракушки',
    'found shell',
    'found shells',
    'bulunan kabuk',
    'bulunan kabuklar',
  ),
  Term(
    'ракушка мумбоза',
    'ракушки мумбоза',
    'mumboz shell',
    'mumboz shells',
    'mumboz kabuğu',
    'mumboz kabukları',
  ),
  Term(
    'треснутая',
    'треснутые',
    'cracked one',
    'cracked ones',
    'çatlak',
    'çatlaklar',
  ),
];
const _fyuk = [
  Term('фьюк', 'фьюки', 'fyuk', 'fyuks', 'fyük', 'fyükler'),
  Term(
    'прозрачный',
    'прозрачные',
    'transparent one',
    'transparent ones',
    'şeffaf',
    'şeffaflar',
  ),
];

final _follows = <Question>[
  FollowsQuestion(
    id: 'fw-kuzyavka',
    difficulty: 1,
    given: [
      _p(
        And(V('rain'), V('snow')),
        'Кузявка любит и дождь, и снег.',
        'The kuzyavka loves both rain and snow.',
        'Kuzyavka hem yağmuru hem karı sever.',
      ),
    ],
    choices: [
      _p(
        Not(V('rain')),
        'Кузявка не любит дождь.',
        'The kuzyavka does not love rain.',
        'Kuzyavka yağmuru sevmez.',
      ),
      _p(
        V('snow'),
        'Кузявка любит снег.',
        'The kuzyavka loves snow.',
        'Kuzyavka karı sever.',
      ),
      _p(
        V('more'),
        'Дождь кузявка любит больше, чем снег.',
        'The kuzyavka loves rain more than snow.',
        'Kuzyavka yağmuru kardan daha çok sever.',
      ),
    ],
    explanation: const Tr(
      'Из «любит и то, и другое» следует каждая часть отдельно. Что она любит больше — в условии не сказано.',
      'From “loves both” each part follows on its own. Which one it loves more is not said.',
      '“İkisini de sever”den her bir parça ayrı ayrı çıkar. Hangisini daha çok sevdiği söylenmiyor.',
    ),
  ),
  FollowsQuestion(
    id: 'fw-tyvra',
    difficulty: 1,
    given: [
      _p(
        Or(V('fluffy'), V('eared')),
        'Тывра или пушистая, или ушастая, или то и другое сразу.',
        'The tyvra is fluffy, or big-eared, or both.',
        'Tıvra ya tüylüdür ya kulaklıdır ya da ikisi birden.',
      ),
    ],
    choices: [
      _p(
        V('fluffy'),
        'Тывра не может быть гладкой.',
        'The tyvra cannot be smooth.',
        'Tıvra tüysüz olamaz.',
      ),
      _p(
        Not(And(Not(V('fluffy')), Not(V('eared')))),
        'Тывра не может быть одновременно гладкой и безухой.',
        'The tyvra cannot be smooth and earless at once.',
        'Tıvra aynı anda hem tüysüz hem kulaksız olamaz.',
      ),
      _p(
        Not(And(V('fluffy'), Not(V('eared')))),
        'Тывра не может быть одновременно пушистой и безухой.',
        'The tyvra cannot be fluffy and earless at once.',
        'Tıvra aynı anda hem tüylü hem kulaksız olamaz.',
      ),
    ],
    explanation: const Tr(
      'Условие исключает только один случай: ни пушистая, ни ушастая. Значит, гладкой и безухой сразу тывра быть не может.',
      'The statement rules out one case only: neither fluffy nor big-eared. So the tyvra cannot be smooth and earless at once.',
      'Önerme yalnızca bir durumu dışlıyor: ne tüylü ne de kulaklı. Yani tıvra aynı anda hem tüysüz hem kulaksız olamaz.',
    ),
  ),
  FollowsQuestion(
    id: 'fw-gulbik',
    difficulty: 1,
    given: [
      _p(
        Imp(V('laugh'), V('hic')),
        'Если гульбика рассмешить, он начнёт икать.',
        'If you make the gulbik laugh, it starts hiccuping.',
        'Gulbiki güldürürsen hıçkırmaya başlar.',
      ),
    ],
    choices: [
      _p(
        Imp(V('hic'), V('laugh')),
        'Если гульбик икает, значит, его рассмешили.',
        'If the gulbik hiccups, someone made it laugh.',
        'Gulbik hıçkırıyorsa onu biri güldürmüştür.',
      ),
      _p(
        Imp(Not(V('laugh')), Not(V('hic'))),
        'Если гульбика не смешить, он не будет икать.',
        'If nobody makes it laugh, it will not hiccup.',
        'Kimse onu güldürmezse hıçkırmaz.',
      ),
      _p(
        Imp(Not(V('hic')), Not(V('laugh'))),
        'Если гульбик не икает, значит, его не смешили.',
        'If the gulbik is not hiccuping, nobody made it laugh.',
        'Gulbik hıçkırmıyorsa onu kimse güldürmemiştir.',
      ),
    ],
    explanation: const Tr(
      'Из «если A, то B» следует «если не B, то не A». А икать гульбик может и по другим причинам.',
      'From “if A then B” follows “if not B then not A”. The gulbik may hiccup for other reasons too.',
      '“A ise B”den “B değilse A değil” çıkar. Gulbik başka nedenlerle de hıçkırabilir.',
    ),
  ),
  FollowsQuestion(
    id: 'fw-frushka',
    difficulty: 1,
    given: [
      _w(
        Quant.all,
        0,
        1,
        _frushka,
        'Все фрюшки умеют свистеть.',
        'All frushkas can whistle.',
        'Bütün fruşkalar ıslık çalabilir.',
      ),
    ],
    choices: [
      _w(
        Quant.all,
        1,
        0,
        _frushka,
        'Все, кто умеет свистеть, — фрюшки.',
        'Everyone who can whistle is a frushka.',
        'Islık çalabilen herkes fruşkadır.',
      ),
      _w(
        Quant.someNot,
        0,
        1,
        _frushka,
        'Бывают фрюшки, которые не умеют свистеть.',
        'Some frushkas cannot whistle.',
        'Bazı fruşkalar ıslık çalamaz.',
      ),
      _w(
        Quant.all,
        0,
        1,
        _frushka,
        'Не бывает фрюшек, которые не умеют свистеть.',
        'There is no frushka that cannot whistle.',
        'Islık çalamayan fruşka yoktur.',
      ),
    ],
    explanation: const Tr(
      '«Все умеют» и «не бывает тех, кто не умеет» — одно и то же. А свистеть могут и не только фрюшки.',
      '“All can” and “there is none who cannot” say the same thing. And frushkas may not be the only whistlers.',
      '“Hepsi yapabilir” ile “yapamayan yok” aynı şeyi söylüyor. Islık çalanlar yalnızca fruşkalar olmayabilir.',
    ),
  ),
  FollowsQuestion(
    id: 'fw-khlypka',
    difficulty: 1,
    given: [
      _p(
        _xor(V('sweet'), V('sour')),
        'Хлыпки бывают либо сладкие, либо кислые — одно из двух.',
        'A khlypka is either sweet or sour — one of the two.',
        'Bir hlıpka ya tatlıdır ya ekşi — ikisinden biri.',
      ),
      _p(
        Not(Not(V('sour'))),
        'Неправда, что эта хлыпка не кислая.',
        'It is not true that this khlypka is not sour.',
        'Bu hlıpkanın ekşi olmadığı doğru değil.',
      ),
    ],
    choices: [
      _p(
        V('sour'),
        'Эта хлыпка кислая.',
        'This khlypka is sour.',
        'Bu hlıpka ekşi.',
      ),
      _p(
        V('sweet'),
        'Эта хлыпка сладкая.',
        'This khlypka is sweet.',
        'Bu hlıpka tatlı.',
      ),
      _p(
        And(V('sweet'), V('sour')),
        'Эта хлыпка кисло-сладкая.',
        'This khlypka is sweet and sour.',
        'Bu hlıpka hem tatlı hem ekşi.',
      ),
    ],
    explanation: const Tr(
      '«Неправда, что не кислая» — двойное отрицание, то есть кислая.',
      '“Not true that it is not sour” is a double negation: it is sour.',
      '“Ekşi olmadığı doğru değil” çifte değillemedir: ekşidir.',
    ),
  ),
  FollowsQuestion(
    id: 'fw-drambus',
    difficulty: 2,
    given: [
      _w(
        Quant.all,
        0,
        1,
        _drambus,
        'Поймано уже несколько драмбусов.',
        'Several drambuses have been caught.',
        'Birkaç drambus yakalandı.',
      ),
      _w(
        Quant.all,
        0,
        2,
        _drambus,
        'Все пойманные драмбусы — в крапинку.',
        'All the caught drambuses are speckled.',
        'Yakalanan drambusların hepsi benekli.',
      ),
    ],
    choices: [
      _w(
        Quant.all,
        1,
        2,
        _drambus,
        'Все драмбусы на свете — в крапинку.',
        'Every drambus in the world is speckled.',
        'Dünyadaki her drambus beneklidir.',
      ),
      _w(
        Quant.someNot,
        0,
        2,
        _drambus,
        'Некоторые из пойманных драмбусов могут оказаться без крапинок.',
        'Some of the caught drambuses may turn out unspeckled.',
        'Yakalanan drambuslardan bazıları beneksiz çıkabilir.',
      ),
      _w(
        Quant.some,
        1,
        2,
        _drambus,
        'По крайней мере некоторые драмбусы — в крапинку.',
        'At least some drambuses are speckled.',
        'En azından bazı drambuslar beneklidir.',
      ),
    ],
    explanation: const Tr(
      'Пойманные драмбусы есть, и все они в крапинку — значит, хотя бы некоторые драмбусы крапчатые. Про непойманных ничего не известно.',
      'Caught drambuses exist and all are speckled — so at least some drambuses are speckled. Nothing is known about the rest.',
      'Yakalanmış drambuslar var ve hepsi benekli — demek ki en azından bazı drambuslar benekli. Geri kalanlar hakkında bir şey bilinmiyor.',
    ),
  ),
  FollowsQuestion(
    id: 'fw-vilyushka',
    difficulty: 2,
    given: [
      _w(
        Quant.some,
        0,
        1,
        _vilyushka,
        'Бывают вилюшки с кривым хвостом.',
        'Some vilyushkas have a crooked tail.',
        'Bazı vilyuşkaların kuyruğu çarpıktır.',
      ),
    ],
    choices: [
      _w(
        Quant.some,
        0,
        1,
        _vilyushka,
        'Не всякая вилюшка может похвастаться прямым хвостом.',
        'Not every vilyushka can boast a straight tail.',
        'Bütün vilyuşkaların kuyruğunun düz olduğu doğru değildir.',
      ),
      _w(
        Quant.someNot,
        0,
        1,
        _vilyushka,
        'Бывают вилюшки с прямым хвостом.',
        'Some vilyushkas have a straight tail.',
        'Bazı vilyuşkaların kuyruğu düzdür.',
      ),
      _w(
        Quant.all,
        0,
        1,
        _vilyushka,
        'У всех вилюшек кривой хвост.',
        'All vilyushkas have crooked tails.',
        'Bütün vilyuşkaların kuyruğu çarpıktır.',
      ),
    ],
    explanation: const Tr(
      'Раз есть вилюшки с кривым хвостом, прямой хвост не у всех. А есть ли вилюшки с прямым хвостом — неизвестно.',
      'Since some vilyushkas have crooked tails, not all have straight ones. Whether any have a straight tail is unknown.',
      'Bazı vilyuşkaların kuyruğu çarpık olduğuna göre, bütün vilyuşkaların kuyruğunun düz olduğu doğru değildir. Düz kuyruklu olan var mı, bilinmiyor.',
    ),
  ),
  FollowsQuestion(
    id: 'fw-pyrzik',
    difficulty: 3,
    given: [
      _p(
        Not(And(V('fluffy'), V('red'))),
        'Неправда, что наш пырзик и пушистый, и рыжий.',
        'It is not true that our pyrzik is both fluffy and ginger.',
        'Pırzikimizin hem tüylü hem kızıl olduğu doğru değil.',
      ),
    ],
    choices: [
      _p(
        And(Not(V('fluffy')), Not(V('red'))),
        'Пырзик гладкий и не рыжий.',
        'The pyrzik is smooth and not ginger.',
        'Pırzik tüysüzdür ve kızıl değildir.',
      ),
      _p(
        _xor(Not(V('fluffy')), Not(V('red'))),
        'Пырзик гладкий или не рыжий, но не то и другое сразу.',
        'The pyrzik is smooth or not ginger, but not both.',
        'Pırzik tüysüzdür ya da kızıl değildir, ama ikisi birden değil.',
      ),
      _p(
        Or(Not(V('fluffy')), Not(V('red'))),
        'Пырзик гладкий, или не рыжий, или то и другое сразу.',
        'The pyrzik is smooth, or not ginger, or both.',
        'Pırzik tüysüzdür ya da kızıl değildir ya da ikisi birden.',
      ),
    ],
    explanation: const Tr(
      'Отрицание «и A, и B» — «не A, или не B, или оба» (закон де Моргана). Исключать «оба» нельзя.',
      'The negation of “both A and B” is “not A, or not B, or both” (De Morgan). “Both” cannot be excluded.',
      '“Hem A hem B”nin değillemesi “A değil ya da B değil ya da ikisi de değil”dir (De Morgan). “İkisi de değil” dışlanamaz.',
    ),
  ),
  FollowsQuestion(
    id: 'fw-shurshen',
    difficulty: 2,
    given: [
      _p(
        _xor(V('jump'), V('crawl')),
        'Шуршень в любой момент либо прыгает, либо ползёт — одно из двух.',
        'At any moment the shurshen either jumps or crawls — one of the two.',
        'Şurşen her an ya zıplar ya sürünür — ikisinden biri.',
      ),
    ],
    choices: [
      _p(
        V('jump'),
        'Сейчас шуршень прыгает.',
        'The shurshen is jumping now.',
        'Şurşen şu an zıplıyor.',
      ),
      _p(
        Not(And(V('jump'), V('crawl'))),
        'Шуршень не прыгает ползком.',
        'The shurshen never jumps while crawling.',
        'Şurşen sürünürken asla zıplamaz.',
      ),
      _p(
        V('crawl'),
        'Сейчас шуршень ползёт.',
        'The shurshen is crawling now.',
        'Şurşen şu an sürünüyor.',
      ),
    ],
    explanation: const Tr(
      '«Одно из двух» исключает только одновременность. Что он делает сейчас — неизвестно.',
      '“One of the two” only rules out doing both at once. What it is doing now is unknown.',
      '“İkisinden biri” yalnızca ikisini aynı anda yapmayı dışlar. Şu an ne yaptığı bilinmiyor.',
    ),
  ),
  FollowsQuestion(
    id: 'fw-kryaklik',
    difficulty: 2,
    given: [
      _p(
        Not(And(V('lazy'), V('messy'))),
        'Соседи соврали, что кряклик ленивый и неряшливый.',
        'The neighbours lied that the kryaklik is lazy and messy.',
        'Komşular kryakliğin tembel ve dağınık olduğu konusunda yalan söyledi.',
      ),
    ],
    choices: [
      _p(
        Not(And(V('lazy'), V('messy'))),
        'Кряклик не бывает одновременно ленивым и неряшливым.',
        'The kryaklik is not both lazy and messy.',
        'Kryaklikte tembellik ile dağınıklık bir arada değildir.',
      ),
      _p(
        And(Not(V('lazy')), Not(V('messy'))),
        'На самом деле кряклик трудолюбивый и аккуратный.',
        'In fact the kryaklik is hard-working and tidy.',
        'Aslında kryaklik çalışkan ve düzenlidir.',
      ),
      _p(
        And(V('lazy'), Not(V('messy'))),
        'Кряклик ленивый, но аккуратный.',
        'The kryaklik is lazy but tidy.',
        'Kryaklik tembel ama düzenlidir.',
      ),
    ],
    explanation: const Tr(
      'Ложь в том, что верны обе части сразу. Какая именно из них ложна — неизвестно.',
      'The lie is that both parts hold at once. Which part is false is unknown.',
      'Yalan, iki parçanın aynı anda geçerli olduğu iddiası. Hangi parçanın yanlış olduğu bilinmiyor.',
    ),
  ),
  FollowsQuestion(
    id: 'fw-khrumka',
    difficulty: 1,
    given: [
      _p(
        Imp(V('press'), V('squeak')),
        'Если нажать на хрумку, она пискнет.',
        'If you press the khrumka, it squeaks.',
        'Hrumkaya basarsan gıcırdar.',
      ),
      _p(
        V('press'),
        'На хрумку нажали.',
        'Someone pressed the khrumka.',
        'Biri hrumkaya bastı.',
      ),
    ],
    choices: [
      _p(
        V('twice'),
        'На хрумку нажали дважды.',
        'The khrumka was pressed twice.',
        'Hrumkaya iki kez basıldı.',
      ),
      _p(
        Not(V('squeak')),
        'Хрумка не пискнула.',
        'The khrumka did not squeak.',
        'Hrumka gıcırdamadı.',
      ),
      _p(
        V('squeak'),
        'Хрумка пискнула.',
        'The khrumka squeaked.',
        'Hrumka gıcırdadı.',
      ),
    ],
    explanation: const Tr(
      'Условие выполнено — значит, выполнено и следствие (modus ponens).',
      'The condition holds, so the consequence holds (modus ponens).',
      'Koşul gerçekleşti, demek ki sonuç da gerçekleşir (modus ponens).',
    ),
  ),
  FollowsQuestion(
    id: 'fw-bumbalka',
    difficulty: 2,
    given: [
      _p(
        Imp(V('on'), V('lamp')),
        'Если включить бумбалку, загорится лампочка.',
        'If the bumbalka is switched on, the bulb lights up.',
        'Bumbalka açıksa ampul yanar.',
      ),
      _p(
        Not(V('lamp')),
        'Лампочка не горит.',
        'The bulb is not lit.',
        'Ampul yanmıyor.',
      ),
    ],
    choices: [
      _p(
        Not(V('on')),
        'Бумбалку не включали.',
        'The bumbalka has not been switched on.',
        'Bumbalka açılmamış.',
      ),
      _p(
        V('on'),
        'Бумбалку включили.',
        'The bumbalka was switched on.',
        'Bumbalka açılmıştı.',
      ),
      _p(
        V('burnt'),
        'Лампочка перегорела.',
        'The bulb has burned out.',
        'Ampul patlamış.',
      ),
    ],
    explanation: const Tr(
      'Включённая бумбалка зажгла бы лампочку. Лампочка не горит — значит, не включали (modus tollens).',
      'A switched-on bumbalka would light the bulb. The bulb is dark — so it was not switched on (modus tollens).',
      'Açık bir bumbalka ampulü yakardı. Ampul sönük — demek ki açılmadı (modus tollens).',
    ),
  ),
  FollowsQuestion(
    id: 'fw-myrzik',
    difficulty: 1,
    given: [
      _p(
        V('bitten'),
        'Злющий мырзик укусил почтальона.',
        'An angry myrzik bit the postman.',
        'Kızgın bir mırzik postacıyı ısırdı.',
      ),
    ],
    choices: [
      _p(
        V('tail'),
        'Почтальон наступил мырзику на хвост.',
        'The postman stepped on the myrzik’s tail.',
        'Postacı mırziğin kuyruğuna bastı.',
      ),
      _p(
        V('bitten'),
        'Почтальон был укушен.',
        'The postman was bitten.',
        'Postacı ısırıldı.',
      ),
      _p(
        V('everyone'),
        'Мырзик кусает всех подряд.',
        'The myrzik bites everyone.',
        'Mırzik herkesi ısırır.',
      ),
    ],
    explanation: const Tr(
      'Следует только то, что сказано: почтальона укусили. Причины и привычки мырзика — догадки.',
      'Only what is said follows: the postman was bitten. Reasons and habits are guesses.',
      'Yalnızca söylenen çıkar: postacı ısırıldı. Nedenler ve alışkanlıklar tahmindir.',
    ),
  ),
  FollowsQuestion(
    id: 'fw-ushastik',
    difficulty: 2,
    given: [
      _p(
        Imp(V('stroke'), V('purr')),
        'Если погладить ушастика, он заурчит.',
        'If you stroke the ushastik, it purrs.',
        'Uşastiği okşarsan mırlar.',
      ),
      _p(
        Imp(V('purr'), V('granny')),
        'Если ушастик заурчит, проснётся бабушка.',
        'If the ushastik purrs, granny wakes up.',
        'Uşastik mırlarsa büyükanne uyanır.',
      ),
    ],
    choices: [
      _p(
        Imp(Not(V('stroke')), Not(V('granny'))),
        'Если не гладить ушастика, бабушка не проснётся.',
        'If nobody strokes the ushastik, granny will not wake up.',
        'Kimse uşastiği okşamazsa büyükanne uyanmaz.',
      ),
      _p(
        Imp(V('granny'), V('purr')),
        'Бабушка просыпается, только когда ушастик урчит.',
        'Granny wakes up only when the ushastik purrs.',
        'Büyükanne yalnızca uşastik mırladığında uyanır.',
      ),
      _p(
        Imp(V('stroke'), V('granny')),
        'Если погладить ушастика, бабушка проснётся.',
        'If you stroke the ushastik, granny wakes up.',
        'Uşastiği okşarsan büyükanne uyanır.',
      ),
    ],
    explanation: const Tr(
      'Цепочка: погладить → заурчит → бабушка проснётся. Других причин проснуться условие не исключает.',
      'The chain: stroke → purr → granny wakes. Other reasons for waking are not ruled out.',
      'Zincir: okşamak → mırlamak → büyükanne uyanır. Uyanmanın başka nedenleri dışlanmıyor.',
    ),
  ),
  FollowsQuestion(
    id: 'fw-bublyuk',
    difficulty: 2,
    given: [
      _w(
        Quant.all,
        1,
        2,
        _bublyuk,
        'Каждый, кто носит шляпу, получает пирожок.',
        'Everyone who wears a hat gets a pie.',
        'Şapka giyen herkes poğaça alır.',
      ),
      _w(
        Quant.all,
        0,
        1,
        _bublyuk,
        'Все бублюки носят шляпы.',
        'All bublyuks wear hats.',
        'Bütün bublükler şapka giyer.',
      ),
    ],
    choices: [
      _w(
        Quant.all,
        2,
        0,
        _bublyuk,
        'Каждый, кто получает пирожок, — бублюк.',
        'Everyone who gets a pie is a bublyuk.',
        'Poğaça alan herkes bublüktür.',
      ),
      _w(
        Quant.all,
        0,
        2,
        _bublyuk,
        'Все бублюки получают пирожок.',
        'All bublyuks get a pie.',
        'Bütün bublükler poğaça alır.',
      ),
      _w(
        Quant.someNot,
        0,
        2,
        _bublyuk,
        'Некоторые бублюки остаются без пирожка.',
        'Some bublyuks go without a pie.',
        'Bazı bublükler poğaçasız kalır.',
      ),
    ],
    explanation: const Tr(
      'Бублюки носят шляпы, а все в шляпах получают пирожок — значит, и бублюки. Но пирожок могут получать и другие.',
      'Bublyuks wear hats, and everyone in a hat gets a pie — so bublyuks do too. Others may get pies as well.',
      'Bublükler şapka giyer, şapka giyen herkes de poğaça alır — demek ki bublükler de alır. Başkaları da poğaça alabilir.',
    ),
  ),
  FollowsQuestion(
    id: 'fw-meadow',
    difficulty: 1,
    given: [
      _p(
        And(V('tulpik'), V('daisy')),
        'На поляне за мельницей растут и тюльпики, и ромашки.',
        'Both tulpiks and daisies grow in the meadow behind the mill.',
        'Değirmenin arkasındaki çayırda hem tulpikler hem papatyalar yetişir.',
      ),
    ],
    choices: [
      _p(
        V('daisy'),
        'На поляне растут ромашки.',
        'Daisies grow in the meadow.',
        'Çayırda papatyalar yetişir.',
      ),
      _p(
        Not(V('tulpik')),
        'Тюльпики на этой поляне не растут.',
        'No tulpiks grow in that meadow.',
        'O çayırda hiç tulpik yetişmez.',
      ),
      _p(
        V('only'),
        'Там растут только тюльпики и ромашки.',
        'Only tulpiks and daisies grow there.',
        'Orada yalnızca tulpikler ve papatyalar yetişir.',
      ),
    ],
    explanation: const Tr(
      '«И то, и другое» — значит, и каждое по отдельности. Слова «только» в условии нет.',
      '“Both” means each one separately too. The word “only” is not in the statement.',
      '“Hem … hem” her birini ayrı ayrı da kapsar. “Yalnızca” kelimesi önermede yok.',
    ),
  ),
  FollowsQuestion(
    id: 'fw-bryaksa',
    difficulty: 3,
    given: [
      _p(
        _xor(V('clever'), V('cheerful')),
        'Каждая брякса или умная, или весёлая — но не то и другое сразу.',
        'Every bryaksa is either clever or cheerful — but not both.',
        'Her bryaksa ya akıllıdır ya neşeli — ama ikisi birden değil.',
      ),
    ],
    choices: [
      _p(
        V('clever'),
        'Каждая брякса умная.',
        'Every bryaksa is clever.',
        'Her bryaksa akıllıdır.',
      ),
      _p(
        Not(And(V('clever'), V('cheerful'))),
        'Не бывает бряксы, умной и весёлой одновременно.',
        'No bryaksa is clever and cheerful at once.',
        'Hiçbir bryaksa aynı anda hem akıllı hem neşeli değildir.',
      ),
      _p(
        And(Not(V('clever')), Not(V('cheerful'))),
        'Бывают бряксы и не умные, и не весёлые.',
        'Some bryaksas are neither clever nor cheerful.',
        'Bazı bryaksalar ne akıllı ne neşelidir.',
      ),
    ],
    explanation: const Tr(
      'Условие прямо исключает «и то, и другое сразу». Какая из двух черт у конкретной бряксы — неизвестно.',
      'The statement rules out “both at once”. Which trait a given bryaksa has is unknown.',
      'Önerme “ikisi birden”i dışlıyor. Belirli bir bryaksanın hangi özelliği olduğu bilinmiyor.',
    ),
  ),
  FollowsQuestion(
    id: 'fw-frown',
    difficulty: 1,
    given: [
      _p(
        Imp(V('read'), V('frown')),
        'Когда ты читаешь, ты всегда хмуришься.',
        'Whenever you read, you frown.',
        'Ne zaman okusan kaşlarını çatarsın.',
      ),
    ],
    choices: [
      _p(
        Imp(V('frown'), V('read')),
        'Если хмуришься — значит, читаешь.',
        'If you frown, you are reading.',
        'Kaşlarını çatıyorsan okuyorsundur.',
      ),
      _p(
        Imp(Not(V('frown')), Not(V('read'))),
        'Если не хмуришься — значит, не читаешь.',
        'If you are not frowning, you are not reading.',
        'Kaşlarını çatmıyorsan okumuyorsundur.',
      ),
      _p(
        Imp(Not(V('read')), Not(V('frown'))),
        'Если не читаешь — значит, не хмуришься.',
        'If you are not reading, you are not frowning.',
        'Okumuyorsan kaşlarını çatmıyorsundur.',
      ),
    ],
    explanation: const Tr(
      'Если A всегда ведёт к B, то без B нет и A. Хмуриться можно и по другим поводам.',
      'If A always brings B, then without B there is no A. You may frown for other reasons.',
      'A her zaman B’yi getiriyorsa, B olmadan A da yoktur. Kaşlarını başka nedenlerle de çatabilirsin.',
    ),
  ),
  FollowsQuestion(
    id: 'fw-bzyuk',
    difficulty: 3,
    given: [
      _w(
        Quant.no,
        0,
        1,
        _bzyuk,
        'Ни один бзюк не умеет плавать.',
        'No bzyuk can swim.',
        'Hiçbir bzük yüzemez.',
      ),
    ],
    choices: [
      _w(
        Quant.all,
        2,
        0,
        _bzyuk,
        'Все, кто не умеет плавать, — бзюки.',
        'Everyone who cannot swim is a bzyuk.',
        'Yüzemeyen herkes bzüktür.',
      ),
      _w(
        Quant.no,
        1,
        0,
        _bzyuk,
        'Если кто-то умеет плавать, то это не бзюк.',
        'Anyone who can swim is not a bzyuk.',
        'Yüzebilen hiç kimse bzük değildir.',
      ),
      _w(
        Quant.some,
        0,
        1,
        _bzyuk,
        'Некоторые бзюки всё-таки плавают.',
        'Some bzyuks do swim after all.',
        'Bazı bzükler yine de yüzer.',
      ),
    ],
    explanation: const Tr(
      '«Ни один бзюк не плавает» можно перевернуть: ни один пловец не бзюк. А «все неплавающие — бзюки» не следует.',
      '“No bzyuk swims” can be turned around: no swimmer is a bzyuk. “All non-swimmers are bzyuks” does not follow.',
      '“Hiçbir bzük yüzemez” ters çevrilebilir: hiçbir yüzücü bzük değildir. “Yüzemeyenlerin hepsi bzüktür” çıkmaz.',
    ),
  ),
  FollowsQuestion(
    id: 'fw-tryamka',
    difficulty: 1,
    given: [
      _p(
        _xor(V('round'), V('square')),
        'Трямки бывают только двух видов: круглые и квадратные.',
        'Tryamkas come in only two kinds: round and square.',
        'Tryamkaların yalnızca iki türü var: yuvarlak ve kare.',
      ),
      _p(
        Not(V('square')),
        'Эта трямка оказалась не квадратной.',
        'This tryamka turned out not to be square.',
        'Bu tryamka kare çıkmadı.',
      ),
    ],
    choices: [
      _p(
        V('square'),
        'Эта трямка квадратная.',
        'This tryamka is square.',
        'Bu tryamka kare.',
      ),
      _p(
        And(V('round'), V('square')),
        'Эта трямка кругло-квадратная.',
        'This tryamka is round and square.',
        'Bu tryamka hem yuvarlak hem kare.',
      ),
      _p(
        V('round'),
        'Эта трямка круглая.',
        'This tryamka is round.',
        'Bu tryamka yuvarlak.',
      ),
    ],
    explanation: const Tr(
      'Видов всего два; не квадратная — значит, круглая (исключённое третье).',
      'There are only two kinds; not square means round (excluded middle).',
      'Yalnızca iki tür var; kare değilse yuvarlaktır (üçüncü hâlin imkânsızlığı).',
    ),
  ),
  FollowsQuestion(
    id: 'fw-shells',
    difficulty: 2,
    given: [
      _w(
        Quant.all,
        0,
        1,
        _shell,
        'Нашли много ракушек мумбоза.',
        'Many mumboz shells were found.',
        'Birçok mumboz kabuğu bulundu.',
      ),
      _w(
        Quant.all,
        0,
        2,
        _shell,
        'Все найденные ракушки — треснутые.',
        'All the shells found are cracked.',
        'Bulunan kabukların hepsi çatlak.',
      ),
    ],
    choices: [
      _w(
        Quant.all,
        1,
        2,
        _shell,
        'Все ракушки мумбоза на свете — треснутые.',
        'Every mumboz shell in the world is cracked.',
        'Dünyadaki her mumboz kabuğu çatlaktır.',
      ),
      _w(
        Quant.some,
        1,
        2,
        _shell,
        'Некоторые ракушки мумбоза — треснутые.',
        'Some mumboz shells are cracked.',
        'Bazı mumboz kabukları çatlaktır.',
      ),
      _w(
        Quant.someNot,
        0,
        2,
        _shell,
        'Некоторые из найденных ракушек — целые.',
        'Some of the shells found are whole.',
        'Bulunan kabukların bazıları sağlam.',
      ),
    ],
    explanation: const Tr(
      'Найденные ракушки есть, и все треснутые — значит, некоторые ракушки мумбоза треснутые. О ненайденных ничего не известно.',
      'Found shells exist and all are cracked — so some mumboz shells are cracked. Nothing is known about the rest.',
      'Bulunan kabuklar var ve hepsi çatlak — demek ki bazı mumboz kabukları çatlak. Geri kalanlar hakkında bir şey bilinmiyor.',
    ),
  ),
  FollowsQuestion(
    id: 'fw-fyuk',
    difficulty: 2,
    given: [
      _w(
        Quant.someNot,
        0,
        1,
        _fyuk,
        'Некоторые фьюки — не прозрачные.',
        'Some fyuks are not transparent.',
        'Bazı fyükler şeffaf değildir.',
      ),
    ],
    choices: [
      _w(
        Quant.some,
        0,
        1,
        _fyuk,
        'Бывают прозрачные фьюки.',
        'Some fyuks are transparent.',
        'Bazı fyükler şeffaftır.',
      ),
      _w(
        Quant.no,
        0,
        1,
        _fyuk,
        'Ни один фьюк не прозрачен.',
        'No fyuk is transparent.',
        'Hiçbir fyük şeffaf değildir.',
      ),
      _w(
        Quant.someNot,
        0,
        1,
        _fyuk,
        'Не всякий фьюк прозрачен.',
        'Not every fyuk is transparent.',
        'Bütün fyüklerin şeffaf olduğu doğru değildir.',
      ),
    ],
    explanation: const Tr(
      '«Некоторые — не» и «не всякий» — одно и то же. Есть ли прозрачные фьюки — неизвестно.',
      '“Some are not” and “not every” say the same thing. Whether any fyuk is transparent is unknown.',
      '“Bazıları … değildir” ile “hepsinin … olduğu doğru değildir” aynı şeyi söyler. Şeffaf bir fyük var mı, bilinmiyor.',
    ),
  ),
  FollowsQuestion(
    id: 'fw-strekotun',
    difficulty: 3,
    given: [
      _p(
        Not(Or(V('fly'), V('swim'))),
        'Неправда, что стрекотун умеет летать или плавать.',
        'It is not true that the strekotun can fly or swim.',
        'Strekotunun uçabildiği ya da yüzebildiği doğru değil.',
      ),
    ],
    choices: [
      _p(
        And(V('fly'), Not(V('swim'))),
        'Стрекотун умеет летать, но не плавать.',
        'The strekotun can fly but not swim.',
        'Strekotun uçabilir ama yüzemez.',
      ),
      _p(
        And(Not(V('fly')), Not(V('swim'))),
        'Стрекотун не умеет ни летать, ни плавать.',
        'The strekotun can neither fly nor swim.',
        'Strekotun ne uçabilir ne yüzebilir.',
      ),
      _p(
        V('swim'),
        'Стрекотун умеет плавать.',
        'The strekotun can swim.',
        'Strekotun yüzebilir.',
      ),
    ],
    explanation: const Tr(
      'Отрицание «A или B» — «ни A, ни B»: не умеет ни того, ни другого.',
      'The negation of “A or B” is “neither A nor B”: it can do neither.',
      '“A ya da B”nin değillemesi “ne A ne B”dir: ikisini de yapamaz.',
    ),
  ),
  FollowsQuestion(
    id: 'fw-shnurik',
    difficulty: 2,
    given: [
      _p(
        And(Imp(V('walk'), V('sun')), Imp(V('sun'), V('walk'))),
        'Шнурик гуляет тогда и только тогда, когда светит солнце.',
        'The shnurik goes for a walk if and only if the sun is shining.',
        'Şnurik ancak ve ancak güneş parlıyorsa yürüyüşe çıkar.',
      ),
      _p(
        V('walk'),
        'Сейчас шнурик гуляет.',
        'The shnurik is out walking now.',
        'Şnurik şu an yürüyüşte.',
      ),
    ],
    choices: [
      _p(
        V('sun'),
        'Сейчас светит солнце.',
        'The sun is shining now.',
        'Şu an güneş parlıyor.',
      ),
      _p(
        Not(V('sun')),
        'Солнце сейчас не светит.',
        'The sun is not shining now.',
        'Şu an güneş parlamıyor.',
      ),
      _p(
        V('always'),
        'Шнурик гуляет всегда.',
        'The shnurik is always out walking.',
        'Şnurik hep yürüyüştedir.',
      ),
    ],
    explanation: const Tr(
      '«Тогда и только тогда» работает в обе стороны: гуляет — значит, светит солнце.',
      '“If and only if” works both ways: it is walking, so the sun is shining.',
      '“Ancak ve ancak” iki yönde de işler: yürüyüşte, demek ki güneş parlıyor.',
    ),
  ),
  FollowsQuestion(
    id: 'fw-rumour',
    difficulty: 1,
    given: [
      _p(
        V('false'),
        'Слух о том, что завтра закроют все лавки, оказался ложным.',
        'The rumour that all the shops will close tomorrow turned out false.',
        'Yarın bütün dükkânların kapanacağı söylentisi yanlış çıktı.',
      ),
    ],
    choices: [
      _p(
        V('open'),
        'Завтра все лавки будут открыты.',
        'All the shops will be open tomorrow.',
        'Yarın bütün dükkânlar açık olacak.',
      ),
      _p(
        V('one'),
        'Завтра закроют только одну лавку.',
        'Only one shop will close tomorrow.',
        'Yarın yalnızca bir dükkân kapanacak.',
      ),
      _p(
        V('false'),
        'Слух оказался ложным.',
        'The rumour turned out false.',
        'Söylenti yanlış çıktı.',
      ),
    ],
    explanation: const Tr(
      'Ложность слуха «закроют все» не говорит, сколько лавок закроют. Следует только сказанное.',
      'That “all will close” is false does not say how many will. Only what is said follows.',
      '“Hepsinin kapanacağı” yanlışsa, kaç tanesinin kapanacağı söylenmiyor. Yalnızca söylenen çıkar.',
    ),
  ),
  FollowsQuestion(
    id: 'fw-khrupatka-drop',
    difficulty: 1,
    given: [
      _p(
        Imp(V('drop'), V('broken')),
        'Если уронить хрупатку, она разобьётся.',
        'If you drop the khrupatka, it breaks.',
        'Hrupatkayı düşürürsen kırılır.',
      ),
      _p(
        V('whole'),
        'Эта хрупатка пока цела.',
        'This khrupatka is still intact.',
        'Bu hrupatka hâlâ sağlam.',
      ),
      _p(
        V('drop'),
        'Сейчас её уронят.',
        'It is about to be dropped.',
        'Az sonra düşürülecek.',
      ),
    ],
    choices: [
      _p(
        Not(V('broken')),
        'Хрупатка уцелеет.',
        'The khrupatka will survive.',
        'Hrupatka sağlam kalacak.',
      ),
      _p(
        V('broken'),
        'Хрупатка разобьётся.',
        'The khrupatka will break.',
        'Hrupatka kırılacak.',
      ),
      _p(
        And(V('pity'), Not(V('drop'))),
        'Хрупатку пожалеют и не уронят.',
        'Someone will feel sorry and not drop it.',
        'Biri acıyıp onu düşürmeyecek.',
      ),
    ],
    explanation: const Tr(
      'Её уронят, а уроненная хрупатка разбивается — значит, разобьётся. То, что сейчас она цела, этому не мешает.',
      'It will be dropped, and a dropped khrupatka breaks — so it will break. Being intact now does not change that.',
      'Düşürülecek ve düşürülen hrupatka kırılır — demek ki kırılacak. Şu an sağlam olması bunu değiştirmez.',
    ),
  ),
  FollowsQuestion(
    id: 'fw-khrupatka-intact',
    difficulty: 2,
    given: [
      _p(
        Imp(V('drop'), V('broken')),
        'Если уронить хрупатку, она разобьётся.',
        'If you drop the khrupatka, it breaks.',
        'Hrupatkayı düşürürsen kırılır.',
      ),
      _p(
        Not(V('broken')),
        'Эта хрупатка цела.',
        'This khrupatka is intact.',
        'Bu hrupatka sağlam.',
      ),
    ],
    choices: [
      _p(
        V('drop'),
        'Хрупатку роняли.',
        'Someone dropped the khrupatka.',
        'Biri hrupatkayı düşürdü.',
      ),
      _p(
        V('tomorrow'),
        'Хрупатку уронят завтра.',
        'The khrupatka will be dropped tomorrow.',
        'Hrupatka yarın düşürülecek.',
      ),
      _p(
        Not(V('drop')),
        'Хрупатку не роняли.',
        'Nobody dropped the khrupatka.',
        'Kimse hrupatkayı düşürmedi.',
      ),
    ],
    explanation: const Tr(
      'Уроненная разбилась бы; она цела — значит, не роняли (modus tollens).',
      'A dropped one would have broken; it is intact — so nobody dropped it (modus tollens).',
      'Düşürülseydi kırılırdı; sağlam — demek ki kimse düşürmedi (modus tollens).',
    ),
  ),
  FollowsQuestion(
    id: 'fw-timosha',
    difficulty: 2,
    given: [
      _p(
        V('seven'),
        'Тимоша сдал контрольную, решив 7 задач из 10.',
        'Timosha handed in the quiz having solved 7 problems out of 10.',
        'Mert sınav kâğıdını 10 sorudan 7’sini çözerek teslim etti.',
      ),
    ],
    background: const [
      PropSentence(
        Imp(V('seven'), Not(V('all'))),
        Tr(
          '7 из 10 — не все.',
          '7 of 10 is not all.',
          '10’da 7 hepsi değildir.',
        ),
      ),
    ],
    choices: [
      _p(V('tired'), 'Тимоша устал.', 'Timosha got tired.', 'Mert yoruldu.'),
      _p(
        Not(V('all')),
        'Тимоша решил не все задачи.',
        'Timosha did not solve every problem.',
        'Mert soruların hepsini çözmedi.',
      ),
      _p(
        V('late'),
        'Тимоша не успел.',
        'Timosha ran out of time.',
        'Mert’in süresi yetmedi.',
      ),
    ],
    explanation: const Tr(
      '7 из 10 — значит, не все. Почему — устал, не успел или не смог, — в условии не сказано.',
      '7 out of 10 means not all. Why — tired, out of time or stuck — is not said.',
      '10 sorudan 7’si, hepsi değil demektir. Nedeni — yoruldu mu, süre mi yetmedi, takıldı mı — söylenmiyor.',
    ),
  ),
  FollowsQuestion(
    id: 'fw-zhuzhelka',
    difficulty: 2,
    given: [
      _p(
        Imp(V('tea'), V('kind')),
        'Если напоить жужелку чаем, она подобреет.',
        'If you give the zhuzhelka tea, it becomes kind.',
        'Jujelkaya çay verirsen uysallaşır.',
      ),
      _p(
        Imp(V('kind'), V('pet')),
        'Добрую жужелку можно гладить.',
        'A kind zhuzhelka can be petted.',
        'Uysal bir jujelka okşanabilir.',
      ),
    ],
    choices: [
      _p(
        Imp(Not(V('tea')), Not(V('pet'))),
        'Если не поить жужелку чаем, гладить её нельзя.',
        'Without tea, the zhuzhelka cannot be petted.',
        'Çay olmadan jujelka okşanamaz.',
      ),
      _p(
        Imp(V('tea'), V('pet')),
        'После чая жужелку можно гладить.',
        'After tea the zhuzhelka can be petted.',
        'Çaydan sonra jujelka okşanabilir.',
      ),
      _p(
        And(Not(V('tea')), V('pet')),
        'Жужелку можно гладить и без чая.',
        'The zhuzhelka can be petted without tea.',
        'Jujelka çay olmadan da okşanabilir.',
      ),
    ],
    explanation: const Tr(
      'Чай → доброта → можно гладить. Без чая — неизвестно: подобреть она может и по другой причине.',
      'Tea → kindness → petting. Without tea it is unknown: it may turn kind for another reason.',
      'Çay → uysallık → okşanmak. Çaysız ne olacağı bilinmiyor: başka bir nedenle de uysallaşabilir.',
    ),
  ),
  FollowsQuestion(
    id: 'fw-fyrchik',
    difficulty: 3,
    given: [
      _p(
        Imp(V('glad'), V('sing')),
        'Если обрадовать фырчика, он споёт.',
        'If you make the fyrchik happy, it sings.',
        'Fırçiği mutlu edersen şarkı söyler.',
      ),
      _p(
        Imp(V('scratch'), V('glad')),
        'Фырчик радуется, когда ему чешут спинку.',
        'The fyrchik is happy when its back is scratched.',
        'Sırtını kaşıyınca fırçik mutlu olur.',
      ),
    ],
    choices: [
      _p(
        Imp(V('scratch'), V('sing')),
        'Если почесать фырчику спинку, он споёт.',
        'If you scratch the fyrchik’s back, it sings.',
        'Fırçiğin sırtını kaşırsan şarkı söyler.',
      ),
      _p(
        Imp(Not(V('scratch')), Not(V('sing'))),
        'Если не чесать фырчику спинку, он не споёт.',
        'If you do not scratch its back, it will not sing.',
        'Sırtını kaşımazsan şarkı söylemez.',
      ),
      _p(
        And(V('scratch'), Not(V('glad'))),
        'Фырчик не радуется, когда ему чешут спинку.',
        'The fyrchik is not happy when its back is scratched.',
        'Sırtını kaşıyınca fırçik mutlu olmaz.',
      ),
    ],
    explanation: const Tr(
      'Почесать → обрадуется → споёт. Петь фырчик может и по другим поводам, поэтому «не чесать — не споёт» не следует.',
      'Scratch → happy → sings. It may sing for other reasons, so “no scratch, no song” does not follow.',
      'Kaşımak → mutluluk → şarkı. Başka nedenlerle de şarkı söyleyebilir, bu yüzden “kaşımazsan şarkı yok” çıkmaz.',
    ),
  ),
];

// ── Вопросы автора ─────────────────────────────────────────────────────────
//
// Сюда встают вопросы владельца проекта. Пока список пуст, рубрика скрыта.

const _author = <Question>[];

/// Все вопросы.
final List<Question> bank = [
  ..._identity,
  ..._contradiction,
  ..._excludedMiddle,
  ..._sufficientReason,
  ..._follows,
  ..._syllogisms,
  ..._knights,
  ..._author,
];

List<Question> byCategory(Category c) => [
  for (final q in bank)
    if (q.category == c) q,
];

/// Рубрики, в которых есть вопросы (пустые не показываются).
List<Category> get activeCategories => [
  for (final c in Category.values)
    if (byCategory(c).isNotEmpty) c,
];
