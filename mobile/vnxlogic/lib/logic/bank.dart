// Банк вопросов vnxLOGIC: только логика — четыре закона и рыцари с лжецами.
// Все задачи свои; ответы вычисляются (Question.verify, test/bank_test.dart).
//
// Задачи с фигурами, числами и шифрами — в mobile/vnx_puzzles (для
// расширенной версии vnxMATH).

import 'questions.dart';

// ── Понятия ─────────────────────────────────────────────────────────────────

const _student = Term('студент', 'студенты', 'student', 'students');
const _honours = Term(
  'отличник',
  'отличники',
  'honours student',
  'honours students',
);
const _cat = Term('кот', 'коты', 'cat', 'cats');
const _vegetarian = Term(
  'вегетарианец',
  'вегетарианцы',
  'vegetarian',
  'vegetarians',
);
const _poet = Term('поэт', 'поэты', 'poet', 'poets');
const _dreamer = Term('мечтатель', 'мечтатели', 'dreamer', 'dreamers');

// Выдуманные существа: чтобы рассуждать по форме, а не по знанию мира.
const _blorg = Term('блорг', 'блорги', 'blorg', 'blorgs');
const _fewn = Term('фьюн', 'фьюны', 'fewn', 'fewns');
const _zipp = Term('зипп', 'зиппы', 'zipp', 'zipps');
const _trolk = Term('тролк', 'тролки', 'trolk', 'trolks');
const _murk = Term('мурк', 'мурки', 'murk', 'murks');
const _glim = Term('глим', 'глимы', 'glim', 'glims');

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
      Tr('Лук — овощ.', 'A bat is a mammal.'),
      Tr('Робин Гуд стрелял из лука.', 'Tom swung a bat at the ball.'),
      Tr('Значит, Робин Гуд стрелял из овоща.', 'So Tom swung a mammal.'),
    ],
    model: [Stmt(Quant.all, 1, 3), Stmt(Quant.all, 0, 2)],
    conclusion: Stmt(Quant.all, 0, 3),
    flaw: Flaw.equivocation,
    explanation: Tr(
      'Слово «лук» употреблено в двух смыслах: овощ и оружие. По закону тождества понятие должно сохранять один смысл на протяжении всего рассуждения.',
      '“Bat” is used in two senses: the animal and the club. By the law of identity a term must keep one meaning throughout the reasoning.',
    ),
  ),
  EquivocationQuestion(
    id: 'id-mouse',
    difficulty: 1,
    terms: 4,
    split: 2,
    merged: 1,
    lines: [
      Tr('Мышь — грызун.', 'A mouse is a rodent.'),
      Tr(
        'К компьютеру подключена мышь.',
        'A mouse is plugged into the computer.',
      ),
      Tr(
        'Значит, к компьютеру подключён грызун.',
        'So a rodent is plugged into the computer.',
      ),
    ],
    model: [Stmt(Quant.all, 1, 3), Stmt(Quant.all, 0, 2)],
    conclusion: Stmt(Quant.all, 0, 3),
    flaw: Flaw.equivocation,
    explanation: Tr(
      'Первая «мышь» — животное, вторая — устройство. Это два разных понятия под одним словом: вывод держится только на подмене.',
      'The first “mouse” is an animal, the second a device. Two different concepts share one word: the conclusion rests on the swap.',
    ),
  ),
  EquivocationQuestion(
    id: 'id-whales',
    difficulty: 1,
    terms: 4,
    lines: [
      Tr('Все киты — млекопитающие.', 'All whales are mammals.'),
      Tr('Все млекопитающие дышат воздухом.', 'All mammals breathe air.'),
      Tr('Значит, все киты дышат воздухом.', 'So all whales breathe air.'),
    ],
    model: [Stmt(Quant.all, 0, 1), Stmt(Quant.all, 1, 3)],
    conclusion: Stmt(Quant.all, 0, 3),
    flaw: Flaw.none,
    explanation: Tr(
      'Слово «млекопитающие» в обеих посылках означает одно и то же, и вывод следует: киты входят в млекопитающих, а те — в дышащих воздухом.',
      '“Mammals” means the same in both premises, and the conclusion follows: whales are among mammals, and mammals among air-breathers.',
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
      ),
      Tr('Эта певица — звезда.', 'This singer is a star.'),
      Tr(
        'Значит, эта певица светит собственным светом.',
        'So this singer shines with her own light.',
      ),
    ],
    model: [Stmt(Quant.all, 1, 3), Stmt(Quant.all, 0, 2)],
    conclusion: Stmt(Quant.all, 0, 3),
    flaw: Flaw.equivocation,
    explanation: Tr(
      'В первой посылке «звезда» — небесное тело, во второй — знаменитость. Средний термин раздвоился, и связи между посылками нет.',
      'In the first premise a “star” is a celestial body, in the second a celebrity. The middle term splits in two, so the premises do not connect.',
    ),
  ),
  EquivocationQuestion(
    id: 'id-power',
    difficulty: 2,
    terms: 4,
    split: 2,
    merged: 1,
    lines: [
      Tr('Знание — сила.', 'Knowledge is power.'),
      Tr('Сила измеряется в ньютонах.', 'Power is measured in watts.'),
      Tr(
        'Значит, знание измеряется в ньютонах.',
        'So knowledge is measured in watts.',
      ),
    ],
    model: [Stmt(Quant.all, 0, 1), Stmt(Quant.all, 2, 3)],
    conclusion: Stmt(Quant.all, 0, 3),
    flaw: Flaw.equivocation,
    explanation: Tr(
      '«Сила» в первой посылке — влияние, возможность действовать; во второй — физическая величина. Понятие подменено.',
      '“Power” in the first premise means influence; in the second it is a physical quantity. The concept has been swapped.',
    ),
  ),
  EquivocationQuestion(
    id: 'id-milk',
    difficulty: 2,
    terms: 4,
    lines: [
      Tr('Все кошки любят молоко.', 'All cats like milk.'),
      Tr('Мой сосед любит молоко.', 'My neighbour likes milk.'),
      Tr('Значит, мой сосед — кошка.', 'So my neighbour is a cat.'),
    ],
    model: [Stmt(Quant.all, 3, 1), Stmt(Quant.all, 0, 1)],
    conclusion: Stmt(Quant.all, 0, 3),
    flaw: Flaw.nonSequitur,
    explanation: Tr(
      'Слова здесь не меняют смысла — ошибка в форме. Молоко любят не только кошки, поэтому из любви к молоку не следует, что сосед — кошка.',
      'No word changes meaning here — the flaw is in the form. Cats are not the only ones who like milk, so liking milk does not make the neighbour a cat.',
    ),
  ),
  EquivocationQuestion(
    id: 'id-spring',
    difficulty: 3,
    terms: 4,
    split: 2,
    merged: 1,
    lines: [
      Tr('Ключ открывает замок.', 'A spring stretches when you pull it.'),
      Tr('Этот родник — ключ.', 'This stream begins at a spring.'),
      Tr(
        'Значит, этот родник открывает замок.',
        'So this stream begins at something that stretches when pulled.',
      ),
    ],
    model: [Stmt(Quant.all, 1, 3), Stmt(Quant.all, 0, 2)],
    conclusion: Stmt(Quant.all, 0, 3),
    flaw: Flaw.equivocation,
    explanation: Tr(
      '«Ключ» — и инструмент для замка, и источник воды. Рассуждение выглядит правильным только потому, что два понятия названы одним словом.',
      'A “spring” is both a coil and a water source. The reasoning only looks valid because two concepts carry the same name.',
    ),
  ),
  EquivocationQuestion(
    id: 'id-sharks',
    difficulty: 3,
    terms: 4,
    lines: [
      Tr('Ни одна рыба не дышит лёгкими.', 'No fish breathes with lungs.'),
      Tr('Все акулы — рыбы.', 'All sharks are fish.'),
      Tr(
        'Значит, ни одна акула не дышит лёгкими.',
        'So no shark breathes with lungs.',
      ),
    ],
    model: [Stmt(Quant.no, 1, 3), Stmt(Quant.all, 0, 1)],
    conclusion: Stmt(Quant.no, 0, 3),
    flaw: Flaw.none,
    explanation: Tr(
      '«Рыбы» в обеих посылках — одно понятие. Акулы входят в рыб, а ни одна рыба не дышит лёгкими — значит, и акулы тоже.',
      '“Fish” is one concept in both premises. Sharks are fish, and no fish breathes with lungs — so neither does any shark.',
    ),
  ),
  EquivocationQuestion(
    id: 'id-champions',
    difficulty: 3,
    terms: 4,
    lines: [
      Tr('Некоторые студенты — спортсмены.', 'Some students are athletes.'),
      Tr('Некоторые спортсмены — чемпионы.', 'Some athletes are champions.'),
      Tr(
        'Значит, некоторые студенты — чемпионы.',
        'So some students are champions.',
      ),
    ],
    model: [Stmt(Quant.some, 0, 1), Stmt(Quant.some, 1, 3)],
    conclusion: Stmt(Quant.some, 0, 3),
    flaw: Flaw.nonSequitur,
    explanation: Tr(
      'Смысл слов не меняется, но вывод не обоснован: спортсмены-студенты и спортсмены-чемпионы могут быть разными людьми.',
      'No word changes meaning, but the conclusion is unfounded: the student athletes and the champion athletes may be different people.',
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
    ),
  ),
  const PairQuestion(
    id: 'nc-rain',
    difficulty: 1,
    bothFalse: false,
    possible: false,
    a: PropSentence(
      V('rain'),
      Tr('Сейчас здесь идёт дождь.', 'It is raining here now.'),
    ),
    b: PropSentence(
      Not(V('rain')),
      Tr('Сейчас здесь не идёт дождь.', 'It is not raining here now.'),
    ),
    explanation: Tr(
      'Утверждение и его отрицание об одном и том же, в одно время и в одном месте, не могут быть истинны вместе — это и есть закон противоречия.',
      'A statement and its negation about the same thing, at the same time and place, cannot both be true — that is the law of non-contradiction.',
    ),
  ),
  const PairQuestion(
    id: 'nc-door',
    difficulty: 1,
    bothFalse: false,
    possible: false,
    a: PropSentence(
      V('open'),
      Tr('Эта дверь сейчас открыта.', 'This door is open now.'),
    ),
    b: PropSentence(
      Not(V('open')),
      Tr('Эта дверь сейчас закрыта.', 'This door is closed now.'),
    ),
    explanation: Tr(
      '«Закрыта» здесь значит «не открыта». Об одной двери в один момент нельзя истинно сказать и то, и другое.',
      'Here “closed” means “not open”. You cannot truly say both about one door at one moment.',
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
      ),
    ),
    b: PropSentence(
      And(V('rain'), Not(V('cancel'))),
      Tr(
        'Дождь пошёл, а матч не отменили.',
        'It rained, and the match was not called off.',
      ),
    ),
    explanation: Tr(
      'Второе утверждение описывает ровно тот случай, когда первое ложно: условие выполнено, а следствия нет. Вместе они истинны быть не могут.',
      'The second statement describes exactly the case in which the first is false: the condition holds, the consequence does not. They cannot both be true.',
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
      ),
    ),
    b: PropSentence(
      Not(V('a')),
      Tr('Аня на встречу не придёт.', 'Anna will not come to the meeting.'),
    ),
    explanation: Tr(
      'Противоречия нет: оба утверждения истинны, если придёт Боря. Звучит как спор, но второе лишь уточняет первое.',
      'No contradiction: both are true if Boris comes. It sounds like a dispute, but the second only narrows the first.',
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
    ),
  ),
  const PairQuestion(
    id: 'em-even',
    difficulty: 1,
    bothFalse: true,
    possible: false,
    a: PropSentence(
      V('even'),
      Tr('Число 7 — чётное.', 'The number 7 is even.'),
    ),
    b: PropSentence(
      Not(V('even')),
      Tr('Число 7 — нечётное.', 'The number 7 is odd.'),
    ),
    explanation: Tr(
      'Целое число либо чётное, либо нечётное — третьего не дано. Значит, одно из утверждений истинно (здесь — второе).',
      'A whole number is either even or odd — there is no third option. So one of the statements is true (here, the second).',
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
      ),
    ),
    b: PropSentence(
      And(V('rain'), Not(V('cancel'))),
      Tr(
        'Дождь пошёл, а матч не отменили.',
        'It rained, and the match was not called off.',
      ),
    ),
    explanation: Tr(
      'Второе утверждение — точное отрицание первого. Из утверждения и его отрицания одно всегда истинно, поэтому оба ложными быть не могут.',
      'The second statement is the exact negation of the first. Of a statement and its negation one is always true, so they cannot both be false.',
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
    ),
  ),
  const NegationQuestion(
    id: 'neg-and',
    difficulty: 2,
    statement: PropSentence(
      And(V('rain'), V('wind')),
      Tr('Идёт дождь, и дует ветер.', 'It is raining and the wind is blowing.'),
    ),
    choices: [
      PropSentence(
        And(Not(V('rain')), Not(V('wind'))),
        Tr('Дождя нет, и ветра нет.', 'There is no rain and no wind.'),
      ),
      PropSentence(
        Or(Not(V('rain')), Not(V('wind'))),
        Tr(
          'Дождя нет или ветра нет.',
          'Either there is no rain or there is no wind.',
        ),
      ),
      PropSentence(
        And(V('rain'), Not(V('wind'))),
        Tr('Дождь идёт, а ветра нет.', 'It is raining but there is no wind.'),
      ),
      PropSentence(Not(V('wind')), Tr('Ветра нет.', 'There is no wind.')),
    ],
    explanation: Tr(
      '«A и B» ложно, когда не выполнено хотя бы одно: «не A или не B». Остальные варианты описывают лишь отдельные случаи.',
      '“A and B” is false when at least one fails: “not A or not B”. The other options describe only particular cases.',
    ),
  ),
  const NegationQuestion(
    id: 'neg-or',
    difficulty: 2,
    statement: PropSentence(
      Or(V('a'), V('b')),
      Tr('Придёт Аня или Боря.', 'Anna or Boris will come.'),
    ),
    choices: [
      PropSentence(
        Or(Not(V('a')), Not(V('b'))),
        Tr(
          'Аня не придёт или Боря не придёт.',
          'Anna will not come or Boris will not come.',
        ),
      ),
      PropSentence(
        Or(And(V('a'), Not(V('b'))), And(Not(V('a')), V('b'))),
        Tr('Придёт кто-то один из них.', 'Exactly one of them will come.'),
      ),
      PropSentence(
        And(Not(V('a')), Not(V('b'))),
        Tr('Не придёт ни Аня, ни Боря.', 'Neither Anna nor Boris will come.'),
      ),
      PropSentence(And(V('a'), V('b')), Tr('Придут оба.', 'Both will come.')),
    ],
    explanation: Tr(
      '«A или B» ложно, только когда ложны оба: «ни A, ни B».',
      '“A or B” is false only when both are false: “neither A nor B”.',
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
      ),
    ),
    choices: [
      PropSentence(
        Imp(Not(V('exam')), Not(V('grant'))),
        Tr(
          'Если не сдашь на отлично, не получишь повышенную стипендию.',
          'If you do not get top marks, you will not get a higher grant.',
        ),
      ),
      PropSentence(
        And(V('exam'), Not(V('grant'))),
        Tr(
          'Сдашь на отлично, но повышенную стипендию не получишь.',
          'You will get top marks but no higher grant.',
        ),
      ),
      PropSentence(
        And(Not(V('exam')), V('grant')),
        Tr(
          'Получишь повышенную стипендию, не сдав на отлично.',
          'You will get a higher grant without top marks.',
        ),
      ),
      PropSentence(
        Not(V('exam')),
        Tr('Не сдашь на отлично.', 'You will not get top marks.'),
      ),
    ],
    explanation: Tr(
      'Обещание «если A, то B» нарушено только в одном случае: A случилось, а B — нет. Остальные варианты обещанию не противоречат.',
      'The promise “if A then B” is broken in one case only: A happened and B did not. The other options do not contradict the promise.',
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
        ),
      ),
      PropSentence(_rain, Tr('Идёт дождь.', 'It is raining.')),
    ],
    conclusion: PropSentence(
      _wet,
      Tr('Асфальт мокрый.', 'The pavement is wet.'),
    ),
    verdict: Verdict.yes,
    explanation: Tr(
      'Условие выполнено — значит, выполнено и следствие. Это правильная форма вывода (modus ponens).',
      'The condition holds, so the consequence holds. This is a valid form of inference (modus ponens).',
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
        ),
      ),
      PropSentence(
        Not(V('bag')),
        Tr('В сумке ключей нет.', 'The keys are not in the bag.'),
      ),
    ],
    conclusion: PropSentence(
      V('coat'),
      Tr('Ключи в куртке.', 'The keys are in the coat.'),
    ),
    verdict: Verdict.yes,
    explanation: Tr(
      'Из двух вариантов один отпал — остаётся второй. Основание для вывода достаточное.',
      'Of two options one is ruled out — the other remains. The grounds are sufficient.',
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
        ),
      ),
      PropSentence(V('on'), Tr('Лампу включили.', 'The lamp was switched on.')),
    ],
    conclusion: PropSentence(
      Not(V('light')),
      Tr('В комнате темно.', 'The room is dark.'),
    ),
    verdict: Verdict.no,
    explanation: Tr(
      'Из посылок следует обратное: в комнате светло. Значит, утверждение «в комнате темно» ложно.',
      'The premises imply the opposite: the room is light. So “the room is dark” is false.',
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
        ),
      ),
      PropSentence(Not(_wet), Tr('Асфальт сухой.', 'The pavement is dry.')),
    ],
    conclusion: PropSentence(
      Not(_rain),
      Tr('Дождя нет.', 'It is not raining.'),
    ),
    verdict: Verdict.yes,
    explanation: Tr(
      'Если бы шёл дождь, асфальт был бы мокрым. Он сухой — значит, дождя нет (modus tollens).',
      'If it were raining, the pavement would be wet. It is dry — so it is not raining (modus tollens).',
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
        ),
      ),
      PropSentence(_wet, Tr('Асфальт мокрый.', 'The pavement is wet.')),
    ],
    conclusion: PropSentence(_rain, Tr('Идёт дождь.', 'It is raining.')),
    verdict: Verdict.cannotTell,
    explanation: Tr(
      'Асфальт мог намокнуть и по другой причине — например, его полили. Следствие не даёт достаточного основания для причины.',
      'The pavement may be wet for another reason — someone may have hosed it. The consequence is no sufficient ground for the cause.',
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
        ),
      ),
      PropSentence(
        Not(V('alarm')),
        Tr('Аня не поставила будильник.', 'Anna did not set an alarm.'),
      ),
    ],
    conclusion: PropSentence(
      Not(V('time')),
      Tr('Аня проснётся не вовремя.', 'Anna will not wake up on time.'),
    ),
    verdict: Verdict.cannotTell,
    explanation: Tr(
      'Без будильника Аня всё равно может проснуться вовремя. Посылки об этом случае ничего не говорят.',
      'Without an alarm Anna may still wake up on time. The premises say nothing about that case.',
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
        ),
      ),
      PropSentence(
        Imp(V('pass'), V('sea')),
        Tr(
          'Если Боря сдаст экзамен, он поедет на море.',
          'If Boris passes the exam, he will go to the seaside.',
        ),
      ),
      PropSentence(
        Not(V('sea')),
        Tr('Боря не поехал на море.', 'Boris did not go to the seaside.'),
      ),
    ],
    conclusion: PropSentence(
      Not(V('learn')),
      Tr('Боря не выучил билеты.', 'Boris did not learn the material.'),
    ),
    verdict: Verdict.yes,
    explanation: Tr(
      'Выучил бы — сдал бы, сдал бы — поехал бы. Не поехал — значит, не сдал, а значит, и не выучил.',
      'Had he learned, he would have passed; had he passed, he would have gone. He did not go — so he did not pass, and so he did not learn.',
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
    ),
  ),
];

// ── Правила силлогизма ─────────────────────────────────────────────────────
//
// Понятия: 0 — меньший термин (субъект вывода), 1 — средний, 2 — больший
// (предикат вывода); 3 — средний во втором смысле (учетверение терминов).

Tr _t(String ru, String en) => Tr(ru, en);

final _syllogisms = <Question>[
  SyllogismRuleQuestion(
    id: 'sy-socrates',
    difficulty: 1,
    terms: 3,
    choices: const [3, 0, 2, 4],
    lines: [
      _t('Все люди смертны.', 'All humans are mortal.'),
      _t('Сократ — человек.', 'Socrates is a human.'),
      _t('Значит, Сократ смертен.', 'So Socrates is mortal.'),
    ],
    major: const Stmt(Quant.all, 1, 2),
    minor: const Stmt(Quant.all, 0, 1),
    conclusion: const Stmt(Quant.all, 0, 2),
    explanation: _t(
      'Классический силлогизм Аристотеля. Три термина (Сократ, люди, смертные), средний «люди» распределён в первой посылке, обе посылки общеутвердительные — все семь правил соблюдены.',
      'Aristotle’s classic syllogism. Three terms (Socrates, humans, mortals), the middle term “humans” is distributed in the first premise, both premises are universal affirmative — all seven rules hold.',
    ),
  ),
  SyllogismRuleQuestion(
    id: 'sy-sharks',
    difficulty: 1,
    terms: 3,
    choices: const [4, 2, 0, 5],
    lines: [
      _t('Ни одна рыба не дышит лёгкими.', 'No fish breathes with lungs.'),
      _t('Все акулы — рыбы.', 'All sharks are fish.'),
      _t(
        'Значит, ни одна акула не дышит лёгкими.',
        'So no shark breathes with lungs.',
      ),
    ],
    major: const Stmt(Quant.no, 1, 2),
    minor: const Stmt(Quant.all, 0, 1),
    conclusion: const Stmt(Quant.no, 0, 2),
    explanation: _t(
      'Одна посылка отрицательная — и вывод отрицательный (правило 5 соблюдено). Средний термин «рыбы» распределён в первой посылке: в общеотрицательном суждении распределены оба термина. Вывод верен.',
      'One premise is negative and so is the conclusion (rule 5 holds). The middle term “fish” is distributed in the first premise: a universal negative distributes both its terms. The conclusion is valid.',
    ),
  ),
  SyllogismRuleQuestion(
    id: 'sy-mammals',
    difficulty: 1,
    terms: 3,
    choices: const [2, 4, 7, 0],
    lines: [
      _t('Все кошки — млекопитающие.', 'All cats are mammals.'),
      _t('Все собаки — млекопитающие.', 'All dogs are mammals.'),
      _t('Значит, все собаки — кошки.', 'So all dogs are cats.'),
    ],
    major: const Stmt(Quant.all, 2, 1),
    minor: const Stmt(Quant.all, 0, 1),
    conclusion: const Stmt(Quant.all, 0, 2),
    explanation: _t(
      'Средний термин «млекопитающие» оба раза стоит в сказуемом общеутвердительного суждения и не распределён: посылки говорят лишь о части млекопитающих. Связи между кошками и собаками нет.',
      'The middle term “mammals” is the predicate of a universal affirmative both times, so it is undistributed: the premises speak only of some mammals. Cats and dogs never get connected.',
    ),
  ),
  SyllogismRuleQuestion(
    id: 'sy-whales-lungs',
    difficulty: 1,
    terms: 3,
    choices: const [0, 4, 6, 2],
    lines: [
      _t('Ни одна рыба не дышит лёгкими.', 'No fish breathes with lungs.'),
      _t('Ни один кит не рыба.', 'No whale is a fish.'),
      _t(
        'Значит, ни один кит не дышит лёгкими.',
        'So no whale breathes with lungs.',
      ),
    ],
    major: const Stmt(Quant.no, 1, 2),
    minor: const Stmt(Quant.no, 0, 1),
    conclusion: const Stmt(Quant.no, 0, 2),
    explanation: _t(
      'Обе посылки отрицательные: из того, что ни киты, ни дышащие лёгкими не совпадают с рыбами, ничего не следует о китах и лёгких. А киты на самом деле дышат лёгкими.',
      'Both premises are negative: knowing that neither whales nor lung-breathers coincide with fish tells nothing about whales and lungs. In fact whales do breathe with lungs.',
    ),
  ),
  SyllogismRuleQuestion(
    id: 'sy-bees',
    difficulty: 2,
    terms: 3,
    choices: const [7, 6, 0, 3],
    lines: [
      _t('Все пчёлы делают мёд.', 'All bees make honey.'),
      _t('Некоторые насекомые — пчёлы.', 'Some insects are bees.'),
      _t(
        'Значит, некоторые насекомые делают мёд.',
        'So some insects make honey.',
      ),
    ],
    major: const Stmt(Quant.all, 1, 2),
    minor: const Stmt(Quant.some, 0, 1),
    conclusion: const Stmt(Quant.some, 0, 2),
    explanation: _t(
      'Одна посылка частная — и вывод частный («некоторые насекомые»), правило 7 соблюдено. Средний термин «пчёлы» распределён в первой посылке. Вывод верен.',
      'One premise is particular and so is the conclusion (“some insects”) — rule 7 holds. The middle term “bees” is distributed in the first premise. The conclusion is valid.',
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
      ),
      _t(
        'Все кролики питаются только травой.',
        'All rabbits live on grass alone.',
      ),
      _t('Значит, все кролики — хищники.', 'So all rabbits are predators.'),
    ],
    major: const Stmt(Quant.no, 2, 1),
    minor: const Stmt(Quant.all, 0, 1),
    conclusion: const Stmt(Quant.all, 0, 2),
    explanation: _t(
      'Одна посылка отрицательная, а вывод утвердительный. Из этих посылок следует обратное: ни один кролик не хищник.',
      'One premise is negative but the conclusion is affirmative. These premises imply the opposite: no rabbit is a predator.',
    ),
  ),
  SyllogismRuleQuestion(
    id: 'sy-students',
    difficulty: 2,
    terms: 3,
    choices: const [4, 6, 5, 0],
    lines: [
      _t('Некоторые студенты — спортсмены.', 'Some students are athletes.'),
      _t(
        'Некоторые спортсмены — отличники.',
        'Some athletes are honours students.',
      ),
      _t(
        'Значит, некоторые студенты — отличники.',
        'So some students are honours students.',
      ),
    ],
    major: const Stmt(Quant.some, 1, 2),
    minor: const Stmt(Quant.some, 0, 1),
    conclusion: const Stmt(Quant.some, 0, 2),
    explanation: _t(
      'Обе посылки частные — из них вывод не следует. Заодно и средний термин «спортсмены» ни разу не распределён (правило 2): спортсмены-студенты и спортсмены-отличники могут быть разными людьми.',
      'Both premises are particular, so nothing follows. The middle term “athletes” is never distributed either (rule 2): the student athletes and the honours athletes may be different people.',
    ),
  ),
  SyllogismRuleQuestion(
    id: 'sy-poets',
    difficulty: 2,
    terms: 3,
    choices: const [0, 7, 2, 4],
    lines: [
      _t('Все поэты — мечтатели.', 'All poets are dreamers.'),
      _t('Некоторые мечтатели — лентяи.', 'Some dreamers are idlers.'),
      _t('Значит, некоторые поэты — лентяи.', 'So some poets are idlers.'),
    ],
    major: const Stmt(Quant.some, 1, 2),
    minor: const Stmt(Quant.all, 0, 1),
    conclusion: const Stmt(Quant.some, 0, 2),
    explanation: _t(
      'Средний термин «мечтатели» не распределён: в первой посылке он сказуемое общеутвердительного суждения, во второй — подлежащее частного. Лентяи могут оказаться мечтателями, которые не поэты.',
      'The middle term “dreamers” is undistributed: the predicate of a universal affirmative, then the subject of a particular. The idlers may be dreamers who are not poets.',
    ),
  ),
  SyllogismRuleQuestion(
    id: 'sy-birds',
    difficulty: 2,
    terms: 3,
    choices: const [6, 7, 2, 0],
    lines: [
      _t('Все птицы откладывают яйца.', 'All birds lay eggs.'),
      _t('Некоторые животные — птицы.', 'Some animals are birds.'),
      _t('Значит, все животные откладывают яйца.', 'So all animals lay eggs.'),
    ],
    major: const Stmt(Quant.all, 1, 2),
    minor: const Stmt(Quant.some, 0, 1),
    conclusion: const Stmt(Quant.all, 0, 2),
    explanation: _t(
      'Посылка о части животных («некоторые»), а вывод обо всех. При частной посылке вывод может быть только частным: «некоторые животные откладывают яйца». Заодно нарушено и правило 3: «животные» распределены только в выводе.',
      'One premise is about some animals, the conclusion about all. With a particular premise the conclusion can only be particular: “some animals lay eggs”. Rule 3 is broken too: “animals” is distributed only in the conclusion.',
    ),
  ),
  SyllogismRuleQuestion(
    id: 'sy-cats-animals',
    difficulty: 3,
    terms: 3,
    choices: const [5, 3, 4, 0],
    lines: [
      _t('Все кошки — животные.', 'All cats are animals.'),
      _t('Ни одна собака не кошка.', 'No dog is a cat.'),
      _t('Значит, ни одна собака не животное.', 'So no dog is an animal.'),
    ],
    major: const Stmt(Quant.all, 1, 2),
    minor: const Stmt(Quant.no, 0, 1),
    conclusion: const Stmt(Quant.no, 0, 2),
    explanation: _t(
      '«Животные» в выводе распределены (вывод говорит обо всех животных), а в посылке — нет: «все кошки — животные» говорит лишь о части животных. Это нарушение правила 3.',
      '“Animals” is distributed in the conclusion (it speaks of all animals) but not in the premise: “all cats are animals” speaks only of some animals. That breaks rule 3.',
    ),
  ),
  SyllogismRuleQuestion(
    id: 'sy-water',
    difficulty: 3,
    terms: 3,
    choices: const [2, 0, 3, 6],
    lines: [
      _t('Все киты — млекопитающие.', 'All whales are mammals.'),
      _t('Все киты живут в воде.', 'All whales live in water.'),
      _t(
        'Значит, все, кто живёт в воде, — млекопитающие.',
        'So everyone who lives in water is a mammal.',
      ),
    ],
    major: const Stmt(Quant.all, 1, 2),
    minor: const Stmt(Quant.all, 1, 0),
    conclusion: const Stmt(Quant.all, 0, 2),
    explanation: _t(
      'Вывод говорит обо всех, кто живёт в воде, а посылка «все киты живут в воде» — лишь о части живущих в воде. Термин распределён только в выводе (правило 3).',
      'The conclusion speaks of everyone living in water, but “all whales live in water” covers only some of them. The term is distributed only in the conclusion (rule 3).',
    ),
  ),
  SyllogismRuleQuestion(
    id: 'sy-cowards',
    difficulty: 3,
    terms: 3,
    choices: const [5, 6, 0, 3],
    lines: [
      _t('Ни один трус не герой.', 'No coward is a hero.'),
      _t('Некоторые солдаты — трусы.', 'Some soldiers are cowards.'),
      _t(
        'Значит, некоторые солдаты — не герои.',
        'So some soldiers are not heroes.',
      ),
    ],
    major: const Stmt(Quant.no, 1, 2),
    minor: const Stmt(Quant.some, 0, 1),
    conclusion: const Stmt(Quant.someNot, 0, 2),
    explanation: _t(
      'Посылка отрицательная — вывод отрицательный; посылка частная — вывод частный; средний «трусы» распределён в первой посылке. Все правила соблюдены.',
      'A negative premise gives a negative conclusion, a particular premise a particular one, and the middle “cowards” is distributed in the first premise. All rules hold.',
    ),
  ),
  SyllogismRuleQuestion(
    id: 'sy-stars',
    difficulty: 3,
    terms: 4,
    choices: const [2, 1, 0, 7],
    lines: [
      _t('Звёзды — раскалённые газовые шары.', 'Stars are balls of hot gas.'),
      _t('Эта актриса — звезда.', 'This actress is a star.'),
      _t(
        'Значит, эта актриса — газовый шар.',
        'So this actress is a ball of gas.',
      ),
    ],
    major: const Stmt(Quant.all, 1, 2),
    minor: const Stmt(Quant.all, 0, 3),
    conclusion: const Stmt(Quant.all, 0, 2),
    explanation: _t(
      '«Звезда» в посылках — два разных понятия: небесное тело и знаменитость. Терминов получилось четыре — «учетверение терминов», то есть нарушение закона тождества.',
      '“Star” stands for two concepts in the premises: a celestial body and a celebrity. That makes four terms — the “four-term fallacy”, a breach of the law of identity.',
    ),
  ),
];

// ── Рыцари и лжецы ─────────────────────────────────────────────────────────

const _anna = Tr('Аня', 'Anna');
const _boris = Tr('Боря', 'Boris');
const _vika = Tr('Вика', 'Vika');

const _two = [
  (Tr('Только Аня', 'Only Anna'), [true, false]),
  (Tr('Только Боря', 'Only Boris'), [false, true]),
  (Tr('Оба', 'Both'), [true, true]),
  (Tr('Никто', 'Neither'), [false, false]),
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
        Tr('Аня: «Боря — лжец».', 'Anna: “Boris is a knave.”'),
      ),
      Claim(
        1,
        Both(Knight(0), Knight(1)),
        Tr('Боря: «Мы оба рыцари».', 'Boris: “We are both knights.”'),
      ),
    ],
    explanation: Tr(
      'Если бы Боря был рыцарем, рыцарем была бы и Аня — но она называет его лжецом. Значит, Боря лжёт, а Аня сказала правду.',
      'If Boris were a knight, Anna would be one too — yet she calls him a knave. So Boris lies and Anna told the truth.',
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
        ),
      ),
    ],
    explanation: Tr(
      'Рыцарь не назовёт себя лжецом, значит, Аня лжёт. Тогда «мы оба лжецы» — ложь, и Боря рыцарь.',
      'A knight never calls himself a knave, so Anna lies. Then “we are both knaves” is false, and Boris is a knight.',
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
        ),
      ),
    ],
    explanation: Tr(
      'Если Аня лжёт, её слова были бы правдой — противоречие. Значит, Аня рыцарь, и лжец среди них — Боря.',
      'If Anna lied, her words would be true — a contradiction. So Anna is a knight, and the knave is Boris.',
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
          'Anna: “Boris and I are the same kind.”',
        ),
      ),
      Claim(
        1,
        Knave(0),
        Tr('Боря: «Аня — лжец».', 'Boris: “Anna is a knave.”'),
      ),
    ],
    explanation: Tr(
      'Слова Бори и Ани противоречат друг другу, значит, они разного типа — и Аня солгала. Боря рыцарь.',
      'Their words contradict each other, so they are of different kinds — and Anna lied. Boris is a knight.',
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
        ),
      ),
      Claim(
        1,
        Knight(0),
        Tr(
          'Боря: «Аня говорит правду».',
          'Boris: “Anna is telling the truth.”',
        ),
      ),
    ],
    explanation: Tr(
      'Боря и Аня одного типа: он подтверждает её слова. Тогда рыцарей либо двое, либо ни одного — «ровно один» ложно. Значит, оба лжецы.',
      'Boris and Anna are of the same kind: he backs her words. So there are two knights or none — “exactly one” is false. Both are knaves.',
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
          'Anna: “Boris and I are the same kind.”',
        ),
      ),
      Claim(
        1,
        Knight(0),
        Tr('Боря: «Аня — рыцарь».', 'Boris: “Anna is a knight.”'),
      ),
    ],
    explanation: Tr(
      'Если Аня лжёт, то они разного типа, и Боря — рыцарь; но рыцарь не назвал бы лжеца рыцарем. Значит, Аня рыцарь, а Боря одного с ней типа.',
      'If Anna lied, they would differ and Boris would be a knight; but a knight would not call a knave a knight. So Anna is a knight, and Boris is her kind.',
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
        ),
      ),
      Claim(1, Knave(0), Tr('Боря: «Аня лжёт».', 'Boris: “Anna is lying.”')),
      Claim(
        2,
        Knight(0),
        Tr('Вика: «Аня говорит правду».', 'Vika: “Anna is telling the truth.”'),
      ),
    ],
    choices: [
      (Tr('Только Боря', 'Only Boris'), [false, true, false]),
      (Tr('Только Аня', 'Only Anna'), [true, false, false]),
      (Tr('Аня и Вика', 'Anna and Vika'), [true, false, true]),
      (Tr('Никто', 'No one'), [false, false, false]),
    ],
    explanation: Tr(
      'Вика заодно с Аней, Боря против. Если Аня рыцарь, то рыцарь и Вика — но Аня назвала Вику лжецом. Значит, Аня и Вика лгут, а Боря прав.',
      'Vika backs Anna, Boris opposes her. If Anna were a knight, so would Vika be — but Anna called Vika a knave. So Anna and Vika lie, and Boris is right.',
    ),
  ),
  KnightsQuestion(
    id: 'kn-three-chain',
    difficulty: 3,
    people: [_anna, _boris, _vika],
    answer: 0,
    claims: [
      Claim(0, Knave(2), Tr('Аня: «Вика — лжец».', 'Anna: “Vika is a knave.”')),
      Claim(
        1,
        SameKind(0, 2),
        Tr(
          'Боря: «Аня и Вика одного типа».',
          'Boris: “Anna and Vika are the same kind.”',
        ),
      ),
      Claim(
        2,
        Knight(1),
        Tr('Вика: «Боря — рыцарь».', 'Vika: “Boris is a knight.”'),
      ),
    ],
    choices: [
      (Tr('Только Аня', 'Only Anna'), [true, false, false]),
      (Tr('Только Вика', 'Only Vika'), [false, false, true]),
      (Tr('Боря и Вика', 'Boris and Vika'), [false, true, true]),
      (Tr('Все трое', 'All three'), [true, true, true]),
    ],
    explanation: Tr(
      'Аня и Вика разного типа: одна называет другую лжецом. Значит, Боря солгал, а Вика, которая за него ручается, тоже лжёт. Рыцарь — Аня.',
      'Anna and Vika are of different kinds, since one calls the other a knave. So Boris lied, and Vika, who vouches for him, lies too. Anna is the knight.',
    ),
  ),
  KnightsQuestion(
    id: 'kn-three-both',
    difficulty: 3,
    people: [_anna, _boris, _vika],
    answer: 1,
    claims: [
      Claim(0, Knave(2), Tr('Аня: «Вика — лжец».', 'Anna: “Vika is a knave.”')),
      Claim(
        1,
        Both(Knight(0), Knight(2)),
        Tr(
          'Боря: «Аня и Вика — обе рыцари».',
          'Boris: “Anna and Vika are both knights.”',
        ),
      ),
      Claim(
        2,
        Knave(1),
        Tr('Вика: «Боря — лжец».', 'Vika: “Boris is a knave.”'),
      ),
    ],
    choices: [
      (Tr('Только Аня', 'Only Anna'), [true, false, false]),
      (Tr('Только Вика', 'Only Vika'), [false, false, true]),
      (Tr('Аня и Боря', 'Anna and Boris'), [true, true, false]),
      (Tr('Никто', 'No one'), [false, false, false]),
    ],
    explanation: Tr(
      'Аня и Вика разного типа, поэтому обе рыцарями быть не могут — Боря солгал. Вика назвала его лжецом и сказала правду, значит, она рыцарь, а Аня лжёт.',
      'Anna and Vika are of different kinds, so they cannot both be knights — Boris lied. Vika called him a knave and told the truth, so she is a knight and Anna lies.',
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
        ),
      ),
      Claim(
        1,
        Knight(2),
        Tr('Боря: «Вика — рыцарь».', 'Boris: “Vika is a knight.”'),
      ),
      Claim(2, Knave(0), Tr('Вика: «Аня — лжец».', 'Vika: “Anna is a knave.”')),
    ],
    choices: [
      (Tr('Только Аня', 'Only Anna'), [true, false, false]),
      (Tr('Боря и Вика', 'Boris and Vika'), [false, true, true]),
      (Tr('Все трое', 'All three'), [true, true, true]),
      (Tr('Только Вика', 'Only Vika'), [false, false, true]),
    ],
    explanation: Tr(
      'Лжец не может сказать «среди нас есть лжец» — это была бы правда. Значит, Аня рыцарь. Тогда Вика солгала, а Боря, ручаясь за Вику, тоже лжёт.',
      'A knave cannot say “one of us is a knave” — that would be true. So Anna is a knight. Then Vika lied, and Boris, vouching for Vika, lies too.',
    ),
  ),
];

// ── Что обязательно следует ────────────────────────────────────────────────
//
// Формат классического теста на логику: условие о выдуманных существах и
// три вывода, из которых обязательно следует один. Слова и задачи свои.

PropSentence _p(F f, String ru, String en) => PropSentence(f, Tr(ru, en));
CatSentence _w(Quant q, int x, int y, List<Term> t, String ru, String en) =>
    CatSentence(Stmt(q, x, y), t, Tr(ru, en));

F _xor(F a, F b) => And(Or(a, b), Not(And(a, b)));

const _frushka = [
  Term('фрюшка', 'фрюшки', 'frushka', 'frushkas'),
  Term('свистун', 'свистуны', 'whistler', 'whistlers'),
];
const _drambus = [
  Term(
    'пойманный драмбус',
    'пойманные драмбусы',
    'caught drambus',
    'caught drambuses',
  ),
  Term('драмбус', 'драмбусы', 'drambus', 'drambuses'),
  Term('крапчатый', 'крапчатые', 'speckled one', 'speckled ones'),
];
const _vilyushka = [
  Term('вилюшка', 'вилюшки', 'vilyushka', 'vilyushkas'),
  Term('кривохвостая', 'кривохвостые', 'crooked tail', 'crooked tails'),
];
const _bublyuk = [
  Term('бублюк', 'бублюки', 'bublyuk', 'bublyuks'),
  Term('носящий шляпу', 'носящие шляпу', 'hat wearer', 'hat wearers'),
  Term('получивший пирожок', 'получившие пирожок', 'pie getter', 'pie getters'),
];
const _bzyuk = [
  Term('бзюк', 'бзюки', 'bzyuk', 'bzyuks'),
  Term('пловец', 'пловцы', 'swimmer', 'swimmers'),
  Term('не пловец', 'не пловцы', 'non-swimmer', 'non-swimmers'),
];
const _shell = [
  Term('найденная ракушка', 'найденные ракушки', 'found shell', 'found shells'),
  Term('ракушка мумбоза', 'ракушки мумбоза', 'mumboz shell', 'mumboz shells'),
  Term('треснутая', 'треснутые', 'cracked one', 'cracked ones'),
];
const _fyuk = [
  Term('фьюк', 'фьюки', 'fyuk', 'fyuks'),
  Term('прозрачный', 'прозрачные', 'transparent one', 'transparent ones'),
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
      ),
    ],
    choices: [
      _p(
        Not(V('rain')),
        'Кузявка не любит дождь.',
        'The kuzyavka does not love rain.',
      ),
      _p(V('snow'), 'Кузявка любит снег.', 'The kuzyavka loves snow.'),
      _p(
        V('more'),
        'Дождь кузявка любит больше, чем снег.',
        'The kuzyavka loves rain more than snow.',
      ),
    ],
    explanation: const Tr(
      'Из «любит и то, и другое» следует каждая часть отдельно. Что она любит больше — в условии не сказано.',
      'From “loves both” each part follows on its own. Which one it loves more is not said.',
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
      ),
    ],
    choices: [
      _p(
        V('fluffy'),
        'Тывра не может быть гладкой.',
        'The tyvra cannot be smooth.',
      ),
      _p(
        Not(And(Not(V('fluffy')), Not(V('eared')))),
        'Тывра не может быть одновременно гладкой и безухой.',
        'The tyvra cannot be smooth and earless at once.',
      ),
      _p(
        Not(And(V('fluffy'), Not(V('eared')))),
        'Тывра не может быть одновременно пушистой и безухой.',
        'The tyvra cannot be fluffy and earless at once.',
      ),
    ],
    explanation: const Tr(
      'Условие исключает только один случай: ни пушистая, ни ушастая. Значит, гладкой и безухой сразу тывра быть не может.',
      'The statement rules out one case only: neither fluffy nor big-eared. So the tyvra cannot be smooth and earless at once.',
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
      ),
    ],
    choices: [
      _p(
        Imp(V('hic'), V('laugh')),
        'Если гульбик икает, значит, его рассмешили.',
        'If the gulbik hiccups, someone made it laugh.',
      ),
      _p(
        Imp(Not(V('laugh')), Not(V('hic'))),
        'Если гульбика не смешить, он не будет икать.',
        'If nobody makes it laugh, it will not hiccup.',
      ),
      _p(
        Imp(Not(V('hic')), Not(V('laugh'))),
        'Если гульбик не икает, значит, его не смешили.',
        'If the gulbik is not hiccuping, nobody made it laugh.',
      ),
    ],
    explanation: const Tr(
      'Из «если A, то B» следует «если не B, то не A». А икать гульбик может и по другим причинам.',
      'From “if A then B” follows “if not B then not A”. The gulbik may hiccup for other reasons too.',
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
      ),
      _w(
        Quant.someNot,
        0,
        1,
        _frushka,
        'Бывают фрюшки, которые не умеют свистеть.',
        'Some frushkas cannot whistle.',
      ),
      _w(
        Quant.all,
        0,
        1,
        _frushka,
        'Не бывает фрюшек, которые не умеют свистеть.',
        'There is no frushka that cannot whistle.',
      ),
    ],
    explanation: const Tr(
      '«Все умеют» и «не бывает тех, кто не умеет» — одно и то же. А свистеть могут и не только фрюшки.',
      '“All can” and “there is none who cannot” say the same thing. And frushkas may not be the only whistlers.',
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
      ),
      _p(
        Not(Not(V('sour'))),
        'Неправда, что эта хлыпка не кислая.',
        'It is not true that this khlypka is not sour.',
      ),
    ],
    choices: [
      _p(V('sour'), 'Эта хлыпка кислая.', 'This khlypka is sour.'),
      _p(V('sweet'), 'Эта хлыпка сладкая.', 'This khlypka is sweet.'),
      _p(
        And(V('sweet'), V('sour')),
        'Эта хлыпка кисло-сладкая.',
        'This khlypka is sweet and sour.',
      ),
    ],
    explanation: const Tr(
      '«Неправда, что не кислая» — двойное отрицание, то есть кислая.',
      '“Not true that it is not sour” is a double negation: it is sour.',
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
      ),
      _w(
        Quant.all,
        0,
        2,
        _drambus,
        'Все пойманные драмбусы — в крапинку.',
        'All the caught drambuses are speckled.',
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
      ),
      _w(
        Quant.someNot,
        0,
        2,
        _drambus,
        'Некоторые из пойманных драмбусов могут оказаться без крапинок.',
        'Some of the caught drambuses may turn out unspeckled.',
      ),
      _w(
        Quant.some,
        1,
        2,
        _drambus,
        'По крайней мере некоторые драмбусы — в крапинку.',
        'At least some drambuses are speckled.',
      ),
    ],
    explanation: const Tr(
      'Пойманные драмбусы есть, и все они в крапинку — значит, хотя бы некоторые драмбусы крапчатые. Про непойманных ничего не известно.',
      'Caught drambuses exist and all are speckled — so at least some drambuses are speckled. Nothing is known about the rest.',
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
      ),
      _w(
        Quant.someNot,
        0,
        1,
        _vilyushka,
        'Бывают вилюшки с прямым хвостом.',
        'Some vilyushkas have a straight tail.',
      ),
      _w(
        Quant.all,
        0,
        1,
        _vilyushka,
        'У всех вилюшек кривой хвост.',
        'All vilyushkas have crooked tails.',
      ),
    ],
    explanation: const Tr(
      'Раз есть вилюшки с кривым хвостом, прямой хвост не у всех. А есть ли вилюшки с прямым хвостом — неизвестно.',
      'Since some vilyushkas have crooked tails, not all have straight ones. Whether any have a straight tail is unknown.',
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
      ),
    ],
    choices: [
      _p(
        And(Not(V('fluffy')), Not(V('red'))),
        'Пырзик гладкий и не рыжий.',
        'The pyrzik is smooth and not ginger.',
      ),
      _p(
        _xor(Not(V('fluffy')), Not(V('red'))),
        'Пырзик гладкий или не рыжий, но не то и другое сразу.',
        'The pyrzik is smooth or not ginger, but not both.',
      ),
      _p(
        Or(Not(V('fluffy')), Not(V('red'))),
        'Пырзик гладкий, или не рыжий, или то и другое сразу.',
        'The pyrzik is smooth, or not ginger, or both.',
      ),
    ],
    explanation: const Tr(
      'Отрицание «и A, и B» — «не A, или не B, или оба» (закон де Моргана). Исключать «оба» нельзя.',
      'The negation of “both A and B” is “not A, or not B, or both” (De Morgan). “Both” cannot be excluded.',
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
      ),
    ],
    choices: [
      _p(V('jump'), 'Сейчас шуршень прыгает.', 'The shurshen is jumping now.'),
      _p(
        Not(And(V('jump'), V('crawl'))),
        'Шуршень не прыгает ползком.',
        'The shurshen never jumps while crawling.',
      ),
      _p(V('crawl'), 'Сейчас шуршень ползёт.', 'The shurshen is crawling now.'),
    ],
    explanation: const Tr(
      '«Одно из двух» исключает только одновременность. Что он делает сейчас — неизвестно.',
      '“One of the two” only rules out doing both at once. What it is doing now is unknown.',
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
      ),
    ],
    choices: [
      _p(
        Not(And(V('lazy'), V('messy'))),
        'Кряклик не бывает одновременно ленивым и неряшливым.',
        'The kryaklik is not both lazy and messy.',
      ),
      _p(
        And(Not(V('lazy')), Not(V('messy'))),
        'На самом деле кряклик трудолюбивый и аккуратный.',
        'In fact the kryaklik is hard-working and tidy.',
      ),
      _p(
        And(V('lazy'), Not(V('messy'))),
        'Кряклик ленивый, но аккуратный.',
        'The kryaklik is lazy but tidy.',
      ),
    ],
    explanation: const Tr(
      'Ложь в том, что верны обе части сразу. Какая именно из них ложна — неизвестно.',
      'The lie is that both parts hold at once. Which part is false is unknown.',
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
      ),
      _p(V('press'), 'На хрумку нажали.', 'Someone pressed the khrumka.'),
    ],
    choices: [
      _p(
        V('twice'),
        'На хрумку нажали дважды.',
        'The khrumka was pressed twice.',
      ),
      _p(
        Not(V('squeak')),
        'Хрумка не пискнула.',
        'The khrumka did not squeak.',
      ),
      _p(V('squeak'), 'Хрумка пискнула.', 'The khrumka squeaked.'),
    ],
    explanation: const Tr(
      'Условие выполнено — значит, выполнено и следствие (modus ponens).',
      'The condition holds, so the consequence holds (modus ponens).',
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
      ),
      _p(Not(V('lamp')), 'Лампочка не горит.', 'The bulb is not lit.'),
    ],
    choices: [
      _p(
        Not(V('on')),
        'Бумбалку не включали.',
        'The bumbalka has not been switched on.',
      ),
      _p(V('on'), 'Бумбалку включили.', 'The bumbalka was switched on.'),
      _p(V('burnt'), 'Лампочка перегорела.', 'The bulb has burned out.'),
    ],
    explanation: const Tr(
      'Включённая бумбалка зажгла бы лампочку. Лампочка не горит — значит, не включали (modus tollens).',
      'A switched-on bumbalka would light the bulb. The bulb is dark — so it was not switched on (modus tollens).',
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
      ),
    ],
    choices: [
      _p(
        V('tail'),
        'Почтальон наступил мырзику на хвост.',
        'The postman stepped on the myrzik’s tail.',
      ),
      _p(V('bitten'), 'Почтальон был укушен.', 'The postman was bitten.'),
      _p(
        V('everyone'),
        'Мырзик кусает всех подряд.',
        'The myrzik bites everyone.',
      ),
    ],
    explanation: const Tr(
      'Следует только то, что сказано: почтальона укусили. Причины и привычки мырзика — догадки.',
      'Only what is said follows: the postman was bitten. Reasons and habits are guesses.',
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
      ),
      _p(
        Imp(V('purr'), V('granny')),
        'Если ушастик заурчит, проснётся бабушка.',
        'If the ushastik purrs, granny wakes up.',
      ),
    ],
    choices: [
      _p(
        Imp(Not(V('stroke')), Not(V('granny'))),
        'Если не гладить ушастика, бабушка не проснётся.',
        'If nobody strokes the ushastik, granny will not wake up.',
      ),
      _p(
        Imp(V('granny'), V('purr')),
        'Бабушка просыпается, только когда ушастик урчит.',
        'Granny wakes up only when the ushastik purrs.',
      ),
      _p(
        Imp(V('stroke'), V('granny')),
        'Если погладить ушастика, бабушка проснётся.',
        'If you stroke the ushastik, granny wakes up.',
      ),
    ],
    explanation: const Tr(
      'Цепочка: погладить → заурчит → бабушка проснётся. Других причин проснуться условие не исключает.',
      'The chain: stroke → purr → granny wakes. Other reasons for waking are not ruled out.',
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
      ),
      _w(
        Quant.all,
        0,
        1,
        _bublyuk,
        'Все бублюки носят шляпы.',
        'All bublyuks wear hats.',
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
      ),
      _w(
        Quant.all,
        0,
        2,
        _bublyuk,
        'Все бублюки получают пирожок.',
        'All bublyuks get a pie.',
      ),
      _w(
        Quant.someNot,
        0,
        2,
        _bublyuk,
        'Некоторые бублюки остаются без пирожка.',
        'Some bublyuks go without a pie.',
      ),
    ],
    explanation: const Tr(
      'Бублюки носят шляпы, а все в шляпах получают пирожок — значит, и бублюки. Но пирожок могут получать и другие.',
      'Bublyuks wear hats, and everyone in a hat gets a pie — so bublyuks do too. Others may get pies as well.',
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
      ),
    ],
    choices: [
      _p(
        V('daisy'),
        'На поляне растут ромашки.',
        'Daisies grow in the meadow.',
      ),
      _p(
        Not(V('tulpik')),
        'Тюльпики на этой поляне не растут.',
        'No tulpiks grow in that meadow.',
      ),
      _p(
        V('only'),
        'Там растут только тюльпики и ромашки.',
        'Only tulpiks and daisies grow there.',
      ),
    ],
    explanation: const Tr(
      '«И то, и другое» — значит, и каждое по отдельности. Слова «только» в условии нет.',
      '“Both” means each one separately too. The word “only” is not in the statement.',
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
      ),
    ],
    choices: [
      _p(V('clever'), 'Каждая брякса умная.', 'Every bryaksa is clever.'),
      _p(
        Not(And(V('clever'), V('cheerful'))),
        'Не бывает бряксы, умной и весёлой одновременно.',
        'No bryaksa is clever and cheerful at once.',
      ),
      _p(
        And(Not(V('clever')), Not(V('cheerful'))),
        'Бывают бряксы и не умные, и не весёлые.',
        'Some bryaksas are neither clever nor cheerful.',
      ),
    ],
    explanation: const Tr(
      'Условие прямо исключает «и то, и другое сразу». Какая из двух черт у конкретной бряксы — неизвестно.',
      'The statement rules out “both at once”. Which trait a given bryaksa has is unknown.',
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
      ),
    ],
    choices: [
      _p(
        Imp(V('frown'), V('read')),
        'Если хмуришься — значит, читаешь.',
        'If you frown, you are reading.',
      ),
      _p(
        Imp(Not(V('frown')), Not(V('read'))),
        'Если не хмуришься — значит, не читаешь.',
        'If you are not frowning, you are not reading.',
      ),
      _p(
        Imp(Not(V('read')), Not(V('frown'))),
        'Если не читаешь — значит, не хмуришься.',
        'If you are not reading, you are not frowning.',
      ),
    ],
    explanation: const Tr(
      'Если A всегда ведёт к B, то без B нет и A. Хмуриться можно и по другим поводам.',
      'If A always brings B, then without B there is no A. You may frown for other reasons.',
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
      ),
      _w(
        Quant.no,
        1,
        0,
        _bzyuk,
        'Если кто-то умеет плавать, то это не бзюк.',
        'Anyone who can swim is not a bzyuk.',
      ),
      _w(
        Quant.some,
        0,
        1,
        _bzyuk,
        'Некоторые бзюки всё-таки плавают.',
        'Some bzyuks do swim after all.',
      ),
    ],
    explanation: const Tr(
      '«Ни один бзюк не плавает» можно перевернуть: ни один пловец не бзюк. А «все неплавающие — бзюки» не следует.',
      '“No bzyuk swims” can be turned around: no swimmer is a bzyuk. “All non-swimmers are bzyuks” does not follow.',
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
      ),
      _p(
        Not(V('square')),
        'Эта трямка оказалась не квадратной.',
        'This tryamka turned out not to be square.',
      ),
    ],
    choices: [
      _p(V('square'), 'Эта трямка квадратная.', 'This tryamka is square.'),
      _p(
        And(V('round'), V('square')),
        'Эта трямка кругло-квадратная.',
        'This tryamka is round and square.',
      ),
      _p(V('round'), 'Эта трямка круглая.', 'This tryamka is round.'),
    ],
    explanation: const Tr(
      'Видов всего два; не квадратная — значит, круглая (исключённое третье).',
      'There are only two kinds; not square means round (excluded middle).',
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
      ),
      _w(
        Quant.all,
        0,
        2,
        _shell,
        'Все найденные ракушки — треснутые.',
        'All the shells found are cracked.',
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
      ),
      _w(
        Quant.some,
        1,
        2,
        _shell,
        'Некоторые ракушки мумбоза — треснутые.',
        'Some mumboz shells are cracked.',
      ),
      _w(
        Quant.someNot,
        0,
        2,
        _shell,
        'Некоторые из найденных ракушек — целые.',
        'Some of the shells found are whole.',
      ),
    ],
    explanation: const Tr(
      'Найденные ракушки есть, и все треснутые — значит, некоторые ракушки мумбоза треснутые. О ненайденных ничего не известно.',
      'Found shells exist and all are cracked — so some mumboz shells are cracked. Nothing is known about the rest.',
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
      ),
      _w(
        Quant.no,
        0,
        1,
        _fyuk,
        'Ни один фьюк не прозрачен.',
        'No fyuk is transparent.',
      ),
      _w(
        Quant.someNot,
        0,
        1,
        _fyuk,
        'Не всякий фьюк прозрачен.',
        'Not every fyuk is transparent.',
      ),
    ],
    explanation: const Tr(
      '«Некоторые — не» и «не всякий» — одно и то же. Есть ли прозрачные фьюки — неизвестно.',
      '“Some are not” and “not every” say the same thing. Whether any fyuk is transparent is unknown.',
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
      ),
    ],
    choices: [
      _p(
        And(V('fly'), Not(V('swim'))),
        'Стрекотун умеет летать, но не плавать.',
        'The strekotun can fly but not swim.',
      ),
      _p(
        And(Not(V('fly')), Not(V('swim'))),
        'Стрекотун не умеет ни летать, ни плавать.',
        'The strekotun can neither fly nor swim.',
      ),
      _p(V('swim'), 'Стрекотун умеет плавать.', 'The strekotun can swim.'),
    ],
    explanation: const Tr(
      'Отрицание «A или B» — «ни A, ни B»: не умеет ни того, ни другого.',
      'The negation of “A or B” is “neither A nor B”: it can do neither.',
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
      ),
      _p(V('walk'), 'Сейчас шнурик гуляет.', 'The shnurik is out walking now.'),
    ],
    choices: [
      _p(V('sun'), 'Сейчас светит солнце.', 'The sun is shining now.'),
      _p(
        Not(V('sun')),
        'Солнце сейчас не светит.',
        'The sun is not shining now.',
      ),
      _p(
        V('always'),
        'Шнурик гуляет всегда.',
        'The shnurik is always out walking.',
      ),
    ],
    explanation: const Tr(
      '«Тогда и только тогда» работает в обе стороны: гуляет — значит, светит солнце.',
      '“If and only if” works both ways: it is walking, so the sun is shining.',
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
      ),
    ],
    choices: [
      _p(
        V('open'),
        'Завтра все лавки будут открыты.',
        'All the shops will be open tomorrow.',
      ),
      _p(
        V('one'),
        'Завтра закроют только одну лавку.',
        'Only one shop will close tomorrow.',
      ),
      _p(V('false'), 'Слух оказался ложным.', 'The rumour turned out false.'),
    ],
    explanation: const Tr(
      'Ложность слуха «закроют все» не говорит, сколько лавок закроют. Следует только сказанное.',
      'That “all will close” is false does not say how many will. Only what is said follows.',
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
      ),
      _p(
        V('whole'),
        'Эта хрупатка пока цела.',
        'This khrupatka is still intact.',
      ),
      _p(V('drop'), 'Сейчас её уронят.', 'It is about to be dropped.'),
    ],
    choices: [
      _p(Not(V('broken')), 'Хрупатка уцелеет.', 'The khrupatka will survive.'),
      _p(V('broken'), 'Хрупатка разобьётся.', 'The khrupatka will break.'),
      _p(
        And(V('pity'), Not(V('drop'))),
        'Хрупатку пожалеют и не уронят.',
        'Someone will feel sorry and not drop it.',
      ),
    ],
    explanation: const Tr(
      'Её уронят, а уроненная хрупатка разбивается — значит, разобьётся. То, что сейчас она цела, этому не мешает.',
      'It will be dropped, and a dropped khrupatka breaks — so it will break. Being intact now does not change that.',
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
      ),
      _p(Not(V('broken')), 'Эта хрупатка цела.', 'This khrupatka is intact.'),
    ],
    choices: [
      _p(V('drop'), 'Хрупатку роняли.', 'Someone dropped the khrupatka.'),
      _p(
        V('tomorrow'),
        'Хрупатку уронят завтра.',
        'The khrupatka will be dropped tomorrow.',
      ),
      _p(
        Not(V('drop')),
        'Хрупатку не роняли.',
        'Nobody dropped the khrupatka.',
      ),
    ],
    explanation: const Tr(
      'Уроненная разбилась бы; она цела — значит, не роняли (modus tollens).',
      'A dropped one would have broken; it is intact — so nobody dropped it (modus tollens).',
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
      ),
    ],
    background: const [
      PropSentence(
        Imp(V('seven'), Not(V('all'))),
        Tr('7 из 10 — не все.', '7 of 10 is not all.'),
      ),
    ],
    choices: [
      _p(V('tired'), 'Тимоша устал.', 'Timosha got tired.'),
      _p(
        Not(V('all')),
        'Тимоша решил не все задачи.',
        'Timosha did not solve every problem.',
      ),
      _p(V('late'), 'Тимоша не успел.', 'Timosha ran out of time.'),
    ],
    explanation: const Tr(
      '7 из 10 — значит, не все. Почему — устал, не успел или не смог, — в условии не сказано.',
      '7 out of 10 means not all. Why — tired, out of time or stuck — is not said.',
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
      ),
      _p(
        Imp(V('kind'), V('pet')),
        'Добрую жужелку можно гладить.',
        'A kind zhuzhelka can be petted.',
      ),
    ],
    choices: [
      _p(
        Imp(Not(V('tea')), Not(V('pet'))),
        'Если не поить жужелку чаем, гладить её нельзя.',
        'Without tea, the zhuzhelka cannot be petted.',
      ),
      _p(
        Imp(V('tea'), V('pet')),
        'После чая жужелку можно гладить.',
        'After tea the zhuzhelka can be petted.',
      ),
      _p(
        And(Not(V('tea')), V('pet')),
        'Жужелку можно гладить и без чая.',
        'The zhuzhelka can be petted without tea.',
      ),
    ],
    explanation: const Tr(
      'Чай → доброта → можно гладить. Без чая — неизвестно: подобреть она может и по другой причине.',
      'Tea → kindness → petting. Without tea it is unknown: it may turn kind for another reason.',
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
      ),
      _p(
        Imp(V('scratch'), V('glad')),
        'Фырчик радуется, когда ему чешут спинку.',
        'The fyrchik is happy when its back is scratched.',
      ),
    ],
    choices: [
      _p(
        Imp(V('scratch'), V('sing')),
        'Если почесать фырчику спинку, он споёт.',
        'If you scratch the fyrchik’s back, it sings.',
      ),
      _p(
        Imp(Not(V('scratch')), Not(V('sing'))),
        'Если не чесать фырчику спинку, он не споёт.',
        'If you do not scratch its back, it will not sing.',
      ),
      _p(
        And(V('scratch'), Not(V('glad'))),
        'Фырчик не радуется, когда ему чешут спинку.',
        'The fyrchik is not happy when its back is scratched.',
      ),
    ],
    explanation: const Tr(
      'Почесать → обрадуется → споёт. Петь фырчик может и по другим поводам, поэтому «не чесать — не споёт» не следует.',
      'Scratch → happy → sings. It may sing for other reasons, so “no scratch, no song” does not follow.',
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
