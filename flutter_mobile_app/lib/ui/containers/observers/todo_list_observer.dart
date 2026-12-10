import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../usecases/todo/index.dart';
import '../../presentationals/views/loading_view.dart';
import '../../presentationals/views/todo_list_view.dart';

class TodoListObserver extends ConsumerWidget {
  const TodoListObserver({super.key, required this.onEdit});

  final void Function(String id) onEdit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncTodoList = ref.watch(todoListProvider);

    return switch (asyncTodoList) {
      AsyncData(:final value) => TodoListView(
        key: key,
        todoList: value,
        onPressedEdit: onEdit,
        onPressedDelete: (todoId) {
          final notifier = ref.read(todoListProvider.notifier);
          notifier.delete(todoId);
        },
      ),
      _ => const LoadingView(),
    };
  }
}
