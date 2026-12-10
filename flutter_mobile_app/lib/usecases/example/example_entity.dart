import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/example/index.dart';

class ExampleEntityNotifier extends Notifier<ExampleEntity> {
  @override
  ExampleEntity build() {
    return ExampleEntity(exampleField: '初期状態');
  }
}
