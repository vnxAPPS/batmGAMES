import 'package:flutter/widgets.dart';

import 'puzzles/model.dart';

/// Строки интерфейса на трёх языках серии: русский, английский, турецкий.
/// Язык — как в системе или выбранный в ⚙ «Настройках»; всё незнакомое —
/// английский.
class L10n {
  const L10n(this.lang);

  final Lang lang;

  bool get ru => lang == Lang.ru;

  static L10n of(BuildContext context) =>
      L10n(Lang.fromCode(Localizations.localeOf(context).languageCode));

  String _s(String ru, String en, String tr) => switch (lang) {
    Lang.ru => ru,
    Lang.en => en,
    Lang.tr => tr,
  };

  String get tagline =>
      _s('Математические загадки', 'Math riddles', 'Matematik bilmeceleri');
  String get subtitle => _s(
    'Найди закономерность и впиши число вместо «?»',
    'Spot the pattern and replace “?” with a number',
    'Kuralı bul ve “?” yerine sayıyı yaz',
  );
  String get play => _s('Играть', 'Play', 'Oyna');
  String get continueGame => _s('Продолжить', 'Continue', 'Devam et');
  String get levels => _s('Уровни', 'Levels', 'Seviyeler');
  String level(int n) => _s('Уровень $n', 'Level $n', 'Seviye $n');
  String solvedOf(int solved, int total) => _s(
    'Решено $solved из $total',
    'Solved $solved of $total',
    '$total seviyeden $solved çözüldü',
  );
  String get check => _s('Проверить', 'Check', 'Kontrol et');
  String get hint => _s('Подсказка', 'Hint', 'İpucu');
  String get showAnswer => _s('Показать ответ', 'Show answer', 'Cevabı göster');
  String get correct => _s('Верно!', 'Correct!', 'Doğru!');
  String get wrong => _s(
    'Пока нет. Попробуй ещё',
    'Not yet. Try again',
    'Henüz değil. Bir daha dene',
  );
  String get next => _s('Дальше', 'Next', 'Devam');
  String get allDone =>
      _s('Все уровни решены!', 'All levels solved!', 'Bütün seviyeler çözüldü!');
  String allDoneText(int total) => _s(
    'Все $total загадок решены! А загадка дня — новая каждый день.',
    'All $total riddles solved! And the riddle of the day is new every day.',
    '$total bilmecenin hepsi çözüldü! Günün bilmecesi ise her gün yenileniyor.',
  );

  // Загадка дня — стандарт серии, как в vnxINFORMATICS.
  String get daily => _s('Загадка дня', 'Riddle of the day', 'Günün bilmecesi');
  String dailyNumber(int n) => _s(
    'Загадка дня №$n',
    'Riddle of the day #$n',
    'Günün bilmecesi #$n',
  );
  String get dailyNew => _s(
    'Новая загадка каждый день',
    'A new riddle every day',
    'Her gün yeni bir bilmece',
  );
  String get dailySolved => _s(
    'Разгадана! Завтра будет новая',
    'Solved! A new one comes tomorrow',
    'Çözüldü! Yarın yenisi gelecek',
  );
  String get dailyMissed => _s(
    'Сегодня с ответом. Завтра будет новая',
    'Answer shown today. A new one comes tomorrow',
    'Bugün cevaba bakıldı. Yarın yenisi gelecek',
  );
  String streak(int n) =>
      _s('Дней подряд: $n', 'Day streak: $n', 'Üst üste $n gün');
  String get done => _s('Готово', 'Done', 'Tamam');

  /// «Версия 0.7.0 · сборка 520000» — что именно установлено.
  String versionLine(String version, String build) {
    final v = _s('Версия $version', 'Version $version', 'Sürüm $version');
    if (build.isEmpty) return v;
    return '$v · ${_s('сборка', 'build', 'derleme')} $build';
  }
  String get home => _s('На главную', 'Home', 'Ana sayfa');
  String get locked => _s(
    'Сначала реши предыдущий уровень',
    'Solve the previous level first',
    'Önce önceki seviyeyi çöz',
  );
  String get resetProgress =>
      _s('Сбросить прогресс', 'Reset progress', 'İlerlemeyi sıfırla');
  String get resetConfirm => _s(
    'Все решённые уровни снова станут нерешёнными.',
    'All solved levels will become unsolved again.',
    'Çözülen bütün seviyeler yeniden çözülmemiş olacak.',
  );
  String get cancel => _s('Отмена', 'Cancel', 'Vazgeç');
  String get reset => _s('Сбросить', 'Reset', 'Sıfırla');
  String get about => _s('О приложении', 'About', 'Uygulama hakkında');
  String get aboutText => _s(
    'vnxMATH — головоломки с числами для тренировки логики. '
        'Без рекламы, без регистрации, работает без интернета. '
        'Приложение не собирает никаких данных.',
    'vnxMATH is a set of number puzzles to train logic. '
        'No ads, no sign-up, works offline. '
        'The app collects no data at all.',
    'vnxMATH, mantığı geliştiren sayı bulmacalarıdır. '
        'Reklam yok, kayıt yok, internetsiz çalışır. '
        'Uygulama hiçbir veri toplamaz.',
  );
  String get close => _s('Закрыть', 'Close', 'Kapat');
  String get answerLabel => _s('Ответ', 'Answer', 'Cevap');

  // Карточка решённого уровня.
  String get noHints => _s('Без подсказок', 'No hints', 'İpucu almadan');
  String get firstTry => _s('С первой попытки', 'First try', 'İlk denemede');
  String get newRecord => _s('Новый рекорд!', 'New record!', 'Yeni rekor!');
  String best(String time) =>
      _s('Лучшее: $time', 'Best: $time', 'En iyi: $time');
  String clock(int ms) {
    final s = ms ~/ 1000;
    return '${s ~/ 60}:${(s % 60).toString().padLeft(2, '0')}';
  }

  // --- vnxAIRconnect: игра компанией, телефоны — пульты ------------------------

  /// Дробь с запятой по-русски и по-турецки, с точкой по-английски.
  String _decimal(double v) {
    final s = v.toStringAsFixed(1);
    return lang == Lang.en ? s : s.replaceAll('.', ',');
  }

  String get settings => _s('Настройки', 'Settings', 'Ayarlar');
  String get language => _s('Язык', 'Language', 'Dil');

  /// Пункт настроек «Язык»: рядом всегда есть «Language» — кто случайно
  /// переключился на незнакомый язык, найдёт дорогу назад.
  String get languageTitle =>
      _s('Язык · Language', 'Language', 'Dil · Language');
  String get achievements => _s('Достижения', 'Achievements', 'Başarılar');
  String get achievementsHint => _s(
    'Play Games: значки за решённые загадки',
    'Play Games: badges for solved riddles',
    'Play Games: çözülen bilmeceler için rozetler',
  );
  String systemLanguage(String name) => _s(
    'Как в системе — $name',
    'System — $name',
    'Sistem dili — $name',
  );
  String get connectHint => _s(
    'Игра с друзьями: загадка на экране, ответы с телефонов',
    'Play with friends: the riddle is on the screen, answers come from phones',
    'Arkadaşlarla oyna: bilmece ekranda, cevaplar telefonlardan',
  );
  String get connectWebOnly => _s(
    'vnxAIRconnect работает в приложении на телевизоре, планшете или телефоне.',
    'vnxAIRconnect works in the app on a TV, tablet or phone.',
    'vnxAIRconnect televizyon, tablet ya da telefondaki uygulamada çalışır.',
  );
  String get connectStarting => _s(
    'Запускаем игру в домашней сети…',
    'Starting the game on your home network…',
    'Oyun ev ağında başlatılıyor…',
  );
  String get connectNoWifi => _s(
    'Нет домашней сети. Подключите это устройство к Wi-Fi — к той же сети, что и телефоны.',
    'No home network. Connect this device to the same Wi-Fi as the phones.',
    'Ev ağı yok. Bu cihazı Wi-Fi’a bağla — telefonlarla aynı ağa.',
  );
  String get retry => _s('Повторить', 'Retry', 'Tekrar dene');
  String get connectHowTo =>
      _s('Как подключиться', 'How to join', 'Nasıl katılınır');
  String get connectStep1 => _s(
    '1. Телефоны — в той же Wi-Fi-сети, что и этот экран. VPN на телефонах выключите.',
    '1. Connect the phones to the same Wi-Fi as this screen and turn off any VPN on them.',
    '1. Telefonlar bu ekranla aynı Wi-Fi ağında olsun. Telefonlarda VPN’i kapat.',
  );
  String get connectStep2 => _s(
    '2. Наведите обычную камеру телефона на QR-код и нажмите на ссылку — или наберите адрес в браузере. Приложение на телефон ставить не нужно.',
    '2. Point the phone’s camera at the QR code and tap the link, or type the address into a browser. No app needed.',
    '2. Telefonun normal kamerasını QR koda tut ve bağlantıya dokun ya da adresi tarayıcıya yaz. Telefona uygulama kurmak gerekmez.',
  );
  String get connectStep3 => _s(
    '3. На телефоне введите имя и нажмите «Играть» — игрок появится здесь.',
    '3. On the phone, enter a name and tap “Play” — the player appears here.',
    '3. Telefonda adını yaz ve “Oyna”ya dokun: oyuncu burada görünür.',
  );
  String get connectStep4 => _s(
    '4. Когда все на месте, ведущий ★ (кто подключился первым) нажимает «Начать игру» на своём телефоне — или «ОК» на пульте.',
    '4. When everyone is in, the host ★ (whoever joined first) taps “Start the game” on their phone — or press OK on the remote.',
    '4. Herkes gelince yönetici ★ (ilk bağlanan) telefonundan “Oyunu başlat”a dokunur ya da kumandada OK’e basılır.',
  );
  String get waitingPlayers =>
      _s('Ждём игроков…', 'Waiting for players…', 'Oyuncular bekleniyor…');
  String phoneRequests(int n) => _s(
    'Обращений от телефонов: $n',
    'Requests from phones: $n',
    'Telefonlardan gelen istek: $n',
  );
  String get noRequestsHint => _s(
    'Телефон пишет, что сайт недоступен, а это число не растёт? Значит, запрос до экрана не дошёл: выключите VPN на телефоне, проверьте, что телефон в этой же сети (не гостевой), попробуйте другой браузер.',
    'The phone says the site can’t be reached and this number doesn’t go up? Then the request never reached this screen: turn off the VPN on the phone, make sure it is on the same network (not a guest one), or try another browser.',
    'Telefon siteye ulaşılamadığını söylüyor ve bu sayı artmıyor mu? O zaman istek bu ekrana ulaşmadı: telefonda VPN’i kapat, telefonun aynı ağda (misafir ağında değil) olduğunu kontrol et, başka bir tarayıcı dene.',
  );
  String get connectUnverified => _s(
    'Экран не смог проверить свой адрес в сети — телефоны могут не подключиться.',
    'This screen couldn’t check its own network address: phones may fail to connect.',
    'Bu ekran ağdaki kendi adresini doğrulayamadı: telefonlar bağlanamayabilir.',
  );
  String playersOf(int n, int max) => _s(
    'Игроки: $n из $max',
    'Players: $n of $max',
    'Oyuncular: $n / $max',
  );
  String get noPlayersYet => _s(
    'Пока никого. Подключите телефоны.',
    'Nobody yet. Connect the phones.',
    'Henüz kimse yok. Telefonları bağla.',
  );
  String get startGame => _s('Начать игру', 'Start the game', 'Oyunu başlat');
  String hostStarts(String name) => _s(
    'Ведущий ★ $name может начать игру со своего телефона',
    'The host ★ $name can start the game from their phone',
    'Yönetici ★ $name oyunu telefonundan başlatabilir',
  );
  String hostNext(String name) => _s(
    'Ведущий ★ $name может нажать «Дальше» на телефоне',
    'The host ★ $name can tap “Next” on their phone',
    'Yönetici ★ $name telefonundan “Devam”a dokunabilir',
  );
  String withSeconds(String label, int s) => '$label · $s';

  /// Имя игрока, который не ввёл своё (vnxAIRconnect).
  String playerN(int n) => _s('Игрок $n', 'Player $n', 'Oyuncu $n');
  String roundOf(int i, int n) =>
      _s('Загадка $i из $n', 'Riddle $i of $n', 'Bilmece $i / $n');
  String answeredOf(int a, int n) => _s(
    'Ответили: $a из $n',
    'Answered: $a of $n',
    'Cevaplayan: $a / $n',
  );
  String get typeOnPhone => _s(
    'Впишите число вместо «?» на телефоне',
    'Type the number for “?” on your phone',
    '“?” yerine gelen sayıyı telefonuna yaz',
  );
  String firstCorrect(String name, int ms) {
    final s = _decimal(ms / 1000);
    return _s(
      'Первым верно: $name · $s с',
      'First correct: $name · $s s',
      'İlk doğru: $name · $s sn',
    );
  }

  String get nobodyCorrect => _s(
    'Никто не ответил верно',
    'Nobody got it right',
    'Kimse doğru cevap vermedi',
  );
  String get finalResults => _s('Итоги', 'Results', 'Sonuçlar');
  String winner(String name) =>
      _s('Победитель: $name', 'Winner: $name', 'Kazanan: $name');
  String get playAgain => _s('Сыграть ещё', 'Play again', 'Bir daha oyna');
  String get leaveGame => _s('Выйти', 'Leave', 'Çık');
  String pointsShort(int n) => '+$n';

  // vnxAIRconnect на телефоне: присоединиться к игре на телевизоре.
  String get joinTitle =>
      _s('Играть с телефона', 'Play from your phone', 'Telefondan oyna');
  String get joinIntro => _s(
    'Загадки показывает телевизор или планшет: откройте там vnxMATH → ⚙ Настройки → vnxAIRconnect. На экране появится QR-код.',
    'The riddles are shown on a TV or tablet: open vnxMATH there → ⚙ Settings → vnxAIRconnect. A QR code appears on the screen.',
    'Bilmeceler televizyonda ya da tablette görünür: orada vnxMATH → ⚙ Ayarlar → vnxAIRconnect’i aç. Ekranda bir QR kod belirir.',
  );
  String get openCamera =>
      _s('Открыть камеру', 'Open the camera', 'Kamerayı aç');
  String get scanHint => _s(
    'Отсканируйте QR-код с экрана и нажмите на появившуюся ссылку — пульт откроется в браузере.',
    'Scan the QR code on the screen and tap the link that appears: the controller opens in the browser.',
    'Ekrandaki QR kodu tara ve çıkan bağlantıya dokun: kumanda tarayıcıda açılır.',
  );
  String get noCamera => _s(
    'Камера не открылась. Откройте её сами или введите адрес ниже.',
    'The camera didn’t open. Open it yourself or type the address below.',
    'Kamera açılmadı. Kendin aç ya da adresi aşağıya yaz.',
  );
  String get typeAddress => _s(
    'Или введите адрес с экрана',
    'Or type the address from the screen',
    'Ya da ekrandaki adresi yaz',
  );
  String get joinConnect => _s('Подключиться', 'Connect', 'Bağlan');
  String get joinChecking => _s(
    'Проверяем связь с экраном…',
    'Checking the connection to the screen…',
    'Ekranla bağlantı kontrol ediliyor…',
  );
  String get joinBadAddress => _s(
    'Адрес выглядит так: 192.168.31.213:55555 — как на экране.',
    'The address looks like 192.168.31.213:55555, as on the screen.',
    'Adres ekrandaki gibi görünür: 192.168.31.213:55555.',
  );
  String joinUnreachable(String address) => _s(
    'Телефон не достучался до экрана $address. Чаще всего мешает VPN на телефоне — выключите его. Ещё проверьте: телефон в той же Wi-Fi-сети (не гостевой), на экране открыт vnxAIRconnect, адрес совпадает.',
    'The phone couldn’t reach the screen at $address. Most often a VPN on the phone is in the way: turn it off. Also check that the phone is on the same Wi-Fi (not a guest one), vnxAIRconnect is open on the screen and the address matches.',
    'Telefon $address adresindeki ekrana ulaşamadı. Çoğu zaman telefondaki VPN engel olur: kapat. Ayrıca telefonun aynı Wi-Fi ağında (misafir ağında değil) olduğunu, ekranda vnxAIRconnect’in açık olduğunu ve adresin aynı olduğunu kontrol et.',
  );
  String get joinOpening => _s(
    'Связь есть — открываем пульт в браузере.',
    'Connected: opening the controller in the browser.',
    'Bağlantı var: kumanda tarayıcıda açılıyor.',
  );
  String joinNoBrowser(String url) => _s(
    'Браузер не открылся. Откройте его сами и наберите $url',
    'The browser didn’t open. Open it yourself and type $url',
    'Tarayıcı açılmadı. Kendin aç ve $url yaz',
  );
  String get rejoinTitle =>
      _s('Вернуться в игру', 'Back to the game', 'Oyuna geri dön');
  String get rejoinText => _s(
    'Вышли из игры случайно? Наведите камеру телефона на код и введите то же имя — вернётесь со своими очками. С того же телефона вход будет сам.',
    'Left the game by accident? Point the phone’s camera at the code and enter the same name to come back with your points. On the same phone, you rejoin automatically.',
    'Oyundan yanlışlıkla mı çıktın? Telefon kamerasını koda tut ve aynı adı yaz: puanlarınla geri dönersin. Aynı telefondan giriş kendiliğinden olur.',
  );
  String get joinLast => _s(
    'Вернуться в прошлую игру',
    'Back to the last game',
    'Son oyuna dön',
  );
  String lastAddress(String address) =>
      _s('Экран $address', 'Screen $address', 'Ekran $address');
  String get hostHere => _s(
    'Показать QR-код на этом экране',
    'Show the QR code on this screen',
    'QR kodu bu ekranda göster',
  );
}
