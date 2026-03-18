import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kanban_board/features/add_task/domain/entities/task_entity.dart';
import 'package:kanban_board/features/add_task/domain/use_cases/add_task_use_case.dart';
import 'add_task_event.dart';
import 'add_task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final AddTaskUseCase addTaskUseCase;

  TaskBloc({required this.addTaskUseCase}) : super(TaskInitial()) {
    on<AddTaskEvent>(_onAddTask);
  }

  Future<void> _onAddTask(AddTaskEvent event, Emitter<TaskState> emit) async {
    emit(TaskLoading());
    try {
      // Create the entity; status is automatically 0 by default
      final task = TaskEntity(title: event.title, desc: event.desc);
      await addTaskUseCase(task);
      emit(TaskSuccess());
    } catch (e) {
      emit(TaskFailure('Failed to add task: ${e.toString()}'));
    }
  }
}