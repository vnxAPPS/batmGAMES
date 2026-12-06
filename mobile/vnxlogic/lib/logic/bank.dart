// Банк вопросов vnxLOGIC. Все задачи свои; ответы проверяются исполнением
// правил (Question.verify, test/bank_test.dart).

import 'figures.dart';
import 'questions.dart';

// ── Ряды фигур ─────────────────────────────────────────────────────────────

const _sequences = <Question>[
  SequenceQuestion(
    id: 'seq-turn90',
    difficulty: 1,
    start: Figure(Shape.arrow),
    dTurn: 2,
  ),
  SequenceQuestion(
    id: 'seq-count',
    difficulty: 1,
    start: Figure(Shape.circle, fill: Fill.empty),
    dCount: 1,
  ),
  SequenceQuestion(
    id: 'seq-fill',
    difficulty: 1,
    start: Figure(Shape.square, count: 2, fill: Fill.empty),
    fills: [Fill.empty, Fill.half, Fill.full],
  ),
  SequenceQuestion(
    id: 'seq-turn45-fill',
    difficulty: 2,
    start: Figure(Shape.arrow),
    dTurn: 1,
    fills: [Fill.full, Fill.empty],
  ),
  SequenceQuestion(
    id: 'seq-shape-count',
    difficulty: 2,
    start: Figure(Shape.triangle),
    dCount: 1,
    shapes: [Shape.triangle, Shape.circle, Shape.square],
  ),
  SequenceQuestion(
    id: 'seq-down-fill',
    difficulty: 2,
    start: Figure(Shape.star, count: 5),
    dCount: -1,
    fills: [Fill.full, Fill.empty],
  ),
  SequenceQuestion(
    id: 'seq-turn135',
    difficulty: 3,
    start: Figure(Shape.arrow),
    dTurn: -3,
  ),
  SequenceQuestion(
    id: 'seq-three-rules',
    difficulty: 3,
    start: Figure(Shape.square, fill: Fill.empty),
    dTurn: 1,
    dCount: 1,
    fills: [Fill.empty, Fill.full],
  ),
];

// ── Матрицы ────────────────────────────────────────────────────────────────

const _matrices = <Question>[
  MatrixQuestion(
    id: 'mx-row-col',
    difficulty: 1,
    shape: AttrRule(RuleKind.byRow, [
      Shape.circle,
      Shape.square,
      Shape.triangle,
    ]),
    count: AttrRule(RuleKind.byCol, [1, 2, 3]),
    fill: AttrRule(RuleKind.constant, [Fill.full]),
  ),
  MatrixQuestion(
    id: 'mx-col-fillrow',
    difficulty: 1,
    shape: AttrRule(RuleKind.byCol, [Shape.circle, Shape.triangle, Shape.star]),
    count: AttrRule(RuleKind.constant, [1]),
    fill: AttrRule(RuleKind.byRow, [Fill.empty, Fill.half, Fill.full]),
  ),
  MatrixQuestion(
    id: 'mx-cycle-row',
    difficulty: 2,
    shape: AttrRule(RuleKind.cyclePlus, [
      Shape.circle,
      Shape.square,
      Shape.triangle,
    ]),
    count: AttrRule(RuleKind.byRow, [1, 2, 3]),
    fill: AttrRule(RuleKind.constant, [Fill.full]),
  ),
  MatrixQuestion(
    id: 'mx-row-cycle-col',
    difficulty: 2,
    shape: AttrRule(RuleKind.byRow, [Shape.star, Shape.circle, Shape.square]),
    count: AttrRule(RuleKind.cyclePlus, [1, 2, 3]),
    fill: AttrRule(RuleKind.byCol, [Fill.empty, Fill.half, Fill.full]),
  ),
  MatrixQuestion(
    id: 'mx-minus-col-plus',
    difficulty: 2,
    shape: AttrRule(RuleKind.cycleMinus, [
      Shape.triangle,
      Shape.circle,
      Shape.square,
    ]),
    count: AttrRule(RuleKind.byCol, [3, 2, 1]),
    fill: AttrRule(RuleKind.cyclePlus, [Fill.empty, Fill.full, Fill.half]),
  ),
  MatrixQuestion(
    id: 'mx-three-cycles',
    difficulty: 3,
    shape: AttrRule(RuleKind.cyclePlus, [
      Shape.square,
      Shape.star,
      Shape.circle,
    ]),
    count: AttrRule(RuleKind.cycleMinus, [1, 2, 3]),
    fill: AttrRule(RuleKind.cyclePlus, [Fill.full, Fill.empty, Fill.half]),
  ),
  MatrixQuestion(
    id: 'mx-col-row-minus',
    difficulty: 3,
    shape: AttrRule(RuleKind.byCol, [
      Shape.circle,
      Shape.square,
      Shape.hexagon,
    ]),
    count: AttrRule(RuleKind.byRow, [2, 3, 1]),
    fill: AttrRule(RuleKind.cycleMinus, [Fill.half, Fill.full, Fill.empty]),
  ),
  MatrixQuestion(
    id: 'mx-all-latin',
    difficulty: 3,
    shape: AttrRule(RuleKind.cyclePlus, [
      Shape.circle,
      Shape.triangle,
      Shape.square,
    ]),
    count: AttrRule(RuleKind.cycleMinus, [2, 3, 1]),
    fill: AttrRule(RuleKind.cyclePlus, [Fill.empty, Fill.half, Fill.full]),
  ),
];

// ── Лишнее ─────────────────────────────────────────────────────────────────

const _oddOnes = <Question>[
  OddFigureQuestion(
    id: 'odd-shape',
    difficulty: 1,
    odd: 2,
    trait: 'shape',
    items: [
      Figure(Shape.circle),
      Figure(Shape.circle, turn: 0),
      Figure(Shape.square),
      Figure(Shape.circle),
    ],
    explanation: Tr(
      'Три круга и один квадрат: лишний квадрат.',
      'Three circles and one square: the square is the odd one.',
    ),
  ),
  OddFigureQuestion(
    id: 'odd-fill',
    difficulty: 1,
    odd: 1,
    trait: 'fill',
    items: [
      Figure(Shape.triangle, count: 2),
      Figure(Shape.triangle, count: 2, fill: Fill.empty),
      Figure(Shape.triangle, count: 2, turn: 0),
      Figure(Shape.triangle, count: 2),
    ],
    explanation: Tr(
      'Все треугольники закрашены, кроме второй пары.',
      'All triangles are filled except the second pair.',
    ),
  ),
  OddFigureQuestion(
    id: 'odd-count',
    difficulty: 2,
    odd: 2,
    trait: 'count',
    items: [
      Figure(Shape.circle, count: 2),
      Figure(Shape.square, count: 2),
      Figure(Shape.star, count: 3),
      Figure(Shape.triangle, count: 2),
    ],
    explanation: Tr(
      'Формы все разные — это не подсказка. Зато фигур везде по две, а звёзд — три.',
      'The shapes all differ, so that is not the clue. There are two figures everywhere, but three stars.',
    ),
  ),
  OddFigureQuestion(
    id: 'odd-diagonal',
    difficulty: 2,
    odd: 2,
    trait: 'diagonal',
    items: [
      Figure(Shape.arrow),
      Figure(Shape.arrow, turn: 2),
      Figure(Shape.arrow, turn: 3),
      Figure(Shape.arrow, turn: 6),
    ],
    explanation: Tr(
      'Три стрелки смотрят прямо — вверх, вправо, влево. Одна смотрит по диагонали.',
      'Three arrows point straight — up, right, left. One points diagonally.',
    ),
  ),
  OddFigureQuestion(
    id: 'odd-parity',
    difficulty: 3,
    odd: 2,
    trait: 'countParity',
    items: [
      Figure(Shape.circle, count: 2),
      Figure(Shape.square, count: 4, fill: Fill.empty),
      Figure(Shape.star, count: 3),
      Figure(Shape.triangle, count: 4, fill: Fill.empty),
    ],
    explanation: Tr(
      'Формы разные, заливка делит фигуры пополам — не то. Число фигур: 2, 4, 3, 4 — чётное везде, кроме звёзд.',
      'Shapes differ and the fill splits them two and two. Count the figures: 2, 4, 3, 4 — even everywhere except the stars.',
    ),
  ),
  OddNumberQuestion(
    id: 'odd-prime',
    difficulty: 1,
    items: [3, 7, 9, 11],
    odd: 2,
    trait: 'prime',
    explanation: Tr(
      '3, 7 и 11 — простые числа, а 9 = 3 · 3.',
      '3, 7 and 11 are primes, while 9 = 3 · 3.',
    ),
  ),
  OddNumberQuestion(
    id: 'odd-square',
    difficulty: 2,
    items: [16, 36, 64, 48],
    odd: 3,
    trait: 'square',
    explanation: Tr(
      '16 = 4², 36 = 6², 64 = 8². А 48 — не квадрат числа.',
      '16 = 4², 36 = 6², 64 = 8². But 48 is not a square.',
    ),
  ),
  OddNumberQuestion(
    id: 'odd-prime51',
    difficulty: 2,
    items: [13, 29, 53, 51],
    odd: 3,
    trait: 'prime',
    explanation: Tr(
      '13, 29 и 53 — простые. 51 только похоже на простое: 51 = 3 · 17.',
      '13, 29 and 53 are primes. 51 only looks prime: 51 = 3 · 17.',
    ),
  ),
  OddNumberQuestion(
    id: 'odd-square-plus',
    difficulty: 3,
    items: [5, 10, 17, 24],
    odd: 3,
    trait: 'squarePlusOne',
    explanation: Tr(
      '5 = 2² + 1, 10 = 3² + 1, 17 = 4² + 1. Следующим было бы 26, а 24 в ряд не входит.',
      '5 = 2² + 1, 10 = 3² + 1, 17 = 4² + 1. The next would be 26; 24 does not fit.',
    ),
  ),
];

// ── Силлогизмы ─────────────────────────────────────────────────────────────

const _blorg = Term('блорг', 'блорги', 'blorg', 'blorgs');
const _fewn = Term('фьюн', 'фьюны', 'fewn', 'fewns');
const _zipp = Term('зипп', 'зиппы', 'zipp', 'zipps');
const _trolk = Term('тролк', 'тролки', 'trolk', 'trolks');
const _murk = Term('мурк', 'мурки', 'murk', 'murks');
const _glim = Term('глим', 'глимы', 'glim', 'glims');

const _syllogisms = <Question>[
  SyllogismQuestion(
    id: 'syl-chain',
    difficulty: 1,
    terms: [_blorg, _fewn, _zipp],
    premises: [Stmt(Quant.all, 0, 1), Stmt(Quant.all, 1, 2)],
    conclusion: Stmt(Quant.all, 0, 2),
    verdict: Verdict.yes,
    explanation: Tr(
      'Блорги входят в фьюнов, а фьюны — в зиппов. Значит, и все блорги — зиппы.',
      'Blorgs are inside fewns, and fewns are inside zipps. So all blorgs are zipps.',
    ),
  ),
  SyllogismQuestion(
    id: 'syl-converse',
    difficulty: 1,
    terms: [_trolk, _murk, _glim],
    premises: [Stmt(Quant.all, 0, 1)],
    conclusion: Stmt(Quant.all, 1, 0),
    verdict: Verdict.cannotTell,
    explanation: Tr(
      '«Все тролки — мурки» не значит, что все мурки — тролки: мурков может быть больше.',
      '“All trolks are murks” does not mean all murks are trolks: there may be more murks.',
    ),
  ),
  SyllogismQuestion(
    id: 'syl-no-chain',
    difficulty: 1,
    terms: [_zipp, _glim, _blorg],
    premises: [Stmt(Quant.all, 0, 1), Stmt(Quant.no, 1, 2)],
    conclusion: Stmt(Quant.no, 0, 2),
    verdict: Verdict.yes,
    explanation: Tr(
      'Все зиппы — глимы, а среди глимов нет блоргов. Значит, и зипп не может быть блоргом.',
      'All zipps are glims, and no glim is a blorg. So no zipp can be a blorg.',
    ),
  ),
  SyllogismQuestion(
    id: 'syl-some-middle',
    difficulty: 2,
    terms: [_fewn, _trolk, _murk],
    premises: [Stmt(Quant.all, 0, 1), Stmt(Quant.some, 1, 2)],
    conclusion: Stmt(Quant.some, 0, 2),
    verdict: Verdict.cannotTell,
    explanation: Tr(
      'Мурки могут оказаться среди тех тролков, что не фьюны. Тогда ни один фьюн не мурк — а могут и совпасть. Наверняка не сказать.',
      'The murks may be among the trolks that are not fewns — or they may overlap. You cannot tell for sure.',
    ),
  ),
  SyllogismQuestion(
    id: 'syl-some-all',
    difficulty: 2,
    terms: [_glim, _blorg, _fewn],
    premises: [Stmt(Quant.some, 0, 1), Stmt(Quant.all, 1, 2)],
    conclusion: Stmt(Quant.some, 0, 2),
    verdict: Verdict.yes,
    explanation: Tr(
      'Возьмём глима, который блорг. Все блорги — фьюны, значит, он и фьюн. Такой глим есть.',
      'Take a glim that is a blorg. All blorgs are fewns, so it is a fewn too. Such a glim exists.',
    ),
  ),
  SyllogismQuestion(
    id: 'syl-false',
    difficulty: 2,
    terms: [_murk, _zipp, _trolk],
    premises: [Stmt(Quant.all, 0, 1), Stmt(Quant.all, 1, 2)],
    conclusion: Stmt(Quant.someNot, 0, 2),
    verdict: Verdict.no,
    explanation: Tr(
      'Все мурки — зиппы, все зиппы — тролки, значит, все мурки — тролки. Мурка, который не тролк, быть не может.',
      'All murks are zipps and all zipps are trolks, so all murks are trolks. A murk that is not a trolk cannot exist.',
    ),
  ),
  SyllogismQuestion(
    id: 'syl-some-not',
    difficulty: 3,
    terms: [_blorg, _glim, _zipp],
    premises: [Stmt(Quant.all, 0, 1), Stmt(Quant.someNot, 2, 1)],
    conclusion: Stmt(Quant.someNot, 2, 0),
    verdict: Verdict.yes,
    explanation: Tr(
      'Есть зипп, который не глим. Все блорги — глимы, значит, этот зипп и не блорг.',
      'There is a zipp that is not a glim. All blorgs are glims, so that zipp is not a blorg either.',
    ),
  ),
  SyllogismQuestion(
    id: 'syl-no-some',
    difficulty: 3,
    terms: [_trolk, _fewn, _murk],
    premises: [Stmt(Quant.no, 0, 1), Stmt(Quant.some, 1, 2)],
    conclusion: Stmt(Quant.someNot, 2, 0),
    verdict: Verdict.yes,
    explanation: Tr(
      'Есть мурк, который фьюн. Ни один тролк не фьюн, значит, этот мурк точно не тролк.',
      'There is a murk that is a fewn. No trolk is a fewn, so that murk is not a trolk.',
    ),
  ),
];

// ── Честные и лжецы ────────────────────────────────────────────────────────

const _anna = Tr('Аня', 'Anna');
const _boris = Tr('Боря', 'Boris');
const _vika = Tr('Вика', 'Vika');

const _knights = <Question>[
  KnightsQuestion(
    id: 'kn-both-honest',
    difficulty: 1,
    people: [_anna, _boris],
    claims: [
      Claim(0, Liar(1), Tr('Аня: «Боря — лжец».', 'Anna: “Boris is a liar.”')),
      Claim(
        1,
        And(Honest(0), Honest(1)),
        Tr('Боря: «Мы оба честные».', 'Boris: “We are both honest.”'),
      ),
    ],
    choices: [
      (Tr('Только Аня', 'Only Anna'), [true, false]),
      (Tr('Только Боря', 'Only Boris'), [false, true]),
      (Tr('Оба', 'Both'), [true, true]),
      (Tr('Никто', 'Neither'), [false, false]),
    ],
    answer: 0,
    explanation: Tr(
      'Если бы Боря был честным, то и Аня — но она называет его лжецом. Значит, Боря лжёт, а Аня сказала правду.',
      'If Boris were honest, Anna would be too — yet she calls him a liar. So Boris lies and Anna told the truth.',
    ),
  ),
  KnightsQuestion(
    id: 'kn-both-liars',
    difficulty: 1,
    people: [_anna, _boris],
    claims: [
      Claim(
        0,
        And(Liar(0), Liar(1)),
        Tr(
          'Аня: «Мы с Борей оба лжецы».',
          'Anna: “Boris and I are both liars.”',
        ),
      ),
    ],
    choices: [
      (Tr('Только Аня', 'Only Anna'), [true, false]),
      (Tr('Только Боря', 'Only Boris'), [false, true]),
      (Tr('Оба', 'Both'), [true, true]),
      (Tr('Никто', 'Neither'), [false, false]),
    ],
    answer: 1,
    explanation: Tr(
      'Честный не назовёт себя лжецом, значит, Аня лжёт. Тогда «мы оба лжецы» — ложь, и Боря честный.',
      'An honest person never calls themselves a liar, so Anna lies. Then “we are both liars” is false, and Boris is honest.',
    ),
  ),
  KnightsQuestion(
    id: 'kn-at-least-one',
    difficulty: 2,
    people: [_anna, _boris],
    claims: [
      Claim(
        0,
        Or(Liar(0), Liar(1)),
        Tr(
          'Аня: «Хотя бы один из нас лжец».',
          'Anna: “At least one of us is a liar.”',
        ),
      ),
    ],
    choices: [
      (Tr('Только Аня', 'Only Anna'), [true, false]),
      (Tr('Только Боря', 'Only Boris'), [false, true]),
      (Tr('Оба', 'Both'), [true, true]),
      (Tr('Никто', 'Neither'), [false, false]),
    ],
    answer: 0,
    explanation: Tr(
      'Если Аня лжёт, её слова были бы правдой — так не бывает. Значит, Аня честная, и лжец среди них — Боря.',
      'If Anna lied, her words would be true — impossible. So Anna is honest, and the liar is Boris.',
    ),
  ),
  KnightsQuestion(
    id: 'kn-same-type',
    difficulty: 2,
    people: [_anna, _boris],
    claims: [
      Claim(
        0,
        Same(0, 1),
        Tr(
          'Аня: «Мы с Борей одного типа».',
          'Anna: “Boris and I are the same kind.”',
        ),
      ),
      Claim(1, Liar(0), Tr('Боря: «Аня — лжец».', 'Boris: “Anna is a liar.”')),
    ],
    choices: [
      (Tr('Только Аня', 'Only Anna'), [true, false]),
      (Tr('Только Боря', 'Only Boris'), [false, true]),
      (Tr('Оба', 'Both'), [true, true]),
      (Tr('Никто', 'Neither'), [false, false]),
    ],
    answer: 1,
    explanation: Tr(
      'Слова Бори и Ани противоречат друг другу, значит, они разного типа — и Аня солгала. Боря честный.',
      'Their words contradict each other, so they are of different kinds — and Anna lied. Boris is honest.',
    ),
  ),
  KnightsQuestion(
    id: 'kn-three-mirror',
    difficulty: 3,
    people: [_anna, _boris, _vika],
    claims: [
      Claim(
        0,
        And(Liar(1), Liar(2)),
        Tr(
          'Аня: «Боря и Вика — оба лжецы».',
          'Anna: “Boris and Vika are both liars.”',
        ),
      ),
      Claim(1, Liar(0), Tr('Боря: «Аня лжёт».', 'Boris: “Anna is lying.”')),
      Claim(
        2,
        Honest(0),
        Tr('Вика: «Аня говорит правду».', 'Vika: “Anna is telling the truth.”'),
      ),
    ],
    choices: [
      (Tr('Только Боря', 'Only Boris'), [false, true, false]),
      (Tr('Только Аня', 'Only Anna'), [true, false, false]),
      (Tr('Аня и Вика', 'Anna and Vika'), [true, false, true]),
      (Tr('Никто', 'No one'), [false, false, false]),
    ],
    answer: 0,
    explanation: Tr(
      'Вика повторяет за Аней, Боря ей возражает. Если Аня честна, то честна и Вика — но Аня назвала Вику лжецом. Значит, Аня и Вика лгут, а Боря прав.',
      'Vika backs Anna, Boris contradicts her. If Anna were honest, so would Vika be — but Anna called Vika a liar. So Anna and Vika lie, and Boris is right.',
    ),
  ),
  KnightsQuestion(
    id: 'kn-three-chain',
    difficulty: 3,
    people: [_anna, _boris, _vika],
    claims: [
      Claim(0, Liar(2), Tr('Аня: «Вика — лжец».', 'Anna: “Vika is a liar.”')),
      Claim(
        1,
        Same(0, 2),
        Tr(
          'Боря: «Аня и Вика одного типа».',
          'Boris: “Anna and Vika are the same kind.”',
        ),
      ),
      Claim(
        2,
        Honest(1),
        Tr('Вика: «Боря честный».', 'Vika: “Boris is honest.”'),
      ),
    ],
    choices: [
      (Tr('Только Аня', 'Only Anna'), [true, false, false]),
      (Tr('Только Вика', 'Only Vika'), [false, false, true]),
      (Tr('Боря и Вика', 'Boris and Vika'), [false, true, true]),
      (Tr('Все трое', 'All three'), [true, true, true]),
    ],
    answer: 0,
    explanation: Tr(
      'Аня и Вика разного типа: одна называет другую лжецом. Значит, Боря солгал, а Вика, которая его хвалит, тоже лжёт. Честная — Аня.',
      'Anna and Vika are of different kinds, since one calls the other a liar. So Boris lied, and Vika, who vouches for him, lies too. Anna is honest.',
    ),
  ),
];

// ── Порядок ────────────────────────────────────────────────────────────────

const _order = <Question>[
  OrderQuestion(
    id: 'ord-tallest',
    difficulty: 1,
    people: [_anna, _boris, _vika],
    facts: [Before(0, 1), Before(1, 2)],
    story: Tr(
      'Аня выше Бори. Боря выше Вики.',
      'Anna is taller than Boris. Boris is taller than Vika.',
    ),
    ask: Tr('Кто ниже всех?', 'Who is the shortest?'),
    place: -1,
    choices: [0, 1, 2, -1],
    answer: 2,
    explanation: Tr(
      'По росту: Аня, Боря, Вика. Ниже всех — Вика.',
      'By height: Anna, Boris, Vika. Vika is the shortest.',
    ),
  ),
  OrderQuestion(
    id: 'ord-race',
    difficulty: 1,
    people: [Tr('Дима', 'Dima'), Tr('Егор', 'Egor'), Tr('Женя', 'Zhenya')],
    facts: [Before(0, 1), Before(2, 0)],
    story: Tr(
      'Дима финишировал раньше Егора, но позже Жени.',
      'Dima finished before Egor but after Zhenya.',
    ),
    ask: Tr('Кто пришёл вторым?', 'Who came second?'),
    place: 1,
    choices: [0, 1, 2, -1],
    answer: 0,
    explanation: Tr(
      'Порядок финиша: Женя, Дима, Егор. Второй — Дима.',
      'The finish order: Zhenya, Dima, Egor. Dima came second.',
    ),
  ),
  OrderQuestion(
    id: 'ord-four',
    difficulty: 2,
    people: [_anna, _boris, _vika, Tr('Гриша', 'Grisha')],
    facts: [Before(0, 3), Before(3, 1), Before(2, 0)],
    story: Tr(
      'Гриша ниже Ани, но выше Бори. Вика выше Ани.',
      'Grisha is shorter than Anna but taller than Boris. Vika is taller than Anna.',
    ),
    ask: Tr('Кто второй по росту?', 'Who is the second tallest?'),
    place: 1,
    choices: [0, 2, 3, 1],
    answer: 0,
    explanation: Tr(
      'По росту: Вика, Аня, Гриша, Боря. Вторая — Аня.',
      'By height: Vika, Anna, Grisha, Boris. Anna is second.',
    ),
  ),
  OrderQuestion(
    id: 'ord-unknown',
    difficulty: 2,
    people: [_anna, _boris, _vika],
    facts: [Before(0, 1), Before(2, 1)],
    story: Tr(
      'Аня старше Бори. Вика тоже старше Бори.',
      'Anna is older than Boris. Vika is older than Boris too.',
    ),
    ask: Tr('Кто старше всех?', 'Who is the oldest?'),
    place: 0,
    choices: [0, 1, 2, -1],
    answer: 3,
    explanation: Tr(
      'Мы знаем только, что Боря младше обеих. Кто старше — Аня или Вика, — не сказано.',
      'We only know Boris is younger than both. Whether Anna or Vika is older is not said.',
    ),
  ),
  OrderQuestion(
    id: 'ord-queue',
    difficulty: 3,
    people: [
      Tr('Лена', 'Lena'),
      Tr('Макс', 'Max'),
      Tr('Нина', 'Nina'),
      Tr('Олег', 'Oleg'),
      Tr('Паша', 'Pasha'),
    ],
    facts: [At(2, 0), At(4, 4), RightAfter(0, 1), Before(3, 1)],
    story: Tr(
      'В очереди пятеро. Нина — первая, Паша — последний. Лена стоит сразу за Максом. Олег стоит раньше Макса.',
      'Five people queue. Nina is first, Pasha is last. Lena stands right behind Max. Oleg stands somewhere before Max.',
    ),
    ask: Tr('Кто третий?', 'Who is third?'),
    place: 2,
    choices: [0, 1, 3, -1],
    answer: 1,
    explanation: Tr(
      'Между Ниной и Пашей три места. Макс с Леной идут парой, а Олег — раньше Макса: Олег, Макс, Лена. Третий — Макс.',
      'Three places lie between Nina and Pasha. Max and Lena go as a pair, and Oleg is before Max: Oleg, Max, Lena. Max is third.',
    ),
  ),
  OrderQuestion(
    id: 'ord-houses',
    difficulty: 3,
    people: [
      Tr('Синий', 'Blue'),
      Tr('Красный', 'Red'),
      Tr('Зелёный', 'Green'),
      Tr('Жёлтый', 'Yellow'),
    ],
    facts: [Before(0, 1), RightAfter(2, 0), NotAtEnds(3, 4)],
    story: Tr(
      'Четыре дома стоят в ряд. Синий левее красного. Зелёный — сразу справа от синего. Жёлтый — не крайний.',
      'Four houses stand in a row. Blue is left of red. Green is right next to blue, on its right. Yellow is not at either end.',
    ),
    ask: Tr('Какой дом самый левый?', 'Which house is leftmost?'),
    place: 0,
    choices: [0, 1, 2, 3],
    answer: 0,
    explanation: Tr(
      'Синий с зелёным идут парой, жёлтый в середине, красный правее синего. Подходит только: синий, зелёный, жёлтый, красный.',
      'Blue and green form a pair, yellow is in the middle, red is right of blue. Only one order fits: blue, green, yellow, red.',
    ),
  ),
];

// ── Шифры ──────────────────────────────────────────────────────────────────

const _ciphers = <Question>[
  CipherQuestion(
    id: 'ci-plus1',
    difficulty: 1,
    cipher: Cipher(shift: 1),
    example: Tr('КОТ', 'CAT'),
    query: Tr('ДОМ', 'DOG'),
  ),
  CipherQuestion(
    id: 'ci-minus1',
    difficulty: 1,
    cipher: Cipher(shift: -1),
    example: Tr('СОН', 'SUN'),
    query: Tr('ЛЕС', 'MAP'),
  ),
  CipherQuestion(
    id: 'ci-plus2',
    difficulty: 2,
    cipher: Cipher(shift: 2),
    example: Tr('РОТ', 'TOP'),
    query: Tr('МИР', 'BIG'),
  ),
  CipherQuestion(
    id: 'ci-reverse',
    difficulty: 2,
    cipher: Cipher(reverse: true),
    example: Tr('НОС', 'STAR'),
    query: Tr('ЛУК', 'PART'),
  ),
  CipherQuestion(
    id: 'ci-reverse-plus',
    difficulty: 3,
    cipher: Cipher(shift: 1, reverse: true),
    example: Tr('ДОМ', 'CAT'),
    query: Tr('СЫР', 'BOX'),
  ),
  CipherQuestion(
    id: 'ci-position',
    difficulty: 3,
    cipher: Cipher(shift: 1, byPosition: true),
    example: Tr('КОТ', 'CAT'),
    query: Tr('ДОМ', 'DOG'),
  ),
];

/// Все вопросы.
const List<Question> bank = [
  ..._sequences,
  ..._matrices,
  ..._oddOnes,
  ..._syllogisms,
  ..._knights,
  ..._order,
  ..._ciphers,
];

List<Question> byCategory(Category c) => [
  for (final q in bank)
    if (q.category == c) q,
];
