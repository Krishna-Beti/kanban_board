import 'package:kanban_board/features/home/domain/repositories/home_repository.dart';

class UpdateTaskStatusUseCase {

  final HomeRepository repository;

  UpdateTaskStatusUseCase(this.repository);

  Future<void> call({required int id, required int status}) async {
    return await repository.updateTaskStatus(status: status, id: id);
  }

}