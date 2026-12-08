// Общее для всех вопросов vnxLOGIC: строки на двух языках, варианты ответа,
// рубрики и базовый класс вопроса.

/// Строка на двух языках интерфейса.
class Tr {
  const Tr(this.ru, this.en);

  /// Одна и та же строка на обоих языках.
  const Tr.same(String s) : ru = s, en = s;

  final String ru;
  final String en;

  String of(bool ru) => ru ? this.ru : en;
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
  TextOption(Tr('Да, следует', 'Yes, it follows')),
  TextOption(Tr('Нет, это ложно', 'No, it is false')),
  TextOption(Tr('Нельзя сказать наверняка', 'Cannot tell for sure')),
];

const yesNoOptions = [TextOption(Tr('Да', 'Yes')), TextOption(Tr('Нет', 'No'))];

/// Без последней точки — для цитаты в вопросе.
String quote(String s) => s.endsWith('.') ? s.substring(0, s.length - 1) : s;
