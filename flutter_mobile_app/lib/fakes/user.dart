import '../domain/user/index.dart';
import '../ports/user.dart';

/// テストユーザーを返すユーザー
class FakeUser implements UserPort {
  const FakeUser();

  @override
  Future<User?> getUser({required String id}) async {
    return const User(id: 'TEST_USER_ID', nickname: 'テストユーザー');
  }
}
