import '../ports/logger.dart';
import '../ports/startup.dart';

/// 少し待つだけの起動の準備
class FakeStartup implements StartupPort {
  const FakeStartup({required this.logger});

  final Logger logger;

  @override
  Future<void> init() async {
    logger.info('外部サービスの準備を開始します');
    await Future.delayed(const Duration(seconds: 1));
    logger.info('外部サービスの準備が完了しました');
  }
}
