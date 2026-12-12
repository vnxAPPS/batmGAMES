import 'package:flutter/widgets.dart';

import 'web_join_screen.dart';

/// В веб-сборке (batmGAMES) сервер в браузере не запустить: экран игры
/// компанией есть только в приложении. Зато телефон в браузере — iPhone в
/// том числе — может стать пультом игры на телевизоре.
const bool connectAvailable = false;

Widget buildPartyScreen() => const SizedBox.shrink();

Widget buildJoinScreen() => const WebJoinScreen();
