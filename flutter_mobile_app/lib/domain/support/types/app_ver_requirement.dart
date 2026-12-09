import '../../debug/types/semver.dart';

/// アプリバージョンの要件
class AppVerRequirement {
  const AppVerRequirement({
    required this.latest,
    required this.yellowLine,
    required this.redLine,
  });

  /// 最新
  final Semver latest;

  /// 推奨される最低バージョン
  final Semver yellowLine;

  /// サポートされる最低バージョン
  final Semver redLine;
}
