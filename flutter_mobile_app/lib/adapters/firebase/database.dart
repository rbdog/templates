import '../../domain/todo/index.dart';
import '../../ports/database.dart';

/// Cloud Firestore
class FirebaseDatabaseAdapter implements DatabasePort {
  const FirebaseDatabaseAdapter();

  @override
  Future<List<Todo>> findTodosByUserId(String userId) {
    throw UnimplementedError();
  }
}
