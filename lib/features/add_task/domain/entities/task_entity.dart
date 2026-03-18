class TaskEntity {
  final int? id;
  final String title;
  final String desc;
  final int status;

  TaskEntity({
    this.id,
    required this.title,
    required this.desc,
    this.status = 0, // Defaults to 0 as requested
  });
}