/**
 * Memory Palace — find the pairs before the time runs out
 * ══════════════════════════════════════════════════════════════
 * Each level shows the cards for a moment, turns them over and starts the
 * clock. Pairs score points (more in a row — more points), the time left
 * at the end of a level is a bonus, and the next level has more cards.
 * The round ends when the clock reaches zero.
 * ══════════════════════════════════════════════════════════════
 */

const SYMBOLS = [
  '🍎', '🚀', '🎈', '🐙', '🌵', '⚡', '🎲', '🍩', '🦊',
  '🌙', '🎧', '🧩', '🐢', '🍉', '⭐', '🔑', '🎯', '🦋',
];

// Columns × rows per level; after the last one the grid stays the same.
const LEVELS = [[3, 4], [4, 4], [4, 5], [5, 6], [6, 6]];

const COLORS = {
  bg: '#0a0d12',
  back: '#FF4FA3',
  backDark: '#9b1f63',
  face: '#f4f1ff',
  matched: 'rgba(255,79,163,0.18)',
  text: '#f2f4ff',
  muted: '#8b92b0',
  danger: '#ff4d6d',
};

function shuffle(list) {
  const a = [...list];
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [a[i], a[j]] = [a[j], a[i]];
  }
  return a;
}

function roundRect(ctx, x, y, w, h, r) {
  ctx.beginPath();
  ctx.moveTo(x + r, y);
  ctx.arcTo(x + w, y, x + w, y + h, r);
  ctx.arcTo(x + w, y + h, x, y + h, r);
  ctx.arcTo(x, y + h, x, y, r);
  ctx.arcTo(x, y, x + w, y, r);
  ctx.closePath();
}

export default {
  meta: {
    slug: 'memory',
    title: 'Memory Palace',
    description: 'Запомни карточки и найди все пары, пока не кончилось время.',
    category: 'puzzle',
  },

  canvas: null,
  ctx: null,
  platform: null,
  playing: false,
  loopId: 0,

  level: 1,
  score: 0,
  combo: 0,
  cards: [],
  open: [],          // indexes of face-up, unmatched cards (0..2)
  timeLeft: 0,
  phase: 'idle',     // preview | play | cleared | over
  phaseTime: 0,
  banner: null,      // { text, time }
  hud: 56,

  init(canvas, platform) {
    this.canvas = canvas;
    this.ctx = canvas.getContext('2d');
    this.platform = platform;
    this.onPointer = (e) => this.handlePointer(e);
    canvas.addEventListener('pointerdown', this.onPointer);
  },

  start() {
    this.level = 1;
    this.score = 0;
    this.combo = 0;
    this.platform.updateScore(0);
    this.setupLevel();
    this.playing = true;
    const id = ++this.loopId;
    let last = performance.now();
    const tick = (now) => {
      if (!this.playing || id !== this.loopId) return;
      const dt = Math.min(0.1, (now - last) / 1000);
      last = now;
      this.update(dt);
      this.render();
      requestAnimationFrame(tick);
    };
    requestAnimationFrame(tick);
  },

  stop() {
    this.playing = false;
  },

  cleanup() {
    this.stop();
    this.canvas?.removeEventListener('pointerdown', this.onPointer);
  },

  onResize() {
    this.layout();
    if (!this.playing) this.render();
  },

  // ── Levels ───────────────────────────────────────────────────

  grid() {
    return LEVELS[Math.min(this.level, LEVELS.length) - 1];
  },

  setupLevel() {
    const [cols, rows] = this.grid();
    const pairs = (cols * rows) / 2;
    const symbols = shuffle(SYMBOLS).slice(0, pairs);
    this.cards = shuffle([...symbols, ...symbols]).map((sym) => ({
      sym, flip: 1, face: true, matched: false, pulse: 0,
    }));
    this.open = [];
    this.mismatchTimer = 0;
    this.timeLeft = 20 + pairs * 4;
    this.phase = 'preview';
    this.phaseTime = 1.2 + pairs * 0.12;
    this.banner = { text: `${this.level}`, time: 1.1, big: true };
    this.layout();
  },

  layout() {
    if (!this.canvas || !this.cards.length) return;
    const [cols, rows] = this.grid();
    const w = this.canvas.width;
    const h = this.canvas.height;
    const pad = 14;
    const gap = Math.max(6, Math.min(12, w * 0.02));
    const areaW = w - pad * 2;
    const areaH = h - this.hud - pad * 2;
    const size = Math.floor(Math.min((areaW - gap * (cols - 1)) / cols, (areaH - gap * (rows - 1)) / rows, 110));
    const totalW = cols * size + (cols - 1) * gap;
    const totalH = rows * size + (rows - 1) * gap;
    const x0 = Math.round((w - totalW) / 2);
    const y0 = Math.round(this.hud + pad + (areaH - totalH) / 2);
    this.cards.forEach((card, i) => {
      card.x = x0 + (i % cols) * (size + gap);
      card.y = y0 + Math.floor(i / cols) * (size + gap);
      card.size = size;
    });
  },

  // ── Input ────────────────────────────────────────────────────

  handlePointer(e) {
    if (!this.playing || this.phase !== 'play') return;
    const rect = this.canvas.getBoundingClientRect();
    const x = (e.clientX - rect.left) * (this.canvas.width / rect.width);
    const y = (e.clientY - rect.top) * (this.canvas.height / rect.height);
    const index = this.cards.findIndex((c) => x >= c.x && x <= c.x + c.size && y >= c.y && y <= c.y + c.size);
    if (index < 0) return;
    const card = this.cards[index];
    if (card.matched || card.face || this.open.length >= 2) return;
    card.face = true;
    this.open.push(index);
    this.platform.haptic('selection');
    if (this.open.length === 2) this.resolvePair();
  },

  resolvePair() {
    const [a, b] = this.open.map((i) => this.cards[i]);
    if (a.sym === b.sym) {
      a.matched = b.matched = true;
      a.pulse = b.pulse = 1;
      this.combo += 1;
      const points = 10 * this.level + (this.combo - 1) * 5;
      this.score += points;
      this.platform.updateScore(this.score);
      this.platform.haptic('light');
      this.open = [];
      if (this.cards.every((c) => c.matched)) this.clearLevel();
    } else {
      this.combo = 0;
      this.platform.haptic('warning');
      this.mismatchTimer = 0.7;
    }
  },

  clearLevel() {
    const bonus = Math.ceil(this.timeLeft) * this.level;
    this.score += bonus;
    this.platform.updateScore(this.score);
    this.platform.haptic('success');
    this.phase = 'cleared';
    this.phaseTime = 1.4;
    this.banner = { text: `+${bonus} ⏱`, time: 1.4 };
  },

  // ── Update ───────────────────────────────────────────────────

  update(dt) {
    for (const card of this.cards) {
      const target = card.face || card.matched ? 1 : 0;
      card.flip += Math.sign(target - card.flip) * Math.min(Math.abs(target - card.flip), dt * 6);
      card.pulse = Math.max(0, card.pulse - dt * 2);
    }
    if (this.banner) {
      this.banner.time -= dt;
      if (this.banner.time <= 0) this.banner = null;
    }

    if (this.phase === 'preview') {
      this.phaseTime -= dt;
      if (this.phaseTime <= 0) {
        for (const card of this.cards) card.face = false;
        this.phase = 'play';
      }
      return;
    }

    if (this.phase === 'cleared') {
      this.phaseTime -= dt;
      if (this.phaseTime <= 0) {
        this.level += 1;
        this.setupLevel();
      }
      return;
    }

    if (this.phase !== 'play') return;

    if (this.mismatchTimer > 0) {
      this.mismatchTimer -= dt;
      if (this.mismatchTimer <= 0) {
        for (const i of this.open) this.cards[i].face = false;
        this.open = [];
      }
    }

    this.timeLeft -= dt;
    if (this.timeLeft <= 0) {
      this.timeLeft = 0;
      this.phase = 'over';
      this.render();
      this.platform.gameOver(this.score);
    }
  },

  // ── Render ───────────────────────────────────────────────────

  render() {
    const { ctx, canvas } = this;
    if (!ctx) return;
    ctx.fillStyle = COLORS.bg;
    ctx.fillRect(0, 0, canvas.width, canvas.height);
    this.renderHud();
    for (const card of this.cards) this.renderCard(card);
    if (this.banner) this.renderBanner();
  },

  renderHud() {
    const { ctx, canvas } = this;
    const w = canvas.width;
    const y = 18;
    // Level chip.
    ctx.fillStyle = 'rgba(255,79,163,0.14)';
    roundRect(ctx, 14, y - 2, 64, 28, 14);
    ctx.fill();
    ctx.fillStyle = COLORS.back;
    ctx.font = '700 14px -apple-system, system-ui, sans-serif';
    ctx.textAlign = 'center';
    ctx.textBaseline = 'middle';
    ctx.fillText(`🏛 ${this.level}`, 46, y + 12);

    // Time bar.
    const [cols, rows] = this.grid();
    const full = 20 + ((cols * rows) / 2) * 4;
    const barX = 92;
    const barW = Math.max(40, w - barX - 70);
    const ratio = Math.max(0, Math.min(1, this.timeLeft / full));
    ctx.fillStyle = 'rgba(255,255,255,0.08)';
    roundRect(ctx, barX, y + 7, barW, 10, 5);
    ctx.fill();
    ctx.fillStyle = this.timeLeft < 6 && this.phase === 'play' ? COLORS.danger : COLORS.back;
    roundRect(ctx, barX, y + 7, Math.max(10, barW * ratio), 10, 5);
    ctx.fill();
    ctx.fillStyle = COLORS.text;
    ctx.textAlign = 'right';
    ctx.fillText(`⏱ ${Math.ceil(this.timeLeft)}`, w - 14, y + 12);
    if (this.combo > 1) {
      ctx.fillStyle = COLORS.muted;
      ctx.font = '600 11px -apple-system, system-ui, sans-serif';
      ctx.textAlign = 'left';
      ctx.fillText(`×${this.combo}`, barX, y + 32);
    }
    ctx.textAlign = 'start';
    ctx.textBaseline = 'alphabetic';
  },

  renderCard(card) {
    const { ctx } = this;
    const { x, y, size } = card;
    const r = size * 0.16;
    // The flip squeezes the card horizontally; past the middle we see the face.
    const scale = Math.abs(Math.cos(card.flip * Math.PI));
    const showFace = card.flip > 0.5;
    const cx = x + size / 2;
    ctx.save();
    ctx.translate(cx, y + size / 2);
    ctx.scale(Math.max(0.04, scale), 1 + card.pulse * 0.06);
    ctx.translate(-size / 2, -size / 2);
    if (showFace) {
      ctx.fillStyle = card.matched ? COLORS.matched : COLORS.face;
      roundRect(ctx, 0, 0, size, size, r);
      ctx.fill();
      if (card.matched) {
        ctx.strokeStyle = 'rgba(255,79,163,0.55)';
        ctx.lineWidth = 2;
        ctx.stroke();
      }
      ctx.globalAlpha = card.matched ? 0.75 : 1;
      ctx.font = `${Math.floor(size * 0.52)}px "Apple Color Emoji","Segoe UI Emoji","Noto Color Emoji",sans-serif`;
      ctx.textAlign = 'center';
      ctx.textBaseline = 'middle';
      ctx.fillText(card.sym, size / 2, size / 2 + size * 0.03);
      ctx.globalAlpha = 1;
    } else {
      const g = ctx.createLinearGradient(0, 0, size, size);
      g.addColorStop(0, COLORS.back);
      g.addColorStop(1, COLORS.backDark);
      ctx.fillStyle = g;
      roundRect(ctx, 0, 0, size, size, r);
      ctx.fill();
      ctx.strokeStyle = 'rgba(255,255,255,0.22)';
      ctx.lineWidth = 1.5;
      roundRect(ctx, size * 0.14, size * 0.14, size * 0.72, size * 0.72, r * 0.6);
      ctx.stroke();
      ctx.fillStyle = 'rgba(255,255,255,0.85)';
      ctx.font = `800 ${Math.floor(size * 0.34)}px -apple-system, system-ui, sans-serif`;
      ctx.textAlign = 'center';
      ctx.textBaseline = 'middle';
      ctx.fillText('?', size / 2, size / 2 + 1);
    }
    ctx.restore();
    ctx.textAlign = 'start';
    ctx.textBaseline = 'alphabetic';
  },

  renderBanner() {
    const { ctx, canvas } = this;
    const t = this.banner.time;
    const alpha = Math.min(1, t * 3);
    ctx.save();
    ctx.globalAlpha = alpha;
    ctx.fillStyle = 'rgba(10,13,18,0.72)';
    ctx.fillRect(0, canvas.height / 2 - 48, canvas.width, 96);
    ctx.fillStyle = COLORS.text;
    ctx.textAlign = 'center';
    ctx.textBaseline = 'middle';
    if (this.banner.big) {
      ctx.font = '800 20px -apple-system, system-ui, sans-serif';
      ctx.fillStyle = COLORS.muted;
      ctx.fillText('🏛', canvas.width / 2, canvas.height / 2 - 18);
      ctx.font = '900 40px -apple-system, system-ui, sans-serif';
      ctx.fillStyle = COLORS.back;
      ctx.fillText(this.banner.text, canvas.width / 2, canvas.height / 2 + 18);
    } else {
      ctx.font = '900 34px -apple-system, system-ui, sans-serif';
      ctx.fillText(this.banner.text, canvas.width / 2, canvas.height / 2);
    }
    ctx.restore();
  },
};
