import 'package:riverpod/riverpod.dart';

import '../../domain/example/index.dart';

class ExampleEntityNotifier extends Notifier<ExampleEntity> {
  @override
  ExampleEntity build() {
    return ExampleEntity(exampleField: '初期状態');
  }
}
