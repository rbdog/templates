import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'di.dart';
import 'ui/containers/app.dart';

void main() {
  runApp(
    // riverpod で状態管理
    ProviderScope(overrides: overrides, child: const App()),
  );
}
