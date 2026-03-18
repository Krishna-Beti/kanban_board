import 'package:kanban_board/features/add_task/data/models/task_model.dart';
import 'package:kanban_board/services/local_service/local_db_helper.dart';
import 'package:sqflite/sqflite.dart';

abstract class AddTaskLocalDataSource {
  Future<void> insertTask(TaskModel task);
}

class AddTaskLocalDataSourceImpl implements AddTaskLocalDataSource {

  @override
  Future<void> insertTask(TaskModel task) async {
    final db = await DBHelper.instance.database;
    await db.insert(
      'tasks',
      task.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
}