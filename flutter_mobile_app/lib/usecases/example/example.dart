import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/example/index.dart';

class ExampleNotifier extends Notifier<Example> {
  @override
  Example build() {
    return Example(exampleField: '初期状態');
  }
}
