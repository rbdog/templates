import '../domain/support/index.dart';

/// アプリの提供状況 (バージョンとメンテナンス)
abstract interface class AppStatusPort {
  /// 利用可能なアプリバージョンを取得
  Future<AppVerConfig> getAppVerConfig();

  /// メンテナンス予定を取得
  Future<AppMaintConfig> getAppMaintConfig();
}
