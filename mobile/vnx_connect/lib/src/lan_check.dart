import 'dart:convert';
import 'dart:io';

/// Адрес из домашней сети: 192.168…, 10…, 172.16–31…
bool isPrivateIPv4(String ip) {
  final p = ip.split('.').map(int.tryParse).toList();
  if (p.length != 4 || p.any((n) => n == null || n < 0 || n > 255)) {
    return false;
  }
  final a = p[0]!, b = p[1]!;
  return a == 10 || (a == 192 && b == 168) || (a == 172 && b >= 16 && b <= 31);
}

/// Порт экрана, если в адресе его нет.
const defaultScreenPort = 55555;

/// Адрес экрана vnxAIRconnect, как его набрали на телефоне: «192.168.31.213:55555»,
/// «http://192.168.31.213:55555/» или без порта. `null` — это не адрес
/// в домашней сети.
({String ip, int port})? parseScreenAddress(String text) {
  final m = RegExp(
    r'^(?:https?://)?(\d{1,3}(?:\.\d{1,3}){3})(?::(\d{1,5}))?/?$',
    caseSensitive: false,
  ).firstMatch(text.trim());
  if (m == null) return null;
  final ip = m[1]!;
  final port = m[2] == null ? defaultScreenPort : int.parse(m[2]!);
  if (!isPrivateIPv4(ip) || port < 1 || port > 65535) return null;
  return (ip: ip, port: port);
}

/// Спросить экран vnxAIRconnect по адресу в домашней сети, кто отвечает на
/// [port]. Это единственное исходящее подключение пакета, и оно только
/// внутри дома: адрес обязан быть частным (192.168…, 10…, 172.16–31…) или
/// своим (127.0.0.1) — в интернет так не выйти. Возвращает ответ экрана или
/// `null`, если не достучались.
Future<String?> lanCheck(String ip, int port) async {
  if (!_allowed(ip)) return null;
  Socket? socket;
  try {
    // Сырой сокет, а не HttpClient: один короткий запрос, без правил
    // http-клиентов платформы.
    socket = await Socket.connect(
      ip,
      port,
      timeout: const Duration(seconds: 2),
    );
    socket.write('GET /vnxc-check HTTP/1.0\r\nHost: $ip\r\n\r\n');
    await socket.flush();
    return await utf8.decoder
        .bind(socket)
        .join()
        .timeout(const Duration(seconds: 3));
  } catch (_) {
    return null;
  } finally {
    socket?.destroy();
  }
}

bool _allowed(String ip) => ip == '127.0.0.1' || isPrivateIPv4(ip);

/// Отвечает ли по этому адресу экран vnxAIRconnect (любой запуск).
Future<bool> isScreen(String ip, int port) async =>
    (await lanCheck(ip, port))?.contains('vnxc-ok') ?? false;
