import 'package:dartz/dartz.dart' as d;
import 'package:to_do_application/core/failure/failure.dart';
import 'package:to_do_application/features/task/domain/repositories/task_repository.dart';

class ClearTaskDataUseCase {
  final TaskRepository taskRepository;

  ClearTaskDataUseCase({required this.taskRepository});

  Future<d.Either<Failure, d.Unit>> call() async {
    final result = await taskRepository.clearTaskData();

    return result.fold(
      (failure) {
        return d.Left(failure);
      },
      (success) {
        return d.Right(success);
      },
    );
  }
}
