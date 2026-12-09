import '../../ports/console.dart';

/// 出力できない ConsolePort (リリースモードで利用)
class ImplDisabled implements ConsolePort {
  const ImplDisabled();

  @override
  void red(String message) {}

  @override
  void green(String message) {}

  @override
  void yellow(String message) {}
}
