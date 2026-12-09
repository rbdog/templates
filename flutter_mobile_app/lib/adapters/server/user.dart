import '../../domain/user/index.dart';
import '../../ports/user.dart';

/// サーバーのユーザー
class ServerUserAdapter implements UserPort {
  const ServerUserAdapter();

  @override
  Future<User?> getUser({required String id}) async {
    throw UnimplementedError();
  }
}
