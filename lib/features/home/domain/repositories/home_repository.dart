import 'package:fpdart/fpdart.dart';
import 'package:kanban_board/core/exeptions/failure.dart';
import 'package:kanban_board/features/home/domain/entities/task_entity.dart';

abstract interface class HomeRepository {

  Future<Either<Failure, List<TaskEntity>>> getTasks();
  Future<void> updateTaskStatus({required int status, required int id});

}