import '../../domain/debug/index.dart';
import '../../domain/support/index.dart';

/// Remote Config のアプリバージョン
class AppVerData {
  const AppVerData({
    required this.latest,
    required this.yellowLine,
    required this.redLine,
  });

  factory AppVerData.fromJson(Map<String, dynamic> json) {
    return AppVerData(
      latest: json['latest'] as String,
      yellowLine: json['yellow_line'] as String,
      redLine: json['red_line'] as String,
    );
  }

  /// 最新
  final String latest;

  /// 推奨される最低バージョン
  final String yellowLine;

  /// サポートされる最低バージョン
  final String redLine;

  AppVerRequirement toAppVerRequirement() {
    final converter = SemverConverter();
    return AppVerRequirement(
      latest: converter.fromString(latest),
      yellowLine: converter.fromString(yellowLine),
      redLine: converter.fromString(redLine),
    );
  }
}

/// Remote Config のメンテナンス
class AppMaintData {
  const AppMaintData({required this.plan});

  factory AppMaintData.fromJson(Map<String, dynamic> json) {
    final plan = json['plan'] as Map<String, dynamic>?;
    return AppMaintData(
      plan: plan == null ? null : AppMaintPlanData.fromJson(plan),
    );
  }

  /// 予定
  final AppMaintPlanData? plan;

  AppMaintSchedule toAppMaintSchedule() {
    final plan = this.plan;
    if (plan == null) {
      return AppMaintScheduleNoPlan();
    }
    return AppMaintScheduleWithPlan(
      plan: AppMaintPlan(
        startAt: DateTime.parse(plan.startAt),
        endAt: DateTime.parse(plan.endAt),
      ),
    );
  }
}

/// Remote Config のメンテナンス予定
class AppMaintPlanData {
  const AppMaintPlanData({required this.startAt, required this.endAt});

  factory AppMaintPlanData.fromJson(Map<String, dynamic> json) {
    return AppMaintPlanData(
      startAt: json['start_at'] as String,
      endAt: json['end_at'] as String,
    );
  }

  final String startAt;
  final String endAt;
}
