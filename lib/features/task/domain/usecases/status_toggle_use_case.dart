import 'package:dartz/dartz.dart' as d;
import 'package:to_do_application/core/failure/failure.dart';
import 'package:to_do_application/features/task/domain/entities/task.dart';
import 'package:to_do_application/features/task/domain/repositories/task_repository.dart';

class StatusToggleUseCase {
  TaskRepository taskRepository;

  StatusToggleUseCase({required this.taskRepository});

  Future<d.Either<Failure, Task>> call({required String taskID}) async {
    //1.task값 찾기
    final getResult = await taskRepository.getTaskByTaskID(taskID: taskID);

    return getResult.fold(
      (failure) {
        return d.Left(failure);
      },
      (task) async {
        //2.값을 변경한 새로운 객체 생성
        final isDoneTask = task.toggleStatus();

        //3.값 update
        final saveResult =
            await taskRepository.saveTaskToIsar(task: isDoneTask);

        return saveResult.fold(
          (failure) {
            return d.Left(failure);
          },
          (success) {
            //일반적으로 반환할 값이 없을 때는 Unit을 반환
            return d.Right(isDoneTask);
          },
        );
      },
    );
  }
}
