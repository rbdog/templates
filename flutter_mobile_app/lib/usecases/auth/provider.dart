import 'package:riverpod/riverpod.dart';

import '../../domain/auth/index.dart';
import 'sign_in_credential.dart';

final signInCredentialProvider =
    StreamNotifierProvider.autoDispose<
      SignInCredentialNotifier,
      SignInCredential?
    >(() {
      return SignInCredentialNotifier();
    });
