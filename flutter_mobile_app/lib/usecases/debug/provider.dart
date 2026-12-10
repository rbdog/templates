import '../../ports/logger.dart';

import 'package:riverpod/riverpod.dart';

import '../../domain/debug/index.dart';
import '../ports.dart';
import 'debug_event.dart';

final debugEventProvider =
    NotifierProvider.autoDispose<DebugEventNotifier, void>(() {
      return DebugEventNotifier();
    });

/// ログの絞り込み。起動時に di.dart が渡す
final logFilterProvider = Provider<LogFilter>(
  (ref) => throw UnimplementedError(),
);

final loggerProvider = Provider.family.autoDispose<Logger, Layer>((ref, layer) {
  final filter = ref.watch(logFilterProvider);
  final console = ref.watch(consolePortProvider);

  return Logger(filter: filter, console: console, layer: layer);
});
