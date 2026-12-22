import '../core.dart';

/// Флора: растения и грибы (их часто считают растениями).
const flora = <Question>[
  Question.choice(
    id: "fl-co2",
    category: Category.flora,
    difficulty: 1,
    ask: Tr(
      "Какой газ растения берут из воздуха для фотосинтеза?",
      "Which gas do plants take from the air for photosynthesis?",
      "Bitkiler fotosentez için havadan hangi gazı alır?",
    ),
    right: Tr("Углекислый газ", "Carbon dioxide", "Karbondioksit"),
    wrong: [
      Tr("Кислород", "Oxygen", "Oksijen"),
      Tr("Азот", "Nitrogen", "Azot"),
      Tr("Водород", "Hydrogen", "Hidrojen"),
    ],
    why: Tr(
      "На свету растение строит сахар из углекислого газа и воды, а кислород выделяет в воздух.",
      "In the light, a plant builds sugar from carbon dioxide and water and releases oxygen into the air.",
      "Bitki ışıkta karbondioksit ve sudan şeker yapar, oksijeni ise havaya verir.",
    ),
  ),
  Question.choice(
    id: "fl-chlorophyll",
    category: Category.flora,
    difficulty: 1,
    ask: Tr(
      "Какое вещество делает листья зелёными?",
      "What makes leaves green?",
      "Yaprakları yeşil yapan madde hangisidir?",
    ),
    right: Tr("Хлорофилл", "Chlorophyll", "Klorofil"),
    wrong: [
      Tr("Гемоглобин", "Haemoglobin", "Hemoglobin"),
      Tr("Меланин", "Melanin", "Melanin"),
      Tr("Каротин", "Carotene", "Karoten"),
    ],
    why: Tr(
      "Хлорофилл поглощает красный и синий свет, а зелёный отражает. Гемоглобин окрашивает кровь, меланин — кожу и волосы, каротин — морковь.",
      "Chlorophyll absorbs red and blue light and reflects green. Haemoglobin colours blood, melanin colours skin and hair, and carotene colours carrots.",
      "Klorofil kırmızı ve mavi ışığı emer, yeşili yansıtır. Hemoglobin kana, melanin deriye ve saça, karoten de havuca rengini verir.",
    ),
  ),
  Question.fact(
    id: "fl-soil",
    category: Category.flora,
    difficulty: 2,
    statement: Tr(
      "Растение набирает массу в основном из почвы.",
      "A plant gets most of its mass from the soil.",
      "Bitki kütlesinin çoğunu topraktan alır.",
    ),
    truth: false,
    why: Tr(
      "Большая часть сухой массы растения — углерод из углекислого газа воздуха. Ещё в XVII веке ван Гельмонт вырастил иву в горшке: дерево прибавило десятки килограммов, а земли убыло совсем немного.",
      "Most of a plant’s dry mass is carbon taken from carbon dioxide in the air. In the 17th century van Helmont grew a willow in a pot: the tree gained tens of kilograms, while the soil lost very little.",
      "Bitkinin kuru kütlesinin çoğu, havadaki karbondioksitten gelen karbondur. 17. yüzyılda van Helmont saksıda bir söğüt yetiştirdi: ağaç onlarca kilogram ağırlaştı, toprak ise çok az azaldı.",
    ),
  ),
  Question.choice(
    id: "fl-root",
    category: Category.flora,
    difficulty: 1,
    ask: Tr(
      "Какая часть растения впитывает воду из почвы?",
      "Which part of a plant takes up water from the soil?",
      "Bitkinin hangi kısmı topraktan su alır?",
    ),
    right: Tr("Корень", "The root", "Kök"),
    wrong: [
      Tr("Лист", "A leaf", "Yaprak"),
      Tr("Цветок", "The flower", "Çiçek"),
      Tr("Плод", "The fruit", "Meyve"),
    ],
    why: Tr(
      "Тонкие корневые волоски впитывают воду с растворёнными солями, а по стеблю она поднимается к листьям.",
      "Tiny root hairs take up water with dissolved minerals, and the stem carries it up to the leaves.",
      "İnce kök tüyleri suyu ve içinde çözünmüş mineralleri emer, gövde de bu suyu yapraklara taşır.",
    ),
  ),
  Question.choice(
    id: "fl-stomata",
    category: Category.flora,
    difficulty: 2,
    ask: Tr(
      "Через что лист испаряет воду и обменивается газами с воздухом?",
      "What does a leaf use to let out water and exchange gases with the air?",
      "Yaprak suyu buharlaştırmak ve havayla gaz alışverişi yapmak için neyi kullanır?",
    ),
    right: Tr(
      "Устьица — крошечные поры",
      "Stomata, tiny pores",
      "Gözenekler (stomalar)",
    ),
    wrong: [
      Tr("Жилки", "Veins", "Damarlar"),
      Tr("Черешок", "The leaf stalk", "Yaprak sapı"),
      Tr("Корневые волоски", "Root hairs", "Kök tüyleri"),
    ],
    why: Tr(
      "Устьица — поры на листе, обычно с нижней стороны. Через них входит углекислый газ, а выходят кислород и водяной пар. Каждую пору открывают и закрывают две клетки по краям.",
      "Stomata are pores, usually on the underside of a leaf. Carbon dioxide gets in through them, and oxygen and water vapour get out. Two guard cells open and close each pore.",
      "Gözenekler genellikle yaprağın alt yüzündedir. Karbondioksit buradan girer, oksijen ve su buharı buradan çıkar. Her gözeneği iki bekçi hücre açıp kapatır.",
    ),
  ),
  Question.choice(
    id: "fl-ovary",
    category: Category.flora,
    difficulty: 2,
    ask: Tr(
      "Из какой части цветка развивается плод?",
      "Which part of a flower becomes the fruit?",
      "Çiçeğin hangi kısmı meyveye dönüşür?",
    ),
    right: Tr("Завязь", "The ovary", "Yumurtalık"),
    wrong: [
      Tr("Лепесток", "A petal", "Taç yaprak"),
      Tr("Тычинка", "A stamen", "Ercik"),
      Tr("Чашелистик", "A sepal", "Çanak yaprak"),
    ],
    why: Tr(
      "После опыления и оплодотворения из семязачатков внутри завязи развиваются семена, а сама завязь разрастается в плод. Тычинки дают пыльцу, а лепестки привлекают опылителей.",
      "After pollination and fertilisation, the ovules inside the ovary become seeds, and the ovary itself grows into the fruit. Stamens make pollen, and petals attract pollinators.",
      "Tozlaşma ve döllenmeden sonra yumurtalığın içindeki tohum taslakları tohuma dönüşür, yumurtalık da büyüyüp meyve olur. Ercikler polen üretir, taç yapraklar ise tozlaştırıcıları çeker.",
    ),
  ),
  Question.fact(
    id: "fl-tomato",
    category: Category.flora,
    difficulty: 2,
    statement: Tr(
      "Помидор с точки зрения ботаники — ягода.",
      "Botanically, a tomato is a berry.",
      "Botanik açıdan domates üzümsü bir meyvedir.",
    ),
    truth: true,
    why: Tr(
      "Ягода у ботаников — сочный плод из одной завязи, у которого семена спрятаны в мякоти. Таковы помидор, виноград, черника и даже банан.",
      "To a botanist, a berry is a fleshy fruit grown from a single ovary, with its seeds inside the flesh. Tomatoes, grapes, blueberries and even bananas are berries.",
      "Botanikte üzümsü meyve, tek bir yumurtalıktan gelişen ve tohumları etli kısmın içinde olan meyvedir. Domates, üzüm, yaban mersini, hatta muz da böyledir.",
    ),
  ),
  Question.fact(
    id: "fl-strawberry",
    category: Category.flora,
    difficulty: 3,
    statement: Tr(
      "Клубника — ягода в ботаническом смысле.",
      "Botanically, a strawberry is a berry.",
      "Botanik açıdan çilek üzümsü bir meyvedir.",
    ),
    truth: false,
    why: Tr(
      "Сочная часть клубники — разросшееся цветоложе, а настоящие плоды — маленькие орешки-«семечки» на её поверхности.",
      "The juicy part of a strawberry is the swollen base of the flower. Its real fruits are the tiny “seeds” on the surface.",
      "Çileğin sulu kısmı, çiçek tablasının büyümüş hâlidir. Asıl meyveler, yüzeyindeki küçük “tohum”lardır.",
    ),
  ),
  Question.choice(
    id: "fl-wind",
    category: Category.flora,
    difficulty: 2,
    ask: Tr(
      "Какое из этих растений опыляется ветром?",
      "Which of these plants is pollinated by the wind?",
      "Bu bitkilerden hangisi rüzgârla tozlaşır?",
    ),
    right: Tr("Кукуруза", "Maize (corn)", "Mısır"),
    wrong: [
      Tr("Подсолнечник", "Sunflower", "Ayçiçeği"),
      Tr("Клевер", "Clover", "Yonca"),
      Tr("Яблоня", "Apple tree", "Elma ağacı"),
    ],
    why: Tr(
      "Цветки кукурузы невзрачные и без нектара, зато дают очень много лёгкой пыльцы — её разносит ветер. Подсолнечник, клевер и яблоню опыляют в основном пчёлы.",
      "Maize flowers are plain and have no nectar, but they make lots of light pollen that the wind carries. Sunflowers, clover and apple trees are mostly pollinated by bees.",
      "Mısırın çiçekleri gösterişsizdir ve nektarı yoktur, ama rüzgârın taşıdığı bol miktarda hafif polen üretir. Ayçiçeğini, yoncayı ve elma ağacını ise çoğunlukla arılar tozlaştırır.",
    ),
  ),
  Question.odd(
    id: "fl-moss",
    category: Category.flora,
    difficulty: 1,
    right: Tr("Мох", "Moss", "Yosun"),
    wrong: [
      Tr("Ромашка", "Daisy", "Papatya"),
      Tr("Роза", "Rose", "Gül"),
      Tr("Тюльпан", "Tulip", "Lale"),
    ],
    why: Tr(
      "Ромашка, роза и тюльпан — цветковые растения. Мох не цветёт и размножается спорами.",
      "Daisies, roses and tulips are flowering plants. Moss never flowers and spreads by spores.",
      "Papatya, gül ve lale çiçekli bitkilerdir. Yosun çiçek açmaz, sporlarla çoğalır.",
    ),
  ),
  Question.odd(
    id: "fl-fern",
    category: Category.flora,
    difficulty: 2,
    right: Tr("Папоротник", "Fern", "Eğrelti otu"),
    wrong: [
      Tr("Сосна", "Pine", "Çam"),
      Tr("Ель", "Spruce", "Ladin"),
      Tr("Пихта", "Fir", "Köknar"),
    ],
    why: Tr(
      "Сосна, ель и пихта — хвойные: их семена созревают в шишках. Папоротник семян не даёт, он размножается спорами.",
      "Pine, spruce and fir are conifers: their seeds ripen in cones. Ferns make no seeds; they spread by spores.",
      "Çam, ladin ve köknar iğne yapraklıdır: tohumları kozalaklarda olgunlaşır. Eğrelti otu tohum vermez, sporlarla çoğalır.",
    ),
  ),
  Question.choice(
    id: "fl-tallest",
    category: Category.flora,
    difficulty: 3,
    ask: Tr(
      "Какое дерево — самое высокое на Земле?",
      "Which tree is the tallest on Earth?",
      "Dünyanın en uzun ağacı hangisidir?",
    ),
    right: Tr("Секвойя", "Coast redwood", "Kıyı sekoyası"),
    wrong: [
      Tr("Баобаб", "Baobab", "Baobab"),
      Tr("Дуб", "Oak", "Meşe"),
      Tr("Кедр", "Cedar", "Sedir"),
    ],
    why: Tr(
      "Рекорд у секвойи по имени «Гиперион» в Калифорнии: около 116 метров, выше 30-этажного дома. Баобаб знаменит толщиной ствола, а не высотой.",
      "The record holder is a coast redwood named Hyperion in California: about 116 metres, taller than a 30-storey building. Baobabs are famous for their thick trunks, not their height.",
      "Rekor, Kaliforniya’daki Hyperion adlı kıyı sekoyasındadır: yaklaşık 116 metre, 30 katlı bir binadan yüksek. Baobab ise boyuyla değil, kalın gövdesiyle ünlüdür.",
    ),
  ),
  Question.choice(
    id: "fl-flower",
    category: Category.flora,
    difficulty: 1,
    ask: Tr(
      "Зачем растению цветок?",
      "What is a flower for?",
      "Bitki ne için çiçek açar?",
    ),
    right: Tr(
      "Чтобы появились семена",
      "To make seeds",
      "Tohum oluşturmak için",
    ),
    wrong: [
      Tr("Чтобы дышать", "To breathe", "Nefes almak için"),
      Tr("Чтобы пить воду", "To drink water", "Su içmek için"),
      Tr(
        "Чтобы греться на солнце",
        "To warm up in the sun",
        "Güneşte ısınmak için",
      ),
    ],
    why: Tr(
      "Цветок — орган размножения: в нём происходит опыление, а потом созревают семена и плод.",
      "A flower is how a plant reproduces: it gets pollinated, and then seeds and fruit develop.",
      "Çiçek, bitkinin üreme organıdır: önce tozlaşma olur, sonra tohum ve meyve gelişir.",
    ),
  ),
  Question.fact(
    id: "fl-sunflower",
    category: Category.flora,
    difficulty: 3,
    statement: Tr(
      "Распустившийся подсолнух весь день поворачивается вслед за солнцем.",
      "A sunflower in full bloom turns to follow the sun all day.",
      "Açmış bir ayçiçeği gün boyu güneşi izleyerek döner.",
    ),
    truth: false,
    why: Tr(
      "За солнцем поворачиваются молодые растения. Когда корзинка распускается, она останавливается и смотрит на восток: утреннее солнце быстрее её прогревает, и пчёл прилетает больше.",
      "Young plants turn to follow the sun. Once the flower head opens, it stops and faces east: the morning sun warms it up sooner, and more bees visit.",
      "Güneşi genç bitkiler izler. Çiçek açınca durur ve doğuya bakar: sabah güneşi onu daha erken ısıtır ve daha çok arı gelir.",
    ),
  ),
  Question.choice(
    id: "fl-chloroplast",
    category: Category.flora,
    difficulty: 2,
    ask: Tr(
      "Где в клетке растения идёт фотосинтез?",
      "Where in a plant cell does photosynthesis happen?",
      "Bitki hücresinde fotosentez nerede gerçekleşir?",
    ),
    right: Tr("В хлоропластах", "In the chloroplasts", "Kloroplastlarda"),
    wrong: [
      Tr("В ядре", "In the nucleus", "Çekirdekte"),
      Tr("В вакуоли", "In the vacuole", "Kofulda"),
      Tr("В клеточной стенке", "In the cell wall", "Hücre duvarında"),
    ],
    why: Tr(
      "Хлоропласты — зелёные тельца с хлорофиллом. В них энергия света запасается в сахаре.",
      "Chloroplasts are green bodies full of chlorophyll. Inside them, the energy of light is stored in sugar.",
      "Kloroplastlar klorofil dolu yeşil yapılardır. Işığın enerjisi bunların içinde şekere depolanır.",
    ),
  ),
  Question.compare(
    id: "fl-oak",
    category: Category.flora,
    difficulty: 2,
    ask: Tr(
      "Кто живёт дольше?",
      "Which lives longer?",
      "Hangisi daha uzun yaşar?",
    ),
    right: Tr("Дуб", "Oak", "Meşe"),
    other: Tr("Берёза", "Birch", "Huş ağacı"),
    why: Tr(
      "Дуб может прожить больше 500 лет, а берёза обычно живёт около 100.",
      "An oak can live for more than 500 years, while a birch usually lives about 100.",
      "Meşe 500 yıldan fazla yaşayabilir, huş ağacı ise genellikle 100 yıl kadar yaşar.",
    ),
  ),
  Question.odd(
    id: "fl-potato",
    category: Category.flora,
    difficulty: 2,
    right: Tr("Картофель", "Potato", "Patates"),
    wrong: [
      Tr("Морковь", "Carrot", "Havuç"),
      Tr("Свёкла", "Beetroot", "Pancar"),
      Tr("Редис", "Radish", "Turp"),
    ],
    why: Tr(
      "Морковь, свёкла и редис — корнеплоды. А клубень картофеля — видоизменённый подземный побег: утолщённый кончик подземного побега-столона. Поэтому на нём есть «глазки» — почки, из которых вырастают новые побеги.",
      "Carrots, beetroots and radishes are root vegetables. A potato tuber is a modified underground shoot — the swollen tip of an underground runner (a stolon). That is why it has “eyes”: buds that grow into new shoots.",
      "Havuç, pancar ve turp kök sebzedir. Patates yumrusu ise değişime uğramış bir toprak altı sürgünüdür: toprak altındaki bir sürgünün (stolonun) şişmiş ucudur. Bu yüzden üzerinde “gözler” vardır — yeni sürgün veren tomurcuklar.",
    ),
  ),
  Question.choice(
    id: "fl-flytrap",
    category: Category.flora,
    difficulty: 1,
    ask: Tr(
      "Какое растение ловит насекомых?",
      "Which plant catches insects?",
      "Hangi bitki böcek yakalar?",
    ),
    right: Tr("Венерина мухоловка", "Venus flytrap", "Venüs sinek kapanı"),
    wrong: [
      Tr("Крапива", "Nettle", "Isırgan otu"),
      Tr("Ромашка", "Daisy", "Papatya"),
      Tr("Клевер", "Clover", "Yonca"),
    ],
    why: Tr(
      "Мухоловка растёт на бедных болотных почвах. Азота ей не хватает, и она добывает его из насекомых: лист захлопывается, как капкан, и переваривает добычу.",
      "The flytrap grows in poor, boggy soil. It lacks nitrogen, so it gets it from insects: the leaf snaps shut like a trap and digests the prey.",
      "Sinek kapanı besince fakir, bataklık topraklarda yetişir. Azot eksikliğini böceklerden karşılar: yaprağı kapan gibi kapanır ve avı sindirir.",
    ),
  ),
  Question.fact(
    id: "fl-fungi",
    category: Category.flora,
    difficulty: 2,
    statement: Tr(
      "Грибы — это растения.",
      "Mushrooms are plants.",
      "Mantarlar bitkidir.",
    ),
    truth: false,
    why: Tr(
      "Грибы — отдельное царство живого. Они не умеют фотосинтезировать и питаются готовыми веществами, а по родству даже ближе к животным, чем к растениям.",
      "Fungi are a separate kingdom of life. They cannot photosynthesise and feed on ready-made food; they are actually more closely related to animals than to plants.",
      "Mantarlar canlıların ayrı bir âlemidir. Fotosentez yapamazlar, hazır besinle beslenirler; akrabalık bakımından bitkilerden çok hayvanlara yakındırlar.",
    ),
  ),
  Question.choice(
    id: "fl-cacao",
    category: Category.flora,
    difficulty: 1,
    ask: Tr(
      "Из чего делают шоколад?",
      "What is chocolate made from?",
      "Çikolata neyden yapılır?",
    ),
    right: Tr("Из семян какао", "Cacao seeds", "Kakao çekirdeklerinden"),
    wrong: [
      Tr("Из зёрен кофе", "Coffee beans", "Kahve çekirdeklerinden"),
      Tr("Из плодов ванили", "Vanilla fruits", "Vanilya meyvelerinden"),
      Tr("Из мякоти кокоса", "Coconut flesh", "Hindistan cevizinin içinden"),
    ],
    why: Tr(
      "Шоколад делают из семян дерева какао. Их по привычке зовут «какао-бобами», но это семена, а не бобы: боб у ботаников — целый плод, как у гороха или фасоли. Какао растёт в тропиках, и его плоды висят прямо на стволе.",
      "Chocolate is made from the seeds of the cacao tree. People call them “cocoa beans”, but they are seeds, not beans in the botanical sense. Cacao grows in the tropics, and its fruits hang right on the trunk.",
      "Çikolata, kakao ağacının tohumlarından yapılır. Bunlara alışkanlıkla “kakao çekirdeği” denir. Kakao tropik bölgelerde yetişir, meyveleri doğrudan gövdesinde asılı durur.",
    ),
  ),
  Question.choice(
    id: "fl-autumn",
    category: Category.flora,
    difficulty: 3,
    ask: Tr(
      "Почему осенью листья желтеют?",
      "Why do leaves turn yellow in autumn?",
      "Sonbaharda yapraklar neden sararır?",
    ),
    right: Tr(
      "Разрушается зелёный хлорофилл, и видны жёлтые пигменты",
      "Green chlorophyll breaks down and yellow pigments show",
      "Yeşil klorofil parçalanır ve sarı pigmentler görünür",
    ),
    wrong: [
      Tr(
        "Листья выгорают на солнце за лето",
        "The summer sun burns them",
        "Yazın güneşte yanarlar",
      ),
      Tr(
        "Листья замерзают от холода",
        "They freeze in the cold",
        "Soğukta donarlar",
      ),
      Tr(
        "Корни гонят в них жёлтый сок",
        "The roots send yellow sap into them",
        "Kökler onlara sarı öz su gönderir",
      ),
    ],
    why: Tr(
      "Жёлтые пигменты (каротиноиды) есть в листе всё лето, но их скрывает хлорофилл. Осенью дерево разбирает хлорофилл, чтобы забрать ценные вещества, и жёлтый цвет проступает.",
      "Yellow pigments (carotenoids) are in the leaf all summer, hidden by chlorophyll. In autumn the tree breaks chlorophyll down to recover its nutrients, and the yellow shows through.",
      "Sarı pigmentler (karotenoitler) yaz boyunca yaprakta vardır, ama klorofil onları örter. Sonbaharda ağaç değerli maddeleri geri almak için klorofili parçalar ve sarı renk ortaya çıkar.",
    ),
  ),
  Question.fact(
    id: "fl-cactus",
    category: Category.flora,
    difficulty: 1,
    statement: Tr(
      "Колючки кактуса — это видоизменённые листья.",
      "Cactus spines are modified leaves.",
      "Kaktüsün dikenleri başkalaşmış yapraklardır.",
    ),
    truth: true,
    why: Tr(
      "Тонкие колючки почти не испаряют воду и защищают от животных. А фотосинтез у кактуса идёт в толстом зелёном стебле, который запасает воду.",
      "Thin spines lose almost no water and keep animals away. Photosynthesis takes place in the thick green stem, which also stores water.",
      "İnce dikenler neredeyse hiç su kaybettirmez ve hayvanları uzak tutar. Fotosentez ise su da depolayan kalın, yeşil gövdede gerçekleşir.",
    ),
  ),
  Question.fact(
    id: "fl-vanilla",
    category: Category.flora,
    difficulty: 3,
    statement: Tr(
      "Плод ванили — коробочка, а не стручок.",
      "Botanically, a vanilla “pod” is a capsule.",
      "Botanik açıdan vanilya “çubuğu” bir kapsül meyvedir.",
    ),
    truth: true,
    why: Tr(
      "Ваниль — орхидея, и её плод — коробочка: созревая, она растрескивается. На кухне его зовут «стручком», но это неточно: стручок — плод капусты и редьки, а у гороха и фасоли плод называется бобом.",
      "Vanilla is an orchid, and its fruit is a capsule that splits open when ripe. Cooks call it a pod or a bean, but botanically it is neither.",
      "Vanilya bir orkidedir ve meyvesi, olgunlaşınca çatlayıp açılan bir kapsüldür. Mutfakta ona “çubuk” denir, ama botanik açıdan bir kapsül meyvedir.",
    ),
  ),
];
