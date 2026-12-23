import 'package:flutter/widgets.dart';

import 'logic/questions.dart';
import 'logic/session.dart';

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
    'Компьютер и телефон — просто',
    'Computers and phones made simple',
    'Bilgisayar ve telefon artık kolay',
  );
  String get subtitle => _s(
    'Файлы, интернет, смартфон и горячие клавиши. Отвечай — и узнавай, почему так',
    'Files, the internet, phones and shortcuts. Answer and find out why',
    'Dosyalar, internet, telefon ve kısayollar. Cevapla, nedenini öğren',
  );
  String get chooseMode => _s('Выбери режим', 'Choose a mode', 'Bir mod seç');
  String quizInfo(int n) => _s(
    '$n вопросов с разбором',
    '$n questions with explanations',
    'Açıklamalı $n soru',
  );
  String get bestResult =>
      _s('Лучший результат', 'Best result', 'En iyi sonuç');
  String get noResultYet =>
      _s('Ещё не проходил', 'Not played yet', 'Henüz oynanmadı');
  String best(int n) => _s('Рекорд $n', 'Best $n', 'Rekor $n');

  String mode(Mode m) => switch (m) {
    Mode.mixed => _s('Вперемешку', 'Mixed', 'Karışık'),
    Mode.computer => _s('Компьютер', 'Computer', 'Bilgisayar'),
    Mode.internet => _s('Интернет', 'Internet', 'İnternet'),
    Mode.phone => _s('Смартфон', 'Smartphone', 'Akıllı telefon'),
    Mode.keys => _s('Горячие клавиши', 'Shortcuts', 'Kısayollar'),
    Mode.myths => _s('Правда или миф', 'Fact or myth', 'Doğru mu, yanlış mı'),
  };

  String modeHint(Mode m) => switch (m) {
    Mode.mixed => _s(
      'Понемногу из всех рубрик',
      'A little from every topic',
      'Her konudan biraz',
    ),
    Mode.computer => _s(
      'Устройство, файлы, папки и диски',
      'Hardware, files, folders and drives',
      'Donanım, dosyalar, klasörler ve diskler',
    ),
    Mode.internet => _s(
      'Пароли, мошенники, сеть и нейросети',
      'Passwords, scams, networks and AI',
      'Parolalar, dolandırıcılar, ağ ve yapay zekâ',
    ),
    Mode.phone => _s(
      'Android и iPhone: батарея, связь, защита',
      'Android and iPhone: battery, signal, safety',
      'Android ve iPhone: pil, bağlantı, güvenlik',
    ),
    Mode.keys => _s(
      'Windows, Mac и браузер',
      'Windows, Mac and the browser',
      'Windows, Mac ve tarayıcı',
    ),
    Mode.myths => _s(
      'Цифровые мифы и полезные факты',
      'Digital myths and useful facts',
      'Dijital yanlışlar ve faydalı gerçekler',
    ),
  };

  String get daily => _s('Загадка дня', 'Riddle of the day', 'Günün sorusu');
  String dailyNumber(int n) =>
      _s('Загадка дня №$n', 'Riddle of the day #$n', 'Günün sorusu #$n');
  String get dailyNew => _s(
    'Новый вопрос каждый день',
    'A new question every day',
    'Her gün yeni bir soru',
  );
  String get dailySolved => _s(
    'Разгадана! Завтра будет новая',
    'Solved! A new one comes tomorrow',
    'Çözüldü! Yarın yenisi gelecek',
  );
  String get dailyMissed => _s(
    'Сегодня не вышло. Завтра будет новая',
    'Not this time. A new one comes tomorrow',
    'Bugün olmadı. Yarın yenisi gelecek',
  );
  String streak(int n) =>
      _s('Дней подряд: $n', 'Day streak: $n', 'Üst üste $n gün');
  String get done => _s('Готово', 'Done', 'Tamam');

  String questionOf(int i, int n) =>
      _s('Вопрос $i из $n', 'Question $i of $n', 'Soru $i / $n');
  String get leaveTest =>
      _s('Выйти из викторины?', 'Leave the quiz?', 'Yarışmadan çıkılsın mı?');
  String get leaveTestText => _s(
    'Ответы этой викторины не сохранятся.',
    'Answers from this quiz will not be saved.',
    'Bu yarışmanın cevapları kaydedilmeyecek.',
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
    'Think it over again, or see the right answer explained.',
    'Bir daha düşün — ya da açıklamalı doğru cevaba bak.',
  );
  String get tryAgain =>
      _s('Попробовать ещё раз', 'Try again', 'Bir daha dene');
  String get showAnswer => _s('Показать ответ', 'Show answer', 'Cevabı göster');
  String get toResult => _s('К результату', 'See the result', 'Sonuca git');
  String get firstTryCounts => _s(
    'Очки — за ответы с первой попытки',
    'Points count first attempts only',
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
    'vnxINFORMATICS — обучающая викторина о компьютерах и телефонах: файлы, '
        'интернет и безопасность, смартфон, горячие клавиши. После каждого '
        'ответа — короткий разбор. '
        'Без рекламы, без регистрации, работает без интернета. '
        'Приложение не собирает никаких данных.',
    'vnxINFORMATICS is a learning quiz about computers and phones: files, '
        'internet safety, smartphones and shortcuts. Every answer comes with a '
        'short explanation. '
        'No ads, no sign-up, works offline. '
        'The app collects no data at all.',
    'vnxINFORMATICS, bilgisayarlar ve telefonlar üzerine öğretici bir bilgi '
        'yarışmasıdır: dosyalar, internet güvenliği, akıllı telefonlar ve '
        'kısayollar. Her cevaptan sonra kısa bir açıklama gelir. '
        'Reklam yok, kayıt yok, internetsiz çalışır. '
        'Uygulama hiçbir veri toplamaz.',
  );
  String get close => _s('Закрыть', 'Close', 'Kapat');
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
    'Play with friends: phones are controllers, the question is on screen',
    'Arkadaşlarla oyna: telefonlar kumanda, soru ekranda',
  );
  String get connectJoinHint => _s(
    'Присоединиться к игре на телевизоре: этот телефон — пульт',
    'Join a game on the TV: this phone is the controller',
    'Televizyondaki oyuna katıl: bu telefon kumanda olur',
  );
  String get webJoinCamera => _s(
    'Проще всего: откройте обычную камеру телефона — iPhone или Android — и наведите на QR-код с экрана. Приложение ставить не нужно.',
    'Easiest: open the regular camera on your phone, iPhone or Android, and point it at the QR code on the screen. No app needed.',
    'En kolayı: telefonun (iPhone ya da Android) normal kamerasını aç ve ekrandaki QR koda tut. Uygulama kurmak gerekmez.',
  );
  String get webJoinWifi => _s(
    'Телефон и телевизор должны быть в одной Wi-Fi-сети, VPN на телефоне выключен.',
    'The phone and the TV must be on the same Wi-Fi, with VPN off on the phone.',
    'Telefon ve televizyon aynı Wi-Fi ağında olmalı, telefondaki VPN kapalı olmalı.',
  );
  String get webJoinOpening => _s(
    'Открываем пульт в новой вкладке браузера.',
    'Opening the controller in a new browser tab.',
    'Kumanda tarayıcıda yeni sekmede açılıyor.',
  );
  String get connectStarting => _s(
    'Запускаем игру в домашней сети…',
    'Starting the game on your home network…',
    'Oyun ev ağında başlatılıyor…',
  );
  String get connectNoWifi => _s(
    'Нет домашней сети. Подключите это устройство к Wi-Fi — к той же сети, что и телефоны.',
    'No home network. Connect this device to Wi-Fi, the same network as the phones.',
    'Ev ağı yok. Bu cihazı Wi-Fi’a bağla — telefonlarla aynı ağa.',
  );
  String get retry => _s('Повторить', 'Retry', 'Tekrar dene');
  String get connectHowTo =>
      _s('Как подключиться', 'How to join', 'Nasıl katılınır');
  String get connectStep1 => _s(
    '1. Телефоны — в той же Wi-Fi-сети, что и этот экран. VPN на телефонах выключите.',
    '1. Phones on the same Wi-Fi as this screen. Turn off VPN on the phones.',
    '1. Telefonlar bu ekranla aynı Wi-Fi ağında olsun. Telefonlarda VPN’i kapat.',
  );
  String get connectStep2 => _s(
    '2. Наведите обычную камеру телефона — iPhone или Android — на QR-код и нажмите на ссылку, или наберите адрес в браузере. Приложение на телефон ставить не нужно.',
    '2. Point the regular camera of any phone, iPhone or Android, at the QR code and tap the link, or type the address in a browser. No app needed on the phone.',
    '2. Herhangi bir telefonun (iPhone ya da Android) normal kamerasını QR koda tut ve bağlantıya dokun ya da adresi tarayıcıya yaz. Telefona uygulama kurmak gerekmez.',
  );
  String get connectStep3 => _s(
    '3. На телефоне введите имя и нажмите «Играть» — игрок появится здесь.',
    '3. On the phone, enter a name and tap “Play”: the player shows up here.',
    '3. Telefonda adını yaz ve “Oyna”ya dokun: oyuncu burada görünür.',
  );
  String get connectStep4 => _s(
    '4. Когда все на месте, ведущий ★ (кто подключился первым) нажимает «Начать игру» на своём телефоне — или «ОК» на пульте.',
    '4. When everyone is here, the host ★ (whoever joined first) taps “Start the game” on their phone, or press OK on the remote.',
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
    'The phone says the site can’t be reached and this number doesn’t grow? Then the request never got to this screen: turn off VPN on the phone, check that it is on this same network (not a guest one), try another browser.',
    'Telefon siteye ulaşılamadığını söylüyor ve bu sayı artmıyor mu? O zaman istek bu ekrana ulaşmadı: telefonda VPN’i kapat, telefonun aynı ağda (misafir ağında değil) olduğunu kontrol et, başka bir tarayıcı dene.',
  );
  String get connectUnverified => _s(
    'Экран не смог проверить свой адрес в сети — телефоны могут не подключиться.',
    'This screen couldn’t check its own network address: phones may fail to connect.',
    'Bu ekran ağdaki kendi adresini doğrulayamadı: telefonlar bağlanamayabilir.',
  );

  // vnxCONNECT на телефоне: присоединиться к игре на телевизоре.
  String get joinTitle =>
      _s('Играть с телефона', 'Play from your phone', 'Telefondan oyna');
  String get joinIntro => _s(
    'Вопросы показывает телевизор или планшет: откройте там vnxINFORMATICS → ⚙ Настройки → vnxCONNECT. На экране появится QR-код.',
    'The questions are shown on a TV or tablet: open vnxINFORMATICS there → ⚙ Settings → vnxCONNECT. A QR code appears on the screen.',
    'Sorular televizyonda ya da tablette görünür: orada vnxINFORMATICS → ⚙ Ayarlar → vnxCONNECT’i aç. Ekranda bir QR kod belirir.',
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
    'Телефон не достучался до экрана $address. Чаще всего мешает VPN на телефоне — выключите его. Ещё проверьте: телефон в той же Wi-Fi-сети (не гостевой), на экране открыт vnxCONNECT, адрес совпадает.',
    'The phone couldn’t reach the screen at $address. Most often a VPN on the phone is in the way: turn it off. Also check that the phone is on the same Wi-Fi (not a guest one), vnxCONNECT is open on the screen and the address matches.',
    'Telefon $address adresindeki ekrana ulaşamadı. Çoğu zaman telefondaki VPN engel olur: kapat. Ayrıca telefonun aynı Wi-Fi ağında (misafir ağında değil) olduğunu, ekranda vnxCONNECT’in açık olduğunu ve adresin aynı olduğunu kontrol et.',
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
    'Left the game by accident? Point the phone camera at the code and enter the same name to come back with your points. From the same phone you get back in automatically.',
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

  /// Имя игрока, который не ввёл своё (vnxCONNECT).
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

  String category(Category c) => mode(switch (c) {
    Category.computer => Mode.computer,
    Category.internet => Mode.internet,
    Category.phone => Mode.phone,
    Category.keys => Mode.keys,
  });
}
