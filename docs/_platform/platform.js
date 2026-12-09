/**
 * batmGAMES game shell v4
 * ══════════════════════════════════════════════════════════════
 * Runs one canvas game module from docs/_games/ inside play.html.
 * Storage, haptics, the Telegram back button and the language come from
 * the batm SDK (batm.js); which games may run comes from games.json.
 *
 * The API a game module sees is unchanged from v3:
 *   platform.haptic(type)          'light' | 'medium' | 'heavy' | 'success' | 'error' | 'warning' | 'selection'
 *   platform.updateScore(n)        live score in the header
 *   platform.gameOver(score)       ends the round, saves a better record
 *   platform.renderCharacter(ctx, x, y, size)
 *   platform.toast(text)
 *   platform.user                  { id, username, first_name, character }
 * ══════════════════════════════════════════════════════════════
 */

import batm from './batm.js';
import { themeMeta } from './theme.js';
import { loadCatalog, playableModule } from './catalog.js';

const DEFAULT_CHARACTER = {
  legs_color: '#2d4fd6',
  torso_color: '#22c55e',
  arms_color: '#ffd23e',
  head_color: '#ffd23e',
  hair_style: 'default',
  face_emotion: 'smile',
};

export const STRINGS = {
  play:        { ru: 'ИГРАТЬ', en: 'PLAY' },
  retry:       { ru: 'ЕЩЁ РАЗ', en: 'AGAIN' },
  menu:        { ru: 'В МЕНЮ', en: 'MENU' },
  gameOver:    { ru: 'Игра окончена', en: 'Game over' },
  newRecord:   { ru: '🏆 Новый рекорд!', en: '🏆 New record!' },
  best:        { ru: '🏆 Лучший результат: <strong>{n}</strong>', en: '🏆 Best: <strong>{n}</strong>' },
  yourScore:   { ru: 'Ваш счёт: <strong>{n}</strong>', en: 'Your score: <strong>{n}</strong>' },
  back:        { ru: 'Назад', en: 'Back' },
  notFound:    { ru: 'Такой игры нет', en: 'There is no such game' },
  notFoundBody:{ ru: 'Возможно, она ещё в разработке. Загляните в каталог.', en: 'It may still be in the works. Have a look at the catalogue.' },
  failed:      { ru: 'Игра не загрузилась', en: 'The game did not load' },
  failedBody:  { ru: 'Проверьте соединение и попробуйте ещё раз.', en: 'Check the connection and try again.' },
  tryAgain:    { ru: 'Повторить', en: 'Try again' },
  toCatalog:   { ru: 'В каталог', en: 'Catalogue' },
};

const t = (key, n) => batm.t(STRINGS[key]).replace('{n}', n ?? '');

class BatmGamesPlatform {
  constructor() {
    this.currentGame = null;
    this.entry = null;          // the games.json entry
    this.slug = null;
    this.canvas = null;
    this.ctx = null;
    this.state = 'idle';        // idle | playing | gameover | error
    this.score = 0;
    this.elements = {};
    this.onResize = () => this.resizeCanvas();
    this.onBack = () => this.handleBack();
  }

  /** The player as games see it; the character comes from the SDK. */
  get user() {
    const u = batm.user();
    const saved = batm.character.get();
    return { ...u, character: { name: u.first_name, ...DEFAULT_CHARACTER, ...(saved || {}) } };
  }

  // ── Setup ──────────────────────────────────────────────────────

  init() {
    this.canvas = document.getElementById('game-canvas');
    this.ctx = this.canvas?.getContext('2d');
    const $ = (id) => document.getElementById(id);
    this.elements = {
      overlayScreen: $('overlay-screen'),
      startScreen: $('start-screen'),
      gameoverScreen: $('gameover-screen'),
      errorScreen: $('error-screen'),
      errorTitle: $('error-title'),
      errorBody: $('error-body'),
      errorRetry: $('error-retry'),
      errorMenu: $('error-menu'),
      gameTitle: $('game-title'),
      gameDesc: $('game-desc'),
      bestScore: $('best-score'),
      scoreDisplay: $('score-display'),
      scoreResult: $('score-result'),
      newRecord: $('new-record'),
      characterPreview: $('character-preview'),
      characterResult: $('character-result'),
      characterAvatar: $('character-avatar'),
      playBtn: $('play-btn'),
      retryBtn: $('retry-btn'),
      menuBtn: $('menu-btn'),
      backBtn: $('back-btn'),
    };
    const e = this.elements;
    document.documentElement.lang = batm.lang;
    if (e.playBtn) e.playBtn.textContent = t('play');
    if (e.retryBtn) e.retryBtn.textContent = t('retry');
    if (e.menuBtn) e.menuBtn.textContent = t('menu');
    if (e.newRecord) e.newRecord.textContent = t('newRecord');
    if (e.errorMenu) e.errorMenu.textContent = t('toCatalog');
    if (e.errorRetry) e.errorRetry.textContent = t('tryAgain');
    const over = document.querySelector('#gameover-screen .screen-title');
    if (over) over.textContent = t('gameOver');
    e.backBtn?.setAttribute('aria-label', t('back'));

    e.playBtn?.addEventListener('click', () => this.startGame());
    e.retryBtn?.addEventListener('click', () => this.retryGame());
    e.menuBtn?.addEventListener('click', () => this.exitToMenu());
    e.backBtn?.addEventListener('click', this.onBack);
    e.errorMenu?.addEventListener('click', () => this.exitToMenu());
    e.errorRetry?.addEventListener('click', () => location.reload());

    batm.back.show(this.onBack);
    window.addEventListener('keydown', (ev) => {
      if (ev.key === 'Escape') this.handleBack();
    });
  }

  // ── Loading ────────────────────────────────────────────────────

  /** Loads a game by slug; only live modules from games.json run. */
  async loadGame(slug) {
    this.slug = slug;
    let catalog;
    try {
      catalog = await loadCatalog(new URL('../games.json', import.meta.url));
    } catch (error) {
      console.error('games.json:', error);
      this.showError('failed');
      return;
    }
    batm.init({
      headerColor: themeMeta(document.documentElement.dataset.theme || 'dark').header,
      backgroundColor: themeMeta(document.documentElement.dataset.theme || 'dark').header,
      slugs: catalog.games.map((g) => g.slug),
    }).then(() => {
      if (this.state === 'idle' && this.currentGame) this.showStartScreen();
      this.renderAvatar();
    });

    this.entry = playableModule(catalog, slug);
    if (!this.entry) {
      this.showError('notFound');
      return;
    }

    try {
      const module = await import(`../_games/${this.entry.slug}.js`);
      const game = module.default;
      if (!game?.meta || typeof game.init !== 'function' || typeof game.start !== 'function') {
        throw new Error('the module does not follow the Game API (meta, init, start)');
      }
      this.currentGame = game;
      game.init(this.canvas, this);
      this.resizeCanvas();
      window.addEventListener('resize', this.onResize);
      batm.tg?.onEvent?.('viewportChanged', this.onResize);
      document.title = `${batm.t(this.entry.title)} · batmGAMES`;
      this.showStartScreen();
      this.renderAvatar();
    } catch (error) {
      console.error(`${slug}:`, error);
      this.showError('failed');
    }
  }

  resizeCanvas() {
    if (!this.canvas) return;
    const rect = this.canvas.parentElement.getBoundingClientRect();
    const w = Math.round(rect.width);
    const h = Math.round(rect.height);
    if (!w || !h) return;
    if (this.canvas.width === w && this.canvas.height === h) return;
    this.canvas.width = w;
    this.canvas.height = h;
    this.currentGame?.onResize?.(w, h);
  }

  // ── Screens ────────────────────────────────────────────────────

  showOverlay(which) {
    const e = this.elements;
    for (const [name, el] of [['start', e.startScreen], ['gameover', e.gameoverScreen], ['error', e.errorScreen]]) {
      el?.classList.toggle('hidden', name !== which);
    }
    e.overlayScreen?.classList.toggle('hidden', !which);
  }

  showStartScreen() {
    this.state = 'idle';
    const e = this.elements;
    const meta = this.currentGame.meta;
    e.gameTitle.textContent = this.entry ? batm.t(this.entry.title) : meta.title;
    e.gameDesc.textContent = this.entry ? batm.t(this.entry.description) : meta.description;
    const record = batm.records.get(this.entry.slug);
    if (record) {
      e.bestScore.innerHTML = t('best', Number(record.score) || 0);
      e.bestScore.classList.remove('hidden');
    } else {
      e.bestScore.classList.add('hidden');
    }
    this.renderInto(e.characterPreview, 120, 150, 60);
    this.showOverlay('start');
    this.updateScore(0);
  }

  showGameOverScreen(score, isNewRecord) {
    const e = this.elements;
    e.scoreResult.innerHTML = t('yourScore', Number(score) || 0);
    e.newRecord.classList.toggle('hidden', !isNewRecord);
    if (isNewRecord) this.haptic('success');
    this.renderInto(e.characterResult, 100, 120, 50);
    this.showOverlay('gameover');
  }

  showError(kind) {
    this.state = 'error';
    const e = this.elements;
    const body = kind === 'notFound' ? 'notFoundBody' : 'failedBody';
    if (e.errorTitle) e.errorTitle.textContent = t(kind);
    if (e.errorBody) e.errorBody.textContent = t(body);
    e.errorRetry?.classList.toggle('hidden', kind === 'notFound');
    this.haptic('error');
    if (e.errorScreen) this.showOverlay('error');
    batm.init();
  }

  // ── Round lifecycle ────────────────────────────────────────────

  startGame() {
    if (!this.currentGame) return;
    this.state = 'playing';
    this.score = 0;
    this.showOverlay(null);
    this.currentGame.start();
    this.haptic('medium');
  }

  retryGame() {
    this.elements.newRecord?.classList.add('hidden');
    this.startGame();
  }

  gameOver(score) {
    if (this.state !== 'playing') return;
    this.state = 'gameover';
    this.currentGame?.stop?.();
    const value = Number(score) || 0;
    const isNewRecord = value > 0 && batm.records.save(this.entry.slug, value);
    this.showGameOverScreen(value, isNewRecord);
  }

  /** Back during a round stops it; back from a screen leaves the game. */
  handleBack() {
    if (this.state === 'playing') {
      this.currentGame?.stop?.();
      this.haptic('light');
      this.showStartScreen();
      return;
    }
    this.exitToMenu();
  }

  exitToMenu() {
    try { this.currentGame?.cleanup?.(); } catch (error) { console.error(error); }
    window.removeEventListener('resize', this.onResize);
    batm.back.hide();
    batm.store.flush();
    location.href = new URL('../index.html', import.meta.url).href;
  }

  // ── Character ──────────────────────────────────────────────────

  renderCharacter(ctx, x, y, size = 40) {
    const char = this.user.character;
    ctx.fillStyle = char.legs_color;
    ctx.fillRect(x - size * 0.25, y + size * 0.5, size * 0.5, size * 0.5);
    ctx.fillStyle = char.torso_color;
    ctx.fillRect(x - size * 0.33, y, size * 0.66, size * 0.5);
    ctx.fillStyle = char.arms_color;
    ctx.fillRect(x - size * 0.5, y + size * 0.16, size * 0.16, size * 0.33);
    ctx.fillRect(x + size * 0.33, y + size * 0.16, size * 0.16, size * 0.33);
    ctx.fillStyle = char.head_color;
    ctx.fillRect(x - size * 0.33, y - size * 0.5, size * 0.66, size * 0.5);
    ctx.fillStyle = '#3d2817';
    ctx.fillRect(x - size * 0.33, y - size * 0.5 - size * 0.16, size * 0.66, size * 0.16);
    ctx.fillStyle = '#000';
    ctx.fillRect(x - size * 0.16, y - size * 0.33, size * 0.12, size * 0.12);
    ctx.fillRect(x + size * 0.08, y - size * 0.33, size * 0.12, size * 0.12);
  }

  renderInto(container, w, h, size) {
    if (!container) return;
    const canvas = document.createElement('canvas');
    canvas.width = w;
    canvas.height = h;
    this.renderCharacter(canvas.getContext('2d'), w / 2, h / 2, size);
    container.replaceChildren(canvas);
  }

  renderAvatar() {
    this.renderInto(this.elements.characterAvatar, 40, 40, 18);
  }

  // ── Services for games ─────────────────────────────────────────

  updateScore(score) {
    this.score = Number(score) || 0;
    if (this.elements.scoreDisplay) this.elements.scoreDisplay.textContent = this.score;
  }

  haptic(type = 'light') { batm.haptic(type); }

  saveRecord(slug, score) { return batm.records.save(slug, score); }

  getRecord(slug) { return batm.records.get(slug); }

  toast(message) {
    let el = document.getElementById('platform-toast');
    if (!el) {
      el = document.createElement('div');
      el.id = 'platform-toast';
      el.setAttribute('role', 'status');
      document.body.append(el);
    }
    el.textContent = message;
    el.classList.add('show');
    clearTimeout(this.toastTimer);
    this.toastTimer = setTimeout(() => el.classList.remove('show'), 2200);
  }
}

export { BatmGamesPlatform };
export default new BatmGamesPlatform();
