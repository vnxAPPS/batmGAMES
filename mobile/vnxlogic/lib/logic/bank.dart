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
