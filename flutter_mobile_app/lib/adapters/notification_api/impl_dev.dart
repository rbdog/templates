// Dart imports:
import 'dart:async';

import '../../domain/app_notification/index.dart';
import '../../ports/app_notification.dart';

/// dev
class ImplDev implements AppNotificationPort {
  @override
  Future<List<AppNotification>> getNotifications() async {
    return [];
  }
}
