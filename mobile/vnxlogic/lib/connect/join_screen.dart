import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vnx_connect/vnx_connect.dart';

import '../device.dart';
import '../l10n.dart';
import '../screens/page.dart';
import '../screens/textbook_screen.dart' show LinkCard;
import '../theme.dart';
import '../widgets/common.dart';
import 'party_screen.dart';

/// vnxAIRconnect на телефоне. Вопросы показывает телевизор, телефон — пульт,
/// поэтому здесь не второй QR-код, а камера: системная камера сама читает
/// код с экрана и открывает пульт в браузере. Запасной путь — адрес с
/// экрана вручную: приложение проверяет, что экран отвечает, и открывает
/// пульт в браузере.
class JoinScreen extends StatefulWidget {
  const JoinScreen({
    super.key,
    this.openCamera = Device.openCamera,
    this.openUrl = Device.openUrl,
    this.check = isScreen,
    this.localAddresses = ConnectHost.lanAddresses,
  });

  final Future<bool> Function() openCamera;
  final Future<bool> Function(String url) openUrl;

  /// Отвечает ли экран vnxAIRconnect по адресу (только домашняя сеть).
  final Future<bool> Function(String ip, int port) check;

  /// Свои адреса в домашней сети: по ним подставляем начало адреса.
  final Future<List<String>> Function() localAddresses;

  @override
  State<JoinScreen> createState() => _JoinScreenState();
}

enum _Status { idle, checking, bad, unreachable, opening, noBrowser }

/// Адрес последней игры, в которую входили с этого телефона.
const lastScreenKey = 'connect-last';

class _JoinScreenState extends State<JoinScreen> {
  final _address = TextEditingController();

  /// Прошлая игра: «192.168.31.213:55555». Вышли случайно — одна кнопка.
  String? _last;
  bool _noCamera = false;
  _Status _status = _Status.idle;
  String _target = '';

  @override
  void initState() {
    super.initState();
    _loadLast();
    _prefill();
  }

  Future<void> _loadLast() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final last = prefs.getString(lastScreenKey);
      if (!mounted || last == null || parseScreenAddress(last) == null) return;
      setState(() => _last = last);
    } catch (_) {}
  }

  Future<void> _rememberLast(String address) async {
    _last = address;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(lastScreenKey, address);
    } catch (_) {}
  }

  void _backToLast() {
    final last = _last;
    if (last == null) return;
    _address.text = last;
    _connect();
  }

  /// Телефон и экран в одной сети: начало адреса у них общее
  /// («192.168.31.»), остаётся дописать последнее число и порт.
  Future<void> _prefill() async {
    List<String> mine;
    try {
      mine = await widget.localAddresses();
    } catch (_) {
      return;
    }
    if (!mounted || mine.isEmpty || _address.text.isNotEmpty) return;
    final ip = mine.first;
    final prefix = ip.substring(0, ip.lastIndexOf('.') + 1);
    _address.value = TextEditingValue(
      text: prefix,
      selection: TextSelection.collapsed(offset: prefix.length),
    );
  }

  @override
  void dispose() {
    _address.dispose();
    super.dispose();
  }

  Future<void> _camera() async {
    final ok = await widget.openCamera();
    if (mounted) setState(() => _noCamera = !ok);
  }

  Future<void> _connect() async {
    final a = parseScreenAddress(_address.text);
    if (a == null) {
      setState(() => _status = _Status.bad);
      return;
    }
    setState(() {
      _status = _Status.checking;
      _target = '${a.ip}:${a.port}';
    });
    final ok = await widget.check(a.ip, a.port);
    if (!mounted) return;
    if (!ok) {
      setState(() => _status = _Status.unreachable);
      return;
    }
    final opened = await widget.openUrl('http://${a.ip}:${a.port}/');
    if (opened) await _rememberLast('${a.ip}:${a.port}');
    if (mounted) {
      setState(() => _status = opened ? _Status.opening : _Status.noBrowser);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final status = switch (_status) {
      _Status.idle => null,
      _Status.checking => (l.joinChecking, Palette.textDim),
      _Status.bad => (l.joinBadAddress, Palette.amber),
      _Status.unreachable => (l.joinUnreachable(_target), Palette.amber),
      _Status.opening => (l.joinOpening, Palette.mint),
      _Status.noBrowser => (l.joinNoBrowser('http://$_target'), Palette.amber),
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
              ],
            ),
          ),
          if (_last case final last?) ...[
            const SizedBox(height: 18),
            LinkCard(
              key: const Key('join-last'),
              title: l.joinLast,
              subtitle: l.lastAddress(last),
              highlight: true,
              autofocus: true,
              leading: const Icon(
                Icons.history_rounded,
                color: Palette.accentLight,
                size: 30,
              ),
              onTap: _backToLast,
            ),
          ],
          const SizedBox(height: 18),
          PrimaryButton(
            key: const Key('open-camera'),
            label: l.openCamera,
            icon: Icons.qr_code_scanner_rounded,
            autofocus: _last == null,
            onPressed: _camera,
          ),
          const SizedBox(height: 8),
          Text(
            l.scanHint,
            textAlign: TextAlign.center,
            style: font(14, 500, color: Palette.textDim),
          ),
          if (_noCamera) ...[
            const SizedBox(height: 6),
            Text(
              l.noCamera,
              key: const Key('no-camera'),
              textAlign: TextAlign.center,
              style: font(14, 600, color: Palette.amber),
            ),
          ],
          const SizedBox(height: 26),
          Text(l.typeAddress, style: font(15, 700)),
          const SizedBox(height: 8),
          TextField(
            key: const Key('address'),
            controller: _address,
            keyboardType: TextInputType.url,
            autocorrect: false,
            enableSuggestions: false,
            textInputAction: TextInputAction.go,
            onSubmitted: (_) => _connect(),
            style: font(20, 700),
            cursorColor: Palette.accentLight,
            decoration: InputDecoration(
              hintText: '192.168.31.213:55555',
              hintStyle: font(20, 600, color: Palette.textDim),
              filled: true,
              fillColor: Palette.surface,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: Palette.stroke),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: Palette.accent, width: 2),
              ),
            ),
          ),
          const SizedBox(height: 10),
          GhostButton(
            key: const Key('join-connect'),
            label: l.joinConnect,
            icon: Icons.link_rounded,
            onPressed: _status == _Status.checking ? null : _connect,
          ),
          if (status != null) ...[
            const SizedBox(height: 8),
            Text(
              status.$1,
              key: const Key('join-status'),
              textAlign: TextAlign.center,
              style: font(14, 600, color: status.$2),
            ),
          ],
          const SizedBox(height: 30),
          GhostButton(
            key: const Key('host-here'),
            label: l.hostHere,
            icon: Icons.qr_code_2_rounded,
            onPressed: () => Navigator.of(context).pushReplacement(
              MaterialPageRoute<void>(builder: (_) => const PartyScreen()),
            ),
          ),
        ],
      ),
    );
  }
}
