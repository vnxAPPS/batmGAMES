import '../core.dart';

/// Фауна: животные.
const fauna = <Question>[
  Question.choice(
    id: "fa-whale",
    category: Category.fauna,
    difficulty: 1,
    ask: Tr(
      "К какой группе животных относится кит?",
      "Which group of animals does a whale belong to?",
      "Balina hangi hayvan grubuna girer?",
    ),
    right: Tr("Млекопитающие", "Mammals", "Memeliler"),
    wrong: [
      Tr("Рыбы", "Fish", "Balıklar"),
      Tr("Земноводные", "Amphibians", "İki yaşamlılar"),
      Tr("Пресмыкающиеся", "Reptiles", "Sürüngenler"),
    ],
    why: Tr(
      "Кит дышит воздухом лёгкими, он теплокровный и кормит детёнышей молоком — как все млекопитающие.",
      "A whale breathes air with its lungs, is warm-blooded and feeds its young on milk, like all mammals.",
      "Balina akciğerleriyle hava solur, sıcakkanlıdır ve yavrusunu sütle besler; tıpkı bütün memeliler gibi.",
    ),
  ),
  Question.choice(
    id: "fa-spider",
    category: Category.fauna,
    difficulty: 1,
    ask: Tr(
      "Сколько ног у паука?",
      "How many legs does a spider have?",
      "Örümceğin kaç bacağı vardır?",
    ),
    right: Tr.same("8"),
    wrong: [Tr.same("6"), Tr.same("10"), Tr.same("4")],
    why: Tr(
      "У пауков 8 ног, а у насекомых — 6. Поэтому паук — не насекомое, а паукообразное.",
      "Spiders have 8 legs and insects have 6, so a spider is not an insect but an arachnid.",
      "Örümceklerin 8, böceklerin 6 bacağı vardır. Bu yüzden örümcek böcek değil, örümceğimsidir.",
    ),
  ),
  Question.odd(
    id: "fa-shark",
    category: Category.fauna,
    difficulty: 1,
    right: Tr("Акула", "Shark", "Köpek balığı"),
    wrong: [
      Tr("Дельфин", "Dolphin", "Yunus"),
      Tr("Кит", "Whale", "Balina"),
      Tr("Тюлень", "Seal", "Fok"),
    ],
    why: Tr(
      "Дельфин, кит и тюлень — млекопитающие: дышат воздухом и кормят детёнышей молоком. Акула — рыба и дышит жабрами.",
      "Dolphins, whales and seals are mammals: they breathe air and feed their young on milk. A shark is a fish and breathes with gills.",
      "Yunus, balina ve fok memelidir: hava solurlar ve yavrularını sütle beslerler. Köpek balığı ise balıktır ve solungaçlarıyla solur.",
    ),
  ),
  Question.fact(
    id: "fa-bat",
    category: Category.fauna,
    difficulty: 1,
    statement: Tr(
      "Летучая мышь — это птица.",
      "A bat is a bird.",
      "Yarasa bir kuştur.",
    ),
    truth: false,
    why: Tr(
      "Летучие мыши — млекопитающие: у них шерсть, а детёнышей они кормят молоком. Это единственные млекопитающие, которые умеют по-настоящему летать.",
      "Bats are mammals: they have fur and feed their young on milk. They are the only mammals that can truly fly.",
      "Yarasalar memelidir: vücutları kıllarla kaplıdır ve yavrularını sütle beslerler. Gerçekten uçabilen tek memeliler onlardır.",
    ),
  ),
  Question.choice(
    id: "fa-bluewhale",
    category: Category.fauna,
    difficulty: 2,
    ask: Tr(
      "Кто самое тяжёлое животное из всех, что жили на Земле?",
      "What is the heaviest animal that has ever lived on Earth?",
      "Dünyada yaşamış en ağır hayvan hangisidir?",
    ),
    right: Tr("Синий кит", "Blue whale", "Mavi balina"),
    wrong: [
      Tr("Африканский слон", "African elephant", "Afrika fili"),
      Tr("Тираннозавр", "Tyrannosaurus", "Tiranozor"),
      Tr("Китовая акула", "Whale shark", "Balina köpek balığı"),
    ],
    why: Tr(
      "Синий кит достигает 30 метров в длину и весит до 150–190 тонн — больше любого известного динозавра.",
      "A blue whale can be 30 metres long and weigh up to 150–190 tonnes, more than any known dinosaur.",
      "Mavi balina 30 metre uzunluğa ve 150–190 ton ağırlığa ulaşabilir; bilinen bütün dinozorlardan ağırdır.",
    ),
  ),
  Question.choice(
    id: "fa-cheetah",
    category: Category.fauna,
    difficulty: 1,
    ask: Tr(
      "Кто быстрее всех бегает на суше?",
      "Which is the fastest land animal?",
      "Karada en hızlı koşan hayvan hangisidir?",
    ),
    right: Tr("Гепард", "Cheetah", "Çita"),
    wrong: [
      Tr("Лошадь", "Horse", "At"),
      Tr("Страус", "Ostrich", "Deve kuşu"),
      Tr("Лев", "Lion", "Aslan"),
    ],
    why: Tr(
      "Гепард разгоняется примерно до 100 км/ч, но лишь на короткий рывок в несколько сотен метров.",
      "A cheetah reaches about 100 km/h, but only in a short dash of a few hundred metres.",
      "Çita saatte yaklaşık 100 kilometreye çıkar, ama yalnızca birkaç yüz metrelik kısa bir atakta.",
    ),
  ),
  Question.fact(
    id: "fa-ostrich",
    category: Category.fauna,
    difficulty: 1,
    statement: Tr(
      "Испуганный страус прячет голову в песок.",
      "A frightened ostrich buries its head in the sand.",
      "Korkan deve kuşu başını kuma gömer.",
    ),
    truth: false,
    why: Tr(
      "Это миф. Страус опускает голову к земле, когда переворачивает яйца в гнезде-ямке, а от опасности убегает — со скоростью до 70 км/ч.",
      "That is a myth. An ostrich lowers its head to turn its eggs in a nest dug in the ground, and it runs from danger at up to 70 km/h.",
      "Bu bir efsanedir. Deve kuşu, yerde kazdığı yuvadaki yumurtaları çevirirken başını yere eğer; tehlikeden ise saatte 70 kilometreye varan hızla kaçar.",
    ),
  ),
  Question.choice(
    id: "fa-tadpole",
    category: Category.fauna,
    difficulty: 2,
    ask: Tr(
      "Чем дышит головастик?",
      "How does a tadpole breathe?",
      "İribaş nasıl solunum yapar?",
    ),
    right: Tr("Жабрами", "With gills", "Solungaçlarıyla"),
    wrong: [
      Tr(
        "Лёгкими, как взрослая лягушка",
        "With lungs, like an adult frog",
        "Yetişkin kurbağa gibi akciğerleriyle",
      ),
      Tr("Хвостом", "With its tail", "Kuyruğuyla"),
      Tr(
        "Он не дышит до превращения",
        "It does not breathe until it changes",
        "Dönüşene kadar solunum yapmaz",
      ),
    ],
    why: Tr(
      "Головастик живёт в воде и дышит жабрами, как рыба. Потом у него вырастают лёгкие и лапы, а хвост и жабры исчезают — это превращение называется метаморфозом.",
      "A tadpole lives in water and breathes with gills, like a fish. Later it grows lungs and legs, and its tail and gills disappear; this change is called metamorphosis.",
      "İribaş suda yaşar ve balık gibi solungaçlarıyla solunum yapar. Sonra akciğerleri ve bacakları çıkar, kuyruğu ve solungaçları kaybolur; bu değişime başkalaşım (metamorfoz) denir.",
    ),
  ),
  Question.odd(
    id: "fa-frog",
    category: Category.fauna,
    difficulty: 2,
    right: Tr("Лягушка", "Frog", "Kurbağa"),
    wrong: [
      Tr("Черепаха", "Turtle", "Kaplumbağa"),
      Tr("Ящерица", "Lizard", "Kertenkele"),
      Tr("Змея", "Snake", "Yılan"),
    ],
    why: Tr(
      "Черепаха, ящерица и змея — пресмыкающиеся: у них сухая чешуйчатая кожа, и большинство из них откладывает на суше яйца в плотной оболочке. Лягушка — земноводное: у неё влажная кожа, а икру она обычно мечет в воду.",
      "Turtles, lizards and snakes are reptiles: they have dry, scaly skin, and most of them lay shelled eggs on land. A frog is an amphibian: it has moist skin and usually lays its eggs in water.",
      "Kaplumbağa, kertenkele ve yılan sürüngendir: derileri kuru ve pulludur, çoğu kabuklu yumurtalarını karaya bırakır. Kurbağa ise iki yaşamlıdır: derisi nemlidir, yumurtalarını genellikle suya bırakır.",
    ),
  ),
  Question.choice(
    id: "fa-panda",
    category: Category.fauna,
    difficulty: 1,
    ask: Tr(
      "Чем в основном питается большая панда?",
      "What does a giant panda mostly eat?",
      "Dev panda çoğunlukla ne yer?",
    ),
    right: Tr("Бамбуком", "Bamboo", "Bambu"),
    wrong: [
      Tr("Рыбой", "Fish", "Balık"),
      Tr("Мёдом", "Honey", "Bal"),
      Tr("Насекомыми", "Insects", "Böcek"),
    ],
    why: Tr(
      "Около 99% рациона панды — бамбук: она съедает его по 12–38 кг в день, хотя по происхождению относится к хищным.",
      "About 99% of a panda’s diet is bamboo: it eats 12–38 kg a day, even though it belongs to the carnivore order.",
      "Pandanın beslenmesinin yaklaşık %99’u bambudur: etoburlar takımından olmasına rağmen günde 12–38 kilogram bambu yer.",
    ),
  ),
  Question.choice(
    id: "fa-octopus",
    category: Category.fauna,
    difficulty: 2,
    ask: Tr(
      "Сколько сердец у осьминога?",
      "How many hearts does an octopus have?",
      "Ahtapotun kaç kalbi vardır?",
    ),
    right: Tr.same("3"),
    wrong: [Tr.same("1"), Tr.same("2"), Tr.same("8")],
    why: Tr(
      "Два сердца гонят кровь через жабры, третье — по всему телу. А кровь у осьминога голубая: в ней медь, а не железо.",
      "Two hearts pump blood through the gills, and the third pumps it around the body. Octopus blood is blue because it carries copper instead of iron.",
      "İki kalp kanı solungaçlara, üçüncüsü bütün vücuda pompalar. Ahtapotun kanı mavidir, çünkü demir yerine bakır taşır.",
    ),
  ),
  Question.fact(
    id: "fa-goldfish",
    category: Category.fauna,
    difficulty: 2,
    statement: Tr(
      "У золотой рыбки память всего 3 секунды.",
      "A goldfish has a memory of only 3 seconds.",
      "Japon balığının hafızası sadece 3 saniyedir.",
    ),
    truth: false,
    why: Tr(
      "Опыты показывают, что золотые рыбки месяцами помнят то, чему их научили: например, что корм дают после звука.",
      "Experiments show goldfish remember what they have learned for months, for example that food comes after a sound.",
      "Deneyler, japon balıklarının öğrendiklerini aylarca hatırladığını gösteriyor; örneğin bir sesten sonra yem geldiğini.",
    ),
  ),
  Question.choice(
    id: "fa-platypus",
    category: Category.fauna,
    difficulty: 2,
    ask: Tr(
      "Какое млекопитающее откладывает яйца?",
      "Which mammal lays eggs?",
      "Hangi memeli yumurtlar?",
    ),
    right: Tr("Утконос", "Platypus", "Ornitorenk"),
    wrong: [
      Tr("Кенгуру", "Kangaroo", "Kanguru"),
      Tr("Дельфин", "Dolphin", "Yunus"),
      Tr("Ёж", "Hedgehog", "Kirpi"),
    ],
    why: Tr(
      "Утконос и ехидна — однопроходные: они откладывают яйца, а вылупившихся детёнышей кормят молоком.",
      "The platypus and the echidna are monotremes: they lay eggs, then feed their hatched young on milk.",
      "Ornitorenk ve ekidna tek deliklilerdir: yumurtlarlar, yumurtadan çıkan yavrularını sütle beslerler.",
    ),
  ),
  Question.choice(
    id: "fa-kangaroo",
    category: Category.fauna,
    difficulty: 1,
    ask: Tr(
      "Где кенгуру носит детёныша?",
      "Where does a kangaroo carry its baby?",
      "Kanguru yavrusunu nerede taşır?",
    ),
    right: Tr(
      "В сумке на животе",
      "In a pouch on its belly",
      "Karnındaki kesede",
    ),
    wrong: [
      Tr("На спине", "On its back", "Sırtında"),
      Tr("В зубах", "In its mouth", "Ağzında"),
      Tr("В гнезде на дереве", "In a nest in a tree", "Ağaçtaki bir yuvada"),
    ],
    why: Tr(
      "Кенгурёнок рождается размером с фасолину, сам заползает в сумку и живёт там несколько месяцев, питаясь молоком.",
      "A baby kangaroo is born about the size of a bean, crawls into the pouch by itself and lives there for months, drinking milk.",
      "Kanguru yavrusu fasulye büyüklüğünde doğar, keseye kendisi tırmanır ve aylarca orada sütle beslenerek yaşar.",
    ),
  ),
  Question.choice(
    id: "fa-honey",
    category: Category.fauna,
    difficulty: 1,
    ask: Tr("Кто делает мёд?", "Who makes honey?", "Balı kim yapar?"),
    right: Tr("Пчёлы", "Honeybees", "Bal arıları"),
    wrong: [
      Tr("Стрекозы", "Dragonflies", "Yusufçuklar"),
      Tr("Муравьи", "Ants", "Karıncalar"),
      Tr("Бабочки", "Butterflies", "Kelebekler"),
    ],
    why: Tr(
      "Пчёлы собирают нектар, приносят в улей, выпаривают из него воду и запечатывают мёд в восковых сотах — это их запас еды на зиму.",
      "Bees collect nectar, bring it to the hive, evaporate the water and seal the honey in wax combs as food for winter.",
      "Arılar nektar toplar, kovana getirir, içindeki suyu buharlaştırır ve balı kış için besin olarak mum peteklere kapatır.",
    ),
  ),
  Question.choice(
    id: "fa-pupa",
    category: Category.fauna,
    difficulty: 2,
    ask: Tr(
      "Кем становится гусеница, прежде чем превратиться в бабочку?",
      "What does a caterpillar become before it turns into a butterfly?",
      "Tırtıl kelebek olmadan önce neye dönüşür?",
    ),
    right: Tr("Куколкой", "A pupa (chrysalis)", "Pupaya (krizalite)"),
    wrong: [
      Tr("Яйцом", "An egg", "Yumurtaya"),
      Tr("Головастиком", "A tadpole", "İribaşa"),
      Tr("Нимфой", "A nymph", "Nimfe"),
    ],
    why: Tr(
      "Бабочка проходит четыре стадии: яйцо, гусеница, куколка и взрослая бабочка. Внутри куколки тело гусеницы полностью перестраивается.",
      "A butterfly goes through four stages: egg, caterpillar, pupa and adult. Inside the pupa, the caterpillar’s body is completely rebuilt.",
      "Kelebek dört evreden geçer: yumurta, tırtıl, pupa ve ergin kelebek. Pupanın içinde tırtılın vücudu baştan sona yeniden şekillenir.",
    ),
  ),
  Question.compare(
    id: "fa-tortoise",
    category: Category.fauna,
    difficulty: 2,
    ask: Tr(
      "Кто живёт дольше?",
      "Which lives longer?",
      "Hangisi daha uzun yaşar?",
    ),
    right: Tr("Гигантская черепаха", "Giant tortoise", "Dev kaplumbağa"),
    other: Tr("Слон", "Elephant", "Fil"),
    why: Tr(
      "Гигантские черепахи живут больше 100 лет: черепаха Джонатан с острова Святой Елены вылупилась около 1832 года. Слоны живут 60–70 лет.",
      "Giant tortoises live over 100 years: Jonathan, a tortoise on Saint Helena, hatched around 1832. Elephants live 60–70 years.",
      "Dev kaplumbağalar 100 yıldan fazla yaşar: Saint Helena adasındaki Jonathan adlı kaplumbağa 1832 civarında yumurtadan çıktı. Filler ise 60–70 yıl yaşar.",
    ),
  ),
  Question.fact(
    id: "fa-chameleon",
    category: Category.fauna,
    difficulty: 3,
    statement: Tr(
      "Хамелеон меняет цвет, чтобы слиться с любым фоном.",
      "A chameleon changes colour to match any background.",
      "Bukalemun her zemine uymak için renk değiştirir.",
    ),
    truth: false,
    why: Tr(
      "Подстроиться под любой фон хамелеон не может. Его цвет меняется от настроения и температуры: так он общается с сородичами и согревается.",
      "A chameleon cannot match just any background. Its colour changes with its mood and temperature: that is how it signals to other chameleons and warms up.",
      "Bukalemun her zemine uyum sağlayamaz. Rengi ruh hâline ve sıcaklığa göre değişir: böylece diğer bukalemunlarla iletişim kurar ve ısınır.",
    ),
  ),
  Question.choice(
    id: "fa-penguin",
    category: Category.fauna,
    difficulty: 1,
    ask: Tr(
      "Какая птица не умеет летать?",
      "Which bird cannot fly?",
      "Hangi kuş uçamaz?",
    ),
    right: Tr("Пингвин", "Penguin", "Penguen"),
    wrong: [
      Tr("Ласточка", "Swallow", "Kırlangıç"),
      Tr("Орёл", "Eagle", "Kartal"),
      Tr("Колибри", "Hummingbird", "Sinek kuşu"),
    ],
    why: Tr(
      "Крылья пингвина превратились в ласты: в воздух на них не подняться, зато под водой пингвин «летает» очень быстро.",
      "A penguin’s wings have become flippers: they cannot lift it into the air, but underwater the penguin “flies” very fast.",
      "Penguenin kanatları yüzgece dönüşmüştür: onu havaya kaldıramaz, ama penguen su altında adeta uçar.",
    ),
  ),
  Question.odd(
    id: "fa-tick",
    category: Category.fauna,
    difficulty: 3,
    right: Tr("Клещ", "Tick", "Kene"),
    wrong: [
      Tr("Муравей", "Ant", "Karınca"),
      Tr("Божья коровка", "Ladybird", "Uğur böceği"),
      Tr("Комар", "Mosquito", "Sivrisinek"),
    ],
    why: Tr(
      "Муравей, божья коровка и комар — насекомые, у них 6 ног. Клещ — паукообразное, как паук: у взрослого клеща 8 ног.",
      "Ants, ladybirds and mosquitoes are insects with 6 legs. A tick is an arachnid, like a spider: an adult tick has 8 legs.",
      "Karınca, uğur böceği ve sivrisinek 6 bacaklı böceklerdir. Kene ise örümcek gibi bir örümceğimsidir: ergin kenenin 8 bacağı vardır.",
    ),
  ),
  Question.choice(
    id: "fa-fish",
    category: Category.fauna,
    difficulty: 2,
    ask: Tr(
      "Как рыба получает кислород?",
      "How does a fish get oxygen?",
      "Balık oksijeni nasıl alır?",
    ),
    right: Tr(
      "Из воды через жабры",
      "From the water, through its gills",
      "Sudan, solungaçlarıyla",
    ),
    wrong: [
      Tr("Через плавники", "Through its fins", "Yüzgeçleriyle"),
      Tr("Через чешую", "Through its scales", "Pullarıyla"),
      Tr(
        "Рыбам кислород не нужен",
        "Fish do not need oxygen",
        "Balıkların oksijene ihtiyacı yoktur",
      ),
    ],
    why: Tr(
      "Вода проходит через жабры, и растворённый в ней кислород переходит в кровь через тонкие стенки жаберных лепестков.",
      "Water flows over the gills, and the oxygen dissolved in it passes into the blood through their thin walls.",
      "Su solungaçlardan geçer, suda çözünmüş oksijen de solungaçların ince çeperlerinden kana geçer.",
    ),
  ),
  Question.fact(
    id: "fa-dolphin",
    category: Category.fauna,
    difficulty: 1,
    statement: Tr(
      "Дельфины дышат воздухом.",
      "Dolphins breathe air.",
      "Yunuslar hava solur.",
    ),
    truth: true,
    why: Tr(
      "Дельфин — млекопитающее. Он поднимается к поверхности и дышит через дыхало на макушке, а под водой задерживает дыхание.",
      "A dolphin is a mammal. It comes up to the surface to breathe through the blowhole on top of its head and holds its breath underwater.",
      "Yunus bir memelidir. Nefes almak için yüzeye çıkar, başının üstündeki solunum deliğinden solur ve su altında nefesini tutar.",
    ),
  ),
  Question.fact(
    id: "fa-hummingbird",
    category: Category.fauna,
    difficulty: 2,
    statement: Tr(
      "Колибри умеет летать задом наперёд.",
      "A hummingbird can fly backwards.",
      "Sinek kuşu geriye doğru uçabilir.",
    ),
    truth: true,
    why: Tr(
      "Колибри — единственные птицы, которые умеют лететь назад. Их крылья описывают «восьмёрку» и делают до 50–80 взмахов в секунду.",
      "Hummingbirds are the only birds that can fly backwards. Their wings trace a figure of eight, beating up to 50–80 times a second.",
      "Geriye doğru uçabilen tek kuşlar sinek kuşlarıdır. Kanatları havada sekiz çizer ve saniyede 50–80 kez çırpar.",
    ),
  ),
];
