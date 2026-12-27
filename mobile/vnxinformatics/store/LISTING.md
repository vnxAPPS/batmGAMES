# vnxINFORMATICS в Google Play: что куда вписать

Готовый текст для Play Console. Ответы анкет основаны на коде: в приложении
нет рекламы, аналитики и аккаунтов, и оно само никуда не подключается.
Разрешение INTERNET есть только ради vnxAIRconnect — приёма телефонов из
домашней Wi-Fi-сети (CI проверяет и список разрешений, и что в коде нет
исходящих подключений, кроме проверки экрана по частному адресу домашней
сети — она в интернет не пускает).

## Создание приложения

| Поле | Значение |
|---|---|
| Название (до 30 символов) | `vnxINFORMATICS: digital skills` (ru: `vnxINFORMATICS: ПК и телефон`, tr: `vnxINFORMATICS: Dijital beceri`) |
| Язык по умолчанию | **Английский (en-US)**. Переводы страницы: русский (ru-RU) и турецкий (tr-TR). Приложение само на трёх языках |
| Приложение или игра | **Игра** (категория «Викторины») |
| Платное или бесплатное | Бесплатное |

## Основная страница

### Русский (ru-RU)

**Краткое описание** (до 80 символов):

> Компьютер, интернет, смартфон и горячие клавиши: ответ и сразу разбор

**Полное описание:**

> vnxINFORMATICS — викторина, после которой с компьютером и телефоном проще.
>
> Отвечай на вопросы о файлах и папках, паролях и мошенниках, Android и
> iPhone, горячих клавишах Windows и Mac — и после каждого ответа узнавай,
> почему так.
>
> • Загадка дня: один вопрос на всех, серия дней подряд
> • Режимы: Компьютер, Интернет, Смартфон, Горячие клавиши и Вперемешку
> • «Правда или миф»: правда ли, что инкогнито прячет вас от провайдера?
> • Как распознать фишинг, поддельный сайт и звонок «из банка»
> • Сразу «Верно» или «Неверно»: попробуй ещё раз или посмотри разбор
> • Рекорд в каждом режиме и звание — от «Новичка» до «Цифрового мастера»
> • vnxAIRconnect: играйте компанией — вопрос на экране телевизора, ответы с телефонов. Нужен общий Wi-Fi, на телефоны ничего ставить не надо
> • Простые слова — для школьников, родителей, бабушек и дедушек
> • На русском, английском и турецком
> • Без рекламы и покупок, работает без интернета, на телефоне и телевизоре
> • Не собирает никаких данных

### English (en-US)

**Short description:**

> Computers, the internet, phones and shortcuts: every answer explained

**Full description:**

> vnxINFORMATICS is a quiz that makes computers and phones easier.
>
> Answer questions about files and folders, passwords and scams, Android
> and iPhone, Windows and Mac shortcuts, and after every answer find out
> why.
>
> • Riddle of the day: one question for everyone, keep your streak going
> • Modes: Computer, Internet, Smartphone, Shortcuts and Mixed
> • Fact or myth: does incognito mode hide you from your provider?
> • Learn to spot phishing, fake sites and calls “from your bank”
> • Instant “Correct” or “Incorrect”: try again or see the explanation
> • A best score for every mode and a title from Beginner to Digital master
> • vnxAIRconnect: play together — the question on the TV, answers from phones. Shared Wi-Fi needed, nothing to install on the phones
> • Plain words — for students, parents and grandparents
> • In English, Russian and Turkish
> • No ads or purchases, works offline, on phones and TVs
> • Collects no data at all

### Türkçe (tr-TR)

**Kısa açıklama:**

> Bilgisayar, internet, telefon ve kısayollar: her cevap açıklamalı

**Tam açıklama:**

> vnxINFORMATICS, bilgisayarı ve telefonu kolaylaştıran bir bilgi yarışmasıdır.
>
> Dosyalar ve klasörler, parolalar ve dolandırıcılar, Android ve iPhone,
> Windows ve Mac kısayolları hakkındaki soruları cevapla; her cevaptan sonra
> nedenini öğren.
>
> • Günün sorusu: herkese aynı soru, üst üste günlerini sürdür
> • Modlar: Bilgisayar, İnternet, Akıllı telefon, Kısayollar ve Karışık
> • Doğru mu, yanlış mı: gizli mod sizi internet sağlayıcınızdan gizler mi?
> • Oltalamayı, sahte siteleri ve “bankadan” gelen aramaları tanımayı öğren
> • Anında “Doğru” ya da “Yanlış”: bir daha dene ya da açıklamaya bak
> • Her mod için rekor ve “Acemi”den “Dijital usta”ya unvan
> • vnxAIRconnect: birlikte oynayın — soru televizyonda, cevaplar telefonlardan. Ortak Wi-Fi gerekir, telefonlara bir şey kurmak gerekmez
> • Sade bir dil — öğrenciler, anne babalar, büyükanne ve büyükbabalar için
> • Türkçe, İngilizce ve Rusça
> • Reklam ve satın alma yok, internetsiz çalışır, telefonda ve televizyonda
> • Hiçbir veri toplamaz

## Содержимое приложения

| Раздел | Ответ |
|---|---|
| Политика конфиденциальности | `https://vnxapps.github.io/batmGAMES/vnxinformatics/privacy.html` (страница появится после слияния ветки `claude/vnxinformatics` в `main`) |
| Доступ к приложению | Все функции доступны без особого доступа |
| Реклама | Нет рекламы |
| Возрастной рейтинг | Анкета IARC: «Викторина / образование». Вопросы о мошенниках и паролях — обучающие, без сцен насилия, на все вопросы о насилии, страхе, азартных играх, общении, покупках — «Нет». vnxAIRconnect показывает на общем экране имена, которые игроки в той же комнате вводят на своих телефонах; переписки и обмена через интернет нет. **Владельцу проверить** ответ про взаимодействие пользователей при заполнении |
| Целевая аудитория | 13–15, 16–17, 18+ (как у vnxMATH; детскую аудиторию — позже, отдельным обновлением) |
| Безопасность данных | Данные не собираются и не передаются. Имена и ответы игроков vnxAIRconnect живут только в памяти устройства до конца игры и не покидают его — по правилам Google это не «сбор». **Владельцу подтвердить** при заполнении анкеты |

## Тестирование: по шагам

Сборка для Play — `vnxINFORMATICS-play.aab`: прямая ссылка в ветке
`claude/vnxinformatics-apk` (рядом с APK) или артефакт запуска `vnxinformatics-android`.
Каждая новая сборка CI получает номер больше прошлого, так что загружать
можно любую более свежую.

1. **Создать приложение:** название `vnxINFORMATICS: digital skills`, язык по умолчанию
   English (United States), «Игра», «Бесплатное», подтвердить заявления.
2. **Внутреннее тестирование → Создать выпуск** → загрузить AAB. При первой
   загрузке согласиться на подписание приложений Google Play. Имя пакета
   закрепится навсегда: `com.vnxapps.informatics`. Тестировщики — свой адрес:
   ссылка-приглашение работает через минуты и без проверки Google, так игру
   можно поставить из Play на свой телефон. Версию, поставленную из APK,
   перед этим удалить: у Play своя подпись.
3. **Содержимое приложения:** заполнить по таблице выше. Без этого закрытый
   тест не отправить.
4. **Основная страница магазина:** тексты en/ru/tr, значок, обложка,
   скриншоты (артефакты `screens-…` и `screens-tv-…`).
5. **Закрытое тестирование (Alpha) → Создать выпуск** → тот же AAB
   («Добавить из библиотеки») → тестировщики: тот же список Gmail, что у
   vnxMATH → «Отправить на проверку».
6. Каждый из 12 тестировщиков открывает ссылку-приглашение, нажимает «Стать
   тестировщиком» и ставит игру. 14 дней подряд никто не отписывается — после
   этого «Заявка на доступ к рабочей версии».
7. **Android TV** — когда телефонная версия одобрена: «Расширенные
   настройки → Форм-факторы → Добавить → Android TV», как у vnxMATH.

## Требования Google Play к качеству (с 15 февраля 2027)

- **DEX:** правило про 25 % оптимизации — для приложений больше 10 МБ DEX.
  У vnxLOGIC на том же движке 0,86 МБ; размер vnxINFORMATICS CI пишет в отчёт сборки. Flutter сам сжимает код R8 в выпуске.
- **Память** (anon RSS + swap и битмапы ниже P90): смотреть в Android vitals,
  когда появятся пользователи. Проверки на эмуляторах пишут память в отчёт —
  для ориентира.
