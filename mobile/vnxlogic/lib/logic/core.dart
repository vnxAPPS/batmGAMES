// Общее для всех вопросов vnxLOGIC: строки на трёх языках, варианты ответа,
// рубрики и базовый класс вопроса.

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

/// Рубрики: четыре закона логики, рыцари и лжецы, вопросы автора.
enum Category {
  identity,
  contradiction,
  excludedMiddle,
  sufficientReason,
  follows,
  syllogism,
  knights,
  author,
}

class TextOption {
  const TextOption(this.text);
  final Tr text;
}

abstract class Question {
  const Question({required this.id, required this.difficulty});

  /// Постоянный id: по нему хранится прогресс тренировки.
  final String id;

  /// 1 — лёгкий, 2 — средний, 3 — трудный.
  final int difficulty;

  Category get category;

  /// Условие: строки, которые показываются в карточке над вопросом.
  List<Tr> get premises;

  /// Сам вопрос.
  Tr get prompt;

  List<TextOption> get options;

  /// Номер верного варианта.
  int get answer;

  /// Разбор: почему верен именно этот ответ.
  Tr get explanation;

  /// Ошибки вопроса; пустой список — вопрос корректен.
  List<String> verify();
}

/// Что следует из посылок.
enum Verdict { yes, no, cannotTell }

const verdictOptions = [
  TextOption(Tr('Да, следует', 'Yes, it follows', 'Evet, çıkar')),
  TextOption(Tr('Нет, это ложно', 'No, it is false', 'Hayır, yanlış')),
  TextOption(
    Tr('Нельзя сказать наверняка', 'Cannot tell for sure', 'Kesin söylenemez'),
  ),
];

const yesNoOptions = [
  TextOption(Tr('Да', 'Yes', 'Evet')),
  TextOption(Tr('Нет', 'No', 'Hayır')),
];

/// Без последней точки — для цитаты в вопросе.
String quote(String s) => s.endsWith('.') ? s.substring(0, s.length - 1) : s;
