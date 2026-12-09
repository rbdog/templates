import '../../domain/auth/index.dart';
import '../../ports/auth.dart';

/// stgフレーバー用の Firebase Auth
class ImplStg implements AuthPort {
  @override
  Stream<SignInCredential?> watchCredential() {
    throw UnimplementedError();
  }

  @override
  Future<bool> isSignedIn() {
    throw UnimplementedError();
  }

  @override
  Future<void> signIn(AuthProvider signInWith) {
    throw UnimplementedError();
  }

  @override
  Future<void> signOut() {
    throw UnimplementedError();
  }
}
