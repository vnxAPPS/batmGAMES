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
    title: Tr('Что такое логика', 'What logic is'),
    blocks: [
      Block.text(
        Tr(
          'Логика — наука о правильных рассуждениях. Она не говорит, что верно в мире, а проверяет, следует ли одно из другого: можно ли из того, что нам известно, сделать вот этот вывод.',
          'Logic is the study of correct reasoning. It does not say what is true in the world; it checks whether one thing follows from another — whether this conclusion can be drawn from what we know.',
        ),
      ),
      Block.text(
        Tr(
          'Основатель логики как науки — древнегреческий философ Аристотель (IV век до н. э.). Его сочинения о логике позже собрали под общим названием «Органон» — «орудие»: логика нужна, чтобы думать без ошибок в любой области.',
          'The founder of logic as a science is the ancient Greek philosopher Aristotle (4th century BC). His works on logic were later collected as the “Organon” — the “instrument”: logic is a tool for thinking without mistakes in any field.',
        ),
      ),
      Block.rule(
        Tr('Истинность и правильность', 'Truth and validity'),
        Tr(
          'Посылки бывают истинными или ложными, а рассуждение — правильным или неправильным. Правильное рассуждение из истинных посылок всегда даёт истинный вывод.',
          'Premises are true or false; reasoning is valid or invalid. Valid reasoning from true premises always gives a true conclusion.',
        ),
      ),
      Block.example(
        Tr(
          '«Все кошки умеют летать. Мурка — кошка. Значит, Мурка умеет летать». Рассуждение правильное по форме, но первая посылка ложна — поэтому и вывод ложен.',
          '“All cats can fly. Murka is a cat. So Murka can fly.” The reasoning is valid in form, but the first premise is false — so is the conclusion.',
        ),
      ),
      Block.text(
        Tr(
          'Поэтому в задачах vnxLOGIC часто встречаются выдуманные существа — блорги, фрюшки, кузявки. Про них ничего не известно заранее, и рассуждать приходится только по форме.',
          'That is why vnxLOGIC puzzles often feature made-up creatures — blorgs, frushkas, kuzyavkas. Nothing is known about them in advance, so you can reason by form alone.',
        ),
      ),
    ],
  ),
  Chapter(
    title: Tr('Четыре закона логики', 'The four laws of logic'),
    practiceAll: true,
    blocks: [
      Block.text(
        Tr(
          'Любое правильное рассуждение подчиняется четырём законам. Первые три сформулировал Аристотель, четвёртый — немецкий философ Готфрид Лейбниц (рубеж XVII–XVIII веков).',
          'All correct reasoning obeys four laws. Aristotle formulated the first three; the fourth comes from the German philosopher Gottfried Leibniz (around 1700).',
        ),
      ),
      Block.rule(
        Tr('1. Закон тождества: «А есть А»', '1. Law of identity: “A is A”'),
        Tr(
          'Понятие в рассуждении сохраняет один и тот же смысл от начала до конца. Ошибка — подмена понятия: «лук» в начале — овощ, а в конце — оружие.',
          'A term keeps the same meaning from start to finish. The mistake is equivocation: “bat” is an animal at the start and a club at the end.',
        ),
      ),
      Block.rule(
        Tr(
          '2. Закон противоречия: «неверно, что А и не-А»',
          '2. Law of non-contradiction: “not both A and not-A”',
        ),
        Tr(
          'Два противоположных утверждения об одном и том же, в одно время и в одном отношении, не могут быть оба истинными.',
          'Two opposite statements about the same thing, at the same time and in the same respect, cannot both be true.',
        ),
      ),
      Block.rule(
        Tr(
          '3. Закон исключённого третьего: «А или не-А»',
          '3. Law of excluded middle: “A or not-A”',
        ),
        Tr(
          'Из двух противоречащих утверждений одно обязательно истинно — третьего не дано.',
          'Of two contradictory statements one is necessarily true — there is no third option.',
        ),
      ),
      Block.rule(
        Tr('4. Закон достаточного основания', '4. Law of sufficient reason'),
        Tr(
          'Всякая мысль должна быть обоснована. Вывод принимаем, только если он следует из посылок.',
          'Every claim needs a sufficient ground. We accept a conclusion only if it follows from the premises.',
        ),
      ),
      Block.text(
        Tr(
          'Каждому закону в тренировке посвящена своя рубрика: урок и задачи с разбором.',
          'Each law has its own rubric in Practice: a lesson and puzzles with explanations.',
        ),
      ),
    ],
  ),
  Chapter(
    title: Tr('Понятия и суждения', 'Terms and statements'),
    practice: Category.excludedMiddle,
    blocks: [
      Block.text(
        Tr(
          'Понятие называет предмет или класс предметов: «кошка», «студент», «рыба». Суждение что-то утверждает о понятии: «все рыбы плавают».',
          'A term names a thing or a class of things: “cat”, “student”, “fish”. A statement asserts something about a term: “all fish swim”.',
        ),
      ),
      Block.text(
        Tr(
          'В суждении есть субъект S (о чём говорим) и предикат P (что утверждаем). Аристотель выделил четыре вида суждений — их обозначают латинскими буквами A, E, I, O.',
          'A statement has a subject S (what we talk about) and a predicate P (what we assert). Aristotle singled out four kinds of statements, marked with the Latin letters A, E, I, O.',
        ),
      ),
      Block.rule(
        Tr('A — общеутвердительное', 'A — universal affirmative'),
        Tr(
          '«Все S — P». Все студенты — отличники.',
          '“All S are P.” All students are honours students.',
        ),
      ),
      Block.rule(
        Tr('E — общеотрицательное', 'E — universal negative'),
        Tr(
          '«Ни один S не P». Ни один студент не отличник.',
          '“No S is P.” No student is an honours student.',
        ),
      ),
      Block.rule(
        Tr('I — частноутвердительное', 'I — particular affirmative'),
        Tr(
          '«Некоторые S — P». Некоторые студенты — отличники.',
          '“Some S are P.” Some students are honours students.',
        ),
      ),
      Block.rule(
        Tr('O — частноотрицательное', 'O — particular negative'),
        Tr(
          '«Некоторые S — не P». Некоторые студенты — не отличники.',
          '“Some S are not P.” Some students are not honours students.',
        ),
      ),
      Block.example(
        Tr(
          'Буквы взяты из латинских слов: AffIrmo — «утверждаю» (A и I), nEgO — «отрицаю» (E и O).',
          'The letters come from Latin: AffIrmo, “I affirm” (A and I), and nEgO, “I deny” (E and O).',
        ),
      ),
    ],
  ),
  Chapter(
    title: Tr('Логический квадрат', 'The square of opposition'),
    practice: Category.contradiction,
    blocks: [
      Block.text(
        Tr(
          'Четыре вида суждений об одних и тех же S и P связаны между собой. Эти связи рисуют в виде квадрата: A и E вверху, I и O внизу.',
          'The four kinds of statements about the same S and P are related. The relations are drawn as a square: A and E on top, I and O below.',
        ),
      ),
      Block.rule(
        Tr('Противоречие: A — O и E — I', 'Contradiction: A — O and E — I'),
        Tr(
          'Одно обязательно истинно, другое ложно. Чтобы опровергнуть «все студенты — отличники», достаточно одного неотличника.',
          'One is always true and the other false. To refute “all students are honours students”, one student who is not suffices.',
        ),
      ),
      Block.rule(
        Tr('Противоположность: A — E', 'Contraries: A — E'),
        Tr(
          'Оба не могут быть истинными, но могут быть оба ложными: если одни студенты отличники, а другие нет.',
          'They cannot both be true, but both can be false: when some students are honours students and others are not.',
        ),
      ),
      Block.rule(
        Tr('Подпротивоположность: I — O', 'Subcontraries: I — O'),
        Tr(
          'Могут быть оба истинными, но не могут быть оба ложными.',
          'They can both be true, but cannot both be false.',
        ),
      ),
      Block.rule(
        Tr('Подчинение: A → I, E → O', 'Subalternation: A → I, E → O'),
        Tr(
          'Из общего следует частное: если все студенты — отличники, то и некоторые — отличники.',
          'The particular follows from the universal: if all students are honours students, then some are.',
        ),
      ),
    ],
  ),
  Chapter(
    title: Tr('Силлогизм Аристотеля', 'Aristotle’s syllogism'),
    practice: Category.sufficientReason,
    blocks: [
      Block.text(
        Tr(
          'Силлогизм — главное открытие Аристотеля в логике: вывод из двух посылок. В нём ровно три термина.',
          'The syllogism is Aristotle’s main discovery in logic: a conclusion from two premises. It has exactly three terms.',
        ),
      ),
      Block.example(
        Tr(
          'Все люди смертны.\nСократ — человек.\nЗначит, Сократ смертен.',
          'All humans are mortal.\nSocrates is a human.\nSo Socrates is mortal.',
        ),
      ),
      Block.rule(
        Tr('Три термина', 'Three terms'),
        Tr(
          'Меньший — о ком вывод («Сократ»). Больший — что о нём утверждается («смертен»). Средний — связывает их в посылках и в вывод не входит («люди»).',
          'The minor — whom the conclusion is about (“Socrates”). The major — what is said of it (“mortal”). The middle — links them in the premises and drops out of the conclusion (“humans”).',
        ),
      ),
      Block.text(
        Tr(
          'Если средний термин не связывает остальные два, вывод не следует, как бы правдоподобно он ни звучал. Проверить это помогают семь правил из следующей главы.',
          'If the middle term does not link the other two, the conclusion does not follow, however plausible it sounds. The seven rules in the next chapter help to check this.',
        ),
      ),
    ],
  ),
  Chapter(
    title: Tr('Семь правил силлогизма', 'Seven rules of the syllogism'),
    practice: Category.syllogism,
    blocks: [
      Block.text(
        Tr(
          'Термин распределён, если суждение говорит обо всём его объёме: в A распределён S, в E — оба, в I — ни один, в O — P. Например, «все кошки — животные» говорит обо всех кошках, но не обо всех животных.',
          'A term is distributed when the statement covers all of it: in A, S is; in E, both; in I, neither; in O, P. “All cats are animals” covers all cats but not all animals.',
        ),
      ),
      Block.rule(
        Tr('Правило 1', 'Rule 1'),
        Tr(
          'В силлогизме ровно три термина. Слово в двух смыслах даёт четвёртый — «учетверение терминов».',
          'A syllogism has exactly three terms. A word used in two senses adds a fourth — the “four-term fallacy”.',
        ),
      ),
      Block.rule(
        Tr('Правило 2', 'Rule 2'),
        Tr(
          'Средний термин распределён хотя бы в одной посылке.',
          'The middle term is distributed in at least one premise.',
        ),
      ),
      Block.rule(
        Tr('Правило 3', 'Rule 3'),
        Tr(
          'Термин, не распределённый в посылке, не может быть распределён в выводе.',
          'A term not distributed in a premise cannot be distributed in the conclusion.',
        ),
      ),
      Block.rule(
        Tr('Правило 4', 'Rule 4'),
        Tr(
          'Из двух отрицательных посылок вывод не следует.',
          'Nothing follows from two negative premises.',
        ),
      ),
      Block.rule(
        Tr('Правило 5', 'Rule 5'),
        Tr(
          'Если одна посылка отрицательная, то и вывод отрицательный. И наоборот: из двух утвердительных посылок отрицательный вывод не следует.',
          'If one premise is negative, the conclusion is negative. And conversely: two affirmative premises never give a negative conclusion.',
        ),
      ),
      Block.rule(
        Tr('Правило 6', 'Rule 6'),
        Tr(
          'Из двух частных посылок вывод не следует.',
          'Nothing follows from two particular premises.',
        ),
      ),
      Block.rule(
        Tr('Правило 7', 'Rule 7'),
        Tr(
          'Если одна посылка частная, то и вывод частный.',
          'If one premise is particular, the conclusion is particular.',
        ),
      ),
      Block.example(
        Tr(
          '«Все кошки — млекопитающие. Все собаки — млекопитающие. Значит, все собаки — кошки». Средний термин «млекопитающие» ни разу не распределён — нарушено правило 2.',
          '“All cats are mammals. All dogs are mammals. So all dogs are cats.” The middle term “mammals” is never distributed — rule 2 is broken.',
        ),
      ),
    ],
  ),
];
