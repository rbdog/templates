import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/example/index.dart';
import 'example_entity.dart';

final exampleEntityProvider =
    NotifierProvider.autoDispose<ExampleEntityNotifier, ExampleEntity>(() {
      return ExampleEntityNotifier();
    });
