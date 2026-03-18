part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {}

final class LoadTasksEvent extends HomeEvent {}

final class MoveTaskEvent extends HomeEvent {
  final TaskEntity task;
  final int newStatus;

  MoveTaskEvent({
    required this.task,
    required this.newStatus,
  });
}

final class ReorderTaskEvent extends HomeEvent {
  final TaskEntity draggedTask;
  final TaskEntity targetTask;

  ReorderTaskEvent({
    required this.draggedTask,
    required this.targetTask,
  });
}

class UpdateTaskStatusEvent extends HomeEvent {
  final int id;
  final int newStatus;

  UpdateTaskStatusEvent({required this.id, required this.newStatus});
}