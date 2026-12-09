import '../../domain/app_notification/index.dart';
import '../../ports/app_notification.dart';

/// サーバーのお知らせ
class ServerAppNotificationAdapter implements AppNotificationPort {
  const ServerAppNotificationAdapter();

  @override
  Future<List<AppNotification>> getNotifications() async {
    return [];
  }
}
