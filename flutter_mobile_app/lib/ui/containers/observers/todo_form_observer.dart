import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../usecases/todo/index.dart';
import '../../presentationals/views/error_retry_view.dart';
import '../../presentationals/views/todo_form_view.dart';

class TodoFormObserver extends ConsumerWidget {
  const TodoFormObserver({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncTodo = ref.watch(todoProvider(id));

    return switch (asyncTodo) {
      AsyncData(value: final todo) => TodoFormView(
        todo: todo,
        onEditStatus: () async {
          final usecase = ref.read(todoListProvider.notifier);
          await usecase.editStatus(id);
        },
        onEditText: (newValue) async {
          final usecase = ref.read(todoListProvider.notifier);
          await usecase.editText(id, newValue);
        },
      ),
      AsyncError(:final error) => ErrorRetryView(error: error),
      _ => const Center(child: CircularProgressIndicator()),
    };
  }
}
