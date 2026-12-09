import '../domain/debug/index.dart';
import '../domain/support/index.dart';
import '../ports/app_status.dart';
import '../ports/logger.dart';

/// 10 分後からメンテナンスが始まるアプリの提供状況
class FakeAppStatus implements AppStatusPort {
  const FakeAppStatus({required this.logger});

  final Logger logger;

  @override
  Future<AppVerConfig> getAppVerConfig() async {
    logger.info('最新のアプリバージョンを取得開始します');
    await Future.delayed(const Duration(seconds: 1));
    logger.info('最新のアプリバージョンを取得完了しました');

    return const AppVerConfig(
      latest: Semver(1, 0, 0),
      yellowLine: Semver(0, 1, 0),
      redLine: Semver(0, 0, 1),
    );
  }

  @override
  Future<AppMaintConfig> getAppMaintConfig() async {
    await Future.delayed(const Duration(seconds: 1));

    final now = DateTime.now();
    final plan = AppMaintPlan(
      startAt: now.add(const Duration(minutes: 10)),
      endAt: now.add(const Duration(hours: 3)),
    );
    return AppMaintConfigWithPlan(plan: plan);
  }
}
