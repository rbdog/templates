import 'package:flutter/foundation.dart';

import '../../ports/console.dart';
import 'colored_string.dart';

/// 端末のコンソール
class PlatformConsoleAdapter implements ConsolePort {
  const PlatformConsoleAdapter();

  @override
  void red(String message) {
    debugPrint(ColoredString.red(message));
  }

  @override
  void green(String message) {
    debugPrint(ColoredString.green(message));
  }

  @override
  void yellow(String message) {
    debugPrint(ColoredString.yellow(message));
  }
}
