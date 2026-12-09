import '../domain/support/index.dart';

/// アプリの提供状況 (バージョンとメンテナンス)
abstract interface class AppStatusPort {
  /// 利用可能なアプリバージョンを取得
  Future<AppVerRequirement> getAppVerRequirement();

  /// メンテナンス予定を取得
  Future<AppMaintSchedule> getAppMaintSchedule();
}
