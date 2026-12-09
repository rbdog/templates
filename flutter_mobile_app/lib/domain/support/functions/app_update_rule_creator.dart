import '../../debug/functions/semver_validator.dart';
import '../../debug/types/semver.dart';
import '../types/app_update_rule.dart';
import '../types/app_ver_requirement.dart';

/// アプリのアップデートを判定するクラス
class AppUpdateRuleCreator {
  const AppUpdateRuleCreator();

  AppUpdateRule create({
    required AppVerRequirement requirement,
    required Semver appVer,
  }) {
    /// 強制アップデートするべきか
    if (appVer < requirement.redLine) {
      // 強制アップデートが必要
      return AppUpdateRule.force;
    }

    if (appVer < requirement.yellowLine) {
      // アップデートをおすすめ
      return AppUpdateRule.recommend;
    }

    /// 対応不要
    return AppUpdateRule.none;
  }
}
