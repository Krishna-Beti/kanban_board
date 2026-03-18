import 'package:kanban_board/features/add_task/domain/entities/task_entity.dart';
import 'package:kanban_board/features/add_task/domain/repositories/add_task_repository.dart';

class AddTaskUseCase {
  final AddTaskRepository repository;

  AddTaskUseCase(this.repository);

  Future<void> call(TaskEntity task) async {
    return await repository.addTask(task);
  }
}