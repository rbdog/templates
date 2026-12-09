import '../../domain/user/index.dart';
import '../../ports/user.dart';

/// prd
class ImplPrd implements UserPort {
  @override
  Future<User?> getUser({required String id}) async {
    throw UnimplementedError();
  }
}
