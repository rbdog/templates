import '../domain/todo/index.dart';
import '../ports/database.dart';
import '../ports/logger.dart';

/// 決まった Todo を返すデータベース
class FakeDatabase implements DatabasePort {
  const FakeDatabase({required this.logger});

  final Logger logger;

  @override
  Future<List<Todo>> findTodosByUserId(String userId) async {
    logger.info('データベースからTodoを取得します');
    await Future.delayed(const Duration(seconds: 1));
    logger.info('データベースからTodoを取得しました');
    return [
      const Todo(
        id: 'xxxx-example-01-xxxx',
        status: Status.todo,
        text: 'バナナを買う',
      ),
      const Todo(
        id: 'xxxx-example-02-xxxx',
        status: Status.doing,
        text: 'バナナを食べる',
      ),
      const Todo(
        id: 'xxxx-example-03-xxxx',
        status: Status.done,
        text: 'バナナを捨てる',
      ),
    ];
  }
}
