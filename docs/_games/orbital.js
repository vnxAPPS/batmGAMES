/**
 * Orbital — one-tap orbit hopping
 * ══════════════════════════════════════════════════════════════
 * A satellite circles a small planet on one of four orbits. A tap moves it
 * one orbit out; from the outermost orbit it dives back to the first.
 * Collect the energy cells, dodge the debris that flies the other way.
 * Every five cells the orbits speed up and more debris appears.
 * ══════════════════════════════════════════════════════════════
 */

const RINGS = 4;
const COLORS = {
  space: '#04060d',
  planet: '#4FC3FF',
  planetDark: '#1b4e8f',
  ring: 'rgba(79,195,255,0.18)',
  ringActive: 'rgba(79,195,255,0.5)',
  cell: '#FFD23E',
  debris: '#8b92b0',
  ship: '#f2f4ff',
  panel: '#4FC3FF',
  text: '#f2f4ff',
};

export default {
  meta: {
    slug: 'orbital',
    title: 'Orbital',
    description: 'Тап — прыжок на следующую орбиту. Собирай энергию, уворачивайся от обломков.',
    category: 'arcade',
  },

  canvas: null,
  ctx: null,
  platform: null,
  playing: false,
  loopId: 0,

  score: 0,
  speed: 1,
  ship: null,
  cells: [],
  debris: [],
  particles: [],
  stars: [],
  crashed: 0,
  time: 0,

  init(canvas, platform) {
    this.canvas = canvas;
    this.ctx = canvas.getContext('2d');
    this.platform = platform;
    this.onPointer = (e) => { e.preventDefault(); this.hop(); };
    this.onKey = (e) => {
      if (e.code === 'Space' || e.key === 'ArrowUp') { e.preventDefault(); this.hop(); }
    };
    canvas.addEventListener('pointerdown', this.onPointer);
    window.addEventListener('keydown', this.onKey);
    this.makeStars();
  },

  start() {
    this.score = 0;
    this.speed = 1;
    this.time = 0;
    this.crashed = 0;
    this.particles = [];
    this.ship = { ring: 0, from: 0, angle: -Math.PI / 2, move: 1, trail: [] };
    this.cells = [];
    this.debris = [];
    for (let i = 0; i < 3; i++) this.spawnCell();
    this.spawnDebris();
    this.platform.updateScore(0);
    this.playing = true;
    const id = ++this.loopId;
    let last = performance.now();
    const tick = (now) => {
      if (!this.playing || id !== this.loopId) return;
      const dt = Math.min(0.05, (now - last) / 1000);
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
    window.removeEventListener('keydown', this.onKey);
  },

  onResize() {
    this.makeStars();
    if (!this.playing) this.render();
  },

  // ── Geometry ─────────────────────────────────────────────────

  get center() {
    return { x: this.canvas.width / 2, y: this.canvas.height * 0.54 };
  },

  get base() {
    return Math.min(this.canvas.width, this.canvas.height * 0.86) / 2 - 16;
  },

  planetRadius() {
    return this.base * 0.2;
  },

  ringRadius(i) {
    const inner = this.base * 0.36;
    return inner + (this.base - inner) * (i / (RINGS - 1));
  },

  /** Angular speed on a ring: outer orbits are slower, as in real ones. */
  omega(radius, direction = 1) {
    return direction * this.speed * 1.9 * Math.sqrt(this.ringRadius(0) / radius);
  },

  shipRadius() {
    const s = this.ship;
    const t = this.ease(s.move);
    return this.ringRadius(s.from) + (this.ringRadius(s.ring) - this.ringRadius(s.from)) * t;
  },

  ease(t) {
    return t < 0.5 ? 2 * t * t : 1 - (-2 * t + 2) ** 2 / 2;
  },

  pos(radius, angle) {
    const c = this.center;
    return { x: c.x + Math.cos(angle) * radius, y: c.y + Math.sin(angle) * radius };
  },

  makeStars() {
    if (!this.canvas) return;
    const n = Math.round((this.canvas.width * this.canvas.height) / 3500);
    this.stars = Array.from({ length: n }, () => ({
      x: Math.random() * this.canvas.width,
      y: Math.random() * this.canvas.height,
      r: Math.random() * 1.2 + 0.2,
      a: Math.random() * 0.6 + 0.2,
      p: Math.random() * Math.PI * 2,
    }));
  },

  // ── Spawning ─────────────────────────────────────────────────

  /** A random angle on a ring that is not right next to the ship. */
  freeAngle(ring) {
    for (let i = 0; i < 20; i++) {
      const angle = Math.random() * Math.PI * 2;
      if (ring !== this.ship.ring) return angle;
      const d = Math.abs(Math.atan2(Math.sin(angle - this.ship.angle), Math.cos(angle - this.ship.angle)));
      if (d > 1.4) return angle;
    }
    return this.ship.angle + Math.PI;
  },

  spawnCell() {
    const ring = Math.floor(Math.random() * RINGS);
    this.cells.push({ ring, angle: this.freeAngle(ring), born: this.time });
  },

  spawnDebris() {
    const ring = Math.floor(Math.random() * RINGS);
    const size = 0.75 + Math.random() * 0.5;
    const shape = Array.from({ length: 7 }, () => 0.7 + Math.random() * 0.45);
    this.debris.push({ ring, angle: this.freeAngle(ring), size, shape, spin: Math.random() * 6, appear: 0 });
  },

  // ── Input ────────────────────────────────────────────────────

  hop() {
    if (!this.playing || this.crashed) return;
    const s = this.ship;
    if (s.move < 1) return;
    s.from = s.ring;
    s.ring = (s.ring + 1) % RINGS;
    s.move = 0;
    this.platform.haptic(s.ring === 0 ? 'medium' : 'selection');
  },

  // ── Update ───────────────────────────────────────────────────

  update(dt) {
    this.time += dt;
    for (const p of this.particles) {
      p.x += p.vx * dt;
      p.y += p.vy * dt;
      p.life -= dt;
    }
    this.particles = this.particles.filter((p) => p.life > 0);

    if (this.crashed) {
      this.crashed -= dt;
      if (this.crashed <= 0) {
        this.crashed = 0;
        this.playing = false;
        this.platform.gameOver(this.score);
      }
      return;
    }

    const s = this.ship;
    if (s.move < 1) s.move = Math.min(1, s.move + dt / (s.ring === 0 ? 0.38 : 0.24));
    const r = this.shipRadius();
    s.angle += this.omega(r) * dt;
    const p = this.pos(r, s.angle);
    s.trail.push(p);
    if (s.trail.length > 14) s.trail.shift();

    for (const d of this.debris) {
      d.angle += this.omega(this.ringRadius(d.ring), -0.8) * dt;
      d.spin += dt * 2;
      d.appear = Math.min(1, d.appear + dt * 2);
    }

    const shipSize = this.base * 0.045;
    // Energy cells.
    for (let i = this.cells.length - 1; i >= 0; i--) {
      const c = this.cells[i];
      const cp = this.pos(this.ringRadius(c.ring), c.angle);
      if (Math.hypot(cp.x - p.x, cp.y - p.y) < shipSize + this.base * 0.04) {
        this.cells.splice(i, 1);
        this.score += 1;
        this.platform.updateScore(this.score);
        this.platform.haptic('light');
        this.burst(cp, COLORS.cell, 10, 90);
        this.spawnCell();
        if (this.score % 5 === 0) {
          this.speed *= 1.08;
          if (this.debris.length < 8) this.spawnDebris();
          this.platform.haptic('success');
        }
      }
    }
    // Debris, only once it has fully appeared.
    for (const d of this.debris) {
      if (d.appear < 1) continue;
      const dp = this.pos(this.ringRadius(d.ring), d.angle);
      if (Math.hypot(dp.x - p.x, dp.y - p.y) < shipSize + this.base * 0.035 * d.size) {
        this.crash(p);
        return;
      }
    }
  },

  burst(at, color, count, speed) {
    for (let i = 0; i < count; i++) {
      const a = Math.random() * Math.PI * 2;
      const v = speed * (0.4 + Math.random() * 0.8);
      this.particles.push({ x: at.x, y: at.y, vx: Math.cos(a) * v, vy: Math.sin(a) * v, life: 0.5 + Math.random() * 0.4, color });
    }
  },

  crash(at) {
    this.crashed = 0.9;
    this.platform.haptic('error');
    this.burst(at, '#ff7a45', 26, 160);
    this.burst(at, COLORS.ship, 10, 110);
  },

  // ── Render ───────────────────────────────────────────────────

  render() {
    const { ctx, canvas } = this;
    if (!ctx) return;
    ctx.fillStyle = COLORS.space;
    ctx.fillRect(0, 0, canvas.width, canvas.height);

    for (const st of this.stars) {
      ctx.globalAlpha = st.a * (0.75 + 0.25 * Math.sin(this.time * 1.5 + st.p));
      ctx.fillStyle = '#fff';
      ctx.fillRect(st.x, st.y, st.r, st.r);
    }
    ctx.globalAlpha = 1;

    const c = this.center;
    const shipRing = this.ship?.ring ?? -1;
    for (let i = 0; i < RINGS; i++) {
      ctx.beginPath();
      ctx.setLineDash(i === shipRing ? [] : [4, 8]);
      ctx.strokeStyle = i === shipRing ? COLORS.ringActive : COLORS.ring;
      ctx.lineWidth = i === shipRing ? 2 : 1.5;
      ctx.arc(c.x, c.y, this.ringRadius(i), 0, Math.PI * 2);
      ctx.stroke();
    }
    ctx.setLineDash([]);

    this.renderPlanet();
    for (const cell of this.cells) this.renderCell(cell);
    for (const d of this.debris) this.renderDebris(d);
    if (this.ship && !this.crashed) this.renderShip();
    for (const p of this.particles) {
      ctx.globalAlpha = Math.max(0, Math.min(1, p.life * 2));
      ctx.fillStyle = p.color;
      ctx.beginPath();
      ctx.arc(p.x, p.y, 2.2, 0, Math.PI * 2);
      ctx.fill();
    }
    ctx.globalAlpha = 1;

    // Level of speed, as a row of dots under the planet's name.
    const level = Math.floor(this.score / 5) + 1;
    ctx.fillStyle = 'rgba(242,244,255,0.55)';
    ctx.font = '700 13px -apple-system, system-ui, sans-serif';
    ctx.textAlign = 'center';
    ctx.fillText(`🪐 ${level}`, canvas.width / 2, 26);
    ctx.textAlign = 'start';
  },

  renderPlanet() {
    const { ctx } = this;
    const c = this.center;
    const r = this.planetRadius();
    const glow = ctx.createRadialGradient(c.x, c.y, r * 0.8, c.x, c.y, r * 2.2);
    glow.addColorStop(0, 'rgba(79,195,255,0.28)');
    glow.addColorStop(1, 'rgba(79,195,255,0)');
    ctx.fillStyle = glow;
    ctx.beginPath();
    ctx.arc(c.x, c.y, r * 2.2, 0, Math.PI * 2);
    ctx.fill();
    const body = ctx.createLinearGradient(c.x - r, c.y - r, c.x + r, c.y + r);
    body.addColorStop(0, COLORS.planet);
    body.addColorStop(1, COLORS.planetDark);
    ctx.fillStyle = body;
    ctx.beginPath();
    ctx.arc(c.x, c.y, r, 0, Math.PI * 2);
    ctx.fill();
    // The player's character stands on the planet, watching.
    if (this.platform?.renderCharacter) {
      const size = r * 0.55;
      this.platform.renderCharacter(ctx, c.x, c.y - r - size * 0.98, size);
    }
  },

  renderCell(cell) {
    const { ctx } = this;
    const p = this.pos(this.ringRadius(cell.ring), cell.angle);
    const s = this.base * 0.032 * (1 + 0.15 * Math.sin(this.time * 5 + cell.angle * 3));
    const grow = Math.min(1, (this.time - cell.born) * 3);
    ctx.save();
    ctx.translate(p.x, p.y);
    ctx.rotate(this.time * 1.2);
    ctx.scale(grow, grow);
    ctx.shadowColor = COLORS.cell;
    ctx.shadowBlur = 12;
    ctx.fillStyle = COLORS.cell;
    ctx.beginPath();
    for (let i = 0; i < 8; i++) {
      const rad = i % 2 === 0 ? s * 1.6 : s * 0.55;
      const a = (i / 8) * Math.PI * 2;
      ctx.lineTo(Math.cos(a) * rad, Math.sin(a) * rad);
    }
    ctx.closePath();
    ctx.fill();
    ctx.restore();
  },

  renderDebris(d) {
    const { ctx } = this;
    const p = this.pos(this.ringRadius(d.ring), d.angle);
    const s = this.base * 0.035 * d.size * d.appear;
    ctx.save();
    ctx.translate(p.x, p.y);
    ctx.rotate(d.spin);
    ctx.globalAlpha = 0.4 + 0.6 * d.appear;
    ctx.fillStyle = COLORS.debris;
    ctx.strokeStyle = '#c4c9dc';
    ctx.lineWidth = 1;
    ctx.beginPath();
    d.shape.forEach((k, i) => {
      const a = (i / d.shape.length) * Math.PI * 2;
      ctx.lineTo(Math.cos(a) * s * k, Math.sin(a) * s * k);
    });
    ctx.closePath();
    ctx.fill();
    ctx.stroke();
    ctx.restore();
  },

  renderShip() {
    const { ctx } = this;
    const s = this.ship;
    const size = this.base * 0.045;
    // Trail.
    s.trail.forEach((t, i) => {
      ctx.globalAlpha = (i / s.trail.length) * 0.5;
      ctx.fillStyle = COLORS.panel;
      ctx.beginPath();
      ctx.arc(t.x, t.y, size * 0.35 * (i / s.trail.length), 0, Math.PI * 2);
      ctx.fill();
    });
    ctx.globalAlpha = 1;
    const p = this.pos(this.shipRadius(), s.angle);
    ctx.save();
    ctx.translate(p.x, p.y);
    ctx.rotate(s.angle + Math.PI / 2);
    // Solar panels.
    ctx.fillStyle = COLORS.panel;
    ctx.fillRect(-size * 1.9, -size * 0.32, size * 1.2, size * 0.64);
    ctx.fillRect(size * 0.7, -size * 0.32, size * 1.2, size * 0.64);
    ctx.strokeStyle = 'rgba(4,6,13,0.6)';
    ctx.lineWidth = 1;
    for (const x of [-size * 1.5, -size * 1.1, size * 1.1, size * 1.5]) {
      ctx.beginPath();
      ctx.moveTo(x, -size * 0.32);
      ctx.lineTo(x, size * 0.32);
      ctx.stroke();
    }
    // Body.
    ctx.fillStyle = COLORS.ship;
    ctx.fillRect(-size * 0.7, -size * 0.7, size * 1.4, size * 1.4);
    ctx.fillStyle = '#FFD23E';
    ctx.fillRect(-size * 0.25, -size * 0.25, size * 0.5, size * 0.5);
    ctx.restore();
  },
};
