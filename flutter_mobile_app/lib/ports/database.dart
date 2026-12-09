import '../domain/todo/index.dart';

/// データベース
abstract interface class DatabasePort {
  /// ユーザーIDでTodoを取得
  Future<List<Todo>> findTodosByUserId(String userId);
}
