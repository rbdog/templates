import '../domain/user/index.dart';

/// ユーザー
abstract interface class UserPort {
  /// ユーザーを取得
  Future<User?> getUser({required String id});
}
