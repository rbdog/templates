import '../../domain/todo/index.dart';
import '../../ports/database.dart';

/// prdフレーバー用の Firestore
class ImplPrd implements DatabasePort {
  @override
  Future<List<Todo>> findTodosByUserId(String userId) {
    throw UnimplementedError();
  }
}
