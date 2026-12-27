// vnxAIRconnect есть там, где есть dart:io: Android, Android TV, iOS. В веб-сборке
// (batmGAMES) сервер в браузере не запустить — там пункт скрыт.
export 'connect_stub.dart' if (dart.library.io) 'connect_io.dart';
