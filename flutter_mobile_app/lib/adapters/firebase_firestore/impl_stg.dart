import '../../domain/todo/index.dart';
import '../../ports/database.dart';

/// stgフレーバー用の Firestore
class ImplStg implements DatabasePort {
  @override
  Future<List<Todo>> findTodosByUserId(String userId) {
    throw UnimplementedError();
  }
}
