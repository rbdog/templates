import 'package:riverpod/riverpod.dart';

import '../../domain/auth/index.dart';
import '../ports.dart';

class SignInCredentialNotifier extends StreamNotifier<SignInCredential?> {
  @override
  Stream<SignInCredential?> build() {
    final auth = ref.read(authPortProvider);
    return auth.watchCredential();
  }
}
