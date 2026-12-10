// Два «телефона» для проверки vnxCONNECT на эмуляторе: подключаются к
// серверу внутри приложения (adb forward tcp:55555 tcp:55555), входят в игру,
// отвечают на первый вопрос и ждут итога раунда. Нужен Node 22 (WebSocket).
// Запуск: node connect-phones.mjs [порт]
const port = process.argv[2] ?? '55555';
const names = ['Аня', 'Боря'];

function phone(name, option, delay) {
  return new Promise((resolve, reject) => {
    const ws = new WebSocket(`ws://127.0.0.1:${port}/ws`);
    let sent = false;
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
      if (m.phase === 'reveal') {
        console.log(name, 'верный', m.right, 'очки', m.points, 'первым', m.first ?? '-');
        ws.close();
        resolve(m);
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
  console.log('OK: оба телефона получили итог раунда');
  process.exit(0);
} catch (e) {
  console.error(e.message);
  process.exit(1);
}
