import '../core.dart';

/// Человек: тело и здоровье.
const human = <Question>[
  Question.choice(
    id: "hu-heart",
    category: Category.human,
    difficulty: 1,
    ask: Tr(
      "Какой орган качает кровь по телу?",
      "Which organ pumps blood around the body?",
      "Kanı vücuda hangi organ pompalar?",
    ),
    right: Tr("Сердце", "The heart", "Kalp"),
    wrong: [
      Tr("Лёгкие", "The lungs", "Akciğerler"),
      Tr("Печень", "The liver", "Karaciğer"),
      Tr("Желудок", "The stomach", "Mide"),
    ],
    why: Tr(
      "Сердце — мышца размером примерно с кулак. За сутки оно сокращается около 100 тысяч раз.",
      "The heart is a muscle about the size of a fist. It beats about 100,000 times a day.",
      "Kalp, aşağı yukarı yumruk büyüklüğünde bir kastır. Günde yaklaşık 100 bin kez atar.",
    ),
  ),
  Question.choice(
    id: "hu-skin",
    category: Category.human,
    difficulty: 2,
    ask: Tr(
      "Какой орган у человека самый большой?",
      "What is the largest organ of the human body?",
      "İnsan vücudunun en büyük organı hangisidir?",
    ),
    right: Tr("Кожа", "The skin", "Deri"),
    wrong: [
      Tr("Печень", "The liver", "Karaciğer"),
      Tr("Мозг", "The brain", "Beyin"),
      Tr("Лёгкие", "The lungs", "Akciğerler"),
    ],
    why: Tr(
      "Кожа взрослого занимает почти 2 квадратных метра и весит несколько килограммов. А печень — самый большой из внутренних органов.",
      "An adult’s skin covers almost 2 square metres and weighs several kilograms. The liver is the largest internal organ.",
      "Yetişkin bir insanın derisi yaklaşık 2 metrekareyi kaplar ve birkaç kilogram gelir. En büyük iç organ ise karaciğerdir.",
    ),
  ),
  Question.choice(
    id: "hu-bones",
    category: Category.human,
    difficulty: 2,
    ask: Tr(
      "Сколько костей в скелете взрослого человека?",
      "How many bones are in an adult human skeleton?",
      "Yetişkin bir insanın iskeletinde kaç kemik vardır?",
    ),
    right: Tr("Около 206", "About 206", "Yaklaşık 206"),
    wrong: [
      Tr("Около 100", "About 100", "Yaklaşık 100"),
      Tr("Около 300", "About 300", "Yaklaşık 300"),
      Tr("Около 500", "About 500", "Yaklaşık 500"),
    ],
    why: Tr(
      "У новорождённого костей около 300, но с возрастом многие срастаются — например, кости черепа. У взрослого их около 206.",
      "A newborn has about 300 bones, but many fuse as we grow, such as the bones of the skull. An adult has about 206.",
      "Yenidoğanda yaklaşık 300 kemik vardır, ama büyüdükçe birçoğu kaynaşır; örneğin kafatası kemikleri. Yetişkinde yaklaşık 206 kemik olur.",
    ),
  ),
  Question.fact(
    id: "hu-brain10",
    category: Category.human,
    difficulty: 1,
    statement: Tr(
      "Мы используем только 10% мозга.",
      "We use only 10% of our brain.",
      "Beynimizin sadece %10’unu kullanırız.",
    ),
    truth: false,
    why: Tr(
      "Это миф. Снимки мозга показывают, что за день работают все его отделы, просто не все одновременно. Даже во сне мозг активен.",
      "That is a myth. Brain scans show that every part of the brain is used during the day, just not all at once. The brain stays active even in sleep.",
      "Bu bir efsanedir. Beyin görüntüleri, gün içinde beynin bütün bölümlerinin çalıştığını, yalnızca hepsinin aynı anda çalışmadığını gösterir. Beyin uykuda bile etkindir.",
    ),
  ),
  Question.choice(
    id: "hu-stapes",
    category: Category.human,
    difficulty: 2,
    ask: Tr(
      "Где находится самая маленькая кость человека?",
      "Where is the smallest bone in the human body?",
      "İnsan vücudundaki en küçük kemik nerededir?",
    ),
    right: Tr("В ухе", "In the ear", "Kulakta"),
    wrong: [
      Tr("В пальце ноги", "In a toe", "Ayak parmağında"),
      Tr("В носу", "In the nose", "Burunda"),
      Tr("В запястье", "In the wrist", "El bileğinde"),
    ],
    why: Tr(
      "Это стремечко в среднем ухе — около 3 мм. Вместе с молоточком и наковальней оно передаёт звук от барабанной перепонки во внутреннее ухо.",
      "It is the stirrup (stapes) in the middle ear, about 3 mm long. Together with the hammer and the anvil, it passes sound from the eardrum to the inner ear.",
      "Bu, orta kulaktaki üzengi kemiğidir ve yaklaşık 3 milimetredir. Çekiç ve örs kemikleriyle birlikte sesi kulak zarından iç kulağa iletir.",
    ),
  ),
  Question.choice(
    id: "hu-rbc",
    category: Category.human,
    difficulty: 1,
    ask: Tr(
      "Что переносят красные клетки крови (эритроциты)?",
      "What do red blood cells carry?",
      "Alyuvarlar (kırmızı kan hücreleri) ne taşır?",
    ),
    right: Tr("Кислород", "Oxygen", "Oksijen"),
    wrong: [
      Tr("Нервные сигналы", "Nerve signals", "Sinir sinyalleri"),
      Tr("Антитела", "Antibodies", "Antikorlar"),
      Tr("Жир", "Fat", "Yağ"),
    ],
    why: Tr(
      "В эритроцитах есть гемоглобин: в лёгких он связывает кислород и отдаёт его клеткам по всему телу. Из-за гемоглобина кровь и красная.",
      "Red blood cells are full of haemoglobin, which picks up oxygen in the lungs and delivers it to cells all over the body. Haemoglobin is also what makes blood red.",
      "Alyuvarlarda hemoglobin bulunur: akciğerlerde oksijene bağlanır ve onu bütün vücuttaki hücrelere taşır. Kana kırmızı rengini veren de hemoglobindir.",
    ),
  ),
  Question.choice(
    id: "hu-wbc",
    category: Category.human,
    difficulty: 2,
    ask: Tr(
      "Какие клетки крови борются с микробами?",
      "Which blood cells fight germs?",
      "Hangi kan hücreleri mikroplarla savaşır?",
    ),
    right: Tr("Белые клетки — лейкоциты", "White blood cells", "Akyuvarlar"),
    wrong: [
      Tr("Красные клетки — эритроциты", "Red blood cells", "Alyuvarlar"),
      Tr("Тромбоциты", "Platelets", "Kan pulcukları"),
      Tr("Жировые клетки", "Fat cells", "Yağ hücreleri"),
    ],
    why: Tr(
      "Лейкоциты находят и уничтожают бактерии и заражённые клетки, а некоторые из них «запоминают» микроба. Тромбоциты останавливают кровотечение.",
      "White blood cells find and destroy bacteria and infected cells, and some of them “remember” the germ. Platelets stop bleeding.",
      "Akyuvarlar bakterileri ve enfekte hücreleri bulup yok eder; bazıları mikrobu “hatırlar”. Kan pulcukları ise kanamayı durdurur.",
    ),
  ),
  Question.choice(
    id: "hu-intestine",
    category: Category.human,
    difficulty: 2,
    ask: Tr(
      "Где в основном переваривается и всасывается пища?",
      "Where is most food digested and absorbed?",
      "Besinlerin çoğu nerede sindirilir ve emilir?",
    ),
    right: Tr(
      "В тонком кишечнике",
      "In the small intestine",
      "İnce bağırsakta",
    ),
    wrong: [
      Tr("В желудке", "In the stomach", "Midede"),
      Tr("В толстом кишечнике", "In the large intestine", "Kalın bağırsakta"),
      Tr("В пищеводе", "In the oesophagus", "Yemek borusunda"),
    ],
    why: Tr(
      "В желудке пища только начинает перевариваться. Главная работа идёт в тонком кишечнике: там пища расщепляется до конца и всасывается в кровь. Толстый кишечник забирает воду.",
      "Digestion only begins in the stomach. The main work happens in the small intestine, where food is fully broken down and absorbed into the blood. The large intestine takes back water.",
      "Sindirim midede yalnızca başlar. Asıl iş ince bağırsakta olur: besinler orada tamamen parçalanır ve kana emilir. Kalın bağırsak ise suyu geri alır.",
    ),
  ),
  Question.fact(
    id: "hu-gum",
    category: Category.human,
    difficulty: 2,
    statement: Tr(
      "Проглоченная жвачка годами остаётся в желудке.",
      "Swallowed chewing gum stays in your stomach for years.",
      "Yutulan sakız midede yıllarca kalır.",
    ),
    truth: false,
    why: Tr(
      "Жвачка не переваривается, но и не задерживается: через несколько дней она выходит из организма, как и другие непереваренные остатки. Глотать её всё равно не стоит.",
      "Gum is not digested, but it does not stay either: it leaves the body within a few days, like other undigested matter. Still, it is better not to swallow it.",
      "Sakız sindirilmez ama midede de kalmaz: sindirilmeyen diğer artıklar gibi birkaç gün içinde vücuttan çıkar. Yine de yutmamak daha iyidir.",
    ),
  ),
  Question.choice(
    id: "hu-kidneys",
    category: Category.human,
    difficulty: 2,
    ask: Tr(
      "Что делают почки?",
      "What do the kidneys do?",
      "Böbrekler ne iş yapar?",
    ),
    right: Tr(
      "Очищают кровь и образуют мочу",
      "They clean the blood and make urine",
      "Kanı temizler ve idrar üretir",
    ),
    wrong: [
      Tr("Переваривают пищу", "They digest food", "Besinleri sindirir"),
      Tr("Качают кровь", "They pump blood", "Kanı pompalar"),
      Tr(
        "Насыщают кровь кислородом",
        "They add oxygen to the blood",
        "Kana oksijen verir",
      ),
    ],
    why: Tr(
      "Почки отфильтровывают из крови лишнюю воду и отходы и превращают их в мочу. А кислородом кровь насыщают лёгкие.",
      "The kidneys filter extra water and waste out of the blood and turn them into urine. It is the lungs that add oxygen to the blood.",
      "Böbrekler kandaki fazla suyu ve atıkları süzer ve idrara dönüştürür. Kana oksijeni ise akciğerler verir.",
    ),
  ),
  Question.compare(
    id: "hu-gut-length",
    category: Category.human,
    difficulty: 3,
    ask: Tr("Что длиннее?", "Which is longer?", "Hangisi daha uzun?"),
    right: Tr("Тонкий кишечник", "The small intestine", "İnce bağırsak"),
    other: Tr("Толстый кишечник", "The large intestine", "Kalın bağırsak"),
    why: Tr(
      "Тонкий кишечник — около 5–6 метров, толстый — около полутора. «Толстый» значит более широкий, а не длинный.",
      "The small intestine is about 5–6 metres long, the large intestine about 1.5. “Large” means wider, not longer.",
      "İnce bağırsak yaklaşık 5–6 metre, kalın bağırsak yaklaşık 1,5 metredir. “Kalın” daha geniş demektir, daha uzun değil.",
    ),
  ),
  Question.fact(
    id: "hu-reading-dark",
    category: Category.human,
    difficulty: 2,
    statement: Tr(
      "От чтения в полутьме зрение портится навсегда.",
      "Reading in dim light permanently damages your eyesight.",
      "Loş ışıkta okumak gözleri kalıcı olarak bozar.",
    ),
    truth: false,
    why: Tr(
      "В полутьме глаза быстрее устают и может заболеть голова, но после отдыха всё проходит. Навсегда зрение от этого не портится.",
      "In dim light your eyes get tired faster and you may get a headache, but it goes away after a rest. It does not harm your eyesight for good.",
      "Loş ışıkta gözler daha çabuk yorulur, baş ağrısı olabilir, ama dinlenince geçer. Görmeye kalıcı zarar vermez.",
    ),
  ),
  Question.choice(
    id: "hu-vitd",
    category: Category.human,
    difficulty: 2,
    ask: Tr(
      "Какой витамин образуется в коже под солнечными лучами?",
      "Which vitamin does your skin make in sunlight?",
      "Deri güneş ışığında hangi vitamini üretir?",
    ),
    right: Tr("Витамин D", "Vitamin D", "D vitamini"),
    wrong: [
      Tr("Витамин C", "Vitamin C", "C vitamini"),
      Tr("Витамин A", "Vitamin A", "A vitamini"),
      Tr("Витамин K", "Vitamin K", "K vitamini"),
    ],
    why: Tr(
      "Под ультрафиолетом в коже образуется витамин D. Он помогает усваивать кальций из пищи и укрепляет кости.",
      "Ultraviolet light makes the skin produce vitamin D. It helps the body absorb calcium from food and keeps bones strong.",
      "Morötesi ışık deride D vitamini oluşturur. D vitamini besinlerdeki kalsiyumun emilmesine ve kemiklerin güçlü olmasına yardım eder.",
    ),
  ),
  Question.choice(
    id: "hu-teeth",
    category: Category.human,
    difficulty: 2,
    ask: Tr(
      "Сколько постоянных зубов у взрослого вместе с зубами мудрости?",
      "How many permanent teeth does an adult have, including wisdom teeth?",
      "Yetişkin bir insanın yirmi yaş dişleri dâhil kaç kalıcı dişi vardır?",
    ),
    right: Tr.same("32"),
    wrong: [Tr.same("28"), Tr.same("24"), Tr.same("36")],
    why: Tr(
      "Молочных зубов 20, постоянных — 32, и четыре из них — зубы мудрости. У многих людей часть зубов мудрости так и не прорезается.",
      "There are 20 baby teeth and 32 permanent ones, four of which are wisdom teeth. Many people never get some of their wisdom teeth.",
      "Süt dişleri 20, kalıcı dişler 32 tanedir; bunların dördü yirmi yaş dişidir. Birçok insanda yirmi yaş dişlerinin bazıları hiç çıkmaz.",
    ),
  ),
  Question.fact(
    id: "hu-nails",
    category: Category.human,
    difficulty: 3,
    statement: Tr(
      "После смерти волосы и ногти продолжают расти.",
      "Hair and nails keep growing after death.",
      "Ölümden sonra saç ve tırnaklar uzamaya devam eder.",
    ),
    truth: false,
    why: Tr(
      "Кожа подсыхает и стягивается, поэтому кажется, что ногти и волосы стали длиннее. Расти без живых, работающих клеток они не могут.",
      "The skin dries out and shrinks back, so nails and hair look longer. They cannot grow without living, working cells.",
      "Deri kurur ve geri çekilir, bu yüzden tırnaklar ve saçlar daha uzun görünür. Canlı, çalışan hücreler olmadan uzayamazlar.",
    ),
  ),
  Question.choice(
    id: "hu-brain",
    category: Category.human,
    difficulty: 1,
    ask: Tr(
      "Какой орган управляет всем телом?",
      "Which organ controls the whole body?",
      "Bütün vücudu hangi organ yönetir?",
    ),
    right: Tr("Головной мозг", "The brain", "Beyin"),
    wrong: [
      Tr("Сердце", "The heart", "Kalp"),
      Tr("Желудок", "The stomach", "Mide"),
      Tr("Печень", "The liver", "Karaciğer"),
    ],
    why: Tr(
      "Мозг получает сигналы от органов чувств по нервам и посылает команды мышцам и органам. В нём около 86 миллиардов нейронов.",
      "The brain receives signals from the senses through nerves and sends commands to muscles and organs. It has about 86 billion neurons.",
      "Beyin, duyu organlarından sinirler yoluyla sinyaller alır ve kaslara, organlara komut gönderir. İçinde yaklaşık 86 milyar nöron vardır.",
    ),
  ),
  Question.odd(
    id: "hu-digestive",
    category: Category.human,
    difficulty: 2,
    right: Tr("Лёгкие", "Lungs", "Akciğerler"),
    wrong: [
      Tr("Желудок", "Stomach", "Mide"),
      Tr("Пищевод", "Oesophagus", "Yemek borusu"),
      Tr("Кишечник", "Intestines", "Bağırsaklar"),
    ],
    why: Tr(
      "Желудок, пищевод и кишечник — части пищеварительной системы. Лёгкие относятся к дыхательной.",
      "The stomach, oesophagus and intestines belong to the digestive system. The lungs belong to the respiratory system.",
      "Mide, yemek borusu ve bağırsaklar sindirim sistemine aittir. Akciğerler ise solunum sistemine aittir.",
    ),
  ),
  Question.choice(
    id: "hu-pupil",
    category: Category.human,
    difficulty: 2,
    ask: Tr(
      "Что происходит со зрачками в темноте?",
      "What happens to your pupils in the dark?",
      "Karanlıkta göz bebeklerine ne olur?",
    ),
    right: Tr("Расширяются", "They get wider", "Büyürler"),
    wrong: [
      Tr("Сужаются", "They get narrower", "Küçülürler"),
      Tr("Не меняются", "Nothing changes", "Değişmezler"),
      Tr("Закрываются", "They close", "Kapanırlar"),
    ],
    why: Tr(
      "Зрачок — отверстие, через которое свет попадает в глаз. В темноте радужка расширяет его, чтобы впустить больше света, а на ярком свету — сужает.",
      "The pupil is the opening that lets light into the eye. In the dark the iris widens it to let in more light; in bright light it narrows it.",
      "Göz bebeği, ışığın göze girdiği açıklıktır. Karanlıkta iris onu büyüterek daha çok ışık alır, parlak ışıkta ise küçültür.",
    ),
  ),
  Question.fact(
    id: "hu-pulse",
    category: Category.human,
    difficulty: 1,
    statement: Tr(
      "В покое сердце взрослого бьётся примерно 60–100 раз в минуту.",
      "At rest, an adult’s heart beats about 60 to 100 times a minute.",
      "Dinlenme hâlinde yetişkin bir insanın kalbi dakikada yaklaşık 60–100 kez atar.",
    ),
    truth: true,
    why: Tr(
      "Это нормальный пульс в покое. У детей сердце бьётся чаще, у тренированных спортсменов бывает реже. Пульс можно посчитать на запястье или на шее.",
      "That is a normal resting pulse. Children’s hearts beat faster, and trained athletes’ hearts can beat slower. You can count your pulse at your wrist or neck.",
      "Bu, normal dinlenme nabzıdır. Çocukların kalbi daha hızlı, antrenmanlı sporcularınki daha yavaş atabilir. Nabız el bileğinden ya da boyundan sayılabilir.",
    ),
  ),
  Question.choice(
    id: "hu-blood-donor",
    category: Category.human,
    difficulty: 3,
    ask: Tr(
      "Эритроциты какой группы крови называют «универсальными» — их можно перелить почти любому?",
      "Red blood cells of which blood type are called “universal” because almost anyone can receive them?",
      "Hangi kan grubunun alyuvarlarına “evrensel” denir, yani neredeyse herkese verilebilir?",
    ),
    right: Tr("0 (I) резус-отрицательная", "O negative", "0 Rh negatif"),
    wrong: [
      Tr("AB (IV) резус-положительная", "AB positive", "AB Rh pozitif"),
      Tr("A (II) резус-положительная", "A positive", "A Rh pozitif"),
      Tr("B (III) резус-отрицательная", "B negative", "B Rh negatif"),
    ],
    why: Tr(
      "На эритроцитах группы 0 нет антигенов A и B, а у резус-отрицательной нет и антигена D, поэтому опасная реакция на них бывает реже всего. Но врачи всё равно стараются переливать кровь той же группы.",
      "Group O red cells carry no A or B antigens, and Rh-negative ones also lack the D antigen, so they are the least likely to cause a dangerous reaction. Doctors still prefer to give blood of the same type.",
      "0 grubu alyuvarlarda A ve B antijenleri yoktur, Rh negatif olanlarda D antijeni de yoktur; bu yüzden tehlikeli bir tepkiye en az bunlar yol açar. Yine de doktorlar mümkünse aynı grup kanı verir.",
    ),
  ),
  Question.choice(
    id: "hu-vaccine",
    category: Category.human,
    difficulty: 2,
    ask: Tr(
      "Как работает прививка?",
      "How does a vaccine work?",
      "Aşı nasıl işe yarar?",
    ),
    right: Tr(
      "Учит иммунитет заранее узнавать микроб",
      "It teaches the immune system to recognise a germ in advance",
      "Bağışıklık sistemine mikrobu önceden tanımayı öğretir",
    ),
    wrong: [
      Tr(
        "Убивает все микробы в теле",
        "It kills all the germs in the body",
        "Vücuttaki bütün mikropları öldürür",
      ),
      Tr(
        "Работает как антибиотик",
        "It works like an antibiotic",
        "Antibiyotik gibi etki eder",
      ),
      Tr(
        "Заменяет часть крови",
        "It replaces part of the blood",
        "Kanın bir kısmının yerini alır",
      ),
    ],
    why: Tr(
      "Прививка показывает иммунитету безопасную «примету» микроба — например, ослабленный микроб или его белок. Иммунитет запоминает её и при встрече с настоящим микробом отвечает быстро.",
      "A vaccine shows the immune system a harmless sign of the germ, such as a weakened germ or one of its proteins. The immune system remembers it and responds quickly when it meets the real germ.",
      "Aşı, bağışıklık sistemine mikrobun zararsız bir işaretini gösterir; örneğin zayıflatılmış mikrobu ya da onun bir proteinini. Bağışıklık sistemi bunu hatırlar ve gerçek mikropla karşılaşınca hızla tepki verir.",
    ),
  ),
  Question.fact(
    id: "hu-tongue",
    category: Category.human,
    difficulty: 3,
    statement: Tr(
      "На языке есть отдельные зоны для сладкого, солёного, кислого и горького.",
      "The tongue has separate zones for sweet, salty, sour and bitter.",
      "Dilde tatlı, tuzlu, ekşi ve acı için ayrı bölgeler vardır.",
    ),
    truth: false,
    why: Tr(
      "Это старая ошибка из учебников. Вкусовые почки, которые чувствуют все вкусы, есть по всему языку.",
      "That is an old textbook mistake. Taste buds that sense every taste are found all over the tongue.",
      "Bu, eski ders kitaplarından kalma bir hatadır. Bütün tatları algılayan tat tomurcukları dilin her yerinde bulunur.",
    ),
  ),
];
