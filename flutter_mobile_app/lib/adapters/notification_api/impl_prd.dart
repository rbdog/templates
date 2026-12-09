import '../../domain/app_notification/index.dart';
import '../../ports/app_notification.dart';

/// prd
class ImplPrd implements AppNotificationPort {
  @override
  Future<List<AppNotification>> getNotifications() async {
    return [];
  }
}
