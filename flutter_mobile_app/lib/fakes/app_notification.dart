import '../domain/app_notification/index.dart';
import '../ports/app_notification.dart';

/// お知らせのないお知らせ
class FakeAppNotification implements AppNotificationPort {
  const FakeAppNotification();

  @override
  Future<List<AppNotification>> getNotifications() async {
    return [];
  }
}
