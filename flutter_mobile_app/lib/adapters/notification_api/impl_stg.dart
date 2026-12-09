import '../../domain/app_notification/index.dart';
import '../../ports/app_notification.dart';

/// stg
class ImplStg implements AppNotificationPort {
  @override
  Future<List<AppNotification>> getNotifications() async {
    return [];
  }
}
