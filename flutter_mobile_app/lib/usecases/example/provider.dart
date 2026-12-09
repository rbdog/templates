import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/example/index.dart';
import 'example.dart';

final exampleProvider = NotifierProvider.autoDispose<ExampleNotifier, Example>(
  () {
    return ExampleNotifier();
  },
);
