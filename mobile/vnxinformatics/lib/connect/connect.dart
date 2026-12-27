// Экран игры vnxAIRconnect есть там, где есть dart:io: Android, Android TV, iOS.
// В веб-сборке (batmGAMES) — только вход пультом в игру на телевизоре.
export 'connect_stub.dart' if (dart.library.io) 'connect_io.dart';
