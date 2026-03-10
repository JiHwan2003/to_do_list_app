import 'package:dartz/dartz.dart' as d;
import 'package:to_do_application/core/failure/failure.dart';
import 'package:to_do_application/features/task/domain/entities/task.dart';
import 'package:to_do_application/features/task/domain/repositories/task_repository.dart';
import 'package:to_do_application/infrastructure/uuid/uuid_service.dart';

class AddTaskUseCase {
  final TaskRepository taskRepository;
  final UuidService uuidService;

  AddTaskUseCase({
    required this.taskRepository,
    required this.uuidService,
  });

  Future<d.Either<Failure, Task>> call({
    required String title,
    required int priority,
    required DateTime startDate,
    required DateTime endDate,
    required String detailTask,
  }) async {
    //Task 객체 생성
    final Task task = Task(
      taskID: uuidService.generate(),
      title: title,
      status: false,
      priority: priority,
      startDate: startDate,
      endDate: endDate,
      detailTask: detailTask,
    );

    //저장
    final result = await taskRepository.saveTaskToIsar(task: task);

    return result.fold(
      (failure) {
        return d.Left(failure);
      },
      (success) {
        return d.Right(task);
      },
    );
  }
}
