import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'controller_page.dart';
import 'room.dart';

/// Сервер vnxCONNECT на телевизоре. Отдаёт телефонам страницу-пульт и
/// держит с ними WebSocket. Работает только пока открыт экран игры, слушает
/// домашнюю сеть и никуда не подключается сам.
class ConnectHost {
  ConnectHost({PartyRoom? room}) : room = room ?? PartyRoom();

  final PartyRoom room;
  HttpServer? _server;
  final Map<WebSocket, PartyPlayer?> _sockets = {};
  StreamSubscription<void>? _sub;

  /// Самое длинное сообщение с телефона, которое мы читаем.
  static const maxMessage = 512;

  int get port => _server?.port ?? 0;
  bool get running => _server != null;

  /// Запустить сервер. Порт 0 — любой свободный (для тестов); иначе
  /// пробуем [port] и девять следующих.
  Future<int> start({int port = 8090, bool loopbackOnly = false}) async {
    final address = loopbackOnly
        ? InternetAddress.loopbackIPv4
        : InternetAddress.anyIPv4;
    final tries = port == 0 ? [0] : [for (var p = port; p < port + 10; p++) p];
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
    _sub = room.changes.listen((_) => _broadcast());
    server.listen(_handle, onError: (_) {});
    return server.port;
  }

  Future<void> stop() async {
    await _sub?.cancel();
    _sub = null;
    for (final ws in _sockets.keys.toList()) {
      await ws.close(WebSocketStatus.goingAway);
    }
    _sockets.clear();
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

  static bool isPrivate(String ip) {
    final p = ip.split('.').map(int.tryParse).toList();
    if (p.length != 4 || p.contains(null)) return false;
    final a = p[0]!, b = p[1]!;
    return a == 10 ||
        (a == 192 && b == 168) ||
        (a == 172 && b >= 16 && b <= 31);
  }

  Future<void> _handle(HttpRequest req) async {
    try {
      if (req.uri.path == '/ws' && WebSocketTransformer.isUpgradeRequest(req)) {
        final ws = await WebSocketTransformer.upgrade(req);
        _sockets[ws] = null;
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
          token: token is String ? token : null,
        );
        if (p == null) {
          _send(ws, {
            't': 'refused',
            'why': room.phase == RoomPhase.lobby ? 'full' : 'started',
          });
          return;
        }
        // Один телефон на игрока: старое соединение с тем же секретом
        // закрываем.
        for (final e in _sockets.entries.toList()) {
          if (e.value == p && e.key != ws) {
            _sockets[e.key] = null;
            e.key.close(WebSocketStatus.policyViolation);
          }
        }
        _sockets[ws] = p;
        _send(ws, {'t': 'welcome', 'token': p.token, 'name': p.name});
        _send(ws, _stateFor(p));
      case 'answer' when me != null:
        final round = decoded['round'];
        final option = decoded['option'];
        if (round is int && option is int) {
          room.answer(me, round: round, option: option);
        }
    }
  }

  void _onClose(WebSocket ws) {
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
      'round': room.round,
      if (q != null && room.phase != RoomPhase.lobby) 'options': q.options,
      'answered': a?.option,
      if (room.phase == RoomPhase.reveal && last != null) ...{
        'right': last.right,
        'points': last.points[p.id] ?? 0,
        'first': last.first?.name,
      },
      if (room.phase == RoomPhase.over && room.players.isNotEmpty)
        'winner': room.standings.first.name,
    };
  }
}
