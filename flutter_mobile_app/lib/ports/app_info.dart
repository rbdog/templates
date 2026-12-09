import '../domain/debug/index.dart';

/// アプリ情報
abstract interface class AppInfoPort {
  /// このアプリのバージョンを取得
  Future<Semver> getVer();
}
