import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:kanban_board/core/shared/usecase.dart';
import 'package:kanban_board/features/home/domain/entities/task_entity.dart';
import 'package:kanban_board/features/home/domain/use_cases/home_use_case.dart';
import 'package:kanban_board/features/home/domain/use_cases/update_task_status_use_case.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {

  final HomeUseCase _homeUseCase;
  final UpdateTaskStatusUseCase _updateTaskStatusUseCase;

  List<TaskEntity> _tasks = [];

  HomeBloc({required HomeUseCase homeUseCase, required UpdateTaskStatusUseCase updateTaskUseCase})
      : _homeUseCase = homeUseCase, _updateTaskStatusUseCase = updateTaskUseCase,
        super(HomeInitial()) {

    on<LoadTasksEvent>(_loadTasks);
    on<MoveTaskEvent>(_moveTask);
    on<ReorderTaskEvent>(_reorderTask);
    on<UpdateTaskStatusEvent>(_onUpdateTaskStatus);
  }

  Future<void> _loadTasks(
      LoadTasksEvent event,
      Emitter<HomeState> emit) async {

    emit(HomeLoading());

    final result = await _homeUseCase.call(const NoParams());

    result.fold(
          (failure) => emit(HomeError(failure.message)),
          (tasks) {
        _tasks = tasks;
        emit(HomeLoaded(tasks));
      },
    );
  }

  void _moveTask(
      MoveTaskEvent event,
      Emitter<HomeState> emit,
      ) {
    final int newStatus = event.newStatus;

    /// Update status
    event.task.status = newStatus;

    /// Remove using id (safer)
    _tasks.removeWhere((t) => t.id == event.task.id);

    /// Find last index of that column
    final columnTasks = _tasks.where((t) => t.status == newStatus).toList();

    int insertIndex;

    if (columnTasks.isEmpty) {
      insertIndex = _tasks.length;
    } else {
      final lastTask = columnTasks.last;
      insertIndex = _tasks.indexOf(lastTask);
    }

    /// Insert task in correct column position
    _tasks.insert(insertIndex, event.task);

    emit(HomeLoaded(List.from(_tasks)));

    add(
      UpdateTaskStatusEvent(
        id: event.task.id,
        newStatus: newStatus,
      ),
    );
  }

  void _reorderTask(
      ReorderTaskEvent event,
      Emitter<HomeState> emit,
      ) {

    _tasks.removeWhere((t) => t.id == event.draggedTask.id);

    event.draggedTask.status = event.targetTask.status;

    final targetIndex = _tasks.indexWhere((t) => t.id == event.targetTask.id);

    _tasks.insert(targetIndex, event.draggedTask);

    emit(HomeLoaded(List.from(_tasks)));
  }

  Future<void> _onUpdateTaskStatus(UpdateTaskStatusEvent event, Emitter<HomeState> emit) async {
    try {
      await _updateTaskStatusUseCase(id: event.id, status: event.newStatus);
    } catch (e) {}
  }
}