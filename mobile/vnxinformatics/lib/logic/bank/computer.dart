import '../core.dart';

/// Компьютер и файлы: устройство, файлы, папки, диски.
const computer = <Question>[
  Question.choice(
    id: "pc-byte",
    category: Category.computer,
    difficulty: 1,
    ask: Tr(
      "Сколько бит в одном байте?",
      "How many bits are in one byte?",
      "Bir baytta kaç bit vardır?",
    ),
    right: Tr.same("8"),
    wrong: [Tr.same("2"), Tr.same("10"), Tr.same("16")],
    why: Tr(
      "В одном байте 8 бит. Бит — самая маленькая единица информации: 0 или 1.",
      "One byte is 8 bits. A bit is the smallest unit of information: a 0 or a 1.",
      "Bir bayt 8 bittir. Bit, bilginin en küçük birimidir: 0 ya da 1.",
    ),
  ),
  Question.compare(
    id: "pc-gb-mb",
    category: Category.computer,
    difficulty: 1,
    ask: Tr("Что больше?", "Which is bigger?", "Hangisi daha büyük?"),
    right: Tr("1 гигабайт", "1 gigabyte", "1 gigabayt"),
    other: Tr("500 мегабайт", "500 megabytes", "500 megabayt"),
    why: Tr(
      "В гигабайте около тысячи мегабайт (точнее, 1024), так что 1 ГБ — это примерно вдвое больше, чем 500 МБ.",
      "A gigabyte is about a thousand megabytes (1024, to be exact), so 1 GB is about twice as much as 500 MB.",
      "Bir gigabaytta yaklaşık bin megabayt (tam olarak 1024) vardır; yani 1 GB, 500 MB'ın yaklaşık iki katıdır.",
    ),
  ),
  Question.choice(
    id: "pc-tb",
    category: Category.computer,
    difficulty: 2,
    ask: Tr(
      "Какая единица больше всех?",
      "Which unit is the largest?",
      "Hangi birim en büyüktür?",
    ),
    right: Tr("Терабайт", "Terabyte", "Terabayt"),
    wrong: [
      Tr("Гигабайт", "Gigabyte", "Gigabayt"),
      Tr("Мегабайт", "Megabyte", "Megabayt"),
      Tr("Килобайт", "Kilobyte", "Kilobayt"),
    ],
    why: Tr(
      "По возрастанию: килобайт, мегабайт, гигабайт, терабайт. Каждая следующая единица примерно в тысячу раз больше предыдущей.",
      "From small to large: kilobyte, megabyte, gigabyte, terabyte. Each is about a thousand times the one before.",
      "Küçükten büyüğe: kilobayt, megabayt, gigabayt, terabayt. Her biri bir öncekinin yaklaşık bin katıdır.",
    ),
  ),
  Question.fact(
    id: "pc-binary",
    category: Category.computer,
    difficulty: 1,
    statement: Tr(
      "Внутри компьютер хранит всё — тексты, фото, музыку — в виде нулей и единиц.",
      "Inside, a computer stores everything — texts, photos, music — as zeros and ones.",
      "Bilgisayar her şeyi — metinleri, fotoğrafları, müziği — içeride sıfırlar ve birler olarak saklar.",
    ),
    truth: true,
    why: Tr(
      "Правда. Это двоичный код: любая информация в компьютере записана битами, а каждый бит — 0 или 1.",
      "Fact. This is binary code: everything in a computer is written in bits, and each bit is a 0 or a 1.",
      "Doğru. Buna ikili kod denir: bilgisayardaki her bilgi bitlerle yazılır, her bit de 0 ya da 1'dir.",
    ),
  ),
  Question.choice(
    id: "pc-cpu",
    category: Category.computer,
    difficulty: 1,
    ask: Tr(
      "Какая часть компьютера выполняет вычисления и команды программ?",
      "Which part of a computer carries out calculations and program instructions?",
      "Bilgisayarın hangi parçası hesaplamaları ve program komutlarını yürütür?",
    ),
    right: Tr("Процессор", "Processor (CPU)", "İşlemci"),
    wrong: [
      Tr("Монитор", "Monitor", "Monitör"),
      Tr("Клавиатура", "Keyboard", "Klavye"),
      Tr("Блок питания", "Power supply", "Güç kaynağı"),
    ],
    why: Tr(
      "Процессор (CPU) выполняет команды программ одну за другой, миллиарды раз в секунду. Его часто называют «мозгом» компьютера.",
      "The processor (CPU) runs program instructions one after another, billions of times a second. It is often called the brain of the computer.",
      "İşlemci (CPU), program komutlarını saniyede milyarlarca kez art arda yürütür. Ona çoğu zaman bilgisayarın beyni denir.",
    ),
  ),
  Question.fact(
    id: "pc-ram",
    category: Category.computer,
    difficulty: 2,
    statement: Tr(
      "Когда компьютер выключают, всё, что было в оперативной памяти (RAM), стирается.",
      "When a computer is switched off, everything in its RAM is erased.",
      "Bilgisayar kapatıldığında RAM'deki her şey silinir.",
    ),
    truth: true,
    why: Tr(
      "Правда. Оперативная память хранит данные, только пока есть питание. Поэтому несохранённый документ пропадает, а сохранённый на диске — остаётся.",
      "Fact. RAM holds data only while it has power. That is why an unsaved document is lost, while one saved to the disk stays.",
      "Doğru. RAM, verileri yalnızca elektrik varken tutar. Bu yüzden kaydedilmemiş belge kaybolur, diske kaydedilmiş belge ise kalır.",
    ),
  ),
  Question.choice(
    id: "pc-ssd",
    category: Category.computer,
    difficulty: 3,
    ask: Tr(
      "Чем SSD отличается от обычного жёсткого диска (HDD)?",
      "How does an SSD differ from a classic hard disk drive (HDD)?",
      "SSD, klasik sabit diskten (HDD) nasıl ayrılır?",
    ),
    right: Tr(
      "В нём нет движущихся частей, и он быстрее",
      "It has no moving parts and is faster",
      "Hareketli parçası yoktur ve daha hızlıdır",
    ),
    wrong: [
      Tr(
        "Он хранит данные только до выключения",
        "It keeps data only until power-off",
        "Verileri yalnızca kapanana kadar tutar",
      ),
      Tr(
        "Он работает только с интернетом",
        "It works only with the internet",
        "Yalnızca internetle çalışır",
      ),
      Tr(
        "В нём крутится магнитный диск",
        "It has a spinning magnetic platter",
        "İçinde dönen manyetik bir disk vardır",
      ),
    ],
    why: Tr(
      "В HDD крутятся магнитные пластины и движется головка, а SSD хранит данные в микросхемах флеш-памяти. Поэтому SSD быстрее, тише и не боится тряски.",
      "An HDD has spinning magnetic platters and a moving head, while an SSD stores data in flash memory chips. That makes an SSD faster, quieter and less sensitive to shaking.",
      "HDD'de manyetik plakalar döner ve bir kafa hareket eder; SSD ise verileri flaş bellek yongalarında saklar. Bu yüzden SSD daha hızlı, daha sessizdir ve sarsıntıdan etkilenmez.",
    ),
  ),
  Question.odd(
    id: "pc-input-odd",
    category: Category.computer,
    difficulty: 1,
    group: Tr("устройства ввода", "input devices", "giriş aygıtıdır"),
    right: Tr("Монитор", "Monitor", "Monitör"),
    wrong: [
      Tr("Клавиатура", "Keyboard", "Klavye"),
      Tr("Мышь", "Mouse", "Fare"),
      Tr("Микрофон", "Microphone", "Mikrofon"),
    ],
    why: Tr(
      "Клавиатура, мышь и микрофон — устройства ввода: через них информация попадает в компьютер. Монитор — устройство вывода: он показывает информацию.",
      "A keyboard, a mouse and a microphone are input devices: they put information into the computer. A monitor is an output device: it shows information.",
      "Klavye, fare ve mikrofon giriş aygıtlarıdır: bilgiyi bilgisayara aktarırlar. Monitör ise çıkış aygıtıdır: bilgiyi gösterir.",
    ),
  ),
  Question.choice(
    id: "pc-output",
    category: Category.computer,
    difficulty: 1,
    ask: Tr(
      "Какое из этих устройств выводит информацию из компьютера?",
      "Which of these devices outputs information from a computer?",
      "Bu aygıtlardan hangisi bilgisayardan bilgi çıkarır?",
    ),
    right: Tr("Принтер", "Printer", "Yazıcı"),
    wrong: [
      Tr("Веб-камера", "Webcam", "Web kamerası"),
      Tr("Клавиатура", "Keyboard", "Klavye"),
      Tr("Мышь", "Mouse", "Fare"),
    ],
    why: Tr(
      "Принтер печатает на бумаге то, что есть в компьютере, — это вывод. Веб-камера, клавиатура и мышь, наоборот, передают информацию в компьютер.",
      "A printer puts what is in the computer on paper — that is output. A webcam, a keyboard and a mouse do the opposite: they send information into the computer.",
      "Yazıcı, bilgisayardakini kâğıda basar; bu bir çıkıştır. Web kamerası, klavye ve fare ise tersine bilgisayara bilgi gönderir.",
    ),
  ),
  Question.odd(
    id: "pc-os-odd",
    category: Category.computer,
    difficulty: 1,
    group: Tr("операционные системы", "operating systems", "işletim sistemidir"),
    right: Tr.same("Microsoft Word"),
    wrong: [Tr.same("Windows"), Tr.same("macOS"), Tr.same("Linux")],
    why: Tr(
      "Windows, macOS и Linux — операционные системы: они управляют всем компьютером. Word — программа для текстов, которая работает внутри системы.",
      "Windows, macOS and Linux are operating systems: they run the whole computer. Word is a program for writing texts that runs inside a system.",
      "Windows, macOS ve Linux işletim sistemleridir: bilgisayarın tamamını yönetirler. Word ise sistemin içinde çalışan bir metin programıdır.",
    ),
  ),
  Question.choice(
    id: "pc-os",
    category: Category.computer,
    difficulty: 2,
    ask: Tr(
      "Что делает операционная система?",
      "What does an operating system do?",
      "İşletim sistemi ne yapar?",
    ),
    right: Tr(
      "Управляет компьютером и запускает программы",
      "Runs the computer and starts programs",
      "Bilgisayarı yönetir ve programları çalıştırır",
    ),
    wrong: [
      Tr(
        "Только защищает от вирусов",
        "Only protects against viruses",
        "Yalnızca virüslere karşı korur",
      ),
      Tr(
        "Только подключает к интернету",
        "Only connects to the internet",
        "Yalnızca internete bağlar",
      ),
      Tr(
        "Только показывает картинки",
        "Only shows pictures",
        "Yalnızca resim gösterir",
      ),
    ],
    why: Tr(
      "Операционная система — главная программа: она управляет памятью, дисками и устройствами, запускает остальные программы и показывает окна. Примеры: Windows, macOS, Linux, Android, iOS.",
      "An operating system is the main program: it manages memory, disks and devices, starts other programs and shows windows. Examples: Windows, macOS, Linux, Android, iOS.",
      "İşletim sistemi ana programdır: belleği, diskleri ve aygıtları yönetir, diğer programları başlatır ve pencereleri gösterir. Örnekler: Windows, macOS, Linux, Android, iOS.",
    ),
  ),
  Question.choice(
    id: "pc-jpg",
    category: Category.computer,
    difficulty: 1,
    ask: Tr(
      "Что обычно хранится в файле с расширением .jpg?",
      "What does a .jpg file usually contain?",
      ".jpg uzantılı bir dosyada genellikle ne bulunur?",
    ),
    right: Tr("Фотография", "A photo", "Fotoğraf"),
    wrong: [
      Tr("Музыка", "Music", "Müzik"),
      Tr("Таблица", "A spreadsheet", "Tablo"),
      Tr("Программа", "A program", "Program"),
    ],
    why: Tr(
      "JPG (JPEG) — самый распространённый формат фотографий. Он сжимает снимок, чтобы файл весил меньше.",
      "JPG (JPEG) is the most common photo format. It compresses the picture so the file takes up less space.",
      "JPG (JPEG) en yaygın fotoğraf biçimidir. Dosya daha az yer kaplasın diye resmi sıkıştırır.",
    ),
  ),
  Question.odd(
    id: "pc-mp3",
    category: Category.computer,
    difficulty: 1,
    group: Tr("форматы картинок", "image formats", "resim biçimidir"),
    right: Tr.same(".mp3"),
    wrong: [Tr.same(".jpg"), Tr.same(".png"), Tr.same(".gif")],
    why: Tr(
      "JPG, PNG и GIF — форматы картинок. MP3 — формат звука, обычно музыки.",
      "JPG, PNG and GIF are image formats. MP3 is a sound format, usually for music.",
      "JPG, PNG ve GIF resim biçimleridir. MP3 ise bir ses biçimidir, genellikle müzik içindir.",
    ),
  ),
  Question.choice(
    id: "pc-pdf",
    category: Category.computer,
    difficulty: 2,
    ask: Tr(
      "Чем удобен формат PDF?",
      "What makes the PDF format handy?",
      "PDF biçiminin kullanışlı yanı nedir?",
    ),
    right: Tr(
      "Документ выглядит одинаково на любом устройстве",
      "A document looks the same on any device",
      "Belge her cihazda aynı görünür",
    ),
    wrong: [
      Tr(
        "Его нельзя открыть без интернета",
        "It cannot be opened offline",
        "İnternet olmadan açılamaz",
      ),
      Tr(
        "Он хранит только музыку",
        "It stores only music",
        "Yalnızca müzik saklar",
      ),
      Tr(
        "Он всегда меньше текстового файла",
        "It is always smaller than a text file",
        "Her zaman bir metin dosyasından küçüktür",
      ),
    ],
    why: Tr(
      "PDF сохраняет шрифты, картинки и разметку страниц, поэтому документ выглядит одинаково на телефоне, компьютере и при печати. Поэтому в PDF присылают договоры и билеты.",
      "A PDF keeps fonts, pictures and page layout, so a document looks the same on a phone, on a computer and on paper. That is why contracts and tickets are sent as PDFs.",
      "PDF yazı tiplerini, resimleri ve sayfa düzenini korur; bu yüzden belge telefonda, bilgisayarda ve baskıda aynı görünür. Sözleşmeler ve biletler bu yüzden PDF olarak gönderilir.",
    ),
  ),
  Question.choice(
    id: "pc-zip",
    category: Category.computer,
    difficulty: 2,
    ask: Tr(
      "Зачем файлы упаковывают в архив .zip?",
      "Why are files packed into a .zip archive?",
      "Dosyalar neden .zip arşivine sıkıştırılır?",
    ),
    right: Tr(
      "Чтобы собрать их в один файл и уменьшить размер",
      "To put them in one file and make it smaller",
      "Hepsini tek dosyada toplamak ve küçültmek için",
    ),
    wrong: [
      Tr(
        "Чтобы защитить от любых вирусов",
        "To protect them from all viruses",
        "Onları tüm virüslerden korumak için",
      ),
      Tr(
        "Чтобы они открывались быстрее",
        "So they open faster",
        "Daha hızlı açılsınlar diye",
      ),
      Tr(
        "Чтобы превратить их в программу",
        "To turn them into a program",
        "Onları bir programa dönüştürmek için",
      ),
    ],
    why: Tr(
      "Архив собирает много файлов в один, и его удобно отправить письмом. Обычно он ещё и сжимает данные, особенно тексты и документы.",
      "An archive bundles many files into one, which is handy for email. It usually compresses the data too, especially texts and documents.",
      "Arşiv birçok dosyayı tek dosyada toplar; bu da e-postayla göndermeyi kolaylaştırır. Genellikle verileri, özellikle metin ve belgeleri sıkıştırır da.",
    ),
  ),
  Question.fact(
    id: "pc-exe",
    category: Category.computer,
    difficulty: 3,
    statement: Tr(
      "Файл «Счёт.pdf.exe» — это документ PDF.",
      "The file invoice.pdf.exe is a PDF document.",
      "fatura.pdf.exe dosyası bir PDF belgesidir.",
    ),
    truth: false,
    why: Tr(
      "Миф. Решает последнее расширение: .exe — это программа для Windows. Двойное расширение — частая уловка мошенников, чтобы выдать вирус за документ.",
      "Myth. What counts is the last extension: .exe is a Windows program. A double extension is a common trick to pass off malware as a document.",
      "Yanlış. Önemli olan son uzantıdır: .exe bir Windows programıdır. Çift uzantı, kötü amaçlı yazılımı belge gibi göstermek için sık kullanılan bir hiledir.",
    ),
  ),
  Question.choice(
    id: "pc-ext",
    category: Category.computer,
    difficulty: 2,
    ask: Tr(
      "Что показывает расширение файла — буквы после точки, например .docx?",
      "What does a file extension — the letters after the dot, like .docx — tell you?",
      "Dosya uzantısı — noktadan sonraki harfler, örneğin .docx — neyi gösterir?",
    ),
    right: Tr(
      "Тип файла и какой программой его открыть",
      "The file type and which program opens it",
      "Dosyanın türünü ve hangi programla açılacağını",
    ),
    wrong: [
      Tr("Размер файла", "The file size", "Dosyanın boyutunu"),
      Tr("Дату создания", "The date it was made", "Oluşturulma tarihini"),
      Tr("Имя автора", "The author's name", "Yazarın adını"),
    ],
    why: Tr(
      "По расширению система понимает, что это за файл: .docx — документ Word, .xlsx — таблица Excel, .mp4 — видео — и открывает его нужной программой.",
      "The extension tells the system what kind of file it is: .docx is a Word document, .xlsx an Excel spreadsheet, .mp4 a video — and it opens the file with the right program.",
      "Sistem, uzantıdan dosyanın ne olduğunu anlar: .docx bir Word belgesi, .xlsx bir Excel tablosu, .mp4 bir videodur. Dosyayı da buna uygun programla açar.",
    ),
  ),
  Question.fact(
    id: "pc-trash",
    category: Category.computer,
    difficulty: 1,
    statement: Tr(
      "Если удалить файл обычным способом, в Windows и на Mac он сначала попадает в Корзину.",
      "When you delete a file the usual way, on Windows and Mac it first goes to the Recycle Bin or Trash.",
      "Bir dosyayı olağan yolla sildiğinizde, Windows'ta ve Mac'te önce Geri Dönüşüm Kutusu'na ya da Çöp Sepeti'ne gider.",
    ),
    truth: true,
    why: Tr(
      "Правда. Из Корзины файл можно вернуть, пока её не очистили. Место на диске освобождается только после очистки Корзины.",
      "Fact. You can restore the file from the Recycle Bin or Trash until it is emptied. Disk space is freed only after emptying it.",
      "Doğru. Kutu boşaltılana kadar dosyayı geri getirebilirsiniz. Diskteki yer ancak kutu boşaltılınca açılır.",
    ),
  ),
  Question.fact(
    id: "pc-shortcut-file",
    category: Category.computer,
    difficulty: 2,
    statement: Tr(
      "Если удалить ярлык программы с рабочего стола, удалится и сама программа.",
      "Deleting a program's shortcut from the desktop deletes the program itself.",
      "Bir programın masaüstündeki kısayolunu silmek programın kendisini de siler.",
    ),
    truth: false,
    why: Tr(
      "Миф. Ярлык — лишь ссылка на программу. Чтобы удалить программу, её удаляют в настройках системы (в Windows — «Приложения»), а на Mac переносят из папки «Программы» в Корзину.",
      "Myth. A shortcut is only a link to the program. To remove a program, uninstall it in the system settings (Apps on Windows), or on a Mac move it from the Applications folder to the Trash.",
      "Yanlış. Kısayol yalnızca programa giden bir bağlantıdır. Programı kaldırmak için Windows'ta sistem ayarlarındaki Uygulamalar bölümünü kullanın; Mac'te ise onu Uygulamalar klasöründen Çöp Sepeti'ne taşıyın.",
    ),
  ),
  Question.choice(
    id: "pc-folder",
    category: Category.computer,
    difficulty: 1,
    ask: Tr(
      "Для чего нужны папки?",
      "What are folders for?",
      "Klasörler ne işe yarar?",
    ),
    right: Tr(
      "Чтобы раскладывать файлы по порядку",
      "To keep files in order",
      "Dosyaları düzenli tutmak için",
    ),
    wrong: [
      Tr(
        "Чтобы файлы занимали меньше места",
        "To make files take less space",
        "Dosyalar daha az yer kaplasın diye",
      ),
      Tr(
        "Чтобы ускорить интернет",
        "To speed up the internet",
        "İnterneti hızlandırmak için",
      ),
      Tr(
        "Чтобы защитить файлы паролем",
        "To protect files with a password",
        "Dosyaları parolayla korumak için",
      ),
    ],
    why: Tr(
      "Папка — как ящик в шкафу: в неё складывают файлы по темам. Папки можно вкладывать друг в друга. Сама папка не сжимает и не защищает файлы.",
      "A folder is like a drawer: you put files into it by topic. Folders can sit inside other folders. A folder itself does not compress or protect files.",
      "Klasör bir çekmece gibidir: dosyaları konularına göre içine koyarsınız. Klasörler iç içe olabilir. Klasörün kendisi dosyaları sıkıştırmaz ya da korumaz.",
    ),
  ),
  Question.choice(
    id: "pc-double-click",
    category: Category.computer,
    difficulty: 1,
    ask: Tr(
      "Что обычно делает двойной щелчок левой кнопкой мыши по файлу?",
      "What does double-clicking a file with the left mouse button usually do?",
      "Bir dosyaya farenin sol tuşuyla çift tıklamak genellikle ne yapar?",
    ),
    right: Tr("Открывает его", "Opens it", "Dosyayı açar"),
    wrong: [
      Tr("Удаляет его", "Deletes it", "Dosyayı siler"),
      Tr("Переименовывает его", "Renames it", "Dosyayı yeniden adlandırır"),
      Tr("Копирует его", "Copies it", "Dosyayı kopyalar"),
    ],
    why: Tr(
      "Двойной щелчок открывает файл в программе, которая с ним связана, а одинарный только выделяет его.",
      "A double click opens the file in the program linked to it; a single click only selects it.",
      "Çift tıklama dosyayı bağlı olduğu programda açar; tek tıklama ise yalnızca seçer.",
    ),
  ),
  Question.choice(
    id: "pc-right-click",
    category: Category.computer,
    difficulty: 1,
    ask: Tr(
      "Что появляется, если щёлкнуть по файлу правой кнопкой мыши?",
      "What appears when you right-click a file?",
      "Bir dosyaya farenin sağ tuşuyla tıklayınca ne çıkar?",
    ),
    right: Tr(
      "Меню с действиями для этого файла",
      "A menu of actions for that file",
      "O dosya için işlemler menüsü",
    ),
    wrong: [
      Tr(
        "Файл сразу удаляется",
        "The file is deleted at once",
        "Dosya hemen silinir",
      ),
      Tr(
        "Компьютер перезагружается",
        "The computer restarts",
        "Bilgisayar yeniden başlar",
      ),
      Tr(
        "Файл отправляется на печать",
        "The file is sent to the printer",
        "Dosya yazıcıya gönderilir",
      ),
    ],
    why: Tr(
      "Правая кнопка открывает контекстное меню: открыть, копировать, переименовать, удалить и другое. На Mac то же делает щелчок с клавишей Control или касание трекпада двумя пальцами.",
      "The right button opens a context menu: open, copy, rename, delete and more. On a Mac you can do the same with Control-click or a two-finger tap on the trackpad.",
      "Sağ tuş bağlam menüsünü açar: aç, kopyala, yeniden adlandır, sil ve dahası. Mac'te aynısını Control tuşuyla tıklayarak ya da izleme dörtgenine iki parmakla dokunarak yapabilirsiniz.",
    ),
  ),
  Question.fact(
    id: "pc-save",
    category: Category.computer,
    difficulty: 1,
    statement: Tr(
      "Документ, который ни разу не сохранили, может пропасть, если программа зависнет или пропадёт свет.",
      "A document that was never saved can be lost if the program freezes or the power goes out.",
      "Hiç kaydedilmemiş bir belge, program donarsa ya da elektrik kesilirse kaybolabilir.",
    ),
    truth: true,
    why: Tr(
      "Правда. Пока документ не сохранён, он живёт только в оперативной памяти. Сохраняйте чаще: Ctrl + S в Windows, Cmd + S на Mac. Некоторые программы сохраняют сами, но на это лучше не надеяться.",
      "Fact. Until it is saved, a document lives only in RAM. Save often: Ctrl + S on Windows, Cmd + S on a Mac. Some programs autosave, but it is better not to count on it.",
      "Doğru. Kaydedilene kadar belge yalnızca RAM'de yaşar. Sık kaydedin: Windows'ta Ctrl + S, Mac'te Cmd + S. Bazı programlar kendiliğinden kaydeder ama buna güvenmemek daha iyidir.",
    ),
  ),
  Question.fact(
    id: "pc-flash-eject",
    category: Category.computer,
    difficulty: 3,
    statement: Tr(
      "Флешку лучше «безопасно извлечь» перед тем, как вынуть: так все файлы успеют записаться.",
      "It is best to safely eject a USB stick before pulling it out, so all the files finish writing.",
      "USB belleği çıkarmadan önce güvenli kaldırmak en iyisidir; böylece bütün dosyaların yazılması tamamlanır.",
    ),
    truth: true,
    why: Tr(
      "Правда. Система иногда дописывает файлы не сразу. Если выдернуть флешку посреди записи, файл может испортиться.",
      "Fact. The system sometimes finishes writing files a little later. Pull the stick out in the middle of writing and a file may get corrupted.",
      "Doğru. Sistem dosyaları bazen biraz sonra yazmayı bitirir. Bellek yazma sırasında çekilirse dosya bozulabilir.",
    ),
  ),
  Question.fact(
    id: "pc-format",
    category: Category.computer,
    difficulty: 2,
    statement: Tr(
      "При форматировании флешки или диска все файлы на нём стираются.",
      "Formatting a USB stick or a disk erases all the files on it.",
      "Bir USB belleği ya da diski biçimlendirmek üzerindeki bütün dosyaları siler.",
    ),
    truth: true,
    why: Tr(
      "Правда. Форматирование заново размечает носитель, и прежние файлы пропадают. Перед форматированием скопируйте всё нужное.",
      "Fact. Formatting sets up the drive from scratch, and the old files are gone. Copy everything you need before you format.",
      "Doğru. Biçimlendirme sürücüyü baştan düzenler ve eski dosyalar gider. Biçimlendirmeden önce gereken her şeyi kopyalayın.",
    ),
  ),
  Question.fact(
    id: "pc-restart",
    category: Category.computer,
    difficulty: 1,
    statement: Tr(
      "Если компьютер или телефон начал тормозить, часто помогает простая перезагрузка.",
      "When a computer or phone slows down, a simple restart often helps.",
      "Bilgisayar ya da telefon yavaşlarsa basit bir yeniden başlatma çoğu zaman işe yarar.",
    ),
    truth: true,
    why: Tr(
      "Правда. Перезагрузка закрывает все программы, очищает оперативную память и запускает систему заново. Многие сбои после этого исчезают.",
      "Fact. A restart closes every program, clears RAM and starts the system afresh. Many glitches go away after that.",
      "Doğru. Yeniden başlatma bütün programları kapatır, RAM'i temizler ve sistemi baştan açar. Birçok aksaklık bundan sonra kaybolur.",
    ),
  ),
  Question.choice(
    id: "pc-power-hold",
    category: Category.computer,
    difficulty: 2,
    ask: Tr(
      "Чем опасно выключать компьютер долгим нажатием на кнопку питания?",
      "What is the risk of switching a computer off by holding the power button?",
      "Bilgisayarı güç düğmesine uzun basarak kapatmanın riski nedir?",
    ),
    right: Tr(
      "Пропадут несохранённые данные",
      "Unsaved work is lost",
      "Kaydedilmemiş veriler kaybolur",
    ),
    wrong: [
      Tr("Сгорит монитор", "The monitor burns out", "Monitör yanar"),
      Tr("Удалится система", "The system gets deleted", "Sistem silinir"),
      Tr("Сломается клавиатура", "The keyboard breaks", "Klavye bozulur"),
    ],
    why: Tr(
      "Компьютер выключается мгновенно, и программы не успевают сохранить работу. Это крайняя мера для зависшего компьютера, а обычно его выключают через меню «Пуск» или меню Apple.",
      "The computer turns off instantly, and programs have no time to save work. Use it only when the computer is frozen; normally shut down from the Start menu or the Apple menu.",
      "Bilgisayar anında kapanır ve programlar işi kaydetmeye fırsat bulamaz. Bu yalnızca donmuş bilgisayar için son çaredir; normalde Başlat menüsünden ya da Apple menüsünden kapatılır.",
    ),
  ),
  Question.choice(
    id: "pc-pixel",
    category: Category.computer,
    difficulty: 2,
    ask: Tr("Что такое пиксель?", "What is a pixel?", "Piksel nedir?"),
    right: Tr(
      "Самая маленькая точка изображения на экране",
      "The smallest dot of a picture on a screen",
      "Ekrandaki görüntünün en küçük noktası",
    ),
    wrong: [
      Tr(
        "Единица скорости интернета",
        "A unit of internet speed",
        "İnternet hızı birimi",
      ),
      Tr(
        "Деталь процессора",
        "A part of the processor",
        "İşlemcinin bir parçası",
      ),
      Tr(
        "Вид компьютерного вируса",
        "A kind of computer virus",
        "Bir tür bilgisayar virüsü",
      ),
    ],
    why: Tr(
      "Картинка на экране складывается из множества крошечных цветных точек — пикселей. Чем их больше, тем чётче изображение.",
      "A picture on a screen is made of many tiny coloured dots, called pixels. The more pixels, the sharper the image.",
      "Ekrandaki görüntü çok sayıda küçücük renkli noktadan, yani piksellerden oluşur. Piksel ne kadar çoksa görüntü o kadar nettir.",
    ),
  ),
  Question.choice(
    id: "pc-fullhd",
    category: Category.computer,
    difficulty: 3,
    ask: Tr(
      "Какое разрешение экрана называют Full HD?",
      "Which screen resolution is called Full HD?",
      "Hangi ekran çözünürlüğüne Full HD denir?",
    ),
    right: Tr.same("1920 × 1080"),
    wrong: [
      Tr.same("1280 × 720"),
      Tr.same("3840 × 2160"),
      Tr.same("800 × 600"),
    ],
    why: Tr(
      "Full HD — 1920 × 1080 пикселей. 1280 × 720 — это HD, а 3840 × 2160 — 4K (Ultra HD).",
      "Full HD is 1920 × 1080 pixels. 1280 × 720 is HD, and 3840 × 2160 is 4K (Ultra HD).",
      "Full HD, 1920 × 1080 pikseldir. 1280 × 720 HD, 3840 × 2160 ise 4K'dir (Ultra HD).",
    ),
  ),
  Question.choice(
    id: "pc-diagonal",
    category: Category.computer,
    difficulty: 2,
    ask: Tr(
      "Как измеряют размер экрана, например «15,6 дюйма»?",
      "How is a screen size like 15.6 inches measured?",
      "15,6 inç gibi bir ekran boyutu nasıl ölçülür?",
    ),
    right: Tr("По диагонали", "Diagonally", "Köşegen boyunca"),
    wrong: [
      Tr("По ширине", "Across the width", "Genişliğine"),
      Tr("По высоте", "By the height", "Yüksekliğine"),
      Tr(
        "По толщине корпуса",
        "By the thickness of the case",
        "Kasanın kalınlığına",
      ),
    ],
    why: Tr(
      "Размер экрана — это длина его диагонали, от одного угла до противоположного. Один дюйм — 2,54 см.",
      "Screen size is the length of its diagonal, from one corner to the opposite one. One inch is 2.54 cm.",
      "Ekran boyutu, bir köşeden karşı köşeye köşegenin uzunluğudur. Bir inç 2,54 cm'dir.",
    ),
  ),
  Question.choice(
    id: "pc-driver",
    category: Category.computer,
    difficulty: 3,
    ask: Tr(
      "Что такое драйвер?",
      "What is a driver?",
      "Sürücü (driver) nedir?",
    ),
    right: Tr(
      "Программа, которая учит систему работать с устройством",
      "A program that lets the system work with a device",
      "Sistemin bir aygıtla çalışmasını sağlayan program",
    ),
    wrong: [
      Tr(
        "Кабель для подключения принтера",
        "A cable for connecting a printer",
        "Yazıcıyı bağlamak için kablo",
      ),
      Tr(
        "Человек, который чинит компьютеры",
        "A person who repairs computers",
        "Bilgisayar tamir eden kişi",
      ),
      Tr("Вид антивируса", "A kind of antivirus", "Bir tür antivirüs"),
    ],
    why: Tr(
      "Драйвер объясняет операционной системе, как управлять конкретным принтером, видеокартой или мышью. Без подходящего драйвера устройство может не работать.",
      "A driver tells the operating system how to control a particular printer, graphics card or mouse. Without the right driver a device may not work.",
      "Sürücü, işletim sistemine belirli bir yazıcıyı, ekran kartını ya da fareyi nasıl yöneteceğini anlatır. Uygun sürücü olmadan aygıt çalışmayabilir.",
    ),
  ),
  Question.odd(
    id: "pc-hw-sw",
    category: Category.computer,
    difficulty: 3,
    group: Tr("«железо», детали компьютера", "hardware, parts of a computer", "donanımdır, yani bilgisayarın parçasıdır"),
    right: Tr("Браузер", "Web browser", "Web tarayıcısı"),
    wrong: [
      Tr("Процессор", "Processor", "İşlemci"),
      Tr("Оперативная память", "RAM", "RAM bellek"),
      Tr("Видеокарта", "Graphics card", "Ekran kartı"),
    ],
    why: Tr(
      "Процессор, оперативная память и видеокарта — «железо», детали, которые можно потрогать. Браузер — программа, то есть программное обеспечение.",
      "A processor, RAM and a graphics card are hardware: parts you can touch. A web browser is a program, that is, software.",
      "İşlemci, RAM ve ekran kartı donanımdır: dokunabileceğiniz parçalardır. Web tarayıcısı ise bir programdır, yani yazılımdır.",
    ),
  ),
  Question.choice(
    id: "pc-bios",
    category: Category.computer,
    difficulty: 3,
    ask: Tr(
      "Какая программа запускается первой, сразу после нажатия кнопки питания, ещё до Windows?",
      "Which program starts first, right after you press the power button, even before Windows?",
      "Güç düğmesine basar basmaz, Windows'tan bile önce hangi program çalışır?",
    ),
    right: Tr(
      "Встроенная прошивка BIOS или UEFI",
      "The built-in BIOS or UEFI firmware",
      "Yerleşik BIOS ya da UEFI yazılımı",
    ),
    wrong: [
      Tr("Браузер", "The web browser", "Web tarayıcısı"),
      Tr("Антивирус", "The antivirus", "Antivirüs"),
      Tr("Проводник", "File Explorer", "Dosya Gezgini"),
    ],
    why: Tr(
      "Сначала работает прошивка материнской платы — BIOS или более новая UEFI. Она проверяет оборудование и передаёт управление загрузчику операционной системы.",
      "First the motherboard firmware runs — BIOS or the newer UEFI. It checks the hardware and hands over to the operating system's boot loader.",
      "Önce anakartın yerleşik yazılımı çalışır: BIOS ya da daha yeni olan UEFI. Donanımı denetler ve denetimi işletim sisteminin önyükleyicisine devreder.",
    ),
  ),
  Question.choice(
    id: "pc-dock",
    category: Category.computer,
    difficulty: 2,
    ask: Tr(
      "Как называется полоса со значками программ внизу экрана на Mac?",
      "What is the bar of app icons at the bottom of a Mac screen called?",
      "Mac ekranının altındaki uygulama simgeleri şeridine ne denir?",
    ),
    right: Tr.same("Dock"),
    wrong: [
      Tr("Панель задач", "Taskbar", "Görev çubuğu"),
      Tr("Меню «Пуск»", "Start menu", "Başlat menüsü"),
      Tr("Рабочий стол", "Desktop", "Masaüstü"),
    ],
    why: Tr(
      "На Mac это Dock — в нём открытые и любимые программы. В Windows похожая полоса называется панелью задач, на ней же кнопка «Пуск».",
      "On a Mac this is the Dock, with open and favourite apps. On Windows a similar bar is called the taskbar, with the Start button on it.",
      "Mac'te buna Dock denir; açık ve sık kullanılan uygulamalar buradadır. Windows'taki benzer şeride görev çubuğu denir, Başlat düğmesi de bunun üzerindedir.",
    ),
  ),
  Question.choice(
    id: "pc-taskmgr",
    category: Category.computer,
    difficulty: 2,
    ask: Tr(
      "Где в Windows посмотреть, какая программа зависла, и закрыть её?",
      "Where on Windows can you see which program froze and close it?",
      "Windows'ta hangi programın donduğunu nerede görüp kapatabilirsiniz?",
    ),
    right: Tr("В Диспетчере задач", "In Task Manager", "Görev Yöneticisi'nde"),
    wrong: [
      Tr("В Корзине", "In the Recycle Bin", "Geri Dönüşüm Kutusu'nda"),
      Tr("В Проводнике", "In File Explorer", "Dosya Gezgini'nde"),
      Tr("В Блокноте", "In Notepad", "Not Defteri'nde"),
    ],
    why: Tr(
      "Диспетчер задач показывает все запущенные программы и сколько памяти и процессора они берут. Выберите зависшую и нажмите «Снять задачу». На Mac похожая программа — «Мониторинг системы».",
      "Task Manager shows every running program and how much memory and CPU it uses. Select the frozen one and click End task. On a Mac the similar app is Activity Monitor.",
      "Görev Yöneticisi, çalışan bütün programları ve ne kadar bellek ile işlemci kullandıklarını gösterir. Donmuş olanı seçip Görevi sonlandır'a tıklayın. Mac'teki benzer uygulama Etkinlik Monitörü'dür.",
    ),
  ),
  Question.fact(
    id: "pc-qwerty",
    category: Category.computer,
    difficulty: 1,
    statement: Tr(
      "Раскладку QWERTY назвали по первым шести буквам верхнего ряда клавиатуры.",
      "The QWERTY layout is named after the first six letters on the top row of keys.",
      "QWERTY düzeni, klavyenin üst sırasındaki ilk altı harften adını alır.",
    ),
    truth: true,
    why: Tr(
      "Правда. Так же русскую раскладку называют ЙЦУКЕН — по первым буквам её верхнего ряда.",
      "Fact. In the same way, the Russian layout is called ЙЦУКЕН, after the first letters of its top row.",
      "Doğru. Rus klavye düzenine de aynı şekilde, üst sırasının ilk harflerinden ötürü ЙЦУКЕН denir.",
    ),
  ),
  Question.fact(
    id: "pc-turkish-f",
    category: Category.computer,
    difficulty: 3,
    statement: Tr(
      "Кроме привычной раскладки Q, в Турции есть своя раскладка F, придуманная специально для турецкого языка.",
      "Besides the usual Q layout, Turkey has its own F layout, designed for the Turkish language.",
      "Türkiye'de alışılmış Q klavyenin yanında, Türkçe için tasarlanmış F klavye de vardır.",
    ),
    truth: true,
    why: Tr(
      "Правда. Турецкую раскладку F утвердили как стандарт в 1955 году. Её составили по тому, как часто встречаются буквы в турецких словах.",
      "Fact. The Turkish F layout became a standard in 1955. It was designed around how often each letter appears in Turkish words.",
      "Doğru. Türkçe F klavye 1955'te standart oldu. Harflerin Türkçe kelimelerde ne sıklıkla geçtiğine göre tasarlandı.",
    ),
  ),
  Question.choice(
    id: "pc-copy-drive",
    category: Category.computer,
    difficulty: 3,
    ask: Tr(
      "Что произойдёт в Windows, если перетащить файл мышью с флешки на рабочий стол?",
      "On Windows, what happens if you drag a file from a USB stick to the desktop?",
      "Windows'ta bir dosyayı fareyle USB bellekten masaüstüne sürüklerseniz ne olur?",
    ),
    right: Tr(
      "Файл скопируется, а на флешке останется",
      "The file is copied and stays on the stick",
      "Dosya kopyalanır ve bellekte de kalır",
    ),
    wrong: [
      Tr(
        "Файл переместится и исчезнет с флешки",
        "The file is moved off the stick",
        "Dosya taşınır ve bellekten kaybolur",
      ),
      Tr("Файл удалится", "The file is deleted", "Dosya silinir"),
      Tr("Ничего не произойдёт", "Nothing happens", "Hiçbir şey olmaz"),
    ],
    why: Tr(
      "Между разными дисками перетаскивание копирует файл, а внутри одного диска — перемещает. В Finder на Mac правило такое же.",
      "Dragging between different drives copies a file, while dragging within one drive moves it. Finder on a Mac follows the same rule.",
      "Farklı sürücüler arasında sürüklemek dosyayı kopyalar, aynı sürücü içinde ise taşır. Mac'teki Finder da aynı kurala uyar.",
    ),
  ),
  Question.choice(
    id: "pc-filename",
    category: Category.computer,
    difficulty: 3,
    ask: Tr(
      "Какой знак нельзя использовать в имени файла в Windows?",
      "Which character is not allowed in a file name on Windows?",
      "Windows'ta dosya adında hangi karakter kullanılamaz?",
    ),
    right: Tr.same("?"),
    wrong: [Tr.same("-"), Tr.same("_"), Tr.same("(")],
    why: Tr(
      "Windows не разрешает в именах файлов знаки \\ / : * ? < > | и кавычки: у них особый смысл для системы. Дефис, подчёркивание и скобки — можно.",
      "Windows does not allow \\ / : * ? < > | or quotation marks in file names: they mean something special to the system. Hyphens, underscores and brackets are fine.",
      "Windows dosya adlarında \\ / : * ? < > | karakterlerine ve tırnak işaretine izin vermez; bunların sistem için özel anlamı vardır. Kısa çizgi, alt çizgi ve parantez kullanılabilir.",
    ),
  ),
  Question.fact(
    id: "pc-update",
    category: Category.computer,
    difficulty: 1,
    statement: Tr(
      "Обновления системы нужны только ради новых функций, на безопасность они не влияют.",
      "System updates are only about new features; they do nothing for security.",
      "Sistem güncellemeleri yalnızca yeni özellikler içindir, güvenliği etkilemez.",
    ),
    truth: false,
    why: Tr(
      "Миф. Многие обновления закрывают найденные уязвимости, через которые могут проникнуть вирусы. Поэтому обновляться стоит регулярно.",
      "Myth. Many updates fix discovered security holes that malware could use to get in. That is why it is worth updating regularly.",
      "Yanlış. Güncellemelerin çoğu, kötü amaçlı yazılımların girebileceği bulunmuş güvenlik açıklarını kapatır. Bu yüzden düzenli güncellemek gerekir.",
    ),
  ),
  Question.choice(
    id: "pc-cloud",
    category: Category.computer,
    difficulty: 2,
    ask: Tr(
      "Где на самом деле хранятся файлы в «облаке» — например, в Google Диске или iCloud?",
      "Where are files in the cloud — say, Google Drive or iCloud — actually kept?",
      "Buluttaki dosyalar — örneğin Google Drive ya da iCloud'dakiler — aslında nerede saklanır?",
    ),
    right: Tr(
      "На серверах компании в дата-центрах",
      "On the company's servers in data centres",
      "Şirketin veri merkezlerindeki sunucularda",
    ),
    wrong: [
      Tr(
        "Только на вашем телефоне",
        "Only on your phone",
        "Yalnızca telefonunuzda",
      ),
      Tr(
        "В спутниках на орбите",
        "In satellites in orbit",
        "Yörüngedeki uydularda",
      ),
      Tr("В роутере дома", "In your home router", "Evdeki modemde"),
    ],
    why: Tr(
      "«Облако» — это компьютеры (серверы) компании в больших дата-центрах. Файлы попадают туда через интернет, поэтому их видно с любого устройства, где вы вошли в аккаунт.",
      "The cloud is the company's computers (servers) in large data centres. Files get there over the internet, so you can see them on any device where you are signed in.",
      "Bulut, şirketin büyük veri merkezlerindeki bilgisayarlarıdır (sunucular). Dosyalar oraya internet üzerinden gider; bu yüzden hesabınıza girdiğiniz her cihazdan görünürler.",
    ),
  ),
  Question.choice(
    id: "pc-backup-321",
    category: Category.computer,
    difficulty: 3,
    ask: Tr(
      "Что советует правило резервных копий «3-2-1»?",
      "What does the 3-2-1 backup rule advise?",
      "3-2-1 yedekleme kuralı neyi önerir?",
    ),
    right: Tr(
      "3 копии на 2 разных носителях, одна — в другом месте",
      "3 copies on 2 kinds of media, one kept elsewhere",
      "2 farklı ortamda 3 kopya, biri başka bir yerde",
    ),
    wrong: [
      Tr(
        "3 пароля, 2 почты и 1 телефон",
        "3 passwords, 2 emails and 1 phone",
        "3 parola, 2 e-posta ve 1 telefon",
      ),
      Tr(
        "Копии раз в 3 дня, 2 недели и 1 месяц",
        "Copies every 3 days, 2 weeks and 1 month",
        "3 günde, 2 haftada ve 1 ayda bir kopya",
      ),
      Tr(
        "3 флешки в одном ящике",
        "3 USB sticks in one drawer",
        "Aynı çekmecede 3 USB bellek",
      ),
    ],
    why: Tr(
      "Три копии данных на двух разных видах носителей (например, компьютер и внешний диск), и одна — вне дома, например в облаке. Тогда файлы переживут и поломку, и кражу, и пожар.",
      "Three copies of your data on two kinds of media (say, a computer and an external drive), with one kept away from home, for example in the cloud. Then your files survive a breakdown, a theft or a fire.",
      "Verilerin üç kopyası, iki farklı ortamda (örneğin bilgisayar ve harici disk) ve biri evin dışında, örneğin bulutta. Böylece dosyalar arızadan, hırsızlıktan ve yangından kurtulur.",
    ),
  ),
  Question.compare(
    id: "pc-ram-disk",
    category: Category.computer,
    difficulty: 3,
    ask: Tr(
      "Что в компьютере обычно больше по объёму?",
      "Which usually holds more in a computer?",
      "Bilgisayarda hangisinin kapasitesi genellikle daha büyüktür?",
    ),
    right: Tr(
      "Диск (SSD или HDD)",
      "The disk (SSD or HDD)",
      "Disk (SSD ya da HDD)",
    ),
    other: Tr("Оперативная память (RAM)", "Memory (RAM)", "Bellek (RAM)"),
    why: Tr(
      "Диск в десятки раз вместительнее оперативной памяти. Память быстрая, но хранит данные, только пока компьютер включён, а диск — постоянно.",
      "A disk holds dozens of times more than RAM. Memory is fast but keeps data only while the computer is on; the disk keeps it for good.",
      "Disk, RAM'den onlarca kat fazla veri alır. Bellek hızlıdır ama verileri yalnızca bilgisayar açıkken tutar; disk ise kalıcı olarak saklar.",
    ),
  ),
  Question.choice(
    id: "pc-usb-c",
    category: Category.computer,
    difficulty: 2,
    ask: Tr(
      "Какой разъём можно вставить любой стороной?",
      "Which connector can be plugged in either way up?",
      "Hangi bağlantı ucu iki yönde de takılabilir?",
    ),
    right: Tr.same("USB-C"),
    wrong: [Tr.same("USB-A"), Tr.same("HDMI"), Tr.same("VGA")],
    why: Tr(
      "USB-C симметричный: его можно вставить любой стороной. Старый USB-A, HDMI и VGA вставляются только одним способом.",
      "USB-C is symmetrical: it goes in either way up. The older USB-A, HDMI and VGA fit only one way.",
      "USB-C simetriktir: iki yönde de takılabilir. Eski USB-A, HDMI ve VGA yalnızca tek yönde takılır.",
    ),
  ),
  Question.choice(
    id: "pc-hdmi",
    category: Category.computer,
    difficulty: 2,
    ask: Tr(
      "Через какой разъём обычно подключают ноутбук к телевизору, чтобы передать и картинку, и звук?",
      "Which connector usually links a laptop to a TV for both picture and sound?",
      "Dizüstü bilgisayarı hem görüntü hem ses için televizyona bağlamakta genellikle hangisi kullanılır?",
    ),
    right: Tr.same("HDMI"),
    wrong: [
      Tr.same("Ethernet"),
      Tr("Аудиоразъём 3,5 мм", "3.5 mm audio jack", "3,5 mm ses girişi"),
      Tr.same("VGA"),
    ],
    why: Tr(
      "HDMI передаёт по одному кабелю и изображение, и звук. VGA — старый разъём только для картинки, а Ethernet — для сети.",
      "HDMI carries both picture and sound over one cable. VGA is an old picture-only connector, and Ethernet is for networks.",
      "HDMI tek kabloyla hem görüntü hem ses taşır. VGA yalnızca görüntü taşıyan eski bir bağlantıdır, Ethernet ise ağ içindir.",
    ),
  ),
  Question.fact(
    id: "pc-mac-virus",
    category: Category.computer,
    difficulty: 2,
    statement: Tr(
      "На компьютеры Mac не бывает вирусов.",
      "Macs cannot get viruses.",
      "Mac bilgisayarlara virüs bulaşmaz.",
    ),
    truth: false,
    why: Tr(
      "Миф. Вредоносных программ для macOS меньше, чем для Windows, но они есть. Защита та же: обновления, программы только из надёжных источников и осторожность с вложениями в письмах.",
      "Myth. There is less malware for macOS than for Windows, but it exists. The protection is the same: updates, apps only from trusted sources and care with email attachments.",
      "Yanlış. macOS için kötü amaçlı yazılım Windows'a göre daha azdır ama vardır. Koruma aynıdır: güncellemeler, yalnızca güvenilir kaynaklardan uygulama ve e-posta eklerine dikkat.",
    ),
  ),
  Question.fact(
    id: "pc-more-ram",
    category: Category.computer,
    difficulty: 2,
    statement: Tr(
      "Чем больше в компьютере оперативной памяти, тем быстрее работает интернет.",
      "The more RAM a computer has, the faster its internet gets.",
      "Bilgisayarın RAM'i ne kadar çoksa interneti o kadar hızlanır.",
    ),
    truth: false,
    why: Tr(
      "Миф. Скорость интернета зависит от тарифа, роутера и сети. Больше памяти помогает держать открытыми много программ и вкладок, но не ускоряет сам интернет.",
      "Myth. Internet speed depends on your plan, router and network. More RAM helps keep many programs and tabs open, but it does not speed up the connection itself.",
      "Yanlış. İnternet hızı tarifeye, modeme ve ağa bağlıdır. Fazla RAM birçok programı ve sekmeyi açık tutmaya yardım eder ama bağlantının kendisini hızlandırmaz.",
    ),
  ),
  Question.fact(
    id: "pc-recover",
    category: Category.computer,
    difficulty: 3,
    statement: Tr(
      "Файл, удалённый из Корзины, иногда можно восстановить специальными программами.",
      "A file deleted from the Recycle Bin can sometimes be recovered with special software.",
      "Geri Dönüşüm Kutusu'ndan silinen bir dosya bazen özel programlarla kurtarılabilir.",
    ),
    truth: true,
    why: Tr(
      "Правда. Особенно на флешках и HDD: система лишь помечает место свободным, и пока его не заняли новые данные, файл можно вернуть. Перед продажей диска данные стирают полностью — например, сбросом устройства или шифрованием.",
      "Fact. Especially on USB sticks and HDDs: the system just marks the space as free, and until new data takes it, the file can be brought back. Before selling a drive, wipe it fully, for example with a reset or encryption.",
      "Doğru. Özellikle USB belleklerde ve HDD'lerde sistem yalnızca o alanı boş olarak işaretler; yeni veriler yazılana kadar dosya geri getirilebilir. Bir diski satmadan önce verileri tamamen silin, örneğin sıfırlama ya da şifrelemeyle.",
    ),
  ),
  Question.choice(
    id: "pc-file-path",
    category: Category.computer,
    difficulty: 3,
    ask: Tr(
      "Что означает путь C:\\Users\\Anna\\Documents в Windows?",
      "What does the path C:\\Users\\Anna\\Documents mean on Windows?",
      "Windows'ta C:\\Users\\Anna\\Documents yolu ne anlama gelir?",
    ),
    right: Tr(
      "Папка «Документы» пользователя Anna на диске C",
      "Anna's Documents folder on drive C",
      "C sürücüsünde Anna kullanıcısının Belgeler klasörü",
    ),
    wrong: [
      Tr("Адрес сайта", "A website address", "Bir web sitesi adresi"),
      Tr(
        "Электронная почта Anna",
        "Anna's email address",
        "Anna'nın e-posta adresi",
      ),
      Tr("Название программы", "A program name", "Bir programın adı"),
    ],
    why: Tr(
      "Путь показывает, где лежит папка или файл: диск C, в нём папка Users, в ней папка пользователя Anna, а в ней Documents. На Mac части пути разделяют косой чертой /.",
      "A path shows where a folder or file is: drive C, the Users folder in it, Anna's folder inside that, and Documents inside that. On a Mac the parts of a path are separated by a forward slash /.",
      "Yol, bir klasörün ya da dosyanın nerede olduğunu gösterir: C sürücüsü, içinde Users klasörü, onun içinde Anna'nın klasörü ve onun içinde Documents. Mac'te yolun parçaları eğik çizgiyle (/) ayrılır.",
    ),
  ),
  Question.odd(
    id: "pc-storage-odd",
    category: Category.computer,
    difficulty: 2,
    group: Tr("устройства для хранения файлов", "devices that store files", "dosya saklayan aygıttır"),
    right: Tr("Процессор", "Processor", "İşlemci"),
    wrong: [
      Tr("Флешка", "USB stick", "USB bellek"),
      Tr("Жёсткий диск", "Hard disk", "Sabit disk"),
      Tr("Карта памяти", "Memory card", "Hafıza kartı"),
    ],
    why: Tr(
      "Флешка, жёсткий диск и карта памяти хранят файлы. Процессор ничего не хранит надолго — он выполняет вычисления.",
      "A USB stick, a hard disk and a memory card store files. A processor does not keep anything for long — it does the calculations.",
      "USB bellek, sabit disk ve hafıza kartı dosya saklar. İşlemci uzun süre bir şey saklamaz; hesaplamaları yapar.",
    ),
  ),
];
