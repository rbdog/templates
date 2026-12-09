// Dart imports:
import 'dart:async';

import '../../domain/user/index.dart';
import '../../ports/user.dart';

/// dev
class ImplDev implements UserPort {
  @override
  Future<User?> getUser({required String id}) async {
    return const User(id: 'TEST_USER_ID', nickname: 'テストユーザー');
  }
}
