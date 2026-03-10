import 'package:dartz/dartz.dart' as d;
import 'package:to_do_application/core/failure/failure.dart';
import 'package:to_do_application/features/task/domain/entities/task.dart';
import 'package:to_do_application/features/task/domain/repositories/task_repository.dart';

class GetTaskToIsarUseCase {
  TaskRepository taskRepository;

  GetTaskToIsarUseCase({required this.taskRepository});

  Future<d.Either<Failure, List<Task>>> call(
      {required int year, required int month}) async {
    final result = await taskRepository.getTaskToIsar(year: year, month: month);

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
