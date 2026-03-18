

import 'package:kanban_board/features/add_task/data/data_sources/add_task_local_datasource.dart';
import 'package:kanban_board/features/add_task/data/models/task_model.dart';
import 'package:kanban_board/features/add_task/domain/entities/task_entity.dart';
import 'package:kanban_board/features/add_task/domain/repositories/add_task_repository.dart';

class AddTaskRepositoryImpl implements AddTaskRepository {
  final AddTaskLocalDataSource localDataSource;

  AddTaskRepositoryImpl(this.localDataSource);

  @override
  Future<void> addTask(TaskEntity task) async {
    final taskModel = TaskModel(
      id: task.id,
      title: task.title,
      desc: task.desc,
      status: task.status,
    );
    await localDataSource.insertTask(taskModel);
  }
}