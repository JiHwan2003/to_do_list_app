//as d를 붙이는 이유 : dartz에 있는 Task와 내가 정의한 Task객체가 이름이 같아 겹치기 때문에 구별하기 위함
//그래서 Either이 아니라 d.Either로 표기됨
import 'package:dartz/dartz.dart' as d;
import 'package:to_do_application/core/failure/failure.dart';
import 'package:to_do_application/core/failure/technical_failure.dart';
import 'package:to_do_application/data/encryption/encryption_service.dart';
import 'package:to_do_application/data/models/encrypted_data.dart';
import 'package:to_do_application/features/task/data/datasources/interfaces/task_local_data_source.dart';
import 'package:to_do_application/features/task/data/models/task_model.dart';
import 'package:to_do_application/features/task/data/task_exception_mapper.dart';
import 'package:to_do_application/features/task/domain/entities/task.dart';
import 'package:to_do_application/features/task/domain/repositories/task_repository.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskLocalDataSource taskLocalDataSource;
  final EncryptionService encryptionService;

  TaskRepositoryImpl(this.taskLocalDataSource, this.encryptionService);

  @override
  Future<d.Either<Failure, List<Task>>> getTaskToIsar(
      {required int year, required int month}) async {
    try {
      //1.특정 월을 줬을 때 1달치 task들을 불러옴
      final encryptedTaskList =
          await taskLocalDataSource.getTaskToIsar(year: year, month: month);

      if (encryptedTaskList == null) {
        return d.Left(DataNotFoundFailure());
      }

      //2.복호화해서 Task객체 리스트로 만듦
      final List<Task> decryptedTaskList = [];

      for (int i = 0; i < encryptedTaskList.length; i++) {
        final encryptedData = EncryptedData(
          cipherText: encryptedTaskList[i].cipherText,
          nonce: encryptedTaskList[i].nonce,
          mac: encryptedTaskList[i].mac,
        );

        final decryptedMapData =
            await encryptionService.decrypt(encryptedData: encryptedData);

        final decryptedTask = TaskModel.fromJson(mapData: decryptedMapData);

        decryptedTaskList.add(decryptedTask);
      }

      return d.Right(decryptedTaskList);
    } catch (e) {
      return d.Left(mapTaskExceptionToFailure(e));
    }
  }

  /*-----------------------------------------------------------*/

  @override
  Future<d.Either<Failure, Task>> getTaskByTaskID({required taskID}) async {
    try {
      //1.taskID로 taskModel을 찾아낸다.
      final taskModel =
          await taskLocalDataSource.getTaskModelByTaskID(taskID: taskID);

      if (taskModel == null) {
        return d.Left(DataNotFoundFailure());
      }

      //2.복호화
      final decryptedMapData = await encryptionService.decrypt(
        encryptedData: EncryptedData(
          cipherText: taskModel.cipherText,
          nonce: taskModel.nonce,
          mac: taskModel.mac,
        ),
      );

      final task = TaskModel.fromJson(mapData: decryptedMapData);

      return d.Right(task);
    } catch (e) {
      return d.Left(mapTaskExceptionToFailure(e));
    }
  }

  /*-----------------------------------------------------------*/

  @override
  Future<d.Either<Failure, d.Unit>> saveTaskToIsar({required Task task}) async {
    try {
      //1.암호화 쉽게 Map타입으로 변환
      final mapData = TaskModel.toJson(task);

      //2.Map타입의 데이터를 가지고 암호화
      final encryptedData = await encryptionService.encrypt(mapData: mapData);

      //3.암호화된 값을 DTO에 담는다
      final taskModel = TaskModel.fromTask(task, encryptedData);

      //4.Isar DB에 저장
      await taskLocalDataSource.saveDataToIsar(object: taskModel);

      return d.Right(d.unit);
    } catch (e) {
      return d.Left(mapTaskExceptionToFailure(e));
    }
  }

  /*-----------------------------------------------------------*/

  @override
  Future<d.Either<Failure, d.Unit>> deleteTask({required String taskID}) async {
    try {
      await taskLocalDataSource.deleteTask(taskID: taskID);

      return d.Right(d.unit);
    } catch (e) {
      return d.Left(mapTaskExceptionToFailure(e));
    }
  }

  @override
  Future<d.Either<Failure, d.Unit>> clearTaskData() async {
    try {
      await taskLocalDataSource.clearTaskData();

      return d.Right(d.unit);
    } catch (e) {
      return d.Left(mapTaskExceptionToFailure(e));
    }
  }
}
