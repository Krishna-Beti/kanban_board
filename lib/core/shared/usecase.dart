import 'package:fpdart/fpdart.dart';
import 'package:kanban_board/core/exeptions/failure.dart';

abstract interface class UseCase<SuccessType, Params> {
  Future<Either<Failure, SuccessType>> call(Params params);
}

class NoParams {
  const NoParams();
}