import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/app_notification/index.dart';
import '../../../domain/debug/index.dart';
import '../../../usecases/app_notification/provider.dart';
import '../../../usecases/debug/provider.dart';
import '../../presentationals/views/error_unknown_view.dart';
import '../../presentationals/views/splash_view.dart';

/// 通知を管理している Observer
class NotifiedObserver extends ConsumerWidget {
  const NotifiedObserver({super.key, required this.builder});

  final Widget Function(List<AppNotification> notifications) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncNotificationList = ref.watch(appNotificationListProvider);
    ref.listen(appNotificationListProvider, (_, _) {
      final logger = ref.read(loggerProvider(Layer.ui));
      logger.info('通知リストが変更されました');
    });

    switch (asyncNotificationList) {
      case AsyncData(:final value):
        return builder(value);
      case AsyncError(:final error, :final stackTrace):
        return ErrorUnknownView(error: error, stackTrace: stackTrace);
      default:
        return const SplashView(isLoading: true);
    }
  }
}
