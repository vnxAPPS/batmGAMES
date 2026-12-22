import '../core.dart';

/// Микромир: клетка, ДНК, бактерии, вирусы, одноклеточные грибы.
const micro = <Question>[
  Question.fact(
    id: "mi-antibiotics",
    category: Category.micro,
    difficulty: 1,
    statement: Tr(
      "Антибиотики помогают от гриппа.",
      "Antibiotics help against the flu.",
      "Antibiyotikler gribe iyi gelir.",
    ),
    truth: false,
    why: Tr(
      "Грипп вызывает вирус, а антибиотики действуют только на бактерии. От гриппа помогают прививка, отдых и противовирусные лекарства, если их назначил врач.",
      "The flu is caused by a virus, and antibiotics only work against bacteria. A vaccine, rest and antiviral medicine prescribed by a doctor help against the flu.",
      "Grip bir virüs yüzünden olur, antibiyotikler ise yalnızca bakterilere etki eder. Gribe karşı aşı, dinlenme ve doktorun verdiği antiviral ilaçlar yardımcı olur.",
    ),
  ),
  Question.choice(
    id: "mi-microscope",
    category: Category.micro,
    difficulty: 1,
    ask: Tr(
      "С помощью какого прибора можно рассмотреть клетки?",
      "Which instrument lets you see cells?",
      "Hücreleri hangi aletle görebiliriz?",
    ),
    right: Tr("Микроскоп", "A microscope", "Mikroskop"),
    wrong: [
      Tr("Телескоп", "A telescope", "Teleskop"),
      Tr("Перископ", "A periscope", "Periskop"),
      Tr("Термометр", "A thermometer", "Termometre"),
    ],
    why: Tr(
      "Большинство клеток меньше десятой доли миллиметра, и без увеличения их не видно. Клетки впервые описал Роберт Гук в 1665 году, разглядывая в микроскоп кусочек пробки.",
      "Most cells are smaller than a tenth of a millimetre and cannot be seen without magnification. Robert Hooke first described cells in 1665, looking at a piece of cork under a microscope.",
      "Hücrelerin çoğu milimetrenin onda birinden küçüktür ve büyütmeden görülemez. Hücreleri ilk kez 1665’te Robert Hooke, bir parça şişe mantarını mikroskopla incelerken tanımladı.",
    ),
  ),
  Question.choice(
    id: "mi-plantcell",
    category: Category.micro,
    difficulty: 2,
    ask: Tr(
      "Что есть в клетке растения, но нет в клетке животного?",
      "What do plant cells have that animal cells do not?",
      "Bitki hücresinde olup hayvan hücresinde olmayan nedir?",
    ),
    right: Tr(
      "Клеточная стенка и хлоропласты",
      "A cell wall and chloroplasts",
      "Hücre duvarı ve kloroplastlar",
    ),
    wrong: [
      Tr("Ядро и мембрана", "A nucleus and a membrane", "Çekirdek ve zar"),
      Tr("Митохондрии", "Mitochondria", "Mitokondriler"),
      Tr("Цитоплазма", "Cytoplasm", "Sitoplazma"),
    ],
    why: Tr(
      "Ядро, мембрана, цитоплазма и митохондрии есть и у растений, и у животных. Жёсткая стенка держит форму клетки растения, а хлоропласты нужны для фотосинтеза.",
      "Both plant and animal cells have a nucleus, a membrane, cytoplasm and mitochondria. The stiff wall keeps a plant cell’s shape, and chloroplasts carry out photosynthesis.",
      "Çekirdek, zar, sitoplazma ve mitokondri hem bitki hem hayvan hücresinde bulunur. Sert duvar bitki hücresinin şeklini korur, kloroplastlar ise fotosentez yapar.",
    ),
  ),
  Question.choice(
    id: "mi-mito",
    category: Category.micro,
    difficulty: 2,
    ask: Tr(
      "Какую часть клетки называют её «электростанцией»?",
      "Which part of the cell is called its “powerhouse”?",
      "Hücrenin “enerji santrali” denen kısmı hangisidir?",
    ),
    right: Tr("Митохондрии", "Mitochondria", "Mitokondriler"),
    wrong: [
      Tr("Ядро", "The nucleus", "Çekirdek"),
      Tr("Рибосомы", "Ribosomes", "Ribozomlar"),
      Tr("Вакуоль", "The vacuole", "Koful"),
    ],
    why: Tr(
      "В митохондриях питательные вещества «сгорают» с помощью кислорода, и клетка получает энергию в виде молекул АТФ.",
      "In mitochondria, nutrients are “burned” with oxygen, and the cell gets energy in the form of ATP molecules.",
      "Mitokondrilerde besinler oksijenle “yakılır” ve hücre enerjiyi ATP molekülleri hâlinde elde eder.",
    ),
  ),
  Question.choice(
    id: "mi-dna-nucleus",
    category: Category.micro,
    difficulty: 2,
    ask: Tr(
      "Где в клетке человека хранится почти вся ДНК?",
      "Where is almost all the DNA in a human cell kept?",
      "İnsan hücresindeki DNA’nın neredeyse tamamı nerede bulunur?",
    ),
    right: Tr("В ядре", "In the nucleus", "Çekirdekte"),
    wrong: [
      Tr("В мембране", "In the membrane", "Zarda"),
      Tr("В вакуоли", "In the vacuole", "Kofulda"),
      Tr("В рибосомах", "In the ribosomes", "Ribozomlarda"),
    ],
    why: Tr(
      "Почти вся ДНК — в ядре, свёрнутая в хромосомы. Немного своей ДНК есть ещё у митохондрий, и её мы получаем только от мамы.",
      "Almost all DNA is in the nucleus, packed into chromosomes. Mitochondria also have a little DNA of their own, which we inherit only from our mother.",
      "DNA’nın neredeyse tamamı çekirdekte, kromozomlar hâlinde paketlenmiştir. Mitokondrilerin de biraz kendi DNA’sı vardır; onu yalnızca annemizden alırız.",
    ),
  ),
  Question.choice(
    id: "mi-chromosomes",
    category: Category.micro,
    difficulty: 3,
    ask: Tr(
      "Сколько хромосом в обычной клетке тела человека?",
      "How many chromosomes are in an ordinary human body cell?",
      "İnsanın sıradan bir vücut hücresinde kaç kromozom vardır?",
    ),
    right: Tr.same("46"),
    wrong: [Tr.same("23"), Tr.same("48"), Tr.same("64")],
    why: Tr(
      "46 хромосом — это 23 пары: в каждой паре одна хромосома от мамы и одна от папы. В яйцеклетке и сперматозоиде — по 23. У шимпанзе 48.",
      "46 chromosomes make 23 pairs: in each pair, one comes from the mother and one from the father. Egg and sperm cells have 23 each. Chimpanzees have 48.",
      "46 kromozom 23 çift eder: her çiftin biri anneden, biri babadan gelir. Yumurta ve sperm hücrelerinde 23’er kromozom bulunur. Şempanzelerde 48 kromozom vardır.",
    ),
  ),
  Question.odd(
    id: "mi-virus-odd",
    category: Category.micro,
    difficulty: 2,
    right: Tr("Вирус гриппа", "Flu virus", "Grip virüsü"),
    wrong: [
      Tr("Кишечная палочка", "E. coli", "E. coli bakterisi"),
      Tr("Стрептококк", "Streptococcus", "Streptokok"),
      Tr("Сальмонелла", "Salmonella", "Salmonella"),
    ],
    why: Tr(
      "Кишечная палочка, стрептококк и сальмонелла — бактерии, то есть живые клетки. Вирус — не клетка: он размножается только внутри чужих клеток.",
      "E. coli, streptococcus and salmonella are bacteria, which are living cells. A virus is not a cell: it can only multiply inside other cells.",
      "E. coli, streptokok ve salmonella bakteridir, yani canlı hücrelerdir. Virüs ise hücre değildir: yalnızca başka hücrelerin içinde çoğalabilir.",
    ),
  ),
  Question.fact(
    id: "mi-virus-bacteria",
    category: Category.micro,
    difficulty: 2,
    statement: Tr(
      "Вирус — это очень маленькая бактерия.",
      "A virus is just a very small bacterium.",
      "Virüs çok küçük bir bakteridir.",
    ),
    truth: false,
    why: Tr(
      "Вирусы устроены совсем иначе: это не клетки, а генетический материал в белковой оболочке. Обычно они в десятки раз меньше бактерий и без чужой клетки не размножаются.",
      "Viruses are built quite differently: they are not cells but genetic material in a protein coat. They are usually dozens of times smaller than bacteria and cannot multiply without a host cell.",
      "Virüsler bambaşka yapıdadır: hücre değil, protein bir kılıf içindeki genetik maddedir. Genellikle bakterilerden onlarca kat küçüktürler ve başka bir hücre olmadan çoğalamazlar.",
    ),
  ),
  Question.choice(
    id: "mi-yeast",
    category: Category.micro,
    difficulty: 1,
    ask: Tr(
      "Какой гриб помогает тесту подняться?",
      "Which fungus makes bread dough rise?",
      "Hamurun kabarmasını hangi mantar sağlar?",
    ),
    right: Tr("Дрожжи", "Yeast", "Maya"),
    wrong: [
      Tr("Плесень", "Mould", "Küf"),
      Tr("Мухомор", "Fly agaric", "Sinek mantarı"),
      Tr("Шампиньон", "Button mushroom", "Kültür mantarı"),
    ],
    why: Tr(
      "Дрожжи — одноклеточные грибы. Они питаются сахарами из теста и выделяют углекислый газ, и его пузырьки поднимают тесто.",
      "Yeasts are single-celled fungi. They feed on the sugars in the dough and give off carbon dioxide, whose bubbles make the dough rise.",
      "Maya tek hücreli bir mantardır. Hamurdaki şekerlerle beslenir ve karbondioksit çıkarır; bu gazın kabarcıkları hamuru kabartır.",
    ),
  ),
  Question.choice(
    id: "mi-fleming",
    category: Category.micro,
    difficulty: 2,
    ask: Tr(
      "Кто открыл пенициллин?",
      "Who discovered penicillin?",
      "Penisilini kim keşfetti?",
    ),
    right: Tr("Александр Флеминг", "Alexander Fleming", "Alexander Fleming"),
    wrong: [
      Tr("Луи Пастер", "Louis Pasteur", "Louis Pasteur"),
      Tr("Чарльз Дарвин", "Charles Darwin", "Charles Darwin"),
      Tr("Роберт Кох", "Robert Koch", "Robert Koch"),
    ],
    why: Tr(
      "В 1928 году Флеминг заметил, что плесень, случайно попавшая в чашку с бактериями, убила их вокруг себя. Из этой плесени и получили пенициллин.",
      "In 1928 Fleming noticed that a mould that had got into a dish of bacteria by chance killed the bacteria around it. Penicillin was made from that mould.",
      "1928’de Fleming, bakteri kabına yanlışlıkla düşen bir küfün çevresindeki bakterileri öldürdüğünü fark etti. Penisilin bu küften elde edildi.",
    ),
  ),
  Question.fact(
    id: "mi-good-bacteria",
    category: Category.micro,
    difficulty: 1,
    statement: Tr(
      "Многие бактерии полезны человеку.",
      "Many bacteria are good for people.",
      "Birçok bakteri insana yararlıdır.",
    ),
    truth: true,
    why: Tr(
      "Бактерии в кишечнике помогают переваривать пищу и вырабатывают витамины, а молочнокислые бактерии превращают молоко в кефир и йогурт.",
      "Gut bacteria help digest food and make vitamins, and lactic acid bacteria turn milk into kefir and yoghurt.",
      "Bağırsaktaki bakteriler sindirime yardım eder ve vitamin üretir; laktik asit bakterileri ise sütü kefire ve yoğurda dönüştürür.",
    ),
  ),
  Question.choice(
    id: "mi-gene",
    category: Category.micro,
    difficulty: 2,
    ask: Tr("Что такое ген?", "What is a gene?", "Gen nedir?"),
    right: Tr(
      "Участок ДНК с инструкцией для клетки",
      "A stretch of DNA with an instruction for the cell",
      "DNA’nın hücreye talimat taşıyan bir bölümü",
    ),
    wrong: [
      Tr("Вид клеток крови", "A type of blood cell", "Bir tür kan hücresi"),
      Tr(
        "Маленький орган в голове",
        "A small organ in the head",
        "Kafadaki küçük bir organ",
      ),
      Tr("Витамин", "A vitamin", "Bir vitamin"),
    ],
    why: Tr(
      "Ген — участок ДНК, по которому клетка собирает определённый белок. От генов зависят цвет глаз, группа крови и многое другое. У человека около 20 тысяч генов.",
      "A gene is a stretch of DNA that the cell uses to build a particular protein. Genes affect eye colour, blood type and much more. Humans have about 20,000 genes.",
      "Gen, hücrenin belirli bir proteini yapmak için kullandığı DNA bölümüdür. Göz rengi, kan grubu ve daha birçok özellik genlere bağlıdır. İnsanda yaklaşık 20 bin gen vardır.",
    ),
  ),
  Question.choice(
    id: "mi-bacteria-divide",
    category: Category.micro,
    difficulty: 3,
    ask: Tr(
      "Как обычно размножаются бактерии?",
      "How do bacteria usually reproduce?",
      "Bakteriler genellikle nasıl çoğalır?",
    ),
    right: Tr("Делятся надвое", "They split in two", "İkiye bölünerek"),
    wrong: [
      Tr("Откладывают яйца", "They lay eggs", "Yumurtlayarak"),
      Tr("Вырастают из семян", "They grow from seeds", "Tohumdan çıkarak"),
      Tr(
        "Рождают живых детёнышей",
        "They give birth to live young",
        "Canlı yavru doğurarak",
      ),
    ],
    why: Tr(
      "Бактерия растёт и делится на две одинаковые клетки. В хороших условиях кишечная палочка делится примерно каждые 20 минут — за несколько часов из одной клетки получаются миллионы.",
      "A bacterium grows and splits into two identical cells. In good conditions E. coli divides about every 20 minutes, so one cell becomes millions in a few hours.",
      "Bakteri büyür ve iki özdeş hücreye bölünür. Uygun koşullarda E. coli yaklaşık 20 dakikada bir bölünür; birkaç saatte tek hücreden milyonlarca hücre olur.",
    ),
  ),
  Question.choice(
    id: "mi-dna-shape",
    category: Category.micro,
    difficulty: 1,
    ask: Tr(
      "Какую форму имеет молекула ДНК?",
      "What shape is a DNA molecule?",
      "DNA molekülü hangi şekildedir?",
    ),
    right: Tr("Двойная спираль", "A double helix", "Çift sarmal"),
    wrong: [
      Tr("Шар", "A ball", "Top"),
      Tr("Куб", "A cube", "Küp"),
      Tr("Звезда", "A star", "Yıldız"),
    ],
    why: Tr(
      "ДНК похожа на закрученную лестницу. Её строение описали Джеймс Уотсон и Фрэнсис Крик в 1953 году, опираясь на рентгеновские снимки Розалинд Франклин.",
      "DNA looks like a twisted ladder. James Watson and Francis Crick described its structure in 1953, using X-ray images made by Rosalind Franklin.",
      "DNA burulmuş bir merdivene benzer. Yapısını 1953’te James Watson ve Francis Crick, Rosalind Franklin’in X ışını görüntülerinden yararlanarak tanımladı.",
    ),
  ),
  Question.choice(
    id: "mi-handwash",
    category: Category.micro,
    difficulty: 1,
    ask: Tr(
      "Сколько, по советам врачей, нужно мыть руки с мылом?",
      "How long do doctors advise washing your hands with soap?",
      "Doktorlar elleri sabunla ne kadar süre yıkamayı önerir?",
    ),
    right: Tr("Не меньше 20 секунд", "At least 20 seconds", "En az 20 saniye"),
    wrong: [
      Tr("2 секунды", "2 seconds", "2 saniye"),
      Tr("5 минут", "5 minutes", "5 dakika"),
      Tr("10 минут", "10 minutes", "10 dakika"),
    ],
    why: Tr(
      "Мыло отрывает от кожи жир вместе с микробами, а вода их смывает. На это нужно время — примерно столько, сколько дважды спеть «С днём рождения тебя».",
      "Soap lifts grease and germs off the skin, and water rinses them away. That takes time: about as long as singing “Happy Birthday” twice.",
      "Sabun yağı ve mikropları deriden ayırır, su da onları yıkar. Bunun için zaman gerekir: aşağı yukarı iki kez “İyi ki doğdun” şarkısını söyleyecek kadar.",
    ),
  ),
  Question.fact(
    id: "mi-mould",
    category: Category.micro,
    difficulty: 2,
    statement: Tr(
      "Плесень на хлебе — это грибы.",
      "Mould on bread is a fungus.",
      "Ekmekteki küf bir mantardır.",
    ),
    truth: true,
    why: Tr(
      "Плесень — микроскопические грибы. Пушистые пятна — лишь часть гриба: его тонкие нити прорастают в хлеб глубже, поэтому заплесневевший хлеб лучше выбросить целиком.",
      "Mould is made of microscopic fungi. The fluffy spots are only part of it: its thin threads grow deeper into the bread, so it is best to throw away the whole loaf.",
      "Küf mikroskobik mantarlardan oluşur. Tüylü lekeler onun yalnızca bir kısmıdır: ince iplikleri ekmeğin derinlerine uzanır, bu yüzden küflenen ekmeğin tamamını atmak en iyisidir.",
    ),
  ),
  Question.choice(
    id: "mi-amoeba",
    category: Category.micro,
    difficulty: 2,
    ask: Tr(
      "Кто из них состоит всего из одной клетки?",
      "Which of these is made of just one cell?",
      "Bunlardan hangisi tek bir hücreden oluşur?",
    ),
    right: Tr("Амёба", "An amoeba", "Amip"),
    wrong: [
      Tr("Медуза", "A jellyfish", "Denizanası"),
      Tr("Губка", "A sponge", "Sünger"),
      Tr("Дождевой червь", "An earthworm", "Toprak solucanı"),
    ],
    why: Tr(
      "Амёба — одноклеточный организм: одна клетка сама ест, двигается и делится. Медуза, губка и червь состоят из множества клеток.",
      "An amoeba is a single-celled organism: one cell feeds, moves and divides on its own. Jellyfish, sponges and worms are made of many cells.",
      "Amip tek hücreli bir canlıdır: tek bir hücre kendi başına beslenir, hareket eder ve bölünür. Denizanası, sünger ve solucan ise çok hücrelidir.",
    ),
  ),
  Question.odd(
    id: "mi-cellparts",
    category: Category.micro,
    difficulty: 3,
    right: Tr("Эритроцит", "Red blood cell", "Alyuvar"),
    wrong: [
      Tr("Митохондрия", "Mitochondrion", "Mitokondri"),
      Tr("Ядро", "Nucleus", "Çekirdek"),
      Tr("Рибосома", "Ribosome", "Ribozom"),
    ],
    why: Tr(
      "Митохондрия, ядро и рибосома — части клетки. Эритроцит — целая клетка, причём у зрелого эритроцита человека нет ни ядра, ни митохондрий.",
      "A mitochondrion, the nucleus and a ribosome are parts of a cell. A red blood cell is a whole cell; in fact, a mature human red blood cell has no nucleus or mitochondria.",
      "Mitokondri, çekirdek ve ribozom hücrenin parçalarıdır. Alyuvar ise başlı başına bir hücredir; üstelik olgun insan alyuvarında ne çekirdek ne de mitokondri bulunur.",
    ),
  ),
  Question.choice(
    id: "mi-ribosome",
    category: Category.micro,
    difficulty: 3,
    ask: Tr(
      "Что делают рибосомы?",
      "What do ribosomes do?",
      "Ribozomlar ne yapar?",
    ),
    right: Tr("Собирают белки", "They build proteins", "Protein üretir"),
    wrong: [
      Tr("Хранят ДНК", "They store DNA", "DNA’yı saklar"),
      Tr(
        "Дают клетке форму",
        "They give the cell its shape",
        "Hücreye şeklini verir",
      ),
      Tr(
        "Защищают клетку снаружи",
        "They protect the cell from outside",
        "Hücreyi dışarıdan korur",
      ),
    ],
    why: Tr(
      "Рибосома читает «инструкцию», скопированную с гена, и по ней соединяет аминокислоты в белок. В одной клетке человека рибосом — миллионы.",
      "A ribosome reads an “instruction” copied from a gene and joins amino acids into a protein by it. A single human cell holds millions of ribosomes.",
      "Ribozom, bir genden kopyalanan “talimatı” okur ve ona göre amino asitleri birleştirip protein yapar. Tek bir insan hücresinde milyonlarca ribozom bulunur.",
    ),
  ),
  Question.fact(
    id: "mi-skin-renew",
    category: Category.micro,
    difficulty: 2,
    statement: Tr(
      "Клетки наружного слоя кожи обновляются примерно за месяц.",
      "The cells of the outer layer of your skin are replaced in about a month.",
      "Derinin dış tabakasındaki hücreler yaklaşık bir ayda yenilenir.",
    ),
    truth: true,
    why: Tr(
      "Новые клетки появляются в глубине кожи и за несколько недель поднимаются наверх, а старые отмирают и незаметно отпадают.",
      "New cells form deep in the skin and rise to the surface over a few weeks, while old ones die and flake off unnoticed.",
      "Yeni hücreler derinin alt katmanlarında oluşur ve birkaç haftada yüzeye çıkar; eskileri ise ölür ve fark edilmeden dökülür.",
    ),
  ),
  Question.choice(
    id: "mi-genetics",
    category: Category.micro,
    difficulty: 2,
    ask: Tr(
      "Как называется наука о генах и наследственности?",
      "What is the science of genes and heredity called?",
      "Genleri ve kalıtımı inceleyen bilimin adı nedir?",
    ),
    right: Tr("Генетика", "Genetics", "Genetik"),
    wrong: [
      Tr("Ботаника", "Botany", "Botanik"),
      Tr("Зоология", "Zoology", "Zooloji"),
      Tr("Экология", "Ecology", "Ekoloji"),
    ],
    why: Tr(
      "Генетика изучает, как признаки передаются от родителей детям. Её основы заложил Грегор Мендель опытами с горохом в 1860-х годах.",
      "Genetics studies how traits pass from parents to children. Gregor Mendel laid its foundations with his experiments on peas in the 1860s.",
      "Genetik, özelliklerin anne babadan çocuklara nasıl geçtiğini inceler. Temellerini 1860’larda Gregor Mendel bezelyelerle yaptığı deneylerle attı.",
    ),
  ),
  Question.choice(
    id: "mi-leeuwenhoek",
    category: Category.micro,
    difficulty: 3,
    ask: Tr(
      "Кто первым увидел бактерии в микроскоп?",
      "Who was the first to see bacteria through a microscope?",
      "Bakterileri mikroskopla ilk gören kimdir?",
    ),
    right: Tr(
      "Антони ван Левенгук",
      "Antonie van Leeuwenhoek",
      "Antonie van Leeuwenhoek",
    ),
    wrong: [
      Tr("Исаак Ньютон", "Isaac Newton", "Isaac Newton"),
      Tr("Галилео Галилей", "Galileo Galilei", "Galileo Galilei"),
      Tr("Дмитрий Менделеев", "Dmitri Mendeleev", "Dmitri Mendeleyev"),
    ],
    why: Tr(
      "В 1670-х годах голландец ван Левенгук сам шлифовал линзы и разглядел в капле воды и в налёте с зубов крошечных «зверьков» — простейших и бактерий.",
      "In the 1670s the Dutchman van Leeuwenhoek ground his own lenses and saw tiny “animalcules”, protists and bacteria, in drops of water and in plaque from teeth.",
      "1670’lerde Hollandalı van Leeuwenhoek kendi merceklerini yaptı ve su damlalarında ve diş kirinde minik “hayvancıklar”, yani tek hücreliler ve bakteriler gördü.",
    ),
  ),
  Question.fact(
    id: "mi-cold",
    category: Category.micro,
    difficulty: 2,
    statement: Tr(
      "Простуду вызывает холод.",
      "Cold weather gives you a cold.",
      "Soğuk algınlığına soğuk hava yol açar.",
    ),
    truth: false,
    why: Tr(
      "Простуду вызывают вирусы. Холод сам по себе её не вызывает, но зимой мы больше времени проводим в помещениях рядом с другими людьми, и вирусы легче передаются.",
      "Colds are caused by viruses. Cold weather does not cause them by itself, but in winter we spend more time indoors close to others, so viruses spread more easily.",
      "Soğuk algınlığına virüsler yol açar. Soğuk hava tek başına buna neden olmaz; ama kışın kapalı yerlerde başkalarıyla daha çok bir arada olduğumuz için virüsler daha kolay yayılır.",
    ),
  ),
];
