import 'package:fpdart/src/either.dart';
import 'package:kanban_board/core/exeptions/failure.dart';
import 'package:kanban_board/core/shared/usecase.dart';
import 'package:kanban_board/features/home/domain/entities/task_entity.dart';
import 'package:kanban_board/features/home/domain/repositories/home_repository.dart';

class HomeUseCase implements UseCase<List<TaskEntity>, NoParams>{

  final HomeRepository homeRepository;
  const HomeUseCase(this.homeRepository);

  @override
  Future<Either<Failure, List<TaskEntity>>> call(NoParams params) async {
    return await homeRepository.getTasks();
  }


}