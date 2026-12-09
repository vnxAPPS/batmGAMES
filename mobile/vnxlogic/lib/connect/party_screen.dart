import 'dart:async';

import 'package:flutter/material.dart';
import 'package:vnx_connect/vnx_connect.dart';

import '../l10n.dart';
import '../logic/questions.dart';
import '../logic/session.dart';
import '../screens/page.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/question_view.dart';

/// Сколько вопросов в игре и сколько секунд на ответ.
const partyRounds = 10;
const partySeconds = 20;

/// Связка экрана с сервером. В тестах подменяется: без сокетов.
class PartyController {
  PartyController({ConnectHost? host}) : host = host ?? ConnectHost();

  final ConnectHost host;
  PartyRoom get room => host.room;

  /// Адрес для телефонов или `null`, если устройство не в домашней сети.
  Future<String?> start() async {
    final ips = await ConnectHost.lanAddresses();
    if (ips.isEmpty) return null;
    final port = await host.start();
    return 'http://${ips.first}:$port/';
  }

  Future<void> stop() => host.stop();
}

/// vnxCONNECT в vnxLOGIC: вопрос на экране, ответы с телефонов, побеждает
/// тот, кто чаще первым отвечает верно. После каждого вопроса — разбор.
class PartyScreen extends StatefulWidget {
  const PartyScreen({super.key, this.controller, this.questions});

  final PartyController? controller;

  /// Вопросы игры (в тестах); иначе — случайные из банка.
  final List<Question>? questions;

  @override
  State<PartyScreen> createState() => _PartyScreenState();
}

class _PartyScreenState extends State<PartyScreen> {
  late final PartyController _c = widget.controller ?? PartyController();
  StreamSubscription<void>? _sub;
  String? _url;
  bool _starting = true;
  bool _hint = false;
  late List<Question> _questions = _pick();
  Timer? _timer;
  int _left = partySeconds;
  final _actionFocus = FocusNode();

  PartyRoom get _room => _c.room;
  Question get _q => _questions[_room.round - 1];

  List<Question> _pick() {
    if (widget.questions != null) return widget.questions!;
    // Половина обычного теста: темы вперемешку, сложность растёт.
    final all = TestSession.random().questions;
    return [for (var i = 0; i < all.length; i += 2) all[i]]
        .take(partyRounds)
        .toList();
  }

  @override
  void initState() {
    super.initState();
    _sub = _room.changes.listen((_) => _onRoomChange());
    _start();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Без имени — «Игрок 2» на языке экрана: имена видят все.
    final l = L10n.of(context);
    _room.defaultName = l.playerN;
  }

  Future<void> _start() async {
    setState(() => _starting = true);
    String? url;
    try {
      url = await _c.start();
    } catch (_) {
      url = null;
    }
    if (!mounted) return;
    setState(() {
      _url = url;
      _starting = false;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _sub?.cancel();
    _actionFocus.dispose();
    _c.stop();
    super.dispose();
  }

  void _onRoomChange() {
    if (!mounted) return;
    setState(() {});
    final connected = _room.players.where((p) => p.connected).length;
    if (_room.phase == RoomPhase.question &&
        connected > 0 &&
        _room.allAnswered) {
      _reveal();
    }
    if (_hint && _room.players.isNotEmpty) setState(() => _hint = false);
  }

  void _begin() {
    if (_room.players.isEmpty) {
      setState(() => _hint = true);
      return;
    }
    _ask();
  }

  void _ask() {
    final l = L10n.of(context);
    final q = _questions[_room.round];
    _room.ask(
      PartyQuestion(
        options: [for (final o in q.options) l.t(o.text)],
        answer: q.answer,
      ),
    );
    _left = partySeconds;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() => _left -= 1);
      if (_left <= 0) _reveal();
    });
  }

  void _reveal() {
    if (_room.phase != RoomPhase.question) return;
    _timer?.cancel();
    _room.reveal();
    _focusAction();
  }

  void _next() {
    if (_room.round >= _questions.length) {
      _room.finish();
      _focusAction();
    } else {
      _ask();
    }
  }

  void _again() {
    _room.restart();
    setState(() => _questions = _pick());
    _focusAction();
  }

  void _focusAction() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _actionFocus.requestFocus();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final body = switch ((_starting, _url, _room.phase)) {
      (true, _, _) => _Message(text: l.connectStarting, busy: true),
      (false, null, _) => _Message(
        text: l.connectNoWifi,
        action: PrimaryButton(
          key: const Key('retry'),
          label: l.retry,
          icon: Icons.refresh_rounded,
          autofocus: true,
          onPressed: _start,
        ),
      ),
      (_, final url?, RoomPhase.lobby) => _lobby(l, url),
      (_, _, RoomPhase.question) => _question(l),
      (_, _, RoomPhase.reveal) => _revealView(l),
      (_, _, RoomPhase.over) => _over(l),
    };
    return PageFrame(
      title: 'vnxCONNECT · vnxLOGIC',
      maxWidth: 900,
      child: body,
    );
  }

  Widget _lobby(L10n l, String url) {
    final qr = Glass(
      key: const Key('qr'),
      child: Column(
        children: [
          QrView(data: url, size: 200),
          const SizedBox(height: 12),
          Text(
            url,
            key: const Key('url'),
            style: font(18, 800, color: Palette.accentLight),
          ),
          const SizedBox(height: 12),
          for (final s in [l.connectStep1, l.connectStep2, l.connectStep3])
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(s, style: font(14, 500, color: Palette.textDim)),
            ),
        ],
      ),
    );
    final players = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l.playersOf(_room.players.length, _room.maxPlayers),
          style: font(18, 800),
        ),
        const SizedBox(height: 10),
        if (_room.players.isEmpty)
          Text(l.noPlayersYet, style: font(15, 500, color: Palette.textDim))
        else
          _Chips(names: [for (final p in _room.players) (p.name, false)]),
        const SizedBox(height: 18),
        PrimaryButton(
          key: const Key('start-party'),
          label: l.startGame,
          icon: Icons.play_arrow_rounded,
          autofocus: true,
          focusNode: _actionFocus,
          onPressed: _begin,
        ),
        if (_hint) ...[
          const SizedBox(height: 8),
          Text(
            l.needPlayers,
            key: const Key('need-players'),
            textAlign: TextAlign.center,
            style: font(14, 600, color: Palette.amber),
          ),
        ],
      ],
    );
    return _TwoColumns(left: qr, right: players);
  }

  Widget _header(L10n l, {Widget? trailing}) => Row(
    children: [
      Expanded(
        child: Text(
          l.roundOf(_room.round, _questions.length),
          style: font(16, 800, color: Palette.textDim),
        ),
      ),
      ?trailing,
    ],
  );

  Widget _question(L10n l) {
    final answered = _room.answers.length;
    final total = _room.players.where((p) => p.connected).length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _header(
          l,
          trailing: Container(
            key: const Key('party-clock'),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: _left <= 5
                  ? Palette.error.withValues(alpha: 0.18)
                  : Palette.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: _left <= 5 ? Palette.error : Palette.stroke,
              ),
            ),
            child: Text('$_left', style: font(18, 800)),
          ),
        ),
        const SizedBox(height: 10),
        QuestionView(question: _q, onSelect: null, lettered: true),
        const SizedBox(height: 14),
        Text(
          l.answeredOf(answered, total),
          key: const Key('answered'),
          style: font(15, 700, color: Palette.textDim),
        ),
        const SizedBox(height: 8),
        _Chips(
          names: [
            for (final p in _room.players)
              (p.name, _room.answers.containsKey(p.id)),
          ],
        ),
      ],
    );
  }

  Widget _revealView(L10n l) {
    final r = _room.last!;
    final first = r.first;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _header(l),
        const SizedBox(height: 10),
        QuestionView(
          question: _q,
          onSelect: null,
          reveal: true,
          lettered: true,
        ),
        const SizedBox(height: 12),
        Glass(
          key: const Key('round-result'),
          highlight: first != null,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                first == null
                    ? l.nobodyCorrect
                    : l.firstCorrect(first.name, r.correct.first.$2),
                style: font(
                  20,
                  800,
                  color: first == null ? Palette.error : Palette.amber,
                ),
              ),
              const SizedBox(height: 10),
              _Scores(room: _room, points: r.points),
              const SizedBox(height: 12),
              Text(l.t(_q.explanation), style: font(15, 500)),
            ],
          ),
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          key: const Key('party-next'),
          label: _room.round >= _questions.length ? l.finalResults : l.next,
          icon: Icons.arrow_forward_rounded,
          focusNode: _actionFocus,
          onPressed: _next,
        ),
      ],
    );
  }

  Widget _over(L10n l) {
    final top = _room.standings.isEmpty ? null : _room.standings.first;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Glass(
          highlight: true,
          child: Column(
            children: [
              const Icon(
                Icons.emoji_events_rounded,
                color: Palette.amber,
                size: 48,
              ),
              const SizedBox(height: 8),
              Text(
                top == null ? l.finalResults : l.winner(top.name),
                key: const Key('winner'),
                textAlign: TextAlign.center,
                style: font(26, 800),
              ),
              const SizedBox(height: 14),
              _Scores(room: _room),
            ],
          ),
        ),
        const SizedBox(height: 18),
        PrimaryButton(
          key: const Key('party-again'),
          label: l.playAgain,
          icon: Icons.replay_rounded,
          focusNode: _actionFocus,
          onPressed: _again,
        ),
        const SizedBox(height: 10),
        GhostButton(
          key: const Key('party-leave'),
          label: l.leaveGame,
          onPressed: () => Navigator.of(context).maybePop(),
        ),
      ],
    );
  }
}

/// Таблица очков: место, имя, очки, за раунд — прибавка.
class _Scores extends StatelessWidget {
  const _Scores({required this.room, this.points});

  final PartyRoom room;
  final Map<int, int>? points;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    return Column(
      children: [
        for (final p in room.standings)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: Row(
              children: [
                SizedBox(
                  width: 28,
                  child: Text(
                    '${room.placeOf(p)}.',
                    style: font(16, 800, color: Palette.textDim),
                  ),
                ),
                Expanded(
                  child: Text(
                    p.name,
                    overflow: TextOverflow.ellipsis,
                    style: font(
                      17,
                      700,
                      color: p.connected ? Palette.text : Palette.textDim,
                    ),
                  ),
                ),
                if ((points?[p.id] ?? 0) > 0)
                  Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: Text(
                      l.pointsShort(points![p.id]!),
                      style: font(16, 800, color: Palette.mint),
                    ),
                  ),
                Text(
                  '${p.score}',
                  style: font(18, 800, color: Palette.accentLight),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Имена игроков плашками; отметка — уже ответил.
class _Chips extends StatelessWidget {
  const _Chips({required this.names});

  final List<(String, bool)> names;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      for (final (name, done) in names)
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: done
                ? Palette.mint.withValues(alpha: 0.16)
                : Palette.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: done ? Palette.mint : Palette.stroke),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (done) ...[
                const Icon(Icons.check_rounded, color: Palette.mint, size: 16),
                const SizedBox(width: 4),
              ],
              Text(name, style: font(15, 700)),
            ],
          ),
        ),
    ],
  );
}

/// На широком экране (ТВ) — две колонки, на узком — одна под другой.
class _TwoColumns extends StatelessWidget {
  const _TwoColumns({required this.left, required this.right});

  final Widget left;
  final Widget right;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      if (c.maxWidth >= 520) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: left),
            const SizedBox(width: 18),
            Expanded(child: right),
          ],
        );
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [left, const SizedBox(height: 18), right],
      );
    },
  );
}

class _Message extends StatelessWidget {
  const _Message({required this.text, this.busy = false, this.action});

  final String text;
  final bool busy;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Glass(
    child: Column(
      children: [
        if (busy) ...[
          const SizedBox(
            width: 32,
            height: 32,
            child: CircularProgressIndicator(strokeWidth: 3),
          ),
          const SizedBox(height: 14),
        ],
        Text(text, textAlign: TextAlign.center, style: font(17, 600)),
        if (action != null) ...[const SizedBox(height: 16), action!],
      ],
    ),
  );
}
