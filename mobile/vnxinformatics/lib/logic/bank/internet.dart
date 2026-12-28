import '../core.dart';

/// Интернет и безопасность: пароли, мошенники, сеть, нейросети.
const internet = <Question>[
  Question.choice(
    id: "net-phishing",
    category: Category.internet,
    difficulty: 1,
    ask: Tr(
      "Что такое фишинг?",
      "What is phishing?",
      "Oltalama (phishing) nedir?",
    ),
    right: Tr(
      "Обман, чтобы выманить пароль или данные карты",
      "A trick to get your password or card details",
      "Parola ya da kart bilgilerini ele geçirmek için yapılan bir hile",
    ),
    wrong: [
      Tr(
        "Рыбалка в онлайн-игре",
        "Fishing in an online game",
        "Çevrim içi oyunda balık tutma",
      ),
      Tr(
        "Быстрый способ скачивать файлы",
        "A fast way to download files",
        "Dosya indirmenin hızlı bir yolu",
      ),
      Tr("Настройка Wi-Fi", "A Wi-Fi setting", "Bir Wi-Fi ayarı"),
    ],
    why: Tr(
      "Фишинг — мошенничество, когда письмо, сообщение или сайт притворяются банком, магазином или службой доставки, чтобы вы сами ввели пароль или данные карты.",
      "Phishing is a scam in which an email, message or website pretends to be a bank, shop or delivery service so that you type in your password or card details yourself.",
      "Oltalama, bir e-postanın, mesajın ya da sitenin banka, mağaza veya kargo şirketi gibi davrandığı dolandırıcılıktır; amaç parolanızı ya da kart bilgilerinizi kendinizin girmesidir.",
    ),
  ),
  Question.fact(
    id: "net-bank-sms",
    category: Category.internet,
    difficulty: 1,
    statement: Tr(
      "Если звонит сотрудник банка, ему можно назвать код из СМС — он ведь из банка.",
      "If a bank employee calls, you can tell them the code from a text message — they are from the bank, after all.",
      "Bankadan biri ararsa SMS ile gelen kodu ona söyleyebilirsiniz; ne de olsa bankadandır.",
    ),
    truth: false,
    why: Tr(
      "Миф. Настоящий банк никогда не просит код из СМС, пароль или CVV-код с обратной стороны карты. Положите трубку и сами позвоните по номеру на карте.",
      "Myth. A real bank never asks for a code from a text, your password or the CVV on the back of your card. Hang up and call the number on your card yourself.",
      "Yanlış. Gerçek bir banka asla SMS kodunu, parolanızı ya da kartın arkasındaki CVV kodunu istemez. Telefonu kapatın ve kartınızdaki numarayı kendiniz arayın.",
    ),
  ),
  Question.fact(
    id: "net-https",
    category: Category.internet,
    difficulty: 2,
    statement: Tr(
      "Если адрес сайта начинается с https://, значит, сайт точно не мошеннический.",
      "If a website address starts with https://, the site is definitely not a scam.",
      "Bir sitenin adresi https:// ile başlıyorsa, o site kesinlikle dolandırıcı değildir.",
    ),
    truth: false,
    why: Tr(
      "Миф. HTTPS лишь шифрует связь между вами и сайтом, чтобы её не подслушали. Мошенники тоже легко получают HTTPS для своих поддельных сайтов. Проверяйте сам адрес.",
      "Myth. HTTPS only encrypts the connection between you and the site so nobody can eavesdrop. Scammers easily get HTTPS for their fake sites too. Check the address itself.",
      "Yanlış. HTTPS yalnızca sizinle site arasındaki bağlantıyı şifreler, böylece kimse dinleyemez. Dolandırıcılar da sahte siteleri için kolayca HTTPS alır. Adresin kendisini kontrol edin.",
    ),
  ),
  Question.compare(
    id: "net-password-words",
    category: Category.internet,
    difficulty: 2,
    ask: Tr(
      "Какой пароль надёжнее?",
      "Which password is stronger?",
      "Hangi parola daha güçlüdür?",
    ),
    right: Tr(
      "лиса-трамвай-облако-кофе",
      "fox-tram-cloud-coffee",
      "tilki-tramvay-bulut-kahve",
    ),
    other: Tr.same("Qw3rty!"),
    why: Tr(
      "Длина важнее хитрых символов. Четыре случайных слова подряд подобрать гораздо труднее, чем короткий пароль, а запомнить — легче. А «Qw3rty!» — это чуть изменённый известный пароль qwerty.",
      "Length matters more than tricky symbols. Four random words in a row are much harder to guess than a short password, and easier to remember. Qw3rty! is just a tweak of the well-known password qwerty.",
      "Uzunluk, karmaşık sembollerden daha önemlidir. Arka arkaya dört rastgele kelimeyi tahmin etmek kısa bir parolayı tahmin etmekten çok daha zordur, hatırlamak da daha kolaydır. Qw3rty! ise bilinen qwerty parolasının biraz değiştirilmiş hâlidir.",
    ),
  ),
  Question.fact(
    id: "net-password-reuse",
    category: Category.internet,
    difficulty: 1,
    statement: Tr(
      "Один и тот же пароль удобно и безопасно ставить на все сайты.",
      "Using the same password on every site is convenient and safe.",
      "Her sitede aynı parolayı kullanmak hem pratik hem güvenlidir.",
    ),
    truth: false,
    why: Tr(
      "Миф. Если один сайт взломают, мошенники попробуют этот пароль везде — в почте, соцсетях, банке. Для каждого сайта нужен свой пароль, а помнить их поможет менеджер паролей.",
      "Myth. If one site is hacked, criminals will try that password everywhere: your email, social media, bank. Each site needs its own password, and a password manager can remember them for you.",
      "Yanlış. Bir site hacklenirse dolandırıcılar o parolayı her yerde dener: e-postanızda, sosyal medyada, bankada. Her site için ayrı parola gerekir; bunları hatırlamak için parola yöneticisi kullanılabilir.",
    ),
  ),
  Question.choice(
    id: "net-2fa",
    category: Category.internet,
    difficulty: 2,
    ask: Tr(
      "Что даёт двухфакторная аутентификация?",
      "What does two-factor authentication give you?",
      "İki faktörlü kimlik doğrulama ne sağlar?",
    ),
    right: Tr(
      "Даже зная пароль, без второго шага не войти",
      "Even with your password, nobody gets in without the second step",
      "Parolayı bilen biri bile ikinci adım olmadan giremez",
    ),
    wrong: [
      Tr(
        "Интернет работает вдвое быстрее",
        "The internet runs twice as fast",
        "İnternet iki kat hızlı çalışır",
      ),
      Tr(
        "Пароль больше не нужен",
        "You no longer need a password",
        "Artık parolaya gerek kalmaz",
      ),
      Tr(
        "Аккаунт открывается на двух телефонах",
        "The account opens on two phones",
        "Hesap iki telefonda açılır",
      ),
    ],
    why: Tr(
      "Кроме пароля нужен второй шаг: код из приложения, СМС или подтверждение на телефоне. Одного украденного пароля мошеннику уже мало.",
      "Besides the password you need a second step: a code from an app or a text, or a confirmation on your phone. A stolen password alone is no longer enough.",
      "Paroladan başka ikinci bir adım gerekir: bir uygulamadan ya da SMS'ten gelen kod veya telefonda onay. Çalınan parola tek başına artık yetmez.",
    ),
  ),
  Question.compare(
    id: "net-2fa-app",
    category: Category.internet,
    difficulty: 3,
    ask: Tr(
      "Какой второй шаг входа надёжнее?",
      "Which second sign-in step is safer?",
      "Hangi ikinci giriş adımı daha güvenlidir?",
    ),
    right: Tr(
      "Код из приложения-аутентификатора",
      "A code from an authenticator app",
      "Doğrulama uygulamasından gelen kod",
    ),
    other: Tr("Код из СМС", "A code by text message", "SMS ile gelen kod"),
    why: Tr(
      "СМС можно перехватить, например если мошенник перевыпустит вашу SIM-карту. Код из приложения создаётся прямо на телефоне и никуда не передаётся. Но и СМС намного лучше, чем ничего.",
      "A text message can be intercepted, for example if a criminal gets a copy of your SIM card. An app code is generated right on your phone and is never sent anywhere. Still, a text code is much better than nothing.",
      "SMS ele geçirilebilir; örneğin bir dolandırıcı SIM kartınızın yenisini çıkarttırırsa. Uygulama kodu doğrudan telefonunuzda üretilir ve hiçbir yere gönderilmez. Yine de SMS kodu hiç yoktan çok daha iyidir.",
    ),
  ),
  Question.fact(
    id: "net-incognito",
    category: Category.internet,
    difficulty: 3,
    statement: Tr(
      "В режиме инкогнито никто не видит, какие сайты вы открываете: ни провайдер, ни работодатель.",
      "In incognito mode nobody can see which sites you visit — not your internet provider, not your employer.",
      "Gizli modda hangi siteleri açtığınızı kimse göremez: ne internet sağlayıcınız ne de işvereniniz.",
    ),
    truth: false,
    why: Tr(
      "Миф. Инкогнито лишь не сохраняет историю и файлы cookie на этом устройстве. Провайдер, администратор сети и сами сайты по-прежнему видят ваши посещения.",
      "Myth. Incognito only avoids saving history and cookies on this device. Your provider, the network administrator and the sites themselves can still see your visits.",
      "Yanlış. Gizli mod yalnızca bu cihazda geçmişi ve çerezleri kaydetmez. Sağlayıcınız, ağ yöneticisi ve sitelerin kendisi ziyaretlerinizi yine görebilir.",
    ),
  ),
  Question.choice(
    id: "net-domain",
    category: Category.internet,
    difficulty: 3,
    ask: Tr(
      "Какой из адресов на самом деле принадлежит сайту example.com?",
      "Which of these addresses really belongs to example.com?",
      "Bu adreslerden hangisi gerçekten example.com sitesine aittir?",
    ),
    right: Tr.same("shop.example.com"),
    wrong: [
      Tr.same("example.com.secure-login.net"),
      Tr.same("example-com.net"),
      Tr.same("examp1e.com"),
    ],
    why: Tr(
      "Хозяина сайта показывают последние части имени, перед первым знаком /: у shop.example.com это example.com. У example.com.secure-login.net хозяин — secure-login.net, а в examp1e.com вместо буквы l стоит единица.",
      "The owner is shown by the last parts of the name, before the first / sign: for shop.example.com it is example.com. For example.com.secure-login.net the owner is secure-login.net, and examp1e.com has a 1 instead of the letter l.",
      "Sitenin sahibini, ilk / işaretinden önceki adın son kısımları gösterir: shop.example.com için bu example.com'dur. example.com.secure-login.net'in sahibi secure-login.net'tir; examp1e.com'da ise l harfi yerine 1 rakamı vardır.",
    ),
  ),
  Question.choice(
    id: "net-urgent",
    category: Category.internet,
    difficulty: 1,
    ask: Tr(
      "Какой признак чаще всего выдаёт мошенническое сообщение?",
      "Which sign most often gives away a scam message?",
      "Dolandırıcılık mesajını en çok hangi işaret ele verir?",
    ),
    right: Tr(
      "Спешка: «аккаунт заблокируют через час»",
      "Urgency: your account will be blocked in an hour",
      "Aciliyet: hesabınız bir saat içinde kapatılacak",
    ),
    wrong: [
      Tr("Вежливое приветствие", "A polite greeting", "Kibar bir selamlama"),
      Tr(
        "Сообщение пришло днём",
        "It arrived during the day",
        "Gündüz gelmiş olması",
      ),
      Tr("В письме есть логотип", "It has a logo", "Bir logo içermesi"),
    ],
    why: Tr(
      "Мошенники торопят, чтобы вы не успели подумать: «срочно», «последнее предупреждение», «приз — только сегодня». Логотип подделать легко, так что он ничего не доказывает.",
      "Scammers rush you so you do not stop to think: urgent, final warning, prize for today only. A logo is easy to fake, so it proves nothing.",
      "Dolandırıcılar düşünmeye vaktiniz olmasın diye acele ettirir: acil, son uyarı, ödül yalnızca bugün. Logo kolayca taklit edilir, bu yüzden hiçbir şey kanıtlamaz.",
    ),
  ),
  Question.fact(
    id: "net-prize",
    category: Category.internet,
    difficulty: 1,
    statement: Tr(
      "Если пишут, что вы выиграли приз и нужно лишь оплатить доставку, — это почти наверняка обман.",
      "If a message says you won a prize and only need to pay for delivery, it is almost certainly a scam.",
      "Bir ödül kazandığınızı ve yalnızca kargo ücretini ödemeniz gerektiğini söyleyen mesaj neredeyse kesinlikle dolandırıcılıktır.",
    ),
    truth: true,
    why: Tr(
      "Правда. Это классическая схема: «доставка» стоит немного, но мошенники получают данные вашей карты. За настоящий приз платить не нужно.",
      "Fact. It is a classic scheme: the delivery fee is small, but the scammers get your card details. A real prize does not ask you to pay for it.",
      "Doğru. Bu klasik bir yöntemdir: kargo ücreti küçüktür ama dolandırıcılar kart bilgilerinizi ele geçirir. Gerçek bir ödül için para ödemeniz istenmez.",
    ),
  ),
  Question.fact(
    id: "net-voice",
    category: Category.internet,
    difficulty: 2,
    statement: Tr(
      "Если голос в трубке очень похож на голос родственника, значит, звонит точно он.",
      "If the voice on the phone sounds just like a relative, it must really be them.",
      "Telefondaki ses bir yakınınızın sesine çok benziyorsa, arayan kesinlikle odur.",
    ),
    truth: false,
    why: Tr(
      "Миф. Нейросети умеют подделывать голос по короткой записи. Если «родственник» срочно просит денег, перезвоните ему сами по известному номеру или задайте вопрос, ответ на который знаете только вы двое.",
      "Myth. AI can fake a voice from a short recording. If a relative urgently asks for money, call them back on a number you know or ask a question only the two of you can answer.",
      "Yanlış. Yapay zekâ, kısa bir kayıttan sesi taklit edebilir. Bir yakınınız acilen para isterse onu bildiğiniz numaradan kendiniz arayın ya da yalnızca ikinizin bildiği bir soru sorun.",
    ),
  ),
  Question.fact(
    id: "net-ai-facts",
    category: Category.internet,
    difficulty: 1,
    statement: Tr(
      "Чат-боты с искусственным интеллектом иногда уверенно выдумывают факты.",
      "AI chatbots sometimes make up facts with full confidence.",
      "Yapay zekâ sohbet botları bazen kendinden emin bir şekilde bilgi uydurur.",
    ),
    truth: true,
    why: Tr(
      "Правда. Нейросеть подбирает правдоподобный текст и может ошибиться в датах, цифрах или ссылках. Важное проверяйте по надёжным источникам.",
      "Fact. An AI model puts together plausible text and can get dates, numbers or links wrong. Check anything important in reliable sources.",
      "Doğru. Yapay zekâ akla yatkın bir metin üretir ve tarihlerde, sayılarda ya da bağlantılarda yanılabilir. Önemli şeyleri güvenilir kaynaklardan kontrol edin.",
    ),
  ),
  Question.odd(
    id: "net-browser-odd",
    category: Category.internet,
    difficulty: 1,
    group: Tr("браузеры", "web browsers", "web tarayıcısıdır"),
    right: Tr.same("Windows"),
    wrong: [Tr.same("Chrome"), Tr.same("Firefox"), Tr.same("Safari")],
    why: Tr(
      "Chrome, Firefox и Safari — браузеры, программы для открытия сайтов. Windows — операционная система.",
      "Chrome, Firefox and Safari are web browsers, programs for opening websites. Windows is an operating system.",
      "Chrome, Firefox ve Safari web tarayıcılarıdır; siteleri açan programlardır. Windows ise bir işletim sistemidir.",
    ),
  ),
  Question.choice(
    id: "net-browser-search",
    category: Category.internet,
    difficulty: 2,
    ask: Tr(
      "Чем браузер отличается от поисковика?",
      "How is a browser different from a search engine?",
      "Tarayıcı ile arama motoru arasındaki fark nedir?",
    ),
    right: Tr(
      "Браузер — программа, поисковик — сайт для поиска",
      "A browser is a program; a search engine is a site",
      "Tarayıcı bir programdır, arama motoru bir sitedir",
    ),
    wrong: [
      Tr("Это одно и то же", "They are the same thing", "İkisi aynı şeydir"),
      Tr(
        "Браузер работает только без интернета",
        "A browser works only offline",
        "Tarayıcı yalnızca internetsiz çalışır",
      ),
      Tr(
        "Поисковик ставят на компьютер с диска",
        "A search engine is installed from a disc",
        "Arama motoru bilgisayara diskten kurulur",
      ),
    ],
    why: Tr(
      "Браузер (Chrome, Safari, Firefox) открывает любые сайты. Поисковик (Google, Bing, Яндекс) — один из таких сайтов: он ищет другие сайты.",
      "A browser (Chrome, Safari, Firefox) opens any website. A search engine (Google, Bing, Yandex) is one of those sites; it finds other sites.",
      "Tarayıcı (Chrome, Safari, Firefox) her türlü siteyi açar. Arama motoru (Google, Bing, Yandex) bu sitelerden biridir; başka siteleri bulur.",
    ),
  ),
  Question.fact(
    id: "net-wifi-internet",
    category: Category.internet,
    difficulty: 1,
    statement: Tr(
      "Wi-Fi и интернет — это одно и то же.",
      "Wi-Fi and the internet are the same thing.",
      "Wi-Fi ve internet aynı şeydir.",
    ),
    truth: false,
    why: Tr(
      "Миф. Wi-Fi — беспроводная связь между устройством и роутером. Интернет приходит в роутер по кабелю или мобильной сети. Wi-Fi может работать, даже когда интернета нет.",
      "Myth. Wi-Fi is the wireless link between your device and the router. The internet reaches the router by cable or mobile network. Wi-Fi can work even when there is no internet.",
      "Yanlış. Wi-Fi, cihazınızla modem arasındaki kablosuz bağlantıdır. İnternet modeme kabloyla ya da mobil ağla gelir. İnternet olmasa bile Wi-Fi çalışabilir.",
    ),
  ),
  Question.choice(
    id: "net-public-wifi",
    category: Category.internet,
    difficulty: 2,
    ask: Tr(
      "Как безопаснее пользоваться бесплатным Wi-Fi в кафе?",
      "What is the safer way to use free Wi-Fi in a café?",
      "Kafedeki ücretsiz Wi-Fi'ı kullanmanın daha güvenli yolu hangisidir?",
    ),
    right: Tr(
      "Для банка и покупок взять мобильный интернет",
      "Use mobile data for banking and shopping",
      "Banka ve alışveriş için mobil veri kullanmak",
    ),
    wrong: [
      Tr(
        "Сообщить пароль от почты сотруднику кафе",
        "Give your email password to the café staff",
        "E-posta parolanızı kafe çalışanına vermek",
      ),
      Tr(
        "Снять блокировку экрана телефона",
        "Remove the phone's screen lock",
        "Telefonun ekran kilidini kaldırmak",
      ),
      Tr(
        "Скачать как можно больше файлов",
        "Download as many files as you can",
        "Olabildiğince çok dosya indirmek",
      ),
    ],
    why: Tr(
      "В открытой сети владелец точки и другие посетители могут видеть часть трафика, а мошенники создают поддельные сети с похожим названием. Для банка и покупок надёжнее мобильный интернет или VPN.",
      "On an open network, the hotspot owner and other visitors may see some of your traffic, and scammers set up fake networks with similar names. For banking and shopping, mobile data or a VPN is safer.",
      "Açık ağda erişim noktasının sahibi ve diğer kişiler trafiğinizin bir kısmını görebilir; dolandırıcılar da benzer adlı sahte ağlar kurar. Banka ve alışveriş için mobil veri ya da VPN daha güvenlidir.",
    ),
  ),
  Question.choice(
    id: "net-cookie",
    category: Category.internet,
    difficulty: 2,
    ask: Tr(
      "Что такое файлы cookie?",
      "What are cookies on websites?",
      "Sitelerdeki çerezler (cookie) nedir?",
    ),
    right: Tr(
      "Небольшие записи, которые сайт хранит в браузере",
      "Small records a site keeps in your browser",
      "Bir sitenin tarayıcınızda sakladığı küçük kayıtlar",
    ),
    wrong: [
      Tr(
        "Вирусы из интернета",
        "Viruses from the internet",
        "İnternetten gelen virüsler",
      ),
      Tr(
        "Реклама в виде печенья",
        "Ads shaped like biscuits",
        "Kurabiye şeklinde reklamlar",
      ),
      Tr("Пароли от Wi-Fi", "Wi-Fi passwords", "Wi-Fi parolaları"),
    ],
    why: Tr(
      "Cookie помогают сайту помнить вас: что вы вошли в аккаунт, что лежит в корзине, какой язык выбран. Их также используют для рекламы, поэтому сайты спрашивают согласие.",
      "Cookies help a site remember you: that you are signed in, what is in your basket, which language you chose. They are also used for advertising, which is why sites ask for consent.",
      "Çerezler sitenin sizi hatırlamasına yardım eder: hesaba girdiğinizi, sepette ne olduğunu, hangi dili seçtiğinizi. Reklam için de kullanılırlar; siteler bu yüzden onay ister.",
    ),
  ),
  Question.choice(
    id: "net-at",
    category: Category.internet,
    difficulty: 1,
    ask: Tr(
      "Какой знак обязательно есть в адресе электронной почты?",
      "Which character is always in an email address?",
      "E-posta adresinde mutlaka hangi işaret bulunur?",
    ),
    right: Tr.same("@"),
    wrong: [Tr.same("#"), Tr.same("%"), Tr.same("&")],
    why: Tr(
      "Знак @ отделяет имя ящика от адреса почтового сервиса: anna@example.com. По-русски его часто называют «собака».",
      "The @ sign separates the mailbox name from the mail service: anna@example.com. In English it is read as at.",
      "@ işareti, posta kutusunun adını posta hizmetinin adresinden ayırır: anna@example.com. Türkçede ona et işareti denir.",
    ),
  ),
  Question.fact(
    id: "net-spoof",
    category: Category.internet,
    difficulty: 3,
    statement: Tr(
      "Имя отправителя в письме можно подделать: письмо «от банка» могли отправить мошенники.",
      "The sender's name in an email can be faked: a message from your bank may have been sent by scammers.",
      "E-postadaki gönderen adı taklit edilebilir: bankadan geliyor gibi görünen bir mesajı dolandırıcılar göndermiş olabilir.",
    ),
    truth: true,
    why: Tr(
      "Правда. Имя отправителя пишет сам отправитель, а адрес бывает похож на настоящий. Не переходите по ссылкам из письма — откройте сайт или приложение банка сами.",
      "Fact. The sender writes the display name themselves, and the address can look like the real one. Do not follow links in the email; open the bank's site or app yourself.",
      "Doğru. Gönderen adını gönderen kişi kendisi yazar, adres de gerçeğine benzeyebilir. E-postadaki bağlantılara tıklamayın; bankanın sitesini ya da uygulamasını kendiniz açın.",
    ),
  ),
  Question.choice(
    id: "net-ransomware",
    category: Category.internet,
    difficulty: 3,
    ask: Tr(
      "Что делает программа-вымогатель?",
      "What does ransomware do?",
      "Fidye yazılımı ne yapar?",
    ),
    right: Tr(
      "Шифрует файлы и требует выкуп",
      "Encrypts files and demands a ransom",
      "Dosyaları şifreler ve fidye ister",
    ),
    wrong: [
      Tr(
        "Ускоряет компьютер за деньги",
        "Speeds up your computer for a fee",
        "Para karşılığında bilgisayarı hızlandırır",
      ),
      Tr(
        "Показывает рекламу в браузере",
        "Shows ads in the browser",
        "Tarayıcıda reklam gösterir",
      ),
      Tr(
        "Удаляет только старые фото",
        "Deletes only old photos",
        "Yalnızca eski fotoğrafları siler",
      ),
    ],
    why: Tr(
      "Вымогатель делает файлы нечитаемыми и просит заплатить за ключ. Даже после оплаты файлы могут не вернуть. Лучшая защита — свежие резервные копии и обновления.",
      "Ransomware makes your files unreadable and asks for payment for the key. Even after paying you may not get them back. The best protection is fresh backups and updates.",
      "Fidye yazılımı dosyaları okunamaz hâle getirir ve anahtar için para ister. Ödeme yapsanız bile dosyalar geri gelmeyebilir. En iyi koruma güncel yedekler ve güncellemelerdir.",
    ),
  ),
  Question.odd(
    id: "net-malware-odd",
    category: Category.internet,
    difficulty: 3,
    group: Tr("вредоносные программы", "kinds of malware", "kötü amaçlı yazılımdır"),
    right: Tr("Брандмауэр", "Firewall", "Güvenlik duvarı"),
    wrong: [
      Tr("Троян", "Trojan", "Truva atı"),
      Tr("Червь", "Worm", "Solucan"),
      Tr("Шпионская программа", "Spyware", "Casus yazılım"),
    ],
    why: Tr(
      "Троян, червь и шпионская программа — виды вредоносных программ. Брандмауэр (файрвол), наоборот, защищает: он решает, каким программам можно выходить в сеть.",
      "A trojan, a worm and spyware are kinds of malware. A firewall does the opposite: it protects you by deciding which programs may use the network.",
      "Truva atı, solucan ve casus yazılım kötü amaçlı yazılım türleridir. Güvenlik duvarı ise tersine korur: hangi programların ağa çıkabileceğine karar verir.",
    ),
  ),
  Question.choice(
    id: "net-captcha",
    category: Category.internet,
    difficulty: 2,
    ask: Tr(
      "Зачем сайты просят выбрать картинки со светофорами или ввести буквы с картинки?",
      "Why do sites ask you to pick pictures with traffic lights or type letters from an image?",
      "Siteler neden trafik ışığı olan resimleri seçmenizi ya da resimdeki harfleri yazmanızı ister?",
    ),
    right: Tr(
      "Чтобы отличить человека от бота",
      "To tell a human from a bot",
      "İnsanı bottan ayırmak için",
    ),
    wrong: [
      Tr(
        "Чтобы проверить зрение",
        "To test your eyesight",
        "Görme yeteneğinizi ölçmek için",
      ),
      Tr(
        "Чтобы ускорить загрузку",
        "To make the page load faster",
        "Sayfayı daha hızlı yüklemek için",
      ),
      Tr(
        "Чтобы сохранить пароль",
        "To save your password",
        "Parolanızı kaydetmek için",
      ),
    ],
    why: Tr(
      "Это капча (CAPTCHA) — тест, который легко пройти человеку и трудно программе. Он защищает сайты от спама и автоматических атак.",
      "This is a CAPTCHA — a test that is easy for people and hard for programs. It protects sites from spam and automated attacks.",
      "Buna CAPTCHA denir: insanlar için kolay, programlar için zor bir testtir. Siteleri spamdan ve otomatik saldırılardan korur.",
    ),
  ),
  Question.choice(
    id: "net-ads",
    category: Category.internet,
    difficulty: 2,
    ask: Tr(
      "Как отличить рекламу в результатах поиска?",
      "How can you spot ads in search results?",
      "Arama sonuçlarındaki reklamları nasıl ayırt edersiniz?",
    ),
    right: Tr(
      "По пометке «Реклама» или «Спонсор»",
      "By a label like Ad or Sponsored",
      "Reklam ya da Sponsorlu etiketinden",
    ),
    wrong: [
      Tr(
        "Реклама всегда внизу страницы",
        "Ads are always at the bottom",
        "Reklamlar hep sayfanın altındadır",
      ),
      Tr(
        "Реклама всегда на английском",
        "Ads are always in English",
        "Reklamlar hep İngilizcedir",
      ),
      Tr(
        "В поиске рекламы не бывает",
        "Search results never have ads",
        "Arama sonuçlarında reklam olmaz",
      ),
    ],
    why: Tr(
      "Поисковики помечают платные ссылки, и они часто стоят первыми. Мошенники иногда покупают рекламу, чтобы поддельный сайт оказался выше настоящего.",
      "Search engines mark paid links, and they often come first. Scammers sometimes buy ads so that a fake site appears above the real one.",
      "Arama motorları ücretli bağlantıları işaretler ve bunlar çoğu zaman en üstte olur. Dolandırıcılar bazen sahte siteleri gerçeğinin üstünde çıksın diye reklam satın alır.",
    ),
  ),
  Question.fact(
    id: "net-qr",
    category: Category.internet,
    difficulty: 2,
    statement: Tr(
      "QR-код на плакате или в письме всегда безопасен: это просто картинка.",
      "A QR code on a poster or in an email is always safe: it is just a picture.",
      "Bir afişteki ya da e-postadaki QR kod her zaman güvenlidir: sadece bir resimdir.",
    ),
    truth: false,
    why: Tr(
      "Миф. QR-код — это ссылка, и она может вести на поддельный сайт. Мошенники даже наклеивают свои коды поверх настоящих — например, на парковках. Смотрите, какой адрес открывается.",
      "Myth. A QR code is a link, and it can lead to a fake site. Scammers even stick their own codes over real ones, for example at parking meters. Check which address opens.",
      "Yanlış. QR kod bir bağlantıdır ve sahte bir siteye götürebilir. Dolandırıcılar kendi kodlarını gerçeklerinin üstüne bile yapıştırır, örneğin otoparklarda. Hangi adresin açıldığına bakın.",
    ),
  ),
  Question.choice(
    id: "net-dns",
    category: Category.internet,
    difficulty: 3,
    ask: Tr("Что делает DNS?", "What does DNS do?", "DNS ne yapar?"),
    right: Tr(
      "Переводит имя сайта в IP-адрес сервера",
      "Turns a site name into a server's IP address",
      "Site adını sunucunun IP adresine çevirir",
    ),
    wrong: [
      Tr("Шифрует пароли", "Encrypts passwords", "Parolaları şifreler"),
      Tr("Хранит фотографии", "Stores photos", "Fotoğraf saklar"),
      Tr(
        "Ускоряет процессор",
        "Speeds up the processor",
        "İşlemciyi hızlandırır",
      ),
    ],
    why: Tr(
      "Компьютеры находят друг друга по числовым IP-адресам. DNS — как телефонная книга: по имени вроде example.com он находит нужный адрес.",
      "Computers find each other by numeric IP addresses. DNS works like a phone book: it looks up the address for a name like example.com.",
      "Bilgisayarlar birbirini sayısal IP adresleriyle bulur. DNS bir telefon rehberi gibidir: example.com gibi bir adın adresini bulur.",
    ),
  ),
  Question.fact(
    id: "net-ip",
    category: Category.internet,
    difficulty: 2,
    statement: Tr(
      "У каждого устройства в сети есть адрес из чисел — IP-адрес.",
      "Every device on a network has an address made of numbers, called an IP address.",
      "Ağdaki her cihazın sayılardan oluşan bir adresi vardır: IP adresi.",
    ),
    truth: true,
    why: Tr(
      "Правда. Например, 192.168.1.10 — адрес в домашней сети. По IP-адресам данные находят дорогу к нужному устройству.",
      "Fact. For example, 192.168.1.10 is an address in a home network. Data finds its way to the right device by IP addresses.",
      "Doğru. Örneğin 192.168.1.10 bir ev ağındaki adrestir. Veriler doğru cihaza IP adresleri sayesinde ulaşır.",
    ),
  ),
  Question.choice(
    id: "net-mbit",
    category: Category.internet,
    difficulty: 3,
    ask: Tr(
      "Тариф обещает 100 Мбит/с. Примерно сколько мегабайт в секунду можно скачать?",
      "Your plan promises 100 Mbit/s. Roughly how many megabytes per second can you download?",
      "Tarifeniz 100 Mbit/sn vaat ediyor. Saniyede yaklaşık kaç megabayt indirebilirsiniz?",
    ),
    right: Tr.same("12"),
    wrong: [Tr.same("100"), Tr.same("800"), Tr.same("1")],
    why: Tr(
      "Скорость меряют в мегабитах, а файлы — в мегабайтах. В байте 8 бит, так что 100 Мбит/с — это примерно 12 МБ/с, а на деле чуть меньше.",
      "Speed is measured in megabits, but files in megabytes. A byte is 8 bits, so 100 Mbit/s is about 12 MB/s, and a little less in practice.",
      "Hız megabit, dosyalar ise megabayt ile ölçülür. Bir bayt 8 bittir; yani 100 Mbit/sn yaklaşık 12 MB/sn eder, pratikte biraz daha az.",
    ),
  ),
  Question.compare(
    id: "net-cable",
    category: Category.internet,
    difficulty: 2,
    ask: Tr(
      "Какое подключение обычно стабильнее?",
      "Which connection is usually more stable?",
      "Hangi bağlantı genellikle daha kararlıdır?",
    ),
    right: Tr("Кабель (Ethernet)", "A cable (Ethernet)", "Kablo (Ethernet)"),
    other: Tr.same("Wi-Fi"),
    why: Tr(
      "Сигнал по кабелю не ослабевает из-за стен и соседних сетей, поэтому связь ровнее. Для телевизора или игровой приставки рядом с роутером кабель — хороший выбор.",
      "A cable signal is not weakened by walls or neighbouring networks, so the connection is steadier. For a TV or game console near the router, a cable is a good choice.",
      "Kablodaki sinyal duvarlar ya da komşu ağlar yüzünden zayıflamaz, bu yüzden bağlantı daha düzgündür. Modemin yakınındaki televizyon ya da oyun konsolu için kablo iyi bir seçimdir.",
    ),
  ),
  Question.choice(
    id: "net-wep",
    category: Category.internet,
    difficulty: 3,
    ask: Tr(
      "Какой способ защиты Wi-Fi устарел и легко взламывается?",
      "Which Wi-Fi security method is outdated and easy to crack?",
      "Hangi Wi-Fi güvenlik yöntemi eskidir ve kolayca kırılır?",
    ),
    right: Tr.same("WEP"),
    wrong: [Tr.same("WPA2"), Tr.same("WPA3")],
    why: Tr(
      "WEP придумали в 1990-х, и его взламывают за минуты. Для домашнего роутера выбирайте WPA2 или WPA3 и длинный пароль.",
      "WEP dates from the 1990s and can be cracked in minutes. For a home router, choose WPA2 or WPA3 with a long password.",
      "WEP 1990'lardan kalmadır ve dakikalar içinde kırılabilir. Evdeki modem için WPA2 ya da WPA3 ile uzun bir parola seçin.",
    ),
  ),
  Question.fact(
    id: "net-pw-manager",
    category: Category.internet,
    difficulty: 2,
    statement: Tr(
      "Менеджер паролей помогает иметь сложный отдельный пароль для каждого сайта.",
      "A password manager helps you have a strong, separate password for every site.",
      "Parola yöneticisi, her site için güçlü ve ayrı bir parola kullanmanıza yardım eder.",
    ),
    truth: true,
    why: Tr(
      "Правда. Он сам придумывает и запоминает пароли, а вам остаётся беречь один вход — главный пароль или блокировку телефона. Встроенные менеджеры есть в браузерах, на iPhone и на Android.",
      "Fact. It creates and remembers passwords for you, so you only have one way in to protect: the main password or your phone lock. Browsers, iPhones and Android phones have built-in managers.",
      "Doğru. Parolaları sizin yerinize oluşturur ve hatırlar; size yalnızca tek bir girişi korumak kalır: ana parola ya da telefon kilidi. Tarayıcılarda, iPhone'da ve Android'de yerleşik parola yöneticileri vardır.",
    ),
  ),
  Question.choice(
    id: "net-parcel-sms",
    category: Category.internet,
    difficulty: 1,
    ask: Tr(
      "Пришло СМС: «Посылка задержана, оплатите доставку по ссылке». Что лучше сделать?",
      "A text says: Your parcel is held, pay for delivery at this link. What should you do?",
      "Bir SMS geldi: Kargonuz bekletiliyor, bağlantıdan ödeme yapın. Ne yapmalısınız?",
    ),
    right: Tr(
      "Не открывать ссылку, проверить посылку на сайте службы",
      "Not tap it; check on the courier's own site",
      "Bağlantıyı açmamak, kargoyu şirketin kendi sitesinden kontrol etmek",
    ),
    wrong: [
      Tr(
        "Сразу оплатить, чтобы не потерять посылку",
        "Pay at once so the parcel is not lost",
        "Kargo kaybolmasın diye hemen ödemek",
      ),
      Tr(
        "Переслать ссылку друзьям",
        "Forward the link to friends",
        "Bağlantıyı arkadaşlara göndermek",
      ),
      Tr(
        "Ответить данными своей карты",
        "Reply with your card details",
        "Kart bilgilerinizle cevap vermek",
      ),
    ],
    why: Tr(
      "Это частая схема фишинга. Если вы правда ждёте посылку, откройте сайт или приложение службы доставки сами и введите номер отслеживания.",
      "This is a common phishing trick. If you really are expecting a parcel, open the delivery service's site or app yourself and enter the tracking number.",
      "Bu yaygın bir oltalama hilesidir. Gerçekten bir kargo bekliyorsanız kargo şirketinin sitesini ya da uygulamasını kendiniz açın ve takip numarasını girin.",
    ),
  ),
  Question.fact(
    id: "net-photo-forever",
    category: Category.internet,
    difficulty: 1,
    statement: Tr(
      "Фото, выложенное в интернет, можно потом удалить так, что его копий нигде не останется.",
      "A photo posted online can later be deleted so that no copies are left anywhere.",
      "İnternete konan bir fotoğraf, sonradan hiçbir kopyası kalmayacak şekilde silinebilir.",
    ),
    truth: false,
    why: Tr(
      "Миф. Пока фото было открыто, его могли сохранить, переслать или сделать скриншот. Прежде чем выложить, подумайте, не пожалеете ли через годы.",
      "Myth. While the photo was up, people could save it, share it or take a screenshot. Before you post, think whether you might regret it years later.",
      "Yanlış. Fotoğraf yayındayken insanlar onu kaydedebilir, paylaşabilir ya da ekran görüntüsünü alabilir. Paylaşmadan önce yıllar sonra pişman olup olmayacağınızı düşünün.",
    ),
  ),
  Question.fact(
    id: "net-extensions",
    category: Category.internet,
    difficulty: 3,
    statement: Tr(
      "Расширения браузера могут видеть содержимое открытых страниц.",
      "Browser extensions can see the content of the pages you open.",
      "Tarayıcı uzantıları açtığınız sayfaların içeriğini görebilir.",
    ),
    truth: true,
    why: Tr(
      "Правда. Многие расширения просят доступ ко всем сайтам. Ставьте только нужные расширения из официального магазина браузера и удаляйте лишние.",
      "Fact. Many extensions ask for access to every site. Install only the extensions you need, from the browser's official store, and remove the rest.",
      "Doğru. Birçok uzantı bütün sitelere erişim ister. Yalnızca gerçekten gereken uzantıları tarayıcının resmî mağazasından kurun, gerisini kaldırın.",
    ),
  ),
  Question.choice(
    id: "net-official",
    category: Category.internet,
    difficulty: 1,
    ask: Tr(
      "Откуда безопаснее всего скачивать программы?",
      "Where is it safest to download programs from?",
      "Programları indirmenin en güvenli yeri neresidir?",
    ),
    right: Tr(
      "С официального сайта или из магазина приложений",
      "From the official site or an app store",
      "Resmî siteden ya da uygulama mağazasından",
    ),
    wrong: [
      Tr(
        "По ссылке из незнакомого письма",
        "From a link in an unknown email",
        "Tanımadığınız birinin e-postasındaki bağlantıdan",
      ),
      Tr(
        "С сайта, где платная программа бесплатно",
        "From a site giving a paid program free",
        "Ücretli bir programı bedava veren bir siteden",
      ),
      Tr(
        "Из окна «Ваш компьютер заражён»",
        "From a pop-up saying your PC is infected",
        "Bilgisayarınıza virüs bulaştı diyen bir pencereden",
      ),
    ],
    why: Tr(
      "Взломанные «бесплатные» версии и всплывающие «антивирусы» — частый способ заразить компьютер. Официальные источники проверяют программы.",
      "Cracked free versions and pop-up antivirus warnings are a common way to infect a computer. Official sources check the programs.",
      "Kırılmış bedava sürümler ve açılır pencerelerdeki sahte antivirüs uyarıları bilgisayara virüs bulaştırmanın yaygın yollarıdır. Resmî kaynaklar programları denetler.",
    ),
  ),
  Question.fact(
    id: "net-router-password",
    category: Category.internet,
    difficulty: 3,
    statement: Tr(
      "Заводской пароль администратора роутера лучше сменить на свой.",
      "It is best to change the router's factory admin password to your own.",
      "Modemin fabrikadan gelen yönetici parolasını kendi parolanızla değiştirmek en iyisidir.",
    ),
    truth: true,
    why: Tr(
      "Правда. Заводские пароли вроде admin одинаковы у тысяч роутеров и легко находятся в интернете. Многие новые роутеры получают уникальный пароль — он написан на наклейке.",
      "Fact. Factory passwords like admin are the same on thousands of routers and easy to find online. Many newer routers come with a unique password printed on a sticker.",
      "Doğru. admin gibi fabrika parolaları binlerce modemde aynıdır ve internette kolayca bulunur. Birçok yeni modem, etiketinde yazılı benzersiz bir parolayla gelir.",
    ),
  ),
  Question.choice(
    id: "net-spam",
    category: Category.internet,
    difficulty: 1,
    ask: Tr(
      "Как называют массовые нежелательные письма, обычно с рекламой?",
      "What do we call mass unwanted emails, usually ads?",
      "Genellikle reklam içeren, toplu gönderilen istenmeyen e-postalara ne denir?",
    ),
    right: Tr("Спам", "Spam", "Spam"),
    wrong: [
      Tr("Кэш", "Cache", "Önbellek"),
      Tr("Драйвер", "Driver", "Sürücü"),
      Tr("Пинг", "Ping", "Ping"),
    ],
    why: Tr(
      "Спам — массовая рассылка, о которой вы не просили. Почтовые сервисы складывают его в отдельную папку. Ссылки и вложения из спама лучше не открывать.",
      "Spam is mass mail you never asked for. Email services put it in a separate folder. Better not to open links or attachments from spam.",
      "Spam, sizin istemediğiniz toplu gönderilerdir. E-posta hizmetleri bunları ayrı bir klasöre koyar. Spamdaki bağlantıları ve ekleri açmamak daha iyidir.",
    ),
  ),
  Question.fact(
    id: "net-shop",
    category: Category.internet,
    difficulty: 2,
    statement: Tr(
      "Если в интернет-магазине цена в разы ниже, чем везде, а оплатить просят переводом на карту частного лица, — это повод насторожиться.",
      "If an online shop's price is many times lower than anywhere else and they ask you to pay by transfer to a private person's card, be on your guard.",
      "Bir internet mağazasında fiyat her yerden kat kat düşükse ve ödemeyi bir kişinin kartına havaleyle istiyorlarsa, dikkatli olun.",
    ),
    truth: true,
    why: Tr(
      "Правда. Это частые приметы поддельного магазина. Перевод частному лицу почти невозможно вернуть, а у оплаты картой на сайте магазина или маркетплейса есть защита покупателя.",
      "Fact. These are typical signs of a fake shop. A transfer to a private person is nearly impossible to get back, while card payment on a shop's site or marketplace has buyer protection.",
      "Doğru. Bunlar sahte mağazanın tipik işaretleridir. Bir kişiye yapılan havaleyi geri almak neredeyse imkânsızdır; mağazanın sitesinde ya da pazar yerinde kartla ödemenin ise alıcı koruması vardır.",
    ),
  ),
  Question.choice(
    id: "net-vpn",
    category: Category.internet,
    difficulty: 3,
    ask: Tr("Что делает VPN?", "What does a VPN do?", "VPN ne yapar?"),
    right: Tr(
      "Шифрует связь и пропускает её через свой сервер",
      "Encrypts your connection and routes it via its server",
      "Bağlantıyı şifreler ve kendi sunucusundan geçirir",
    ),
    wrong: [
      Tr(
        "Защищает от любых вирусов",
        "Protects against every virus",
        "Her türlü virüse karşı korur",
      ),
      Tr(
        "Делает пароли не нужными",
        "Makes passwords unnecessary",
        "Parolaları gereksiz kılar",
      ),
      Tr(
        "Увеличивает память телефона",
        "Adds storage to your phone",
        "Telefonun hafızasını artırır",
      ),
    ],
    why: Tr(
      "VPN создаёт защищённый туннель до своего сервера: в общественном Wi-Fi трафик не подсмотреть, а сайты видят адрес сервера, а не ваш. От вирусов и фишинга он сам по себе не спасает.",
      "A VPN builds a protected tunnel to its server: on public Wi-Fi your traffic cannot be snooped on, and sites see the server's address instead of yours. On its own it does not stop viruses or phishing.",
      "VPN, kendi sunucusuna kadar korumalı bir tünel kurar: halka açık Wi-Fi'da trafiğiniz gözetlenemez, siteler de sizin adresinizi değil sunucunun adresini görür. Tek başına virüslere ya da oltalamaya karşı korumaz.",
    ),
  ),
  Question.fact(
    id: "net-remote-access",
    category: Category.internet,
    difficulty: 3,
    statement: Tr(
      "Если «служба поддержки» сама звонит и просит установить программу удалённого доступа, чтобы помочь, лучше отказаться.",
      "If tech support calls you and asks you to install a remote access program so they can help, it is best to refuse.",
      "Teknik destek sizi arayıp yardım etmek için uzaktan erişim programı kurmanızı isterse reddetmek en iyisidir.",
    ),
    truth: true,
    why: Tr(
      "Правда. Через такую программу мошенник видит экран и управляет компьютером или телефоном, включая банк. Настоящая поддержка почти никогда не звонит первой.",
      "Fact. With such a program a scammer sees your screen and controls your computer or phone, banking app included. Real support almost never calls you first.",
      "Doğru. Böyle bir programla dolandırıcı ekranınızı görür ve bilgisayarınızı ya da telefonunuzu, banka uygulaması dahil, yönetir. Gerçek destek neredeyse hiçbir zaman önce sizi aramaz.",
    ),
  ),
  Question.choice(
    id: "net-oversharing",
    category: Category.internet,
    difficulty: 2,
    ask: Tr(
      "Что из этого опаснее всего публиковать в соцсетях?",
      "Which of these is most risky to post on social media?",
      "Bunlardan hangisini sosyal medyada paylaşmak en risklidir?",
    ),
    right: Tr(
      "Фото паспорта или банковской карты",
      "A photo of your passport or bank card",
      "Pasaportunuzun ya da banka kartınızın fotoğrafı",
    ),
    wrong: [
      Tr("Фото заката", "A photo of a sunset", "Gün batımı fotoğrafı"),
      Tr("Рецепт пирога", "A cake recipe", "Bir pasta tarifi"),
      Tr("Отзыв о книге", "A book review", "Bir kitap yorumu"),
    ],
    why: Tr(
      "По фото документов и карт мошенники могут оформить кредит или оплатить покупки. Даже фото билета с QR-кодом иногда позволяет его украсть.",
      "With photos of documents and cards, criminals can take out loans or make purchases. Even a photo of a ticket with a QR code can let someone steal it.",
      "Belge ve kart fotoğraflarıyla dolandırıcılar kredi çekebilir ya da alışveriş yapabilir. QR kodlu bir biletin fotoğrafı bile çalınmasına yol açabilir.",
    ),
  ),
  Question.choice(
    id: "net-address-bar",
    category: Category.internet,
    difficulty: 1,
    ask: Tr(
      "Что пишут в адресной строке браузера?",
      "What goes into a browser's address bar?",
      "Tarayıcının adres çubuğuna ne yazılır?",
    ),
    right: Tr(
      "Адрес сайта, например example.com",
      "A site address, like example.com",
      "Bir site adresi, örneğin example.com",
    ),
    wrong: [
      Tr("Пароль от почты", "Your email password", "E-posta parolanız"),
      Tr("Номер карты", "Your card number", "Kart numaranız"),
      Tr("PIN-код телефона", "Your phone PIN", "Telefonunuzun PIN kodu"),
    ],
    why: Tr(
      "Адресная строка вверху браузера показывает, на каком сайте вы находитесь. Перед вводом пароля взгляните на неё: тот ли это сайт.",
      "The address bar at the top of the browser shows which site you are on. Before typing a password, glance at it to check it is the right site.",
      "Tarayıcının üstündeki adres çubuğu hangi sitede olduğunuzu gösterir. Parola girmeden önce ona bakıp doğru sitede olup olmadığınızı kontrol edin.",
    ),
  ),
  Question.fact(
    id: "net-ai-photo",
    category: Category.internet,
    difficulty: 2,
    statement: Tr(
      "Нейросети умеют создавать фотографии людей, которых никогда не существовало.",
      "AI can create photos of people who never existed.",
      "Yapay zekâ hiç var olmamış insanların fotoğraflarını oluşturabilir.",
    ),
    truth: true,
    why: Tr(
      "Правда. Такие снимки трудно отличить от настоящих. Поэтому фото в профиле — не доказательство, что человек реален: мошенники используют их в знакомствах и фальшивых отзывах.",
      "Fact. Such images are hard to tell from real ones. So a profile photo does not prove a person is real: scammers use them in dating scams and fake reviews.",
      "Doğru. Bu görüntüleri gerçeklerinden ayırmak zordur. Bu yüzden profil fotoğrafı kişinin gerçek olduğunu kanıtlamaz: dolandırıcılar bunları tanışma dolandırıcılıklarında ve sahte yorumlarda kullanır.",
    ),
  ),
  Question.choice(
    id: "net-ai-private",
    category: Category.internet,
    difficulty: 2,
    ask: Tr(
      "Что не стоит отправлять чат-боту с искусственным интеллектом?",
      "What should you not send to an AI chatbot?",
      "Yapay zekâ sohbet botuna ne göndermemelisiniz?",
    ),
    right: Tr(
      "Пароли и данные банковской карты",
      "Passwords and bank card details",
      "Parolalar ve banka kartı bilgileri",
    ),
    wrong: [
      Tr(
        "Вопрос о погоде",
        "A question about the weather",
        "Hava durumu hakkında bir soru",
      ),
      Tr("Просьбу придумать стих", "A request for a poem", "Şiir yazma isteği"),
      Tr("Задачу по математике", "A maths problem", "Bir matematik problemi"),
    ],
    why: Tr(
      "Переписка с чат-ботом хранится на серверах компании и может использоваться для обучения моделей. Пароли, номера карт и чужие личные данные туда отправлять не стоит.",
      "Chats with a bot are stored on the company's servers and may be used to train models. Do not send passwords, card numbers or other people's personal data.",
      "Sohbet botuyla yazışmalar şirketin sunucularında saklanır ve modelleri eğitmek için kullanılabilir. Parolaları, kart numaralarını ya da başkalarının kişisel bilgilerini göndermeyin.",
    ),
  ),
  Question.odd(
    id: "net-safe-odd",
    category: Category.internet,
    difficulty: 2,
    group: Tr("способы защититься", "ways to stay safe", "güvenliği artırır"),
    right: Tr(
      "Открыть ссылку из СМС о выигрыше",
      "Tap a link in a text about a prize",
      "Ödül SMS'indeki bağlantıya dokunmak",
    ),
    wrong: [
      Tr(
        "Включить двухфакторную защиту",
        "Turn on two-factor authentication",
        "İki faktörlü doğrulamayı açmak",
      ),
      Tr("Обновить систему", "Update the system", "Sistemi güncellemek"),
      Tr(
        "Поставить разные пароли",
        "Use different passwords",
        "Farklı parolalar kullanmak",
      ),
    ],
    why: Tr(
      "Двухфакторная защита, обновления и разные пароли повышают безопасность. Ссылка из СМС о «выигрыше» — классический путь на фишинговый сайт.",
      "Two-factor authentication, updates and separate passwords make you safer. A link in a text about a prize is a classic road to a phishing site.",
      "İki faktörlü doğrulama, güncellemeler ve farklı parolalar güvenliği artırır. Ödül hakkındaki bir SMS'teki bağlantı ise oltalama sitesine giden klasik bir yoldur.",
    ),
  ),
  Question.choice(
    id: "net-attachment",
    category: Category.internet,
    difficulty: 2,
    ask: Tr(
      "Какое вложение в письме от незнакомца опаснее всего открывать?",
      "Which attachment from a stranger is the most dangerous to open?",
      "Tanımadığınız birinden gelen hangi eki açmak en tehlikelidir?",
    ),
    right: Tr.same("photo.exe"),
    wrong: [Tr.same("photo.jpg"), Tr.same("notes.txt"), Tr.same("song.mp3")],
    why: Tr(
      "Файл .exe — программа для Windows: открыв его, вы запускаете неизвестный код. Фото так называться не может, это уловка. Но и другие вложения от незнакомцев лучше не открывать без нужды.",
      "An .exe file is a Windows program: opening it runs unknown code. A photo would never be named like that; it is a trick. Still, avoid opening other attachments from strangers without good reason.",
      ".exe dosyası bir Windows programıdır: açmak bilinmeyen bir kodu çalıştırmak demektir. Bir fotoğraf asla böyle adlandırılmaz; bu bir hiledir. Yine de tanımadığınız kişilerden gelen diğer ekleri de gereksiz yere açmayın.",
    ),
  ),
  Question.choice(
    id: "net-shared-pc",
    category: Category.internet,
    difficulty: 1,
    ask: Tr(
      "Что нужно сделать, закончив работу с почтой на чужом компьютере?",
      "What should you do after using your email on someone else's computer?",
      "Başkasının bilgisayarında e-postanızı kullandıktan sonra ne yapmalısınız?",
    ),
    right: Tr(
      "Выйти из аккаунта",
      "Sign out of the account",
      "Hesaptan çıkış yapmak",
    ),
    wrong: [
      Tr(
        "Просто закрыть крышку ноутбука",
        "Just close the laptop lid",
        "Yalnızca dizüstünün kapağını kapatmak",
      ),
      Tr(
        "Сохранить пароль в браузере",
        "Save the password in the browser",
        "Parolayı tarayıcıya kaydetmek",
      ),
      Tr(
        "Оставить вкладку открытой",
        "Leave the tab open",
        "Sekmeyi açık bırakmak",
      ),
    ],
    why: Tr(
      "Иначе следующий человек откроет вашу почту, а через неё сможет сбросить пароли от других сайтов. Не сохраняйте пароли на чужих устройствах.",
      "Otherwise the next person can open your email and, through it, reset passwords on other sites. Never save passwords on other people's devices.",
      "Yoksa sonraki kişi e-postanızı açabilir ve onun üzerinden başka sitelerin parolalarını sıfırlayabilir. Başkalarının cihazlarına parola kaydetmeyin.",
    ),
  ),
  Question.compare(
    id: "net-password-123",
    category: Category.internet,
    difficulty: 1,
    ask: Tr(
      "Какой пароль надёжнее?",
      "Which password is stronger?",
      "Hangi parola daha güçlüdür?",
    ),
    right: Tr.same("k7#Lm2!pQx9\$Rt"),
    other: Tr.same("123456"),
    why: Tr(
      "«123456» — один из самых частых паролей в мире, его пробуют первым. Длинный случайный набор знаков угадать почти невозможно.",
      "123456 is one of the most common passwords in the world and is tried first. A long random mix of characters is almost impossible to guess.",
      "123456 dünyanın en yaygın parolalarından biridir ve ilk denenendir. Uzun ve rastgele bir karakter dizisini tahmin etmek neredeyse imkânsızdır.",
    ),
  ),
  Question.choice(
    id: "net-https-s",
    category: Category.internet,
    difficulty: 2,
    ask: Tr(
      "Что означает буква S в https://?",
      "What does the S in https:// stand for?",
      "https:// içindeki S harfi neyi ifade eder?",
    ),
    right: Tr("Secure — защищённое соединение", "Secure", "Secure (güvenli)"),
    wrong: [
      Tr("Speed — быстрое соединение", "Speed", "Speed (hız)"),
      Tr("Shop — сайт магазина", "Shop", "Shop (mağaza)"),
      Tr("Search — поиск", "Search", "Search (arama)"),
    ],
    why: Tr(
      "S — от secure: данные между вами и сайтом шифруются, и посторонние в сети их не прочитают. Но честность самого сайта это не гарантирует.",
      "The S stands for secure: data between you and the site is encrypted, so others on the network cannot read it. It does not guarantee the site itself is honest, though.",
      "S, secure (güvenli) kelimesinden gelir: sizinle site arasındaki veriler şifrelenir, ağdaki başkaları okuyamaz. Ama sitenin kendisinin dürüst olduğunu garanti etmez.",
    ),
  ),
  Question.fact(
    id: "net-online-friend",
    category: Category.internet,
    difficulty: 1,
    statement: Tr(
      "Если новый знакомый из интернета вскоре просит денег или вложиться в «выгодную» криптовалюту, это частый признак мошенничества.",
      "If a new online acquaintance soon asks for money or to invest in a profitable cryptocurrency, it is a common sign of a scam.",
      "İnternette yeni tanıştığınız biri kısa sürede para isterse ya da kârlı bir kripto paraya yatırım yapmanızı önerirse bu, yaygın bir dolandırıcılık işaretidir.",
    ),
    truth: true,
    why: Tr(
      "Правда. Мошенники неделями строят доверие, а потом просят денег на «срочную беду» или зовут на фальшивую инвестиционную площадку. Деньги оттуда не вернуть.",
      "Fact. Scammers build trust for weeks, then ask for money for an emergency or invite you to a fake investment platform. That money does not come back.",
      "Doğru. Dolandırıcılar haftalarca güven kazanır, sonra acil bir durum için para ister ya da sahte bir yatırım platformuna davet eder. O para geri gelmez.",
    ),
  ),
];
