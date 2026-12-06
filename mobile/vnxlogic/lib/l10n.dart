import 'package:flutter/widgets.dart';

import 'logic/questions.dart';

/// Строки интерфейса. Язык — системный: русский или английский для всех
/// остальных.
class L10n {
  const L10n(this.ru);

  final bool ru;

  static L10n of(BuildContext context) =>
      L10n(Localizations.localeOf(context).languageCode == 'ru');

  String t(Tr tr) => tr.of(ru);

  String get tagline => ru ? 'Тест на логику' : 'Logic test';
  String get subtitle => ru
      ? 'Фигуры, шифры, честные и лжецы. Проверь, как ты рассуждаешь'
      : 'Figures, codes, knights and liars. See how you reason';
  String get takeTest => ru ? 'Пройти тест' : 'Take the test';
  String get training => ru ? 'Тренировка' : 'Practice';
  String testInfo(int n, int minutes) =>
      ru ? '$n вопросов · $minutes минут' : '$n questions · $minutes minutes';
  String get bestResult => ru ? 'Лучший результат' : 'Best result';
  String get noResultYet => ru ? 'Ещё не проходил' : 'Not taken yet';
  String questionOf(int i, int n) =>
      ru ? 'Вопрос $i из $n' : 'Question $i of $n';
  String get leaveTest => ru ? 'Выйти из теста?' : 'Leave the test?';
  String get leaveTestText => ru
      ? 'Ответы этого теста не сохранятся.'
      : 'Answers from this test will not be saved.';
  String get stay => ru ? 'Остаться' : 'Stay';
  String get leave => ru ? 'Выйти' : 'Leave';
  String get timeUp => ru ? 'Время вышло' : 'Time is up';
  String get yourResult => ru ? 'Твой результат' : 'Your result';
  String points(int n) => ru ? '$n из 100' : '$n of 100';
  String correctOf(int c, int n) => ru ? 'Верно $c из $n' : '$c of $n correct';
  String timeSpent(Duration d) {
    final m = d.inMinutes, s = d.inSeconds % 60;
    return ru
        ? 'Время $m:${s.toString().padLeft(2, '0')}'
        : 'Time $m:${s.toString().padLeft(2, '0')}';
  }

  String get newBest => ru ? 'Новый рекорд!' : 'New best!';
  String get review => ru ? 'Разбор ответов' : 'Review';
  String get yourAnswer => ru ? 'Твой ответ' : 'Your answer';
  String get rightAnswer => ru ? 'Верный ответ' : 'Right answer';
  String get noAnswer => ru ? 'нет ответа' : 'no answer';
  String get again => ru ? 'Ещё раз' : 'Try again';
  String get home => ru ? 'На главную' : 'Home';
  String get next => ru ? 'Дальше' : 'Next';
  String get correct => ru ? 'Верно!' : 'Correct!';
  String get wrong => ru ? 'Не совсем' : 'Not quite';
  String get why => ru ? 'Почему так' : 'Why';
  String solvedOf(int s, int n) => ru ? 'Решено $s из $n' : 'Solved $s of $n';
  String get categoryDone => ru ? 'Тема пройдена!' : 'Topic complete!';
  String get about => ru ? 'О приложении' : 'About';
  String get aboutText => ru
      ? 'vnxLOGIC — тест на логику и тренировка рассуждений. '
            'Это не тест IQ: результат показывает, как ты справился с этими задачами. '
            'Без рекламы, без регистрации, работает без интернета. '
            'Приложение не собирает никаких данных.'
      : 'vnxLOGIC is a logic test and reasoning practice. '
            'It is not an IQ test: the score shows how you did on these puzzles. '
            'No ads, no sign-up, works offline. '
            'The app collects no data at all.';
  String get close => ru ? 'Закрыть' : 'Close';
  String get knightsRule => ru
      ? 'Честные всегда говорят правду, лжецы всегда лгут.'
      : 'The honest always tell the truth; liars always lie.';
  String get cipherExample => ru ? 'Пример' : 'Example';
  String optionLabel(int n, String? text) {
    final base = ru ? 'Вариант $n' : 'Option $n';
    return text == null ? base : '$base: $text';
  }

  String category(Category c) => switch (c) {
    Category.sequence => ru ? 'Ряды фигур' : 'Figure series',
    Category.matrix => ru ? 'Матрицы' : 'Matrices',
    Category.oddOne => ru ? 'Лишнее' : 'Odd one out',
    Category.syllogism => ru ? 'Выводы' : 'Conclusions',
    Category.knights => ru ? 'Честные и лжецы' : 'Knights and liars',
    Category.order => ru ? 'Порядок' : 'Order',
    Category.cipher => ru ? 'Шифры' : 'Codes',
  };

  String categoryHint(Category c) => switch (c) {
    Category.sequence => ru ? 'Продолжи ряд' : 'Continue the series',
    Category.matrix =>
      ru ? 'Найди недостающую клетку' : 'Find the missing cell',
    Category.oddOne => ru ? 'Найди лишнее' : 'Spot the odd one',
    Category.syllogism =>
      ru ? 'Что следует из условий' : 'What follows from the premises',
    Category.knights => ru ? 'Кто говорит правду' : 'Who tells the truth',
    Category.order => ru ? 'Расставь по порядку' : 'Put things in order',
    Category.cipher => ru ? 'Разгадай код' : 'Crack the code',
  };
}
