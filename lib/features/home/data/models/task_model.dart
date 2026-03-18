import 'package:kanban_board/features/home/domain/entities/task_entity.dart';

class TaskModel {
  int? id;
  String? title;
  String? desc;
  int? status;

  TaskModel({this.id, this.title, this.desc, this.status});

  TaskModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    desc = json['desc'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['desc'] = this.desc;
    data['status'] = this.status;
    return data;
  }

  TaskEntity toTaskEntity() =>
      TaskEntity(id: id ?? 0, title: title ?? "", desc: desc ?? "", status: status ?? 0);
}
