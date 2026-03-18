abstract class TaskEvent {}

class AddTaskEvent extends TaskEvent {
  final String title;
  final String desc;

  AddTaskEvent({required this.title, required this.desc});
}