import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/support/index.dart';
import '../ports.dart';

class AppUpdatePolicyNotifier extends AsyncNotifier<AppUpdateRule> {
  @override
  Future<AppUpdateRule> build() async {
    return _getPolicy();
  }

  /// 最新バージョン情報を取得
  Future<AppUpdateRule> _getPolicy() async {
    /// 利用可能なアプリバージョンを取得
    final appStatus = ref.read(appStatusPortProvider);
    final requirement = await appStatus.getAppVerRequirement();

    /// このアプリのバージョンを取得
    final appInfo = ref.read(appInfoPortProvider);
    final appVer = await appInfo.getVer();

    /// 2つの情報を比較
    const validator = AppUpdateRuleCreator();
    final policy = validator.create(requirement: requirement, appVer: appVer);
    return policy;
  }
}
