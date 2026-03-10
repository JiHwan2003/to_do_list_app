import 'package:dartz/dartz.dart' as d;
import 'package:to_do_application/core/failure/failure.dart';
import 'package:to_do_application/features/task/domain/entities/task.dart';

abstract class TaskRepository {
  Future<d.Either<Failure, List<Task>>> getTaskToIsar(
      {required int year, required int month});

  Future<d.Either<Failure, Task>> getTaskByTaskID({required taskID});

  Future<d.Either<Failure, d.Unit>> saveTaskToIsar({required Task task});

  Future<d.Either<Failure, d.Unit>> deleteTask({required String taskID});

  Future<d.Either<Failure, d.Unit>> clearTaskData();
}
