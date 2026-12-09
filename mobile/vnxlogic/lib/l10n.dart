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
    'Logic on four laws',
    'Dört ilkeye dayalı mantık',
  );
  String get subtitle => _s(
    'Четыре закона логики, рыцари и лжецы. Учись рассуждать безошибочно',
    'The four laws of logic, knights and knaves. Learn to reason without flaws',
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
  String get connectHint => _s(
    'Игра с друзьями: телефоны — пульты, вопрос на экране',
    'Play with friends: phones are controllers, the question is on screen',
    'Arkadaşlarla oyna: telefonlar kumanda, soru ekranda',
  );
  String get connectWebOnly => _s(
    'vnxCONNECT работает в приложении на телевизоре, планшете или телефоне.',
    'vnxCONNECT works in the app on a TV, tablet or phone.',
    'vnxCONNECT televizyon, tablet ya da telefondaki uygulamada çalışır.',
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
  String get connectStep1 => _s(
    '1. Телефоны — в том же Wi-Fi, что и этот экран',
    '1. Phones on the same Wi-Fi as this screen',
    '1. Telefonlar bu ekranla aynı Wi-Fi’da olsun',
  );
  String get connectStep2 => _s(
    '2. Наведите камеру телефона на код или откройте адрес',
    '2. Point the phone camera at the code or open the address',
    '2. Telefon kamerasını koda tut ya da adresi aç',
  );
  String get connectStep3 => _s(
    '3. Введите имя — и ждите вопроса на экране. Кто быстрее ответит верно?',
    '3. Enter a name and wait for the question. Who answers right first?',
    '3. Adını yaz ve ekrandaki soruyu bekle. Doğru cevabı ilk kim verecek?',
  );
  String playersOf(int n, int max) =>
      _s('Игроки: $n из $max', 'Players: $n of $max', 'Oyuncular: $n / $max');
  String get noPlayersYet => _s(
    'Пока никого. Подключите телефоны.',
    'Nobody yet. Connect the phones.',
    'Henüz kimse yok. Telefonları bağla.',
  );
  String get startGame => _s('Начать игру', 'Start the game', 'Oyunu başlat');
  String get needPlayers => _s(
    'Сначала подключите хотя бы один телефон',
    'Connect at least one phone first',
    'Önce en az bir telefon bağla',
  );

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
      'Can both be true',
      'İkisi birlikte doğru olabilir mi',
    ),
    Category.excludedMiddle => _s(
      'Отрицание и третьего не дано',
      'Negation, no third option',
      'Değilleme, üçüncüsü yok',
    ),
    Category.sufficientReason => _s(
      'Следует ли вывод',
      'Does it follow',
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
      'Who tells the truth',
      'Kim doğru söylüyor',
    ),
    Category.author => _s(
      'Задачи автора',
      'Puzzles by the author',
      'Yazarın bulmacaları',
    ),
  };
}
