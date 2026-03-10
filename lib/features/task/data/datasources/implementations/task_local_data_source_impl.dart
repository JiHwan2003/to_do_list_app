import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:isar_community/isar.dart';
import '../../models/task_model.dart';
import '../interfaces/task_local_data_source.dart';

class TaskLocalDataSourceImpl implements TaskLocalDataSource {
  FlutterSecureStorage flutterSecureStorage;

  FirebaseFirestore firestore;

  Isar isar;

  TaskLocalDataSourceImpl(
    this.isar,
    this.flutterSecureStorage,
    this.firestore,
  );

  //1달치 분량 불러옴
  @override
  Future<List<TaskModel>?> getTaskToIsar(
      {required int year, required int month}) async {
    final startDateTime = DateTime(year, month, 1);
    final endDateTime = DateTime(year, month + 1, 0);
    final encryptedTask = await isar.taskModels
        .filter()
        .startDateLessThan(endDateTime, include: true)
        .and()
        .endDateGreaterThan(startDateTime, include: true)
        .findAll();

    if (encryptedTask.isEmpty) {
      return null;
    }

    return encryptedTask;
  }

  /*-----------------------------------------------------------*/

  @override
  Future<TaskModel?> getTaskModelByTaskID({required String taskID}) async {
    final taskModel =
        await isar.taskModels.filter().taskIDEqualTo(taskID).findFirst();

    return taskModel;
  }

  /*-----------------------------------------------------------*/

  @override
  Future<void> saveDataToIsar({required TaskModel object}) async {
    //1.put은 기존 id가 있으면 update를 하고 없으면 insert를 한다(Upsert)
    await isar.writeTxn(() async {
      await isar.taskModels.put(object);
    });
  }

  /*-----------------------------------------------------------*/

  @override
  Future<void> deleteTask({required String taskID}) async {
    await isar.writeTxn(() async {
      await isar.taskModels.where().taskIDEqualTo(taskID).deleteFirst();
    });
  }

  @override
  Future<void> clearTaskData() async {
    await isar.writeTxn(() async {
      await isar.taskModels.clear();
    });
  }
}
