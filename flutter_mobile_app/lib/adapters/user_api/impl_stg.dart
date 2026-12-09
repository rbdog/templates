import '../../domain/user/index.dart';
import '../../ports/user.dart';

/// stg
class ImplStg implements UserPort {
  @override
  Future<User?> getUser({required String id}) async {
    throw UnimplementedError();
  }
}
