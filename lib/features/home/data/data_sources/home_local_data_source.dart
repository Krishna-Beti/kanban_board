import 'package:kanban_board/core/exeptions/app_exception.dart';
import 'package:kanban_board/features/home/data/models/task_model.dart';
import 'package:kanban_board/services/local_service/local_db_helper.dart';

abstract interface class HomeLocalDataSource {

  Future<List<TaskModel>> getTasks();
  Future<void> updateTaskStatus(int id, int newStatus);

}

class HomeLocalDataSourceImpl implements HomeLocalDataSource {

  @override
  Future<List<TaskModel>> getTasks() async {
    try {
      final db = await DBHelper.instance.database;
      final List<Map<String, dynamic>> result =
          await db.query('tasks');
      return result
          .map((task) => TaskModel.fromJson(task))
          .toList();
    }
    catch (e) {
      throw AppException(message: e.toString());
    }
  }

  @override
  Future<void> updateTaskStatus(int id, int newStatus) async {
    final db = await DBHelper.instance.database;
    await db.update(
      'tasks',
      {'status': newStatus},
      where: 'id = ?',
      whereArgs: [id],
    );
  }



}