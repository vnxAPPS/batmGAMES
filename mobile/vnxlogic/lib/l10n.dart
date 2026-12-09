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

  String get tagline => ru ? 'Логика на четырёх законах' : 'Logic on four laws';
  String get subtitle => ru
      ? 'Четыре закона логики, рыцари и лжецы. Учись рассуждать безошибочно'
      : 'The four laws of logic, knights and knaves. Learn to reason without flaws';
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
  String get wrong => ru ? 'Неверно' : 'Incorrect';
  String get wrongHint => ru
      ? 'Подумай ещё раз — или посмотри правильный ответ с разбором.'
      : 'Think it over again, or see the right answer explained.';
  String get tryAgain => ru ? 'Попробовать ещё раз' : 'Try again';
  String get showAnswer => ru ? 'Показать ответ' : 'Show answer';
  String get toResult => ru ? 'К результату' : 'See the result';
  String get firstTryCounts => ru
      ? 'Очки — за ответы с первой попытки'
      : 'Points count first attempts only';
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
  String get lesson => ru ? 'Урок' : 'Lesson';
  String get example => ru ? 'Пример' : 'Example';
  String get mistake => ru ? 'Типичная ошибка' : 'Common mistake';
  String get toPractice => ru ? 'К задачам' : 'To the puzzles';
  String get textbook => ru ? 'Учебник логики' : 'Logic textbook';
  String get textbookHint => ru
      ? 'Новичок? Начни отсюда: законы логики и логика Аристотеля простыми словами'
      : 'New to logic? Start here: the laws of logic and Aristotle’s logic in plain words';
  String get textbookCard => ru
      ? 'Законы логики и Аристотель — простыми словами'
      : 'The laws of logic and Aristotle in plain words';
  String chapterOf(int i, int n) => ru ? 'Глава $i из $n' : 'Chapter $i of $n';
  String get nextChapter => ru ? 'Следующая глава' : 'Next chapter';
  String get toContents => ru ? 'К оглавлению' : 'Contents';
  String optionLabel(int n, String? text) {
    final base = ru ? 'Вариант $n' : 'Option $n';
    return text == null ? base : '$base: $text';
  }

  String get settings => ru ? 'Настройки' : 'Settings';
  String get connectHint => ru
      ? 'Игра с друзьями: телефоны — пульты, вопрос на экране'
      : 'Play with friends: phones are controllers, the question is on screen';
  String get connectWebOnly => ru
      ? 'vnxCONNECT работает в приложении на телевизоре, планшете или телефоне.'
      : 'vnxCONNECT works in the app on a TV, tablet or phone.';
  String get connectStarting => ru
      ? 'Запускаем игру в домашней сети…'
      : 'Starting the game on your home network…';
  String get connectNoWifi => ru
      ? 'Нет домашней сети. Подключите это устройство к Wi-Fi — к той же сети, что и телефоны.'
      : 'No home network. Connect this device to Wi-Fi, the same network as the phones.';
  String get retry => ru ? 'Повторить' : 'Retry';
  String get connectStep1 => ru
      ? '1. Телефоны — в том же Wi-Fi, что и этот экран'
      : '1. Phones on the same Wi-Fi as this screen';
  String get connectStep2 => ru
      ? '2. Наведите камеру телефона на код или откройте адрес'
      : '2. Point the phone camera at the code or open the address';
  String get connectStep3 => ru
      ? '3. Введите имя — и ждите вопроса на экране. Кто быстрее ответит верно?'
      : '3. Enter a name and wait for the question. Who answers right first?';
  String playersOf(int n, int max) =>
      ru ? 'Игроки: $n из $max' : 'Players: $n of $max';
  String get noPlayersYet => ru
      ? 'Пока никого. Подключите телефоны.'
      : 'Nobody yet. Connect the phones.';
  String get startGame => ru ? 'Начать игру' : 'Start the game';
  String get needPlayers => ru
      ? 'Сначала подключите хотя бы один телефон'
      : 'Connect at least one phone first';
  String roundOf(int i, int n) => ru ? 'Вопрос $i из $n' : 'Question $i of $n';
  String answeredOf(int a, int n) =>
      ru ? 'Ответили: $a из $n' : 'Answered: $a of $n';
  String firstCorrect(String name, int ms) {
    final s = (ms / 1000).toStringAsFixed(1);
    return ru ? 'Первым верно: $name · $s с' : 'First correct: $name · $s s';
  }

  String get nobodyCorrect =>
      ru ? 'Никто не ответил верно' : 'Nobody got it right';
  String get finalResults => ru ? 'Итоги' : 'Results';
  String winner(String name) => ru ? 'Победитель: $name' : 'Winner: $name';
  String get playAgain => ru ? 'Сыграть ещё' : 'Play again';
  String get leaveGame => ru ? 'Выйти' : 'Leave';
  String pointsShort(int n) => ru ? '+$n' : '+$n';

  String category(Category c) => switch (c) {
    Category.identity => ru ? 'Закон тождества' : 'Law of identity',
    Category.contradiction => ru ? 'Закон противоречия' : 'Non-contradiction',
    Category.excludedMiddle => ru ? 'Исключённое третье' : 'Excluded middle',
    Category.sufficientReason =>
      ru ? 'Достаточное основание' : 'Sufficient reason',
    Category.follows => ru ? 'Что следует' : 'What follows',
    Category.syllogism => ru ? 'Правила силлогизма' : 'Syllogism rules',
    Category.knights => ru ? 'Рыцари и лжецы' : 'Knights and knaves',
    Category.author => ru ? 'Вопросы автора' : 'Author’s questions',
  };

  String categoryHint(Category c) => switch (c) {
    Category.identity =>
      ru ? 'Найди подмену понятия' : 'Spot the shifted meaning',
    Category.contradiction =>
      ru ? 'Могут ли оба быть истинны' : 'Can both be true',
    Category.excludedMiddle =>
      ru ? 'Отрицание и третьего не дано' : 'Negation, no third option',
    Category.sufficientReason => ru ? 'Следует ли вывод' : 'Does it follow',
    Category.follows =>
      ru ? 'Выбери обязательный вывод' : 'Pick the necessary conclusion',
    Category.syllogism => ru ? 'Логика Аристотеля' : 'Aristotle’s logic',
    Category.knights => ru ? 'Кто говорит правду' : 'Who tells the truth',
    Category.author => ru ? 'Задачи автора' : 'Puzzles by the author',
  };
}
