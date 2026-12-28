// Общее для всех вопросов vnxBIOLOGY: строки на трёх языках, рубрики, виды
// вопросов и сам вопрос.

/// Языки всех игр vnxAPPS: русский, английский, турецкий (решение
/// владельца, 2026-12-09). Английский — для всех остальных систем.
enum Lang {
  ru,
  en,
  tr;

  static Lang fromCode(String code) => switch (code) {
    'ru' => Lang.ru,
    'tr' => Lang.tr,
    _ => Lang.en,
  };
}

/// Строка на трёх языках интерфейса.
class Tr {
  const Tr(this.ru, this.en, this.tr);

  /// Одна и та же строка на всех языках.
  const Tr.same(String s) : ru = s, en = s, tr = s;

  final String ru;
  final String en;
  final String tr;

  String of(Lang lang) => switch (lang) {
    Lang.ru => ru,
    Lang.en => en,
    Lang.tr => tr,
  };

  /// Все переводы — для проверок «ни одна строка не пуста».
  List<String> get all => [ru, en, tr];
}

/// Рубрики: растения (и грибы — их часто считают растениями), животные,
/// тело человека, микромир (клетка, ДНК, микробы).
enum Category { flora, fauna, human, micro }

/// Вид вопроса.
enum Kind {
  /// Выбор одного из 3–4 вариантов.
  choice,

  /// «Правда или миф?» — верно ли утверждение.
  fact,

  /// «Кто здесь лишний?» — верный вариант и есть лишний. Признак всегда
  /// назван («Три из четырёх — млекопитающие»): иначе почти у каждой
  /// четвёрки находится второй честный ответ (бактерия — единственный
  /// прокариот рядом с амёбой и инфузорией, тюлень — единственный выходит
  /// на сушу).
  odd,

  /// «Кто больше, дольше, быстрее?» — два варианта.
  compare,
}

/// FNV-1a, 32 бита. Свой, а не String.hashCode: тот не обязан совпадать
/// между платформами. Умножение на простое 0x01000193 разложено на части
/// так, чтобы промежуточные числа не превышали 2^53: в веб-сборке (JS) иначе
/// теряется точность и номер выходит другим, чем на Android.
int fnv1a(String s) {
  var h = 0x811c9dc5;
  for (final c in s.codeUnits) {
    h = (h ^ c) & 0xffffffff;
    h = (h * 0x193 + (h & 0xff) * 0x1000000) & 0xffffffff;
  }
  return h;
}

class TextOption {
  const TextOption(this.text);
  final Tr text;
}

const factPrompt = Tr(
  'Правда или миф?',
  'Fact or myth?',
  'Doğru mu, yanlış mı?',
);

const factOptions = [
  TextOption(Tr('Правда', 'Fact', 'Doğru')),
  TextOption(Tr('Миф', 'Myth', 'Yanlış')),
];

/// Вопрос «кто лишний» с признаком: [group] — кто такие трое остальных.
Tr oddPrompt(Tr group) => Tr(
  'Три из четырёх — ${group.ru}. Кто здесь лишний?',
  'Three of the four are ${group.en}. Which one is the odd one out?',
  'Bunlardan üçü ${group.tr}. Hangisi gruba uymuyor?',
);

/// Вопрос викторины. Верный вариант пишется отдельно от неверных, а его
/// место среди вариантов выбирается по id: одинаково на всех устройствах и
/// в каждой игре, но у разных вопросов — разное.
class Question {
  const Question.choice({
    required this.id,
    required this.category,
    required this.difficulty,
    required Tr this.ask,
    required Tr this.right,
    required this.wrong,
    required this.why,
  }) : kind = Kind.choice,
       group = null,
       other = null,
       statement = null,
       truth = null;

  const Question.compare({
    required this.id,
    required this.category,
    required this.difficulty,
    required Tr this.ask,
    required Tr this.right,
    required Tr this.other,
    required this.why,
  }) : kind = Kind.compare,
       group = null,
       wrong = const [],
       statement = null,
       truth = null;

  const Question.odd({
    required this.id,
    required this.category,
    required this.difficulty,
    required Tr this.group,
    required Tr this.right,
    required this.wrong,
    required this.why,
  }) : kind = Kind.odd,
       ask = null,
       other = null,
       statement = null,
       truth = null;

  const Question.fact({
    required this.id,
    required this.category,
    required this.difficulty,
    required Tr this.statement,
    required bool this.truth,
    required this.why,
  }) : kind = Kind.fact,
       group = null,
       ask = null,
       other = null,
       right = null,
       wrong = const [];

  /// Постоянный id: по нему выбирается место верного ответа и «загадка дня».
  final String id;
  final Category category;
  final Kind kind;

  /// 1 — лёгкий, 2 — средний, 3 — трудный.
  final int difficulty;

  /// Вопрос для выбора и сравнения.
  final Tr? ask;

  /// «Кто лишний»: кто такие трое остальных — «млекопитающие».
  final Tr? group;
  final Tr? right;
  final List<Tr> wrong;

  /// Второй вариант сравнения.
  final Tr? other;
  final Tr? statement;
  final bool? truth;

  /// Разбор: почему верен именно этот ответ.
  final Tr why;

  Tr get explanation => why;

  /// Условие в карточке над вопросом: утверждение для «правда или миф».
  List<Tr> get premises => statement == null ? const [] : [statement!];

  Tr get prompt => switch (kind) {
    Kind.fact => factPrompt,
    Kind.odd => oddPrompt(group!),
    Kind.choice || Kind.compare => ask!,
  };

  List<Tr> get _wrongs => kind == Kind.compare ? [other!] : wrong;

  /// Место верного варианта: по FNV-1a от id.
  int get _slot => fnv1a(id) % (_wrongs.length + 1);

  List<TextOption> get options {
    if (kind == Kind.fact) return factOptions;
    final list = [for (final w in _wrongs) TextOption(w)];
    list.insert(_slot, TextOption(right!));
    return list;
  }

  /// Номер верного варианта.
  int get answer => kind == Kind.fact ? (truth! ? 0 : 1) : _slot;

  /// Все строки вопроса — для проверки переводов.
  List<Tr> get texts => [
    prompt,
    ...premises,
    for (final o in options) o.text,
    why,
  ];

  /// Ошибки вопроса; пустой список — вопрос корректен.
  List<String> verify() {
    final errors = <String>[];
    if (difficulty < 1 || difficulty > 3) errors.add('$id: difficulty');
    final n = options.length;
    if (kind == Kind.choice && (n < 3 || n > 4)) errors.add('$id: 3-4 options');
    if (kind == Kind.odd && n != 4) errors.add('$id: odd needs 4 options');
    if (answer < 0 || answer >= n) errors.add('$id: answer');
    for (final t in texts) {
      for (final s in t.all) {
        if (s.trim().isEmpty) errors.add('$id: empty text');
      }
    }
    for (final lang in Lang.values) {
      final seen = {for (final o in options) o.text.of(lang).toLowerCase()};
      if (seen.length != n) errors.add('$id: duplicate option (${lang.name})');
    }
    return errors;
  }
}
