// Два «телефона» для проверки vnxAIRconnect на эмуляторе: подключаются к
// серверу внутри приложения (adb forward tcp:55555 tcp:55555), входят в игру,
// отвечают на первый вопрос и ждут итога раунда. Ведущий (кто вошёл первым)
// через 10 секунд жмёт «Дальше» на своём «телефоне» — оба ждут второй вопрос.
// Нужен Node 22 (WebSocket).
// Запуск: node connect-phones.mjs [порт]
const port = process.argv[2] ?? '55555';
// Имена игроков — по языку прогона (VNX_LOCALE), чтобы скриншоты ТВ для
// страниц Play на английском и турецком не были с русскими именами.
const names = {
  en: ['Anna', 'Ben'],
  tr: ['Ayşe', 'Emre'],
}[(process.env.VNX_LOCALE ?? 'ru').slice(0, 2)] ?? ['Аня', 'Боря'];

function phone(name, option, delay) {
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
      console.log(name, m.phase, 'раунд', m.round, 'ответ', m.answered ?? '-');
      if (m.phase === 'question' && m.answered == null && !sent) {
        sent = true;
        setTimeout(() => ws.send(JSON.stringify({ t: 'answer', round: m.round, option })), delay);
      }
      if (m.phase === 'reveal' && !result) {
        result = m;
        console.log(name, 'верный', m.right, 'очки', m.points, 'первым', m.first ?? '-',
          'ведущий', m.hostName, 'дальше через', m.nextIn ?? '-');
        if (m.host && !next) {
          next = true;
          setTimeout(() => ws.send(JSON.stringify({ t: 'next' })), 10000);
        }
      }
      if (m.phase === 'question' && m.round === 2 && result) {
        console.log(name, 'второй вопрос');
        ws.close();
        resolve(result);
      }
    };
  });
}

const timer = setTimeout(() => {
  console.error('Итог раунда не пришёл за 3 минуты');
  process.exit(1);
}, 180000);
try {
  const [a, b] = await Promise.all([phone(names[0], 0, 700), phone(names[1], 1, 300)]);
  clearTimeout(timer);
  if (a.right !== b.right || a.first !== b.first) throw new Error('телефоны видят разный итог');
  if (!a.host && !b.host) throw new Error('ни один телефон не ведущий');
  if (a.nextIn == null) throw new Error('нет отсчёта до следующего вопроса');
  console.log('OK: оба телефона получили итог раунда, ведущий перешёл ко второму вопросу');
  process.exit(0);
} catch (e) {
  console.error(e.message);
  process.exit(1);
}
