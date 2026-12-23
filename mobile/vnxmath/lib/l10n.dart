import 'package:flutter/widgets.dart';

/// Строки интерфейса. Язык — системный: русский или английский для всех
/// остальных.
class L10n {
  const L10n(this.ru);

  final bool ru;

  static L10n of(BuildContext context) =>
      L10n(Localizations.localeOf(context).languageCode == 'ru');

  String get tagline => ru ? 'Математические загадки' : 'Math riddles';
  String get subtitle => ru
      ? 'Найди закономерность и впиши число вместо «?»'
      : 'Spot the pattern and replace “?” with a number';
  String get play => ru ? 'Играть' : 'Play';
  String get continueGame => ru ? 'Продолжить' : 'Continue';
  String get levels => ru ? 'Уровни' : 'Levels';
  String level(int n) => ru ? 'Уровень $n' : 'Level $n';
  String solvedOf(int solved, int total) =>
      ru ? 'Решено $solved из $total' : 'Solved $solved of $total';
  String get check => ru ? 'Проверить' : 'Check';
  String get hint => ru ? 'Подсказка' : 'Hint';
  String get showAnswer => ru ? 'Показать ответ' : 'Show answer';
  String get correct => ru ? 'Верно!' : 'Correct!';
  String get wrong => ru ? 'Пока нет. Попробуй ещё' : 'Not yet. Try again';
  String get next => ru ? 'Дальше' : 'Next';
  String get allDone => ru ? 'Все уровни решены!' : 'All levels solved!';
  String get allDoneText => ru
      ? 'Ты прошёл все 60 загадок. Новые уровни уже в работе.'
      : 'You have solved all 60 riddles. New levels are on the way.';
  String get home => ru ? 'На главную' : 'Home';
  String get locked => ru ? 'Сначала реши предыдущий уровень' : 'Solve the previous level first';
  String get resetProgress => ru ? 'Сбросить прогресс' : 'Reset progress';
  String get resetConfirm => ru
      ? 'Все решённые уровни снова станут нерешёнными.'
      : 'All solved levels will become unsolved again.';
  String get cancel => ru ? 'Отмена' : 'Cancel';
  String get reset => ru ? 'Сбросить' : 'Reset';
  String get about => ru ? 'О приложении' : 'About';
  String get aboutText => ru
      ? 'vnxMATH — головоломки с числами для тренировки логики. '
          'Без рекламы, без регистрации, работает без интернета. '
          'Приложение не собирает никаких данных.'
      : 'vnxMATH is a set of number puzzles to train logic. '
          'No ads, no sign-up, works offline. '
          'The app collects no data at all.';
  String get close => ru ? 'Закрыть' : 'Close';
  String get answerLabel => ru ? 'Ответ' : 'Answer';

  // Карточка решённого уровня.
  String get noHints => ru ? 'Без подсказок' : 'No hints';
  String get firstTry => ru ? 'С первой попытки' : 'First try';
  String get newRecord => ru ? 'Новый рекорд!' : 'New record!';
  String best(String time) => ru ? 'Лучшее: $time' : 'Best: $time';
  String clock(int ms) {
    final s = ms ~/ 1000;
    return '${s ~/ 60}:${(s % 60).toString().padLeft(2, '0')}';
  }

  // --- vnxCONNECT: игра компанией, телефоны — пульты ------------------------

  String _decimal(double v) {
    final s = v.toStringAsFixed(1);
    return ru ? s.replaceAll('.', ',') : s;
  }

  String get settings => ru ? 'Настройки' : 'Settings';
  String get language => ru ? 'Язык' : 'Language';

  /// Пункт настроек «Язык»: по-русски рядом всегда есть «Language» — кто
  /// случайно переключился на незнакомый язык, найдёт дорогу назад.
  String get languageTitle => ru ? 'Язык · Language' : 'Language';
  String get achievements => ru ? 'Достижения' : 'Achievements';
  String get achievementsHint => ru
      ? 'Play Games: значки за решённые загадки'
      : 'Play Games: badges for solved riddles';
  String systemLanguage(String name) =>
      ru ? 'Как в системе — $name' : 'System — $name';
  String get connectHint => ru
      ? 'Игра с друзьями: загадка на экране, ответы с телефонов'
      : 'Play with friends: the riddle is on screen, answers from phones';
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
  String get connectHowTo => ru ? 'Как подключиться' : 'How to join';
  String get connectStep1 => ru
      ? '1. Телефоны — в той же Wi-Fi-сети, что и этот экран. VPN на телефонах выключите.'
      : '1. Phones on the same Wi-Fi as this screen. Turn off VPN on the phones.';
  String get connectStep2 => ru
      ? '2. Наведите обычную камеру телефона на QR-код и нажмите на ссылку — или наберите адрес в браузере. Приложение на телефон ставить не нужно.'
      : '2. Point the regular phone camera at the QR code and tap the link, or type the address in a browser. No app needed on the phone.';
  String get connectStep3 => ru
      ? '3. На телефоне введите имя и нажмите «Играть» — игрок появится здесь.'
      : '3. On the phone, enter a name and tap “Play”: the player shows up here.';
  String get connectStep4 => ru
      ? '4. Когда все на месте, ведущий ★ (кто подключился первым) нажимает «Начать игру» на своём телефоне — или «ОК» на пульте.'
      : '4. When everyone is here, the host ★ (whoever joined first) taps “Start the game” on their phone, or press OK on the remote.';
  String get waitingPlayers => ru ? 'Ждём игроков…' : 'Waiting for players…';
  String phoneRequests(int n) =>
      ru ? 'Обращений от телефонов: $n' : 'Requests from phones: $n';
  String get noRequestsHint => ru
      ? 'Телефон пишет, что сайт недоступен, а это число не растёт? Значит, запрос до экрана не дошёл: выключите VPN на телефоне, проверьте, что телефон в этой же сети (не гостевой), попробуйте другой браузер.'
      : 'The phone says the site can’t be reached and this number doesn’t grow? Then the request never got to this screen: turn off VPN on the phone, check that it is on this same network (not a guest one), try another browser.';
  String get connectUnverified => ru
      ? 'Экран не смог проверить свой адрес в сети — телефоны могут не подключиться.'
      : 'This screen couldn’t check its own network address: phones may fail to connect.';
  String playersOf(int n, int max) =>
      ru ? 'Игроки: $n из $max' : 'Players: $n of $max';
  String get noPlayersYet =>
      ru ? 'Пока никого. Подключите телефоны.' : 'Nobody yet. Connect the phones.';
  String get startGame => ru ? 'Начать игру' : 'Start the game';
  String hostStarts(String name) => ru
      ? 'Ведущий ★ $name может начать игру со своего телефона'
      : 'The host ★ $name can start the game from their phone';
  String hostNext(String name) => ru
      ? 'Ведущий ★ $name может нажать «Дальше» на телефоне'
      : 'The host ★ $name can tap “Next” on their phone';
  String withSeconds(String label, int s) => '$label · $s';

  /// Имя игрока, который не ввёл своё (vnxCONNECT).
  String playerN(int n) => ru ? 'Игрок $n' : 'Player $n';
  String roundOf(int i, int n) => ru ? 'Загадка $i из $n' : 'Riddle $i of $n';
  String answeredOf(int a, int n) =>
      ru ? 'Ответили: $a из $n' : 'Answered: $a of $n';
  String get typeOnPhone => ru
      ? 'Впишите число вместо «?» на телефоне'
      : 'Type the number for “?” on your phone';
  String firstCorrect(String name, int ms) {
    final s = _decimal(ms / 1000);
    return ru ? 'Первым верно: $name · $s с' : 'First correct: $name · $s s';
  }

  String get nobodyCorrect =>
      ru ? 'Никто не ответил верно' : 'Nobody got it right';
  String get finalResults => ru ? 'Итоги' : 'Results';
  String winner(String name) => ru ? 'Победитель: $name' : 'Winner: $name';
  String get playAgain => ru ? 'Сыграть ещё' : 'Play again';
  String get leaveGame => ru ? 'Выйти' : 'Leave';
  String pointsShort(int n) => '+$n';

  // vnxCONNECT на телефоне: присоединиться к игре на телевизоре.
  String get joinTitle => ru ? 'Играть с телефона' : 'Play from your phone';
  String get joinIntro => ru
      ? 'Загадки показывает телевизор или планшет: откройте там vnxMATH → ⚙ Настройки → vnxCONNECT. На экране появится QR-код.'
      : 'The riddles are shown on a TV or tablet: open vnxMATH there → ⚙ Settings → vnxCONNECT. A QR code appears on the screen.';
  String get openCamera => ru ? 'Открыть камеру' : 'Open the camera';
  String get scanHint => ru
      ? 'Отсканируйте QR-код с экрана и нажмите на появившуюся ссылку — пульт откроется в браузере.'
      : 'Scan the QR code on the screen and tap the link that appears: the controller opens in the browser.';
  String get noCamera => ru
      ? 'Камера не открылась. Откройте её сами или введите адрес ниже.'
      : 'The camera didn’t open. Open it yourself or type the address below.';
  String get typeAddress =>
      ru ? 'Или введите адрес с экрана' : 'Or type the address from the screen';
  String get joinConnect => ru ? 'Подключиться' : 'Connect';
  String get joinChecking => ru
      ? 'Проверяем связь с экраном…'
      : 'Checking the connection to the screen…';
  String get joinBadAddress => ru
      ? 'Адрес выглядит так: 192.168.31.213:55555 — как на экране.'
      : 'The address looks like 192.168.31.213:55555, as on the screen.';
  String joinUnreachable(String address) => ru
      ? 'Телефон не достучался до экрана $address. Чаще всего мешает VPN на телефоне — выключите его. Ещё проверьте: телефон в той же Wi-Fi-сети (не гостевой), на экране открыт vnxCONNECT, адрес совпадает.'
      : 'The phone couldn’t reach the screen at $address. Most often a VPN on the phone is in the way: turn it off. Also check that the phone is on the same Wi-Fi (not a guest one), vnxCONNECT is open on the screen and the address matches.';
  String get joinOpening => ru
      ? 'Связь есть — открываем пульт в браузере.'
      : 'Connected: opening the controller in the browser.';
  String joinNoBrowser(String url) => ru
      ? 'Браузер не открылся. Откройте его сами и наберите $url'
      : 'The browser didn’t open. Open it yourself and type $url';
  String get rejoinTitle => ru ? 'Вернуться в игру' : 'Back to the game';
  String get rejoinText => ru
      ? 'Вышли из игры случайно? Наведите камеру телефона на код и введите то же имя — вернётесь со своими очками. С того же телефона вход будет сам.'
      : 'Left the game by accident? Point the phone camera at the code and enter the same name to come back with your points. From the same phone you get back in automatically.';
  String get joinLast =>
      ru ? 'Вернуться в прошлую игру' : 'Back to the last game';
  String lastAddress(String address) =>
      ru ? 'Экран $address' : 'Screen $address';
  String get hostHere =>
      ru ? 'Показать QR-код на этом экране' : 'Show the QR code on this screen';
}
