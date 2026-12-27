import 'package:flutter/widgets.dart';

import 'logic/questions.dart';

/// Строки интерфейса на трёх языках: русский, английский, турецкий. Язык —
/// системный; для всех остальных систем — английский.
class L10n {
  const L10n(this.lang);

  final Lang lang;

  static L10n of(BuildContext context) =>
      L10n(Lang.fromCode(Localizations.localeOf(context).languageCode));

  bool get ru => lang == Lang.ru;

  String t(Tr tr) => tr.of(lang);

  String _s(String ru, String en, String tr) => switch (lang) {
    Lang.ru => ru,
    Lang.en => en,
    Lang.tr => tr,
  };

  /// Дробь с запятой по-русски и по-турецки, с точкой по-английски.
  String _decimal(double x) {
    final s = x.toStringAsFixed(1);
    return lang == Lang.en ? s : s.replaceAll('.', ',');
  }

  String get tagline => _s(
    'Логика на четырёх законах',
    'Logic built on four laws',
    'Dört ilkeye dayalı mantık',
  );
  String get subtitle => _s(
    'Четыре закона логики, рыцари и лжецы. Учись рассуждать безошибочно',
    'The four laws of logic, knights and knaves. Learn to reason without mistakes',
    'Mantığın dört ilkesi, şövalyeler ve yalancılar. Hatasız akıl yürütmeyi öğren',
  );
  String get takeTest => _s('Пройти тест', 'Take the test', 'Teste başla');
  String get training => _s('Тренировка', 'Practice', 'Alıştırma');
  String testInfo(int n, int minutes) => _s(
    '$n вопросов · $minutes минут',
    '$n questions · $minutes minutes',
    '$n soru · $minutes dakika',
  );
  String get bestResult =>
      _s('Лучший результат', 'Best result', 'En iyi sonuç');
  String get noResultYet =>
      _s('Ещё не проходил', 'Not taken yet', 'Henüz test yapılmadı');
  String questionOf(int i, int n) =>
      _s('Вопрос $i из $n', 'Question $i of $n', 'Soru $i / $n');
  String get leaveTest =>
      _s('Выйти из теста?', 'Leave the test?', 'Testten çıkılsın mı?');
  String get leaveTestText => _s(
    'Ответы этого теста не сохранятся.',
    'Answers from this test will not be saved.',
    'Bu testin cevapları kaydedilmeyecek.',
  );
  String get stay => _s('Остаться', 'Stay', 'Kal');
  String get leave => _s('Выйти', 'Leave', 'Çık');
  String get timeUp => _s('Время вышло', 'Time is up', 'Süre doldu');
  String get yourResult => _s('Твой результат', 'Your result', 'Sonucun');
  String points(int n) => _s('$n из 100', '$n of 100', '100 üzerinden $n');
  String correctOf(int c, int n) =>
      _s('Верно $c из $n', '$c of $n correct', '$n sorudan $c doğru');
  String timeSpent(Duration d) {
    final m = d.inMinutes, s = (d.inSeconds % 60).toString().padLeft(2, '0');
    return _s('Время $m:$s', 'Time $m:$s', 'Süre $m:$s');
  }

  String get newBest => _s('Новый рекорд!', 'New best!', 'Yeni rekor!');
  String get review => _s('Разбор ответов', 'Review', 'Cevap incelemesi');
  String get yourAnswer => _s('Твой ответ', 'Your answer', 'Senin cevabın');
  String get rightAnswer => _s('Верный ответ', 'Right answer', 'Doğru cevap');
  String get noAnswer => _s('нет ответа', 'no answer', 'cevap yok');
  String get again => _s('Ещё раз', 'Try again', 'Bir daha');
  String get home => _s('На главную', 'Home', 'Ana sayfa');
  String get next => _s('Дальше', 'Next', 'Devam');
  String get correct => _s('Верно!', 'Correct!', 'Doğru!');
  String get wrong => _s('Неверно', 'Incorrect', 'Yanlış');
  String get wrongHint => _s(
    'Подумай ещё раз — или посмотри правильный ответ с разбором.',
    'Think again, or see the right answer with an explanation.',
    'Bir daha düşün — ya da açıklamalı doğru cevaba bak.',
  );
  String get tryAgain =>
      _s('Попробовать ещё раз', 'Try again', 'Bir daha dene');
  String get showAnswer => _s('Показать ответ', 'Show answer', 'Cevabı göster');
  String get toResult => _s('К результату', 'See the result', 'Sonuca git');
  String get firstTryCounts => _s(
    'Очки — за ответы с первой попытки',
    'Only first attempts earn points',
    'Puanlar yalnızca ilk denemedeki cevaplar için',
  );
  String get why => _s('Почему так', 'Why', 'Neden');
  String solvedOf(int s, int n) =>
      _s('Решено $s из $n', 'Solved $s of $n', '$n sorudan $s çözüldü');
  String get categoryDone =>
      _s('Тема пройдена!', 'Topic complete!', 'Konu tamamlandı!');
  String get about => _s('О приложении', 'About', 'Uygulama hakkında');

  /// «Версия 0.7.2 · сборка 495900» — что именно установлено.
  String versionLine(String version, String build) {
    final v = _s('Версия $version', 'Version $version', 'Sürüm $version');
    if (build.isEmpty) return v;
    return '$v · ${_s('сборка', 'build', 'derleme')} $build';
  }

  String get aboutText => _s(
    'vnxLOGIC — тест на логику и тренировка рассуждений. '
        'Это не тест IQ: результат показывает, как ты справился с этими задачами. '
        'Без рекламы, без регистрации, работает без интернета. '
        'Приложение не собирает никаких данных.',
    'vnxLOGIC is a logic test and reasoning practice. '
        'It is not an IQ test: the score shows how you did on these puzzles. '
        'No ads, no sign-up, works offline. '
        'The app collects no data at all.',
    'vnxLOGIC bir mantık testi ve akıl yürütme alıştırmasıdır. '
        'Bir IQ testi değildir: sonuç bu bulmacalarda nasıl yaptığını gösterir. '
        'Reklam yok, kayıt yok, internetsiz çalışır. '
        'Uygulama hiçbir veri toplamaz.',
  );
  String get close => _s('Закрыть', 'Close', 'Kapat');
  String get lesson => _s('Урок', 'Lesson', 'Ders');
  String get example => _s('Пример', 'Example', 'Örnek');
  String get mistake =>
      _s('Типичная ошибка', 'Common mistake', 'Sık yapılan hata');
  String get toPractice => _s('К задачам', 'To the puzzles', 'Bulmacalara');
  String get textbook =>
      _s('Учебник логики', 'Logic textbook', 'Mantık ders kitabı');
  String get textbookHint => _s(
    'Новичок? Начни отсюда: законы логики и логика Аристотеля простыми словами',
    'New to logic? Start here: the laws of logic and Aristotle’s logic in plain words',
    'Mantığa yeni misin? Buradan başla: mantığın ilkeleri ve Aristoteles mantığı, sade bir dille',
  );
  String get textbookCard => _s(
    'Законы логики и Аристотель — простыми словами',
    'The laws of logic and Aristotle in plain words',
    'Mantığın ilkeleri ve Aristoteles — sade bir dille',
  );
  String chapterOf(int i, int n) =>
      _s('Глава $i из $n', 'Chapter $i of $n', 'Bölüm $i / $n');
  String get nextChapter =>
      _s('Следующая глава', 'Next chapter', 'Sonraki bölüm');
  String get toContents => _s('К оглавлению', 'Contents', 'İçindekiler');
  String optionLabel(int n, String? text) {
    final base = _s('Вариант $n', 'Option $n', 'Seçenek $n');
    return text == null ? base : '$base: $text';
  }

  String get settings => _s('Настройки', 'Settings', 'Ayarlar');
  String get language => _s('Язык', 'Language', 'Dil');

  /// Пункт настроек «Язык»: не по-английски рядом всегда есть «Language» —
  /// кто случайно переключился на незнакомый язык, найдёт дорогу назад.
  String get languageTitle =>
      _s('Язык · Language', 'Language', 'Dil · Language');
  String systemLanguage(String name) =>
      _s('Как в системе — $name', 'System — $name', 'Sistem dili — $name');
  String get connectHint => _s(
    'Игра с друзьями: телефоны — пульты, вопрос на экране',
    'Play with friends: phones are the controllers, the question is on the screen',
    'Arkadaşlarla oyna: telefonlar kumanda, soru ekranda',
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

  // vnxAIRconnect на телефоне: присоединиться к игре на телевизоре.
  String get joinTitle =>
      _s('Играть с телефона', 'Play from your phone', 'Telefondan oyna');
  String get joinIntro => _s(
    'Вопросы показывает телевизор или планшет: откройте там vnxLOGIC → ⚙ Настройки → vnxAIRconnect. На экране появится QR-код.',
    'The questions are shown on a TV or tablet: open vnxLOGIC there → ⚙ Settings → vnxAIRconnect. A QR code appears on the screen.',
    'Sorular televizyonda ya da tablette görünür: orada vnxLOGIC → ⚙ Ayarlar → vnxAIRconnect’i aç. Ekranda bir QR kod belirir.',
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
  String get joinLast =>
      _s('Вернуться в прошлую игру', 'Back to the last game', 'Son oyuna dön');
  String lastAddress(String address) =>
      _s('Экран $address', 'Screen $address', 'Ekran $address');
  String get hostHere => _s(
    'Вопросы на этом экране: показать QR-код',
    'Questions on this screen: show the QR code',
    'Sorular bu ekranda: QR kodu göster',
  );
  String playersOf(int n, int max) =>
      _s('Игроки: $n из $max', 'Players: $n of $max', 'Oyuncular: $n / $max');
  String get noPlayersYet => _s(
    'Пока никого. Подключите телефоны.',
    'Nobody yet. Connect the phones.',
    'Henüz kimse yok. Telefonları bağla.',
  );
  String get startGame => _s('Начать игру', 'Start the game', 'Oyunu başlat');

  /// Имя игрока, который не ввёл своё (vnxAIRconnect).
  String playerN(int n) => _s('Игрок $n', 'Player $n', 'Oyuncu $n');
  String roundOf(int i, int n) =>
      _s('Вопрос $i из $n', 'Question $i of $n', 'Soru $i / $n');
  String answeredOf(int a, int n) =>
      _s('Ответили: $a из $n', 'Answered: $a of $n', 'Cevaplayan: $a / $n');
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

  String category(Category c) => switch (c) {
    Category.identity => _s(
      'Закон тождества',
      'Law of identity',
      'Özdeşlik ilkesi',
    ),
    Category.contradiction => _s(
      'Закон противоречия',
      'Non-contradiction',
      'Çelişmezlik ilkesi',
    ),
    Category.excludedMiddle => _s(
      'Исключённое третье',
      'Excluded middle',
      'Üçüncü hâlin imkânsızlığı',
    ),
    Category.sufficientReason => _s(
      'Достаточное основание',
      'Sufficient reason',
      'Yeter sebep',
    ),
    Category.follows => _s('Что следует', 'What follows', 'Ne çıkar'),
    Category.syllogism => _s(
      'Правила силлогизма',
      'Syllogism rules',
      'Kıyas kuralları',
    ),
    Category.knights => _s(
      'Рыцари и лжецы',
      'Knights and knaves',
      'Şövalyeler ve yalancılar',
    ),
    Category.author => _s(
      'Вопросы автора',
      'Author’s questions',
      'Yazarın soruları',
    ),
  };

  String categoryHint(Category c) => switch (c) {
    Category.identity => _s(
      'Найди подмену понятия',
      'Spot the shifted meaning',
      'Kavram kaymasını bul',
    ),
    Category.contradiction => _s(
      'Могут ли оба быть истинны',
      'Can both be true?',
      'İkisi birlikte doğru olabilir mi',
    ),
    Category.excludedMiddle => _s(
      'Отрицание и третьего не дано',
      'Negation: no third option',
      'Değilleme, üçüncüsü yok',
    ),
    Category.sufficientReason => _s(
      'Следует ли вывод',
      'Does it follow?',
      'Sonuç çıkıyor mu',
    ),
    Category.follows => _s(
      'Выбери обязательный вывод',
      'Pick the necessary conclusion',
      'Kesin sonucu seç',
    ),
    Category.syllogism => _s(
      'Логика Аристотеля',
      'Aristotle’s logic',
      'Aristoteles mantığı',
    ),
    Category.knights => _s(
      'Кто говорит правду',
      'Who tells the truth?',
      'Kim doğru söylüyor',
    ),
    Category.author => _s(
      'Задачи автора',
      'Puzzles by the author',
      'Yazarın bulmacaları',
    ),
  };
}
