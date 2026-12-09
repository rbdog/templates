import '../domain/marketing/index.dart';

/// アナリティクス
abstract interface class AnalyticsPort {
  /// イベントを送信
  Future<void> sendEvent(AnalyticsEvent event);
}
