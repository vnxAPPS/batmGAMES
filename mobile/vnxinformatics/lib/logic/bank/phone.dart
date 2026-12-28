import '../core.dart';

/// Смартфон: Android и iPhone — настройки, батарея, связь, защита.
const phone = <Question>[
  Question.choice(
    id: "ph-store-ios",
    category: Category.phone,
    difficulty: 1,
    ask: Tr(
      "Как называется магазин приложений на iPhone?",
      "What is the app store on an iPhone called?",
      "iPhone'daki uygulama mağazasının adı nedir?",
    ),
    right: Tr.same("App Store"),
    wrong: [
      Tr.same("Google Play"),
      Tr.same("Microsoft Store"),
      Tr.same("Steam"),
    ],
    why: Tr(
      "На iPhone приложения ставят из App Store, на Android — из Google Play. Microsoft Store — магазин для Windows, а Steam — для компьютерных игр.",
      "On an iPhone you install apps from the App Store, on Android from Google Play. Microsoft Store is for Windows, and Steam is for PC games.",
      "iPhone'da uygulamalar App Store'dan, Android'de Google Play'den kurulur. Microsoft Store Windows içindir, Steam ise bilgisayar oyunları içindir.",
    ),
  ),
  Question.choice(
    id: "ph-ios-maker",
    category: Category.phone,
    difficulty: 1,
    ask: Tr(
      "Какая компания делает iOS — систему для iPhone?",
      "Which company makes iOS, the iPhone's system?",
      "iPhone'un sistemi iOS'u hangi şirket yapar?",
    ),
    right: Tr.same("Apple"),
    wrong: [Tr.same("Google"), Tr.same("Samsung"), Tr.same("Microsoft")],
    why: Tr(
      "iOS делает Apple, и работает она только на iPhone. Android развивает Google, и на нём работают телефоны многих производителей, например Samsung и Xiaomi.",
      "Apple makes iOS, and it runs only on iPhones. Android is developed by Google and runs on phones from many makers, such as Samsung and Xiaomi.",
      "iOS'u Apple yapar ve yalnızca iPhone'larda çalışır. Android'i Google geliştirir; Samsung ve Xiaomi gibi birçok üreticinin telefonlarında çalışır.",
    ),
  ),
  Question.choice(
    id: "ph-airplane",
    category: Category.phone,
    difficulty: 1,
    ask: Tr(
      "Что отключает авиарежим?",
      "What does airplane mode switch off?",
      "Uçak modu neyi kapatır?",
    ),
    right: Tr(
      "Связь: мобильную сеть, Wi-Fi и Bluetooth",
      "Wireless links: mobile network, Wi-Fi and Bluetooth",
      "Kablosuz bağlantıları: mobil ağ, Wi-Fi ve Bluetooth",
    ),
    wrong: [
      Tr("Только звук", "Only the sound", "Yalnızca sesi"),
      Tr("Экран", "The screen", "Ekranı"),
      Tr("Камеру", "The camera", "Kamerayı"),
    ],
    why: Tr(
      "В авиарежиме телефон не звонит и не выходит в сеть. Wi-Fi и Bluetooth потом можно включить вручную, а мобильная связь останется выключенной.",
      "In airplane mode the phone makes no calls and has no network. You can turn Wi-Fi and Bluetooth back on by hand; the mobile network stays off.",
      "Uçak modunda telefon arama yapmaz ve ağa bağlanmaz. Wi-Fi ve Bluetooth'u sonra elle açabilirsiniz; mobil ağ kapalı kalır.",
    ),
  ),
  Question.choice(
    id: "ph-shot-android",
    category: Category.phone,
    difficulty: 2,
    ask: Tr(
      "Как на большинстве Android-телефонов сделать снимок экрана?",
      "How do you take a screenshot on most Android phones?",
      "Çoğu Android telefonda ekran görüntüsü nasıl alınır?",
    ),
    right: Tr(
      "Нажать вместе питание и громкость вниз",
      "Press power and volume down together",
      "Güç ve ses kısma tuşlarına birlikte basmak",
    ),
    wrong: [
      Tr(
        "Нажать вместе громкость вверх и вниз",
        "Press volume up and down together",
        "Ses açma ve kısma tuşlarına birlikte basmak",
      ),
      Tr(
        "Дважды нажать питание",
        "Press power twice",
        "Güç tuşuna iki kez basmak",
      ),
      Tr("Встряхнуть телефон", "Shake the phone", "Telefonu sallamak"),
    ],
    why: Tr(
      "Питание и громкость вниз вместе — стандартный способ в Android. У многих производителей есть и другие: жест тремя пальцами или кнопка в шторке.",
      "Power plus volume down is the standard Android way. Many makers add others too, like a three-finger swipe or a button in the quick settings.",
      "Güç ve ses kısma birlikte, Android'deki standart yöntemdir. Birçok üretici başka yollar da ekler: üç parmakla kaydırma ya da hızlı ayarlardaki bir düğme.",
    ),
  ),
  Question.choice(
    id: "ph-shot-iphone",
    category: Category.phone,
    difficulty: 2,
    ask: Tr(
      "Как сделать снимок экрана на iPhone с Face ID (без кнопки «Домой»)?",
      "How do you take a screenshot on an iPhone with Face ID (no Home button)?",
      "Face ID'li (Ana Ekran düğmesi olmayan) bir iPhone'da ekran görüntüsü nasıl alınır?",
    ),
    right: Tr(
      "Боковая кнопка + громкость вверх",
      "Side button + volume up",
      "Yan düğme + ses açma",
    ),
    wrong: [
      Tr("Две кнопки громкости", "Both volume buttons", "İki ses düğmesi"),
      Tr(
        "Долго держать боковую кнопку",
        "Hold the side button",
        "Yan düğmeyi basılı tutmak",
      ),
      Tr(
        "Дважды коснуться экрана",
        "Double-tap the screen",
        "Ekrana iki kez dokunmak",
      ),
    ],
    why: Tr(
      "На iPhone с Face ID нажмите вместе боковую кнопку и громкость вверх и сразу отпустите. На моделях с кнопкой «Домой» — боковую (или верхнюю) кнопку и «Домой».",
      "On an iPhone with Face ID, press the side button and volume up together, then let go quickly. On models with a Home button, press the side (or top) button and Home.",
      "Face ID'li iPhone'da yan düğmeye ve ses açmaya birlikte basıp hemen bırakın. Ana Ekran düğmeli modellerde yan (ya da üst) düğme ile Ana Ekran düğmesine basın.",
    ),
  ),
  Question.choice(
    id: "ph-imei",
    category: Category.phone,
    difficulty: 3,
    ask: Tr(
      "Какую комбинацию набрать в «Телефоне», чтобы увидеть IMEI — номер самого аппарата?",
      "What do you dial in the Phone app to see the IMEI, the handset's own number?",
      "Cihazın kendi numarası olan IMEI'yi görmek için Telefon uygulamasında ne tuşlanır?",
    ),
    right: Tr.same("*#06#"),
    wrong: [Tr.same("*100#"), Tr.same("112"), Tr.same("#31#")],
    why: Tr(
      "*#06# показывает IMEI и на iPhone, и на Android. Этот номер нужен, если телефон украли: его сообщают оператору и полиции.",
      "*#06# shows the IMEI on iPhones and Android phones. You need this number if the phone is stolen: give it to your carrier and the police.",
      "*#06# hem iPhone'da hem Android'de IMEI'yi gösterir. Telefon çalınırsa bu numara gerekir: operatörünüze ve polise bildirilir.",
    ),
  ),
  Question.fact(
    id: "ph-112",
    category: Category.phone,
    difficulty: 1,
    statement: Tr(
      "Номер 112 — единый номер экстренных служб в Европе, а также в России и Турции.",
      "112 is the single emergency number in Europe, and also in Russia and Turkey.",
      "112, Avrupa'da, ayrıca Rusya ve Türkiye'de tek acil çağrı numarasıdır.",
    ),
    truth: true,
    why: Tr(
      "Правда. По 112 вызывают и полицию, и скорую, и пожарных. С мобильного можно позвонить, даже если на счёте нет денег.",
      "Fact. 112 reaches the police, ambulance and fire brigade. You can call it from a mobile even with no credit.",
      "Doğru. 112 ile polis, ambulans ve itfaiyeye ulaşılır. Mobil telefondan bakiye olmasa bile aranabilir.",
    ),
  ),
  Question.fact(
    id: "ph-battery-drain",
    category: Category.phone,
    difficulty: 2,
    statement: Tr(
      "Новый телефон нужно несколько раз полностью разрядить, чтобы «раскачать» батарею.",
      "A new phone needs to be fully drained a few times to break in the battery.",
      "Yeni telefonun pilini alıştırmak için birkaç kez tamamen boşaltmak gerekir.",
    ),
    truth: false,
    why: Tr(
      "Миф. Так было со старыми никель-кадмиевыми батареями. Литий-ионным батареям телефонов глубокая разрядка, наоборот, вредит — заряжайте, когда удобно.",
      "Myth. That was true of old nickel-cadmium batteries. For the lithium-ion batteries in phones, deep discharge is actually harmful; charge whenever it suits you.",
      "Yanlış. Bu eski nikel-kadmiyum piller için geçerliydi. Telefonlardaki lityum iyon piller için tamamen boşaltmak aslında zararlıdır; istediğiniz zaman şarj edin.",
    ),
  ),
  Question.fact(
    id: "ph-close-apps",
    category: Category.phone,
    difficulty: 2,
    statement: Tr(
      "Если всё время закрывать все фоновые приложения, батарея прослужит заметно дольше.",
      "Closing all background apps all the time makes the battery last noticeably longer.",
      "Arka plandaki tüm uygulamaları sürekli kapatmak pilin belirgin şekilde daha uzun dayanmasını sağlar.",
    ),
    truth: false,
    why: Tr(
      "Миф. iOS и Android сами усыпляют фоновые приложения, а запуск с нуля тратит больше энергии, чем возврат к уже открытому. Закрывать стоит то, что зависло.",
      "Myth. iOS and Android put background apps to sleep themselves, and starting an app from scratch uses more energy than returning to an open one. Close only apps that have frozen.",
      "Yanlış. iOS ve Android arka plandaki uygulamaları kendileri uyutur; bir uygulamayı sıfırdan başlatmak açık olana dönmekten daha fazla enerji harcar. Yalnızca donmuş uygulamaları kapatın.",
    ),
  ),
  Question.fact(
    id: "ph-overnight",
    category: Category.phone,
    difficulty: 3,
    statement: Tr(
      "Если оставить современный телефон на зарядке на ночь, он зарядит батарею больше 100 % и испортит её.",
      "Leaving a modern phone on charge overnight makes it charge the battery past 100% and ruins it.",
      "Modern bir telefonu gece boyu şarjda bırakmak pili %100'ün üstüne şarj eder ve bozar.",
    ),
    truth: false,
    why: Tr(
      "Миф. Контроллер останавливает зарядку на 100 %, а многие телефоны умеют ждать на 80 % и дозаряжаться к утру. Батарее больше вредят жара и частая глубокая разрядка.",
      "Myth. The charging controller stops at 100%, and many phones can wait at 80% and finish charging by morning. Heat and frequent deep discharge do more harm.",
      "Yanlış. Şarj denetleyicisi %100'de durur; birçok telefon %80'de bekleyip sabaha doğru şarjı tamamlayabilir. Pile asıl zarar veren sıcaklık ve sık sık tamamen boşalmadır.",
    ),
  ),
  Question.choice(
    id: "ph-heat",
    category: Category.phone,
    difficulty: 2,
    ask: Tr(
      "Что сильнее всего вредит батарее телефона?",
      "What harms a phone battery the most?",
      "Telefon piline en çok ne zarar verir?",
    ),
    right: Tr(
      "Жара, например на солнце в машине",
      "Heat, like the sun in a parked car",
      "Sıcaklık, örneğin park edilmiş arabada güneş",
    ),
    wrong: [
      Tr("Зарядка до 80 %", "Charging to 80%", "%80'e kadar şarj etmek"),
      Tr("Тёмная тема", "Dark mode", "Karanlık mod"),
      Tr("Частые звонки", "Frequent calls", "Sık telefon görüşmesi"),
    ],
    why: Tr(
      "Литий-ионные батареи быстро стареют от высокой температуры. Apple советует пользоваться iPhone при 0–35 °C. Не оставляйте телефон на солнце и не заряжайте его под подушкой.",
      "Lithium-ion batteries age quickly in heat. Apple recommends using an iPhone at 0–35 °C. Do not leave the phone in the sun or charge it under a pillow.",
      "Lityum iyon piller yüksek sıcaklıkta hızla yaşlanır. Apple, iPhone'un 0–35 °C'de kullanılmasını önerir. Telefonu güneşte bırakmayın ve yastık altında şarj etmeyin.",
    ),
  ),
  Question.fact(
    id: "ph-dark-oled",
    category: Category.phone,
    difficulty: 3,
    statement: Tr(
      "На телефоне с OLED-экраном тёмная тема может экономить заряд.",
      "On a phone with an OLED screen, dark mode can save battery.",
      "OLED ekranlı bir telefonda karanlık mod pil tasarrufu sağlayabilir.",
    ),
    truth: true,
    why: Tr(
      "Правда. В OLED каждый пиксель светится сам, а чёрный пиксель почти не тратит энергию. На ЖК-экранах подсветка горит всегда, и выигрыша почти нет.",
      "Fact. In OLED every pixel makes its own light, and a black pixel uses almost no energy. On LCD screens the backlight is always on, so there is little gain.",
      "Doğru. OLED'de her piksel kendi ışığını verir; siyah piksel neredeyse hiç enerji harcamaz. LCD ekranlarda arka ışık hep yanar, bu yüzden kazanç çok azdır.",
    ),
  ),
  Question.fact(
    id: "ph-gps",
    category: Category.phone,
    difficulty: 3,
    statement: Tr(
      "GPS в телефоне может определить место даже без интернета.",
      "A phone's GPS can find your location even without internet.",
      "Telefondaki GPS, internet olmadan da konumu belirleyebilir.",
    ),
    truth: true,
    why: Tr(
      "Правда. GPS принимает сигналы спутников, интернет для этого не нужен. Без сети точка находится дольше, а карту нужно заранее скачать для офлайна.",
      "Fact. GPS receives signals from satellites, and that needs no internet. Without a network it takes longer to get a fix, and you need to download the map for offline use in advance.",
      "Doğru. GPS uydulardan sinyal alır; bunun için internet gerekmez. Ağ yoksa konum biraz daha geç bulunur, haritayı da çevrim dışı kullanım için önceden indirmek gerekir.",
    ),
  ),
  Question.choice(
    id: "ph-nfc",
    category: Category.phone,
    difficulty: 2,
    ask: Tr(
      "Какая технология позволяет платить телефоном, приложив его к терминалу?",
      "Which technology lets you pay by holding your phone to a card reader?",
      "Telefonu ödeme terminaline yaklaştırarak ödeme yapmayı hangi teknoloji sağlar?",
    ),
    right: Tr.same("NFC"),
    wrong: [Tr.same("Bluetooth"), Tr.same("GPS"), Tr.same("Wi-Fi")],
    why: Tr(
      "NFC работает на расстоянии нескольких сантиметров. Поэтому телефон нужно поднести почти вплотную, а случайно оплатить что-то издалека нельзя.",
      "NFC works over a few centimetres. That is why you must hold the phone very close, and you cannot pay for something by accident from afar.",
      "NFC birkaç santimetrelik mesafede çalışır. Bu yüzden telefonu iyice yaklaştırmanız gerekir; uzaktan yanlışlıkla ödeme yapılamaz.",
    ),
  ),
  Question.choice(
    id: "ph-bluetooth",
    category: Category.phone,
    difficulty: 2,
    ask: Tr(
      "Для чего чаще всего используют Bluetooth в телефоне?",
      "What is Bluetooth most often used for on a phone?",
      "Telefonda Bluetooth en çok ne için kullanılır?",
    ),
    right: Tr(
      "Подключить наушники, часы или колонку",
      "To connect headphones, a watch or a speaker",
      "Kulaklık, saat ya da hoparlör bağlamak için",
    ),
    wrong: [
      Tr(
        "Звонить без SIM-карты по всему миру",
        "To call worldwide without a SIM",
        "SIM kartsız dünyanın her yerini aramak için",
      ),
      Tr(
        "Определять место по спутникам",
        "To find your location by satellites",
        "Uydularla konum bulmak için",
      ),
      Tr("Заряжать телефон", "To charge the phone", "Telefonu şarj etmek için"),
    ],
    why: Tr(
      "Bluetooth — беспроводная связь на небольшом расстоянии, обычно до 10 метров. Через неё работают беспроводные наушники, умные часы, колонки и автомобильные системы.",
      "Bluetooth is a short-range wireless link, usually up to about 10 metres. Wireless headphones, smartwatches, speakers and car systems use it.",
      "Bluetooth, genellikle 10 metreye kadar çalışan kısa mesafeli bir kablosuz bağlantıdır. Kablosuz kulaklıklar, akıllı saatler, hoparlörler ve araç sistemleri bunu kullanır.",
    ),
  ),
  Question.choice(
    id: "ph-hotspot",
    category: Category.phone,
    difficulty: 2,
    ask: Tr(
      "Что делает режим модема (точка доступа) на телефоне?",
      "What does the phone's hotspot mode do?",
      "Telefondaki erişim noktası (hotspot) modu ne yapar?",
    ),
    right: Tr(
      "Раздаёт мобильный интернет другим устройствам",
      "Shares mobile internet with other devices",
      "Mobil interneti diğer cihazlarla paylaşır",
    ),
    wrong: [
      Tr(
        "Включает громкую связь",
        "Turns on the speakerphone",
        "Hoparlörü açar",
      ),
      Tr("Ускоряет зарядку", "Speeds up charging", "Şarjı hızlandırır"),
      Tr(
        "Блокирует все звонки",
        "Blocks all calls",
        "Bütün aramaları engeller",
      ),
    ],
    why: Tr(
      "Телефон становится маленьким Wi-Fi-роутером: ноутбук или планшет подключаются к нему и выходят в интернет через вашу мобильную сеть. Трафик тратится с вашего тарифа.",
      "The phone becomes a small Wi-Fi router: a laptop or tablet connects to it and goes online through your mobile network, using your data plan.",
      "Telefon küçük bir Wi-Fi modemine dönüşür: dizüstü bilgisayar ya da tablet ona bağlanır ve sizin mobil ağınız üzerinden internete çıkar. Kullanılan veri tarifenizden düşer.",
    ),
  ),
  Question.choice(
    id: "ph-dnd",
    category: Category.phone,
    difficulty: 1,
    ask: Tr(
      "Какой режим отключает звонки и уведомления, но может пропускать важные контакты?",
      "Which mode silences calls and notifications but can let important contacts through?",
      "Hangi mod aramaları ve bildirimleri susturur ama önemli kişilere izin verebilir?",
    ),
    right: Tr("«Не беспокоить»", "Do Not Disturb", "Rahatsız Etmeyin"),
    wrong: [
      Tr("Авиарежим", "Airplane mode", "Uçak modu"),
      Tr("Энергосбережение", "Battery saver", "Pil tasarrufu"),
      Tr("Режим модема", "Hotspot", "Erişim noktası"),
    ],
    why: Tr(
      "В режиме «Не беспокоить» телефон молчит, но в настройках можно разрешить звонки избранных людей или повторный звонок. Он есть и в iPhone, и в Android.",
      "In Do Not Disturb the phone stays quiet, but in settings you can allow calls from favourite people or repeated calls. Both iPhone and Android have it.",
      "Rahatsız Etmeyin modunda telefon sessiz kalır, ama ayarlardan sık kullanılan kişilerin ya da tekrar eden aramaların gelmesine izin verebilirsiniz. Hem iPhone'da hem Android'de vardır.",
    ),
  ),
  Question.compare(
    id: "ph-pin",
    category: Category.phone,
    difficulty: 2,
    ask: Tr(
      "Какой код блокировки труднее подобрать?",
      "Which screen lock code is harder to guess?",
      "Hangi ekran kilidi kodunu tahmin etmek daha zordur?",
    ),
    right: Tr(
      "Шесть случайных цифр",
      "Six random digits",
      "Rastgele altı rakam",
    ),
    other: Tr("Год рождения", "Your birth year", "Doğum yılınız"),
    why: Tr(
      "У шести цифр миллион вариантов, а год рождения — четыре цифры, которые многие знают или легко узнают из соцсетей.",
      "Six digits give a million combinations, while a birth year is four digits that many people know or can find on social media.",
      "Altı rakam bir milyon olasılık verir; doğum yılı ise birçok kişinin bildiği ya da sosyal medyadan kolayca öğrenebileceği dört rakamdır.",
    ),
  ),
  Question.choice(
    id: "ph-sim-pin",
    category: Category.phone,
    difficulty: 3,
    ask: Tr(
      "Зачем нужен PIN-код SIM-карты?",
      "What is a SIM card PIN for?",
      "SIM kart PIN kodu ne işe yarar?",
    ),
    right: Tr(
      "Чтобы вашей SIM не воспользовались в чужом телефоне",
      "So nobody can use your SIM in another phone",
      "SIM kartınız başka bir telefonda kullanılamasın diye",
    ),
    wrong: [
      Tr(
        "Чтобы ускорить мобильный интернет",
        "To speed up mobile internet",
        "Mobil interneti hızlandırmak için",
      ),
      Tr(
        "Чтобы платить в магазинах",
        "To pay in shops",
        "Mağazalarda ödeme yapmak için",
      ),
      Tr(
        "Чтобы разблокировать экран",
        "To unlock the screen",
        "Ekran kilidini açmak için",
      ),
    ],
    why: Tr(
      "Код экрана защищает телефон, а PIN SIM — саму карту. Без него вор вставит SIM в другой аппарат и получит ваши СМС с кодами. После трёх неверных попыток понадобится PUK-код.",
      "The screen code protects the phone; the SIM PIN protects the card itself. Without it a thief can put your SIM into another phone and receive your text codes. After three wrong tries you need the PUK code.",
      "Ekran kodu telefonu korur, SIM PIN'i ise kartın kendisini. O olmadan hırsız SIM kartınızı başka bir telefona takıp SMS kodlarınızı alabilir. Üç yanlış denemeden sonra PUK kodu gerekir.",
    ),
  ),
  Question.fact(
    id: "ph-esim",
    category: Category.phone,
    difficulty: 2,
    statement: Tr(
      "eSIM — это SIM-карта, встроенная в телефон: её не вставляют, а загружают профиль оператора.",
      "An eSIM is a SIM built into the phone: you do not insert it; the carrier's profile is downloaded.",
      "eSIM, telefona yerleşik bir SIM karttır: takılmaz, operatörün profili indirilir.",
    ),
    truth: true,
    why: Tr(
      "Правда. eSIM подключают по QR-коду или в приложении оператора. Так удобно держать два номера или взять местный тариф в поездке.",
      "Fact. An eSIM is set up with a QR code or the carrier's app. It makes it easy to have two numbers or get a local plan when travelling.",
      "Doğru. eSIM, bir QR kodla ya da operatörün uygulamasıyla kurulur. İki numara kullanmayı ya da seyahatte yerel bir tarife almayı kolaylaştırır.",
    ),
  ),
  Question.choice(
    id: "ph-roaming",
    category: Category.phone,
    difficulty: 2,
    ask: Tr(
      "Что такое роуминг?",
      "What is roaming?",
      "Dolaşım (roaming) nedir?",
    ),
    right: Tr(
      "Связь через сеть другого оператора, обычно за границей",
      "Using another carrier's network, usually abroad",
      "Genellikle yurt dışında başka bir operatörün ağını kullanmak",
    ),
    wrong: [
      Tr(
        "Бесплатный Wi-Fi в аэропорту",
        "Free Wi-Fi at the airport",
        "Havaalanında ücretsiz Wi-Fi",
      ),
      Tr(
        "Новая модель телефона",
        "A new phone model",
        "Yeni bir telefon modeli",
      ),
      Tr(
        "Перенос контактов на новый телефон",
        "Moving contacts to a new phone",
        "Kişileri yeni telefona taşımak",
      ),
    ],
    why: Tr(
      "В поездке телефон подключается к местному оператору-партнёру, и звонки с интернетом могут стоить заметно дороже. Перед поездкой проверьте тариф или отключите передачу данных в роуминге.",
      "When travelling the phone joins a local partner network, and calls and data can cost much more. Check your plan before the trip or turn off data roaming.",
      "Seyahatte telefon yerel bir ortak operatöre bağlanır; aramalar ve internet çok daha pahalı olabilir. Yolculuktan önce tarifenizi kontrol edin ya da veri dolaşımını kapatın.",
    ),
  ),
  Question.choice(
    id: "ph-5g",
    category: Category.phone,
    difficulty: 1,
    ask: Tr(
      "Что означает буква G в 4G и 5G?",
      "What does the G in 4G and 5G stand for?",
      "4G ve 5G'deki G harfi neyi ifade eder?",
    ),
    right: Tr("Поколение (generation)", "Generation", "Nesil (generation)"),
    wrong: [
      Tr("Гигабайт", "Gigabyte", "Gigabayt"),
      Tr.same("Google"),
      Tr("Геолокация", "Geolocation", "Konum (geolocation)"),
    ],
    why: Tr(
      "G — поколение мобильной связи. Каждое новое поколение быстрее: 4G принёс быстрый мобильный интернет, 5G ещё быстрее.",
      "G stands for generation of mobile networks. Each new generation is faster: 4G brought fast mobile internet, and 5G is faster still.",
      "G, mobil ağ neslini ifade eder. Her yeni nesil daha hızlıdır: 4G hızlı mobil interneti getirdi, 5G ise daha da hızlıdır.",
    ),
  ),
  Question.choice(
    id: "ph-backup",
    category: Category.phone,
    difficulty: 2,
    ask: Tr(
      "Куда проще всего сохранять копию фото и контактов с телефона?",
      "What is the easiest place to back up a phone's photos and contacts?",
      "Telefondaki fotoğrafları ve kişileri yedeklemenin en kolay yeri neresidir?",
    ),
    right: Tr(
      "В облако аккаунта: iCloud или Google",
      "To your account's cloud: iCloud or Google",
      "Hesabınızın bulutuna: iCloud ya da Google",
    ),
    wrong: [
      Tr("В СМС самому себе", "In a text to yourself", "Kendinize SMS olarak"),
      Tr("В кэш браузера", "In the browser cache", "Tarayıcı önbelleğine"),
      Tr(
        "Никуда: телефон хранит всё вечно",
        "Nowhere: the phone keeps it all forever",
        "Hiçbir yere: telefon her şeyi sonsuza dek saklar",
      ),
    ],
    why: Tr(
      "Включите резервное копирование в настройках аккаунта (iCloud на iPhone, Google на Android), и при потере телефона фото и контакты вернутся на новый. Бесплатное место ограничено, его можно докупить.",
      "Turn on backup in your account settings (iCloud on iPhone, Google on Android), and if you lose the phone your photos and contacts come back on the new one. Free space is limited, and you can buy more.",
      "Hesap ayarlarından yedeklemeyi açın (iPhone'da iCloud, Android'de Google); telefon kaybolursa fotoğraflar ve kişiler yenisine geri gelir. Ücretsiz alan sınırlıdır, ek alan satın alabilirsiniz.",
    ),
  ),
  Question.choice(
    id: "ph-sell",
    category: Category.phone,
    difficulty: 3,
    ask: Tr(
      "Что сделать перед продажей телефона?",
      "What should you do before selling your phone?",
      "Telefonunuzu satmadan önce ne yapmalısınız?",
    ),
    right: Tr(
      "Выйти из аккаунта Apple или Google и сбросить до заводских настроек",
      "Sign out of Apple or Google and reset to factory settings",
      "Apple ya da Google hesabından çıkıp fabrika ayarlarına sıfırlamak",
    ),
    wrong: [
      Tr(
        "Только удалить фото",
        "Just delete the photos",
        "Yalnızca fotoğrafları silmek",
      ),
      Tr("Снять чехол", "Take off the case", "Kılıfı çıkarmak"),
      Tr(
        "Ничего, покупатель сам разберётся",
        "Nothing, the buyer will sort it out",
        "Hiçbir şey, alıcı kendisi halleder",
      ),
    ],
    why: Tr(
      "Сброс стирает данные, а выход из аккаунта снимает защиту от кражи. Иначе новый владелец не сможет пользоваться телефоном: тот будет просить ваш пароль. И не забудьте вынуть SIM-карту.",
      "A reset erases your data, and signing out removes the anti-theft lock. Otherwise the new owner cannot use the phone because it will ask for your password. And do not forget to take out the SIM card.",
      "Sıfırlama verilerinizi siler, hesaptan çıkmak da hırsızlık korumasını kaldırır. Yoksa telefon parolanızı isteyeceği için yeni sahibi onu kullanamaz. SIM kartı çıkarmayı da unutmayın.",
    ),
  ),
  Question.fact(
    id: "ph-find",
    category: Category.phone,
    difficulty: 1,
    statement: Tr(
      "Потерянный включённый телефон можно найти на карте через аккаунт Apple или Google.",
      "A lost phone that is switched on can be found on a map through your Apple or Google account.",
      "Açık olan kayıp bir telefon, Apple ya da Google hesabı üzerinden haritada bulunabilir.",
    ),
    truth: true,
    why: Tr(
      "Правда, если функция поиска была включена. С другого устройства можно увидеть телефон на карте, заставить его звонить, заблокировать или стереть.",
      "Fact, if the find feature was turned on. From another device you can see the phone on a map, make it ring, lock it or erase it.",
      "Doğru, eğer bulma özelliği açıksa. Başka bir cihazdan telefonu haritada görebilir, çaldırabilir, kilitleyebilir ya da silebilirsiniz.",
    ),
  ),
  Question.choice(
    id: "ph-permissions",
    category: Category.phone,
    difficulty: 2,
    ask: Tr(
      "Приложение-фонарик просит доступ к контактам и микрофону. Как лучше поступить?",
      "A flashlight app asks for access to your contacts and microphone. What should you do?",
      "Bir el feneri uygulaması kişilerinize ve mikrofonunuza erişim istiyor. Ne yapmalısınız?",
    ),
    right: Tr(
      "Отказать: фонарику это не нужно",
      "Deny it: a flashlight does not need that",
      "Reddetmek: el fenerinin buna ihtiyacı yok",
    ),
    wrong: [
      Tr(
        "Разрешить всё, чтобы работало",
        "Allow everything so it works",
        "Çalışsın diye her şeye izin vermek",
      ),
      Tr(
        "Перезагрузить телефон",
        "Restart the phone",
        "Telefonu yeniden başlatmak",
      ),
      Tr("Выключить Wi-Fi", "Turn off Wi-Fi", "Wi-Fi'ı kapatmak"),
    ],
    why: Tr(
      "Давайте приложениям только те разрешения, что нужны для дела. Лишние доступы к контактам, микрофону или геопозиции — повод насторожиться. В настройках их можно отозвать в любой момент.",
      "Give apps only the permissions they need for the job. Extra access to contacts, the microphone or location is a warning sign. You can revoke it in settings at any time.",
      "Uygulamalara yalnızca işleri için gereken izinleri verin. Kişilere, mikrofona ya da konuma gereksiz erişim bir uyarı işaretidir. Bu izinleri ayarlardan istediğiniz an geri alabilirsiniz.",
    ),
  ),
  Question.fact(
    id: "ph-unknown-apps",
    category: Category.phone,
    difficulty: 2,
    statement: Tr(
      "Android по умолчанию не даёт ставить приложения не из магазина: для этого нужно отдельное разрешение.",
      "By default Android does not let you install apps from outside the store: it needs a separate permission.",
      "Android varsayılan olarak mağaza dışından uygulama kurulmasına izin vermez; bunun için ayrı bir izin gerekir.",
    ),
    truth: true,
    why: Tr(
      "Правда. Разрешение на установку неизвестных приложений дают отдельно браузеру или файловому менеджеру. Включайте его только для источника, которому доверяете.",
      "Fact. Permission to install unknown apps is given separately to a browser or file manager. Turn it on only for a source you trust.",
      "Doğru. Bilinmeyen uygulamaları yükleme izni bir tarayıcıya ya da dosya yöneticisine ayrıca verilir. Bunu yalnızca güvendiğiniz bir kaynak için açın.",
    ),
  ),
  Question.fact(
    id: "ph-lock-preview",
    category: Category.phone,
    difficulty: 3,
    statement: Tr(
      "Текст СМС с кодом может быть виден на заблокированном экране, если не скрыть содержимое уведомлений.",
      "The text of an SMS code can show on the lock screen unless you hide notification content.",
      "Bildirim içeriğini gizlemezseniz SMS kodunun metni kilit ekranında görünebilir.",
    ),
    truth: true,
    why: Tr(
      "Правда. Тогда код увидит любой, кто возьмёт телефон в руки. В настройках уведомлений можно показывать содержимое только после разблокировки.",
      "Fact. Then anyone who picks up your phone can see the code. In notification settings you can show content only after unlocking.",
      "Doğru. O zaman telefonunuzu eline alan herkes kodu görebilir. Bildirim ayarlarından içeriğin yalnızca kilit açıldıktan sonra gösterilmesini seçebilirsiniz.",
    ),
  ),
  Question.choice(
    id: "ph-cache",
    category: Category.phone,
    difficulty: 3,
    ask: Tr(
      "Что произойдёт, если на Android очистить кэш приложения?",
      "What happens when you clear an app's cache on Android?",
      "Android'de bir uygulamanın önbelleğini temizlerseniz ne olur?",
    ),
    right: Tr(
      "Удалятся временные файлы, а вход и данные останутся",
      "Temporary files go; your login and data stay",
      "Geçici dosyalar silinir; oturum ve veriler kalır",
    ),
    wrong: [
      Tr(
        "Приложение удалится",
        "The app is uninstalled",
        "Uygulama kaldırılır",
      ),
      Tr(
        "Сотрутся все фото в телефоне",
        "All photos on the phone are erased",
        "Telefondaki bütün fotoğraflar silinir",
      ),
      Tr(
        "Сбросится пароль от аккаунта",
        "Your account password is reset",
        "Hesap parolanız sıfırlanır",
      ),
    ],
    why: Tr(
      "Кэш — временные файлы для быстрой загрузки: картинки, превью. Его очистка освобождает место. А вот «Очистить данные» (хранилище) сбросит приложение как после установки.",
      "The cache is temporary files for faster loading, like images and previews. Clearing it frees up space. Clear data (storage), on the other hand, resets the app as if newly installed.",
      "Önbellek, daha hızlı yükleme için tutulan geçici dosyalardır: resimler, önizlemeler. Temizlemek yer açar. Verileri temizle (depolama) ise uygulamayı yeni kurulmuş gibi sıfırlar.",
    ),
  ),
  Question.choice(
    id: "ph-copy",
    category: Category.phone,
    difficulty: 1,
    ask: Tr(
      "Как на телефоне скопировать текст?",
      "How do you copy text on a phone?",
      "Telefonda metin nasıl kopyalanır?",
    ),
    right: Tr(
      "Подержать палец на слове, выделить и нажать «Копировать»",
      "Press and hold a word, select, then tap Copy",
      "Bir kelimeye basılı tutup seçmek, sonra Kopyala'ya dokunmak",
    ),
    wrong: [
      Tr("Встряхнуть телефон", "Shake the phone", "Telefonu sallamak"),
      Tr(
        "Нажать кнопку громкости",
        "Press a volume button",
        "Ses düğmesine basmak",
      ),
      Tr("Сделать снимок экрана", "Take a screenshot", "Ekran görüntüsü almak"),
    ],
    why: Tr(
      "Долгое нажатие выделяет слово, ползунками выделение расширяют, а в появившемся меню выбирают «Копировать». Вставить — тоже долгим нажатием в поле ввода.",
      "A long press selects a word, the handles extend the selection, and the menu that appears has Copy. To paste, long-press in a text field too.",
      "Uzun basış bir kelimeyi seçer, tutamaçlarla seçim genişletilir ve çıkan menüden Kopyala seçilir. Yapıştırmak için de metin alanına uzun basılır.",
    ),
  ),
  Question.choice(
    id: "ph-screen-time",
    category: Category.phone,
    difficulty: 2,
    ask: Tr(
      "Где на телефоне посмотреть, сколько времени вы провели в каждом приложении?",
      "Where can you see on your phone how much time you spent in each app?",
      "Telefonda her uygulamada ne kadar zaman geçirdiğinizi nerede görürsünüz?",
    ),
    right: Tr(
      "«Экранное время» или «Цифровое благополучие»",
      "Screen Time or Digital Wellbeing",
      "Ekran Süresi ya da Dijital Denge",
    ),
    wrong: [
      Tr("В «Галерее»", "In the Gallery", "Galeri'de"),
      Tr("В «Калькуляторе»", "In the Calculator", "Hesap Makinesi'nde"),
      Tr("В настройках Wi-Fi", "In Wi-Fi settings", "Wi-Fi ayarlarında"),
    ],
    why: Tr(
      "На iPhone это «Экранное время», на Android — «Цифровое благополучие». Там видно время по приложениям и сколько раз вы брали телефон, и можно поставить лимиты, например час в день на соцсети.",
      "On iPhone it is Screen Time, on Android Digital Wellbeing. They show time per app and how often you picked up the phone, and you can set limits, say an hour a day for social media.",
      "iPhone'da Ekran Süresi, Android'de Dijital Denge'dir. Uygulama başına süreyi ve telefonu kaç kez elinize aldığınızı gösterir; sınır da koyabilirsiniz, örneğin sosyal medya için günde bir saat.",
    ),
  ),
  Question.fact(
    id: "ph-android-linux",
    category: Category.phone,
    difficulty: 3,
    statement: Tr(
      "Android построен на ядре Linux.",
      "Android is built on the Linux kernel.",
      "Android, Linux çekirdeği üzerine kurulmuştur.",
    ),
    truth: true,
    why: Tr(
      "Правда. Ядро — самая глубокая часть системы: оно управляет памятью, процессором и устройствами. Поверх ядра Linux сделано всё остальное, что мы видим в Android.",
      "Fact. The kernel is the deepest part of a system: it manages memory, the processor and devices. Everything else we see in Android is built on top of the Linux kernel.",
      "Doğru. Çekirdek, sistemin en derin parçasıdır: belleği, işlemciyi ve aygıtları yönetir. Android'de gördüğümüz diğer her şey Linux çekirdeğinin üstüne kuruludur.",
    ),
  ),
  Question.choice(
    id: "ph-first-iphone",
    category: Category.phone,
    difficulty: 3,
    ask: Tr(
      "В каком году показали первый iPhone?",
      "In which year was the first iPhone unveiled?",
      "İlk iPhone hangi yıl tanıtıldı?",
    ),
    right: Tr.same("2007"),
    wrong: [Tr.same("1998"), Tr.same("2012"), Tr.same("2003")],
    why: Tr(
      "Стив Джобс показал первый iPhone в январе 2007 года. Первый телефон на Android вышел в 2008-м.",
      "Steve Jobs unveiled the first iPhone in January 2007. The first Android phone came out in 2008.",
      "Steve Jobs ilk iPhone'u Ocak 2007'de tanıttı. İlk Android telefon 2008'de çıktı.",
    ),
  ),
  Question.odd(
    id: "ph-parts-odd",
    category: Category.phone,
    difficulty: 1,
    group: Tr("части смартфона", "built into every smartphone", "her akıllı telefonun içinde vardır"),
    right: Tr("Флешка", "USB stick", "USB bellek"),
    wrong: [
      Tr("Камера", "Camera", "Kamera"),
      Tr("Микрофон", "Microphone", "Mikrofon"),
      Tr.same("GPS"),
    ],
    why: Tr(
      "Камера, микрофон и GPS есть внутри каждого смартфона. Флешка — отдельное устройство, которое вставляют в компьютер.",
      "A camera, a microphone and GPS are built into every smartphone. A USB stick is a separate device that you plug into a computer.",
      "Kamera, mikrofon ve GPS her akıllı telefonun içinde vardır. USB bellek ise bilgisayara takılan ayrı bir aygıttır.",
    ),
  ),
  Question.odd(
    id: "ph-os-odd",
    category: Category.phone,
    difficulty: 2,
    group: Tr("системы для смартфонов", "smartphone systems", "akıllı telefon sistemidir"),
    right: Tr.same("Windows"),
    wrong: [Tr.same("Android"), Tr.same("iOS"), Tr.same("HarmonyOS")],
    why: Tr(
      "Android, iOS и HarmonyOS — системы для смартфонов. Windows сегодня работает на компьютерах и ноутбуках.",
      "Android, iOS and HarmonyOS are smartphone systems. Today Windows runs on computers and laptops.",
      "Android, iOS ve HarmonyOS akıllı telefon sistemleridir. Windows ise bugün bilgisayarlarda ve dizüstülerde çalışır.",
    ),
  ),
  Question.compare(
    id: "ph-charger",
    category: Category.phone,
    difficulty: 2,
    ask: Tr(
      "Что обычно быстрее зарядит телефон?",
      "Which usually charges a phone faster?",
      "Hangisi telefonu genellikle daha hızlı şarj eder?",
    ),
    right: Tr(
      "Сетевая зарядка на 30 Вт",
      "A 30 W wall charger",
      "30 W'lık duvar şarj cihazı",
    ),
    other: Tr(
      "USB-порт старого компьютера",
      "A USB port on an old computer",
      "Eski bir bilgisayarın USB girişi",
    ),
    why: Tr(
      "Старые USB-порты компьютера дают около 2,5 Вт, а быстрая сетевая зарядка — в разы больше. Телефон сам берёт столько, сколько может безопасно принять.",
      "Old computer USB ports give about 2.5 W, while a fast wall charger gives many times more. The phone itself takes only as much as it can safely accept.",
      "Eski bilgisayar USB girişleri yaklaşık 2,5 W verir, hızlı bir duvar şarj cihazı ise kat kat fazlasını. Telefon yalnızca güvenle alabildiği kadarını çeker.",
    ),
  ),
  Question.choice(
    id: "ph-storage",
    category: Category.phone,
    difficulty: 1,
    ask: Tr(
      "Что обычно занимает больше всего места в памяти телефона?",
      "What usually takes up the most space on a phone?",
      "Telefon hafızasında genellikle en çok yeri ne kaplar?",
    ),
    right: Tr("Фото и видео", "Photos and videos", "Fotoğraflar ve videolar"),
    wrong: [
      Tr("Контакты", "Contacts", "Kişiler"),
      Tr("СМС", "Text messages", "SMS'ler"),
      Tr("Будильники", "Alarms", "Alarmlar"),
    ],
    why: Tr(
      "Минута видео в высоком качестве может весить сотни мегабайт, а тысяча контактов — меньше одного. Чтобы освободить место, перенесите фото и видео в облако или на компьютер.",
      "One minute of high-quality video can take hundreds of megabytes, while a thousand contacts take less than one. To free up space, move photos and videos to the cloud or a computer.",
      "Yüksek kalitede bir dakikalık video yüzlerce megabayt tutabilir, bin kişi ise bir megabayttan az. Yer açmak için fotoğraf ve videoları buluta ya da bilgisayara taşıyın.",
    ),
  ),
  Question.fact(
    id: "ph-update",
    category: Category.phone,
    difficulty: 1,
    statement: Tr(
      "Обновлять систему телефона стоит: обновления закрывают дыры в защите.",
      "It is worth updating your phone's system: updates close security holes.",
      "Telefonun sistemini güncellemeye değer: güncellemeler güvenlik açıklarını kapatır.",
    ),
    truth: true,
    why: Tr(
      "Правда. Через найденные уязвимости вредоносные программы могут получить доступ к телефону. Перед большим обновлением полезно сделать резервную копию.",
      "Fact. Malware can use known vulnerabilities to get into the phone. Before a big update it is wise to make a backup.",
      "Doğru. Kötü amaçlı yazılımlar bilinen açıklar üzerinden telefona erişebilir. Büyük bir güncellemeden önce yedek almak akıllıcadır.",
    ),
  ),
  Question.fact(
    id: "ph-public-usb",
    category: Category.phone,
    difficulty: 3,
    statement: Tr(
      "В аэропорту безопаснее заряжать телефон своим адаптером от розетки, а не от общего USB-гнезда.",
      "At an airport it is safer to charge your phone with your own adapter in a power socket than from a public USB port.",
      "Havaalanında telefonu halka açık USB girişi yerine kendi adaptörünüzle prizden şarj etmek daha güvenlidir.",
    ),
    truth: true,
    why: Tr(
      "Правда. Через USB идут не только ток, но и данные, и подменённое гнездо теоретически может пытаться получить доступ к телефону. Если телефон спросит, доверять ли этому компьютеру, ответьте «Нет».",
      "Fact. USB carries data as well as power, and a tampered port could in theory try to access the phone. If the phone asks whether to trust this computer, say no.",
      "Doğru. USB yalnızca elektrik değil veri de taşır; değiştirilmiş bir giriş teorik olarak telefona erişmeye çalışabilir. Telefon bu bilgisayara güvenilsin mi diye sorarsa hayır deyin.",
    ),
  ),
  Question.choice(
    id: "ph-one-ring",
    category: Category.phone,
    difficulty: 2,
    ask: Tr(
      "Незнакомый иностранный номер позвонил один раз и сбросил. Что лучше сделать?",
      "An unknown foreign number rang once and hung up. What should you do?",
      "Tanımadığınız yabancı bir numara bir kez çaldırıp kapattı. Ne yapmalısınız?",
    ),
    right: Tr("Не перезванивать", "Not call back", "Geri aramamak"),
    wrong: [
      Tr("Сразу перезвонить", "Call back at once", "Hemen geri aramak"),
      Tr(
        "Отправить СМС с паролем",
        "Send a text with your password",
        "Parolanızı SMS ile göndermek",
      ),
      Tr(
        "Звонить, пока не ответят",
        "Keep calling until they answer",
        "Cevap verene kadar aramak",
      ),
    ],
    why: Tr(
      "Это схема «один гудок»: мошенники ждут, что вы перезвоните на платный номер, и каждая минута спишется со счёта. Если это кто-то важный, он позвонит снова или напишет.",
      "This is the one-ring scam: criminals hope you call back a premium-rate number, and every minute is charged to you. Someone important will call again or write.",
      "Bu tek çaldırma dolandırıcılığıdır: dolandırıcılar ücretli bir numarayı geri aramanızı bekler ve her dakika hesabınızdan düşer. Önemli biri ise tekrar arar ya da yazar.",
    ),
  ),
  Question.compare(
    id: "ph-wifi-data",
    category: Category.phone,
    difficulty: 1,
    ask: Tr(
      "Что обычно не тратит трафик мобильного тарифа?",
      "Which usually does not use your mobile data allowance?",
      "Hangisi genellikle mobil tarifenizin internet kotasını harcamaz?",
    ),
    right: Tr("Домашний Wi-Fi", "Home Wi-Fi", "Ev Wi-Fi'ı"),
    other: Tr("Мобильный интернет 4G", "4G mobile data", "4G mobil internet"),
    why: Tr(
      "Через Wi-Fi телефон берёт интернет у роутера, а не у оператора связи. Большие обновления и видео удобнее качать дома по Wi-Fi.",
      "Over Wi-Fi the phone gets internet from the router, not from your mobile carrier. Big updates and videos are best downloaded at home on Wi-Fi.",
      "Wi-Fi üzerinden telefon interneti mobil operatörden değil modemden alır. Büyük güncellemeleri ve videoları evde Wi-Fi ile indirmek daha iyidir.",
    ),
  ),
  Question.choice(
    id: "ph-wireless-charge",
    category: Category.phone,
    difficulty: 3,
    ask: Tr(
      "Как работает беспроводная зарядка телефона?",
      "How does wireless phone charging work?",
      "Telefonun kablosuz şarjı nasıl çalışır?",
    ),
    right: Tr(
      "Магнитным полем между катушками в зарядке и телефоне",
      "With a magnetic field between coils in charger and phone",
      "Şarj cihazı ile telefondaki bobinler arasındaki manyetik alanla",
    ),
    wrong: [
      Tr("Через Wi-Fi", "Over Wi-Fi", "Wi-Fi üzerinden"),
      Tr("От солнечного света", "From sunlight", "Güneş ışığıyla"),
      Tr("Через Bluetooth", "Over Bluetooth", "Bluetooth üzerinden"),
    ],
    why: Tr(
      "Катушка в подставке создаёт переменное магнитное поле, а катушка в телефоне превращает его обратно в ток. Поэтому телефон кладут точно на центр. Самый распространённый стандарт называется Qi.",
      "A coil in the pad makes a changing magnetic field, and a coil in the phone turns it back into current. That is why the phone must sit right in the centre. The most common standard is called Qi.",
      "Şarj altlığındaki bobin değişken bir manyetik alan oluşturur, telefondaki bobin de onu tekrar akıma çevirir. Bu yüzden telefon tam ortaya konur. En yaygın standardın adı Qi'dir.",
    ),
  ),
  Question.choice(
    id: "ph-qr-camera",
    category: Category.phone,
    difficulty: 1,
    ask: Tr(
      "Чем на большинстве современных телефонов можно считать QR-код?",
      "What can scan a QR code on most modern phones?",
      "Çoğu modern telefonda QR kod ne ile okutulabilir?",
    ),
    right: Tr(
      "Обычной камерой",
      "The regular camera app",
      "Normal kamera uygulamasıyla",
    ),
    wrong: [
      Tr("Микрофоном", "The microphone", "Mikrofonla"),
      Tr(
        "Датчиком отпечатка",
        "The fingerprint sensor",
        "Parmak izi sensörüyle",
      ),
      Tr(
        "Только платной программой",
        "Only a paid app",
        "Yalnızca ücretli bir uygulamayla",
      ),
    ],
    why: Tr(
      "Наведите камеру на код, и появится ссылка. Прежде чем открыть её, посмотрите на адрес. Так же гости подключаются к вечеринкам vnxAIRconnect.",
      "Point the camera at the code and a link appears. Check the address before opening it. That is also how guests join vnxAIRconnect parties.",
      "Kamerayı koda doğrultun, bir bağlantı çıkar. Açmadan önce adrese bakın. Misafirler vnxAIRconnect partilerine de böyle katılır.",
    ),
  ),
  Question.odd(
    id: "ph-lock-odd",
    category: Category.phone,
    difficulty: 1,
    group: Tr("способы защитить телефон", "ways to protect a phone", "telefonu korur"),
    right: Tr("Свайп без кода", "Swipe with no code", "Kodsuz kaydırma"),
    wrong: [
      Tr("Отпечаток пальца", "Fingerprint", "Parmak izi"),
      Tr("PIN-код", "PIN code", "PIN kodu"),
      Tr("Распознавание лица", "Face recognition", "Yüz tanıma"),
    ],
    why: Tr(
      "Отпечаток, PIN-код и распознавание лица защищают телефон. Простой свайп без кода открывает его любому.",
      "A fingerprint, a PIN and face recognition protect the phone. A plain swipe with no code opens it for anyone.",
      "Parmak izi, PIN kodu ve yüz tanıma telefonu korur. Kodsuz basit bir kaydırma ise telefonu herkese açar.",
    ),
  ),
  Question.fact(
    id: "ph-messengers",
    category: Category.phone,
    difficulty: 2,
    statement: Tr(
      "Сообщения в мессенджерах вроде WhatsApp или Telegram идут через интернет, а не как обычные СМС.",
      "Messages in apps like WhatsApp or Telegram go over the internet, not as regular SMS.",
      "WhatsApp ya da Telegram gibi uygulamalardaki mesajlar normal SMS gibi değil, internet üzerinden gider.",
    ),
    truth: true,
    why: Tr(
      "Правда. Поэтому они работают через Wi-Fi, а за границей тратят только интернет-трафик. СМС же идут через сеть оператора и оплачиваются по тарифу.",
      "Fact. That is why they work over Wi-Fi and abroad use only data. SMS goes through the carrier's network and is charged by your plan.",
      "Doğru. Bu yüzden Wi-Fi üzerinden çalışırlar ve yurt dışında yalnızca internet harcarlar. SMS ise operatörün ağından gider ve tarifenize göre ücretlendirilir.",
    ),
  ),
  Question.choice(
    id: "ph-siri",
    category: Category.phone,
    difficulty: 1,
    ask: Tr(
      "Как зовут голосового помощника на iPhone?",
      "What is the iPhone's voice assistant called?",
      "iPhone'un sesli asistanının adı nedir?",
    ),
    right: Tr.same("Siri"),
    wrong: [Tr.same("Alexa"), Tr.same("Bixby"), Tr("Алиса", "Alice", "Alisa")],
    why: Tr(
      "Siri — помощник Apple. Alexa — от Amazon, Bixby — от Samsung, а «Алиса» — от Яндекса.",
      "Siri is Apple's assistant. Alexa is Amazon's, Bixby is Samsung's, and Alice is Yandex's.",
      "Siri, Apple'ın asistanıdır. Alexa Amazon'un, Bixby Samsung'un, Alisa ise Yandex'in asistanıdır.",
    ),
  ),
  Question.fact(
    id: "ph-brightness",
    category: Category.phone,
    difficulty: 1,
    statement: Tr(
      "Если убавить яркость экрана, телефон проработает дольше.",
      "Turning down screen brightness makes the phone last longer.",
      "Ekran parlaklığını azaltmak telefonun daha uzun dayanmasını sağlar.",
    ),
    truth: true,
    why: Tr(
      "Правда. Экран — один из главных потребителей энергии. Автояркость сама подстраивается под освещение и помогает экономить заряд.",
      "Fact. The screen is one of the biggest power users. Auto-brightness adjusts to the light around you and helps save battery.",
      "Doğru. Ekran en çok enerji harcayan parçalardan biridir. Otomatik parlaklık ortam ışığına uyum sağlar ve pil tasarrufuna yardım eder.",
    ),
  ),
  Question.choice(
    id: "ph-gloves",
    category: Category.phone,
    difficulty: 3,
    ask: Tr(
      "Почему сенсорный экран обычно не реагирует на палец в обычной перчатке?",
      "Why does a touchscreen usually ignore a finger in an ordinary glove?",
      "Dokunmatik ekran neden normal eldivenli parmağa genellikle tepki vermez?",
    ),
    right: Tr(
      "Экран чувствует электрические свойства пальца, а ткань мешает",
      "The screen senses the finger's electrical properties; fabric blocks them",
      "Ekran parmağın elektriksel özelliklerini algılar, kumaş buna engel olur",
    ),
    wrong: [
      Tr(
        "Экран реагирует только на тепло",
        "The screen reacts only to heat",
        "Ekran yalnızca sıcaklığa tepki verir",
      ),
      Tr(
        "Перчатка слишком лёгкая",
        "The glove is too light",
        "Eldiven çok hafiftir",
      ),
      Tr(
        "Экран видит только отпечатки",
        "The screen sees only fingerprints",
        "Ekran yalnızca parmak izlerini görür",
      ),
    ],
    why: Tr(
      "Ёмкостный экран замечает, как палец меняет электрическое поле над ним. Обычная ткань мешает, а у специальных перчаток для экранов на кончиках пальцев есть токопроводящие нити.",
      "A capacitive screen notices how a finger changes the electric field above it. Ordinary fabric gets in the way; special touchscreen gloves have conductive threads on the fingertips.",
      "Kapasitif ekran, parmağın üzerindeki elektrik alanını nasıl değiştirdiğini algılar. Normal kumaş buna engel olur; dokunmatik ekran eldivenlerinin parmak uçlarında ise iletken iplikler vardır.",
    ),
  ),
  Question.fact(
    id: "ph-old-updates",
    category: Category.phone,
    difficulty: 2,
    statement: Tr(
      "Старые телефоны со временем перестают получать обновления безопасности.",
      "Old phones eventually stop getting security updates.",
      "Eski telefonlar zamanla güvenlik güncellemesi almayı bırakır.",
    ),
    truth: true,
    why: Tr(
      "Правда. Производители поддерживают модель несколько лет. Потом новые дыры уже не закрывают, и для банка и почты такой телефон становится рискованным.",
      "Fact. Makers support a model for a number of years. After that, new holes are no longer fixed, and the phone becomes risky for banking and email.",
      "Doğru. Üreticiler bir modeli belirli bir süre destekler. Sonrasında yeni açıklar kapatılmaz ve telefon banka ile e-posta için riskli hâle gelir.",
    ),
  ),
  Question.fact(
    id: "ph-photo-location",
    category: Category.phone,
    difficulty: 3,
    statement: Tr(
      "В фотографии с телефона может быть записано место, где её сняли.",
      "A photo taken on a phone can contain the location where it was taken.",
      "Telefonla çekilen bir fotoğrafta çekildiği yerin konumu kayıtlı olabilir.",
    ),
    truth: true,
    why: Tr(
      "Правда. Если камере разрешён доступ к геопозиции, координаты сохраняются в данных снимка. Многие соцсети их удаляют, но при отправке самого файла они могут остаться.",
      "Fact. If the camera has location access, the coordinates are saved in the photo's data. Many social networks strip them, but they may remain when you send the file itself.",
      "Doğru. Kameranın konuma erişimi varsa koordinatlar fotoğrafın verilerine kaydedilir. Birçok sosyal ağ bunları siler, ama dosyanın kendisini gönderdiğinizde kalabilir.",
    ),
  ),
];
