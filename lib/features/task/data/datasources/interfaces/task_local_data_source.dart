import 'package:to_do_application/features/task/data/models/task_model.dart';

abstract class TaskLocalDataSource {
  Future<List<TaskModel>?> getTaskToIsar(
      {required int year, required int month});

  Future<TaskModel?> getTaskModelByTaskID({required String taskID});

  Future<void> saveDataToIsar({required TaskModel object});

  Future<void> deleteTask({required String taskID});

  Future<void> clearTaskData();
}
