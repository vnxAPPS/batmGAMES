import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'controller_page.dart';
import 'lan_check.dart';
import 'room.dart';

/// Сервер vnxAIRconnect на телевизоре. Отдаёт телефонам страницу-пульт и
/// держит с ними WebSocket. Работает только пока открыт экран игры, слушает
/// домашнюю сеть и никуда не подключается сам — кроме самопроверки по
/// собственному адресу ([lanCheck]).
class ConnectHost {
  ConnectHost({PartyRoom? room}) : room = room ?? PartyRoom();

  final PartyRoom room;
  HttpServer? _server;
  final Map<WebSocket, PartyPlayer?> _sockets = {};
  final Map<WebSocket, String?> _addresses = {};

  /// Как часто проверяем, что телефон ещё здесь.
  static const pingInterval = Duration(seconds: 10);

  /// Код закрытия для окна, которое сменило другое окно того же игрока:
  /// такое окно само не переподключается, а предлагает «Играть здесь».
  static const replacedCode = 4001;
  StreamSubscription<void>? _sub;

  /// Метка этого запуска: по ней самопроверка узнаёт свой сервер, а не
  /// другую программу приставки на том же порту.
  final String _nonce = List.generate(
    12,
    (_) => Random.secure().nextInt(16).toRadixString(16),
  ).join();

  /// Обращения телефонов к экрану (страница и WebSocket). Если телефон
  /// пишет «не удаётся открыть», а счётчик стоит, — запрос до экрана не
  /// дошёл: VPN или прокси на телефоне, другая сеть, изоляция клиентов.
  int requests = 0;
  final _activity = StreamController<void>.broadcast();
  Stream<void> get activity => _activity.stream;

  /// Порты, которые пробуем по очереди: пять одинаковых цифр — адрес легко
  /// набрать руками. 0 — любой свободный, если все пять заняты.
  static const ports = [55555, 44444, 33333, 22222, 11111, 0];

  /// Самое длинное сообщение с телефона, которое мы читаем.
  static const maxMessage = 512;

  int get port => _server?.port ?? 0;
  bool get running => _server != null;

  /// Запустить сервер. Порт 0 — любой свободный (для тестов); иначе
  /// пробуем [port] и девять следующих ([single] — только его).
  Future<int> start({
    int port = 55555,
    bool loopbackOnly = false,
    bool single = false,
  }) async {
    final address = loopbackOnly
        ? InternetAddress.loopbackIPv4
        : InternetAddress.anyIPv4;
    final tries = port == 0 || single
        ? [port]
        : [for (var p = port; p < port + 10; p++) p];
    SocketException? error;
    for (final p in tries) {
      try {
        _server = await HttpServer.bind(address, p);
        break;
      } on SocketException catch (e) {
        error = e;
      }
    }
    final server = _server;
    if (server == null) throw error!;
    _sub ??= room.changes.listen((_) => _broadcast());
    server.listen(_handle, onError: (_) {});
    return server.port;
  }

  /// Запустить так, чтобы телефоны точно попали в vnxAIRconnect по [ip]: на
  /// каждом порту сервер проверяет себя по этому адресу. Если порт уже
  /// слушает другая программа приставки, берём следующий. `null` — по
  /// этому адресу до себя не достучаться.
  Future<int?> startOn(
    String ip, {
    List<int> ports = ports,
    bool loopbackOnly = false,
  }) async {
    for (final p in ports) {
      try {
        await start(port: p, loopbackOnly: loopbackOnly, single: true);
      } on SocketException {
        continue;
      }
      final reply = await lanCheck(ip, port);
      if (reply != null && reply.contains('vnxc-ok $_nonce')) return port;
      await _closeServer();
      // Совсем не достучались — дело не в порту, другие пробовать незачем.
      if (reply == null) return null;
    }
    return null;
  }

  /// Самопроверка: подключиться к своему же адресу в домашней сети и
  /// убедиться, что отвечает vnxAIRconnect этого запуска.
  Future<bool> reachable(String ip) async =>
      (await lanCheck(ip, port))?.contains('vnxc-ok $_nonce') ?? false;

  Future<void> _closeServer() async {
    await _server?.close(force: true);
    _server = null;
  }

  Future<void> stop() async {
    await _sub?.cancel();
    _sub = null;
    for (final ws in _sockets.keys.toList()) {
      await ws.close(WebSocketStatus.goingAway);
    }
    _sockets.clear();
    _addresses.clear();
    await _server?.close(force: true);
    _server = null;
  }

  /// Адреса телевизора в домашней сети (192.168…, 10…, 172.16–31…),
  /// Wi-Fi и проводная сеть первыми. Их показываем в QR-коде.
  static Future<List<String>> lanAddresses() async {
    final interfaces = await NetworkInterface.list(
      type: InternetAddressType.IPv4,
    );
    int rank(NetworkInterface i) {
      final n = i.name.toLowerCase();
      if (n.startsWith('wlan') || n.startsWith('wl') || n.startsWith('en')) {
        return 0;
      }
      if (n.startsWith('eth')) return 1;
      return 2;
    }

    interfaces.sort((a, b) => rank(a).compareTo(rank(b)));
    return [
      for (final i in interfaces)
        for (final a in i.addresses)
          if (isPrivate(a.address)) a.address,
    ];
  }

  static bool isPrivate(String ip) => isPrivateIPv4(ip);

  Future<void> _handle(HttpRequest req) async {
    try {
      if (req.uri.path == '/vnxc-check') {
        req.response
          ..headers.contentType = ContentType.text
          ..write('vnxc-ok $_nonce');
        await req.response.close();
        return;
      }
      requests += 1;
      if (!_activity.isClosed) _activity.add(null);
      if (req.uri.path == '/ws' && WebSocketTransformer.isUpgradeRequest(req)) {
        final ws = await WebSocketTransformer.upgrade(req);
        // Телефон, который пропал без «до свидания» (выключил Wi-Fi, сел),
        // не отвечает на ping — соединение закрывается само, а не висит
        // «на связи» до конца игры.
        ws.pingInterval = pingInterval;
        _sockets[ws] = null;
        _addresses[ws] = req.connectionInfo?.remoteAddress.address;
        ws.listen(
          (data) => _onMessage(ws, data),
          onDone: () => _onClose(ws),
          onError: (_) => _onClose(ws),
          cancelOnError: true,
        );
        return;
      }
      final res = req.response;
      if (req.method != 'GET' || req.uri.path != '/') {
        res.statusCode = HttpStatus.notFound;
        await res.close();
        return;
      }
      res.headers
        ..contentType = ContentType.html
        ..set(HttpHeaders.cacheControlHeader, 'no-store');
      res.write(controllerPage);
      await res.close();
    } catch (_) {
      // Оборванный запрос телефона не должен ронять игру.
    }
  }

  void _onMessage(WebSocket ws, Object? data) {
    if (data is! String || data.length > maxMessage) return;
    final Object? decoded;
    try {
      decoded = jsonDecode(data);
    } on FormatException {
      return;
    }
    if (decoded is! Map) return;
    final me = _sockets[ws];
    switch (decoded['t']) {
      case 'join' when me == null:
        final name = decoded['name'];
        final token = decoded['token'];
        final p = room.join(
          name is String ? name : '',
          token: token is String && token.length <= 64 ? token : null,
          address: _addresses[ws],
        );
        if (p == null) {
          _send(ws, {
            't': 'refused',
            'why': (room.refusal ?? JoinRefusal.full).name,
          });
          return;
        }
        // Одно окно на игрока: старое соединение того же игрока закрываем,
        // и оно не переподключается само (иначе два окна выбивали бы друг
        // друга по кругу).
        for (final e in _sockets.entries.toList()) {
          if (e.value == p && e.key != ws) {
            _sockets[e.key] = null;
            e.key.close(replacedCode, 'replaced');
          }
        }
        _sockets[ws] = p;
        _send(ws, {'t': 'welcome', 'token': p.token, 'name': p.name});
        _send(ws, _stateFor(p));
      case 'next' when me != null:
        room.requestNext(me);
      case 'answer' when me != null:
        final round = decoded['round'];
        final option = decoded['option'];
        if (round is int && option is int) {
          room.answer(me, round: round, option: option);
        }
    }
  }

  void _onClose(WebSocket ws) {
    _addresses.remove(ws);
    final p = _sockets.remove(ws);
    if (p != null && !_sockets.containsValue(p)) room.leave(p);
  }

  void _broadcast() {
    for (final e in _sockets.entries) {
      final p = e.value;
      if (p != null) _send(e.key, _stateFor(p));
    }
  }

  void _send(WebSocket ws, Map<String, Object?> m) {
    if (ws.readyState == WebSocket.open) ws.add(jsonEncode(m));
  }

  /// Всё, что нужно телефону, одним сообщением: после обрыва связи он
  /// просто получает текущее состояние.
  Map<String, Object?> _stateFor(PartyPlayer p) {
    final q = room.question;
    final last = room.last;
    final a = room.answers[p.id];
    return {
      't': 'state',
      'phase': room.phase.name,
      'name': p.name,
      'score': p.score,
      'place': room.placeOf(p),
      'players': [for (final o in room.players) o.name],
      'host': room.host == p,
      'hostName': room.host?.name,
      'nextIn': ?room.nextIn,
      'round': room.round,
      if (q != null && room.phase != RoomPhase.lobby) 'options': q.options,
      if (q != null && q.numeric && room.phase != RoomPhase.lobby)
        'numeric': true,
      if (q?.text case final text? when room.phase != RoomPhase.lobby)
        'text': _clip(text),
      if (q != null && room.phase != RoomPhase.lobby)
        if (_translations(q) case final i18n when i18n.isNotEmpty) 'i18n': i18n,
      if (room.hint case final hint? when room.phase == RoomPhase.question)
        'hint': hint,
      if (room.phase == RoomPhase.question && room.hints.isNotEmpty)
        'hints': {
          for (final e in room.hints.entries)
            if (_isLang(e.key)) e.key: _clip(e.value),
        },
      'answered': a?.option,
      if (room.phase == RoomPhase.reveal && last != null) ...{
        'right': last.right,
        'points': last.points[p.id] ?? 0,
        'first': last.first?.name,
      },
      if (room.phase == RoomPhase.over && room.players.isNotEmpty) ...{
        'winner': room.standings.first.name,
        // Итоговая таблица на каждом телефоне: место, имя, очки; равные
        // очки — одно место.
        'standings': [
          for (final o in room.standings)
            {
              'name': o.name,
              'score': o.score,
              'place': room.placeOf(o),
              if (o == p) 'me': true,
            },
        ],
      },
    };
  }

  static String _clip(String text) => text.length > PartyQuestion.maxText
      ? '${text.substring(0, PartyQuestion.maxText)}…'
      : text;

  static bool _isLang(String code) => RegExp(r'^[a-z]{2}$').hasMatch(code);

  /// Вопрос на каждом языке для телефона. Язык, где вариантов не столько
  /// же, сколько у вопроса, не уходит: телефон покажет язык экрана.
  static Map<String, Object?> _translations(PartyQuestion q) => {
    for (final e in q.translations.entries)
      if (_isLang(e.key) && e.value.options.length == q.options.length)
        e.key: {
          if (e.value.text case final text?) 'text': _clip(text),
          'options': e.value.options,
        },
  };
}
