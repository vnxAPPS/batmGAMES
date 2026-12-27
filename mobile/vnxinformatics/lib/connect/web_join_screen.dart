import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../host/host.dart';
import '../l10n.dart';
import '../screens/page.dart';
import '../theme.dart';
import '../widgets/common.dart';

/// Адрес экрана vnxAIRconnect, как его набрали: «192.168.31.213:55555»,
/// «http://192.168.31.213:55555/» или без порта (тогда 55555). Только
/// домашняя сеть. Копия `parseScreenAddress` из пакета vnx_connect: сам
/// пакет в веб-сборку не попадает (в нём сервер на dart:io).
({String ip, int port})? parseWebScreenAddress(String text) {
  final m = RegExp(
    r'^(?:https?://)?(\d{1,3}(?:\.\d{1,3}){3})(?::(\d{1,5}))?/?$',
    caseSensitive: false,
  ).firstMatch(text.trim());
  if (m == null) return null;
  final p = m[1]!.split('.').map(int.parse).toList();
  if (p.any((n) => n > 255)) return null;
  final a = p[0], b = p[1];
  final private =
      a == 10 || (a == 192 && b == 168) || (a == 172 && b >= 16 && b <= 31);
  final port = m[2] == null ? 55555 : int.parse(m[2]!);
  if (!private || port < 1 || port > 65535) return null;
  return (ip: m[1]!, port: port);
}

/// vnxAIRconnect в веб-версии на batmGAMES. Сервер в браузере не запустить,
/// поэтому игру ведёт телевизор с приложением, а этот телефон — пульт.
/// Главное для iPhone, где приложения пока нет: камера iPhone сама читает
/// QR-код с телевизора и открывает пульт в Safari. Отсюда — тот же путь
/// через адрес с экрана: пульт откроется во внешнем браузере (в Telegram
/// ссылки на домашнюю сеть внутри мини-приложения не открываются).
class WebJoinScreen extends StatefulWidget {
  const WebJoinScreen({super.key, this.openLink});

  /// Как открыть пульт; по умолчанию — через площадку batmGAMES.
  final Future<bool> Function(String url)? openLink;

  @override
  State<WebJoinScreen> createState() => _WebJoinScreenState();
}

enum _Status { idle, bad, opening, failed }

/// Адрес последней игры, в которую входили из этого браузера.
const webLastScreenKey = 'connect-last';

class _WebJoinScreenState extends State<WebJoinScreen> {
  final _address = TextEditingController(text: '192.168.');
  _Status _status = _Status.idle;
  String _url = '';

  /// Прошлая игра: вышли случайно — одна кнопка.
  String? _last;

  @override
  void initState() {
    super.initState();
    _loadLast();
  }

  Future<void> _loadLast() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final last = prefs.getString(webLastScreenKey);
      if (!mounted || last == null || parseWebScreenAddress(last) == null) {
        return;
      }
      setState(() {
        _last = last;
        _address.text = last;
      });
    } catch (_) {}
  }

  @override
  void dispose() {
    _address.dispose();
    super.dispose();
  }

  Future<void> _connect() async {
    final a = parseWebScreenAddress(_address.text);
    if (a == null) {
      setState(() => _status = _Status.bad);
      return;
    }
    _url = 'http://${a.ip}:${a.port}/';
    final open = widget.openLink ?? Host.instance.openLink;
    final ok = await open(_url);
    if (ok) {
      _last = '${a.ip}:${a.port}';
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(webLastScreenKey, _last!);
      } catch (_) {}
    }
    if (!mounted) return;
    setState(() => _status = ok ? _Status.opening : _Status.failed);
  }

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final status = switch (_status) {
      _Status.idle => null,
      _Status.bad => (l.joinBadAddress, Palette.amber),
      _Status.opening => (l.webJoinOpening, Palette.mint),
      _Status.failed => (l.joinNoBrowser(_url), Palette.amber),
    };
    return PageFrame(
      title: 'vnxAIRconnect',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Glass(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.smartphone_rounded,
                      color: Palette.accentLight,
                      size: 28,
                    ),
                    const SizedBox(width: 10),
                    Expanded(child: Text(l.joinTitle, style: font(20, 800))),
                  ],
                ),
                const SizedBox(height: 10),
                Text(l.joinIntro, style: font(15, 500)),
                const SizedBox(height: 10),
                Text(
                  l.webJoinCamera,
                  key: const Key('web-join-camera'),
                  style: font(15, 700, color: Palette.accentLight),
                ),
              ],
            ),
          ),
          if (_last case final last?) ...[
            const SizedBox(height: 18),
            LinkCard(
              key: const Key('web-join-last'),
              title: l.joinLast,
              subtitle: l.lastAddress(last),
              highlight: true,
              autofocus: true,
              leading: const Icon(
                Icons.history_rounded,
                color: Palette.accentLight,
                size: 30,
              ),
              onTap: () {
                _address.text = last;
                _connect();
              },
            ),
          ],
          const SizedBox(height: 18),
          Text(l.typeAddress, style: font(15, 700, color: Palette.textDim)),
          const SizedBox(height: 8),
          TextField(
            key: const Key('web-join-address'),
            controller: _address,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            style: font(20, 700),
            decoration: InputDecoration(
              hintText: '192.168.31.213:55555',
              filled: true,
              fillColor: Palette.surface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            onSubmitted: (_) => _connect(),
          ),
          const SizedBox(height: 12),
          PrimaryButton(
            key: const Key('web-join-connect'),
            label: l.joinConnect,
            icon: Icons.open_in_new_rounded,
            onPressed: _connect,
          ),
          if (status != null) ...[
            const SizedBox(height: 12),
            Text(
              status.$1,
              key: const Key('web-join-status'),
              style: font(15, 600, color: status.$2),
            ),
          ],
          const SizedBox(height: 14),
          Text(l.webJoinWifi, style: font(14, 500, color: Palette.textDim)),
        ],
      ),
    );
  }
}
