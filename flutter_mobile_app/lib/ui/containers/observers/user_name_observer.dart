import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../usecases/user/index.dart';
import '../../presentationals/views/error_unknown_view.dart';

class UserNameObserver extends ConsumerWidget {
  const UserNameObserver({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncUser = ref.watch(userProvider);

    return switch (asyncUser) {
      AsyncData(value: final user) => switch (user == null) {
        true => Text('(未ログイン)'),
        false => Text(user!.nickname),
      },
      AsyncError(:final error, :final stackTrace) => ErrorUnknownView(
        error: error,
        stackTrace: stackTrace,
      ),
      _ => Text('...'),
    };
  }
}
