import 'package:dartz/dartz.dart' as d;
import 'package:to_do_application/core/failure/failure.dart';
import 'package:to_do_application/features/task/domain/repositories/task_repository.dart';

class DeleteTaskUseCase {
  TaskRepository taskRepository;

  DeleteTaskUseCase({required this.taskRepository});

  Future<d.Either<Failure, d.Unit>> call({required String taskID}) async {
    final result = await taskRepository.deleteTask(taskID: taskID);

    return result.fold(
      (failure) {
        return d.Left(failure);
      },
      (success) {
        return d.Right(d.unit);
      },
    );
  }
}
