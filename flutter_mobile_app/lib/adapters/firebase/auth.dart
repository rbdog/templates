import '../../domain/auth/index.dart';
import '../../ports/auth.dart';

/// Firebase Auth
class FirebaseAuthAdapter implements AuthPort {
  const FirebaseAuthAdapter();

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
