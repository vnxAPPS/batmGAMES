// Два «телефона» для проверки vnxAIRconnect в vnxMATH на эмуляторе: подключаются
// к серверу внутри приложения (adb forward tcp:55555 tcp:55555), входят в
// игру и вписывают число в первую загадку — числовой вопрос, без вариантов.
// Ведущий (кто вошёл первым) через 10 секунд после итога жмёт «Дальше» на
// своём «телефоне» — оба ждут вторую загадку. Нужен Node 22 (WebSocket).
// Запуск: node connect-phones.mjs [порт]
const port = process.argv[2] ?? '55555';

function phone(name, value, delay) {
  return new Promise((resolve, reject) => {
    const ws = new WebSocket(`ws://127.0.0.1:${port}/ws`);
    let sent = false;
    let next = false;
    let result = null;
    ws.onopen = () => ws.send(JSON.stringify({ t: 'join', name }));
    ws.onerror = () => reject(new Error(`${name}: нет связи с телевизором`));
    ws.onmessage = (e) => {
      const m = JSON.parse(e.data);
      if (m.t === 'refused') reject(new Error(`${name}: отказ (${m.why})`));
      if (m.t !== 'state') return;
      console.log(name, m.phase, 'загадка', m.round, 'ответ', m.answered ?? '-');
      if (m.phase === 'question' && m.round === 1 && !m.numeric) {
        reject(new Error(`${name}: вопрос не числовой`));
      }
      if (m.phase === 'question' && m.answered == null && !sent) {
        sent = true;
        setTimeout(() => ws.send(JSON.stringify({ t: 'answer', round: m.round, option: value })), delay);
      }
      if (m.phase === 'reveal' && !result) {
        result = m;
        console.log(name, 'верное число', m.right, 'очки', m.points, 'ведущий', m.hostName,
          'дальше через', m.nextIn ?? '-');
        if (m.host && !next) {
          next = true;
          setTimeout(() => ws.send(JSON.stringify({ t: 'next' })), 10000);
        }
      }
      if (m.phase === 'question' && m.round === 2 && result) {
        console.log(name, 'вторая загадка');
        ws.close();
        resolve(result);
      }
    };
  });
}

const timer = setTimeout(() => {
  console.error('Вторая загадка не пришла за 3 минуты');
  process.exit(1);
}, 180000);
try {
  // Имена игроков — по языку прогона (VNX_LOCALE), чтобы скриншоты ТВ для
  // страниц Play на английском и турецком не были с русскими именами.
  const [n1, n2] = {
    en: ['Anna', 'Ben'],
    tr: ['Ayşe', 'Emre'],
  }[(process.env.VNX_LOCALE ?? 'ru').slice(0, 2)] ?? ['Аня', 'Боря'];
  const [a, b] = await Promise.all([phone(n1, 7, 700), phone(n2, 12, 300)]);
  clearTimeout(timer);
  if (a.right !== b.right) throw new Error('телефоны видят разный ответ');
  if (!a.host && !b.host) throw new Error('ни один телефон не ведущий');
  console.log('OK: числа приняты, итог раунда у обоих, ведущий перешёл ко второй загадке');
  process.exit(0);
} catch (e) {
  console.error(e.message);
  process.exit(1);
}
