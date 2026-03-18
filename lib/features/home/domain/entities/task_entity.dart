class TaskEntity {
  final int id;
  final String title;
  final String desc;
  int status;

  TaskEntity({
    required this.id,
    required this.title,
    required this.desc,
    required this.status,
  });
}