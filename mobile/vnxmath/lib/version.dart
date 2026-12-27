/// Версия и номер сборки. Их передаёт сборка CI (`--dart-define`), и по ним
/// в «О приложении» видно, что именно установлено на телефоне или
/// приставке. В локальной сборке и в тестах они пустые.
const appVersion = String.fromEnvironment('VNX_VERSION');
const appBuild = String.fromEnvironment('VNX_BUILD');
