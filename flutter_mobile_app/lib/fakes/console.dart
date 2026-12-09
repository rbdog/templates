import '../ports/console.dart';

/// 何も出力しないコンソール (リリースモードで利用)
class FakeConsole implements ConsolePort {
  const FakeConsole();

  @override
  void red(String message) {}

  @override
  void green(String message) {}

  @override
  void yellow(String message) {}
}
