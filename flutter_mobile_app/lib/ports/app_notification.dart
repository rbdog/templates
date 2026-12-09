import '../domain/app_notification/index.dart';

/// アプリからのお知らせ
abstract interface class AppNotificationPort {
  /// お知らせの一覧を取得
  Future<List<AppNotification>> getNotifications();
}
