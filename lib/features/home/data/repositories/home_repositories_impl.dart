import 'package:fpdart/src/either.dart';
import 'package:kanban_board/core/exeptions/app_exception.dart';
import 'package:kanban_board/core/exeptions/failure.dart';
import 'package:kanban_board/features/home/data/data_sources/home_local_data_source.dart';
import 'package:kanban_board/features/home/domain/entities/task_entity.dart';
import 'package:kanban_board/features/home/domain/repositories/home_repository.dart';

class HomeRepositoriesImpl implements HomeRepository {

  final HomeLocalDataSource homeLocalDataSource;
  HomeRepositoriesImpl(this.homeLocalDataSource);

  @override
  Future<Either<Failure, List<TaskEntity>>> getTasks() async {
    try {
      var response = await homeLocalDataSource.getTasks();
      return right(response.map((e) => e.toTaskEntity(),).toList());
    }
    on AppException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<void> updateTaskStatus({required int status, required int id}) async {
    try {
      await homeLocalDataSource.updateTaskStatus(status, id);
    }
    on AppException catch (e) {}
  }

}