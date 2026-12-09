import '../domain/marketing/index.dart';
import '../ports/analytics.dart';
import '../ports/logger.dart';

/// 送ったことをログに出すだけのアナリティクス
class FakeAnalytics implements AnalyticsPort {
  const FakeAnalytics({required this.logger});

  final Logger logger;

  @override
  Future<void> sendEvent(AnalyticsEvent event) async {
    logger.info('アナリティクスにイベントを送信します');
    await Future.delayed(const Duration(seconds: 1));
    logger.info('アナリティクスにイベントを送信しました');
  }
}
