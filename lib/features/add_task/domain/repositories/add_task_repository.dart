import 'package:kanban_board/features/add_task/domain/entities/task_entity.dart';

abstract interface class AddTaskRepository {
  Future<void> addTask(TaskEntity task);
}