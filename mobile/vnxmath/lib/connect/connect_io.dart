import 'package:flutter/widgets.dart';

import 'join_screen.dart';
import 'party_screen.dart';

const bool connectAvailable = true;

/// Телевизор: вопросы и QR-код для телефонов.
Widget buildPartyScreen() => const PartyScreen();

/// Телефон: присоединиться к игре на телевизоре.
Widget buildJoinScreen() => const JoinScreen();
