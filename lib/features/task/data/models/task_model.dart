import 'package:isar_community/isar.dart';
import 'package:to_do_application/data/models/encrypted_data.dart';
import 'package:to_do_application/features/task/domain/entities/task.dart';

part 'task_model.g.dart';

@collection
class TaskModel {
  Id get id => fastHash(taskID);

  @Index(unique: true)
  final String taskID;

  @Index()
  final DateTime startDate;

  @Index()
  final DateTime endDate;

  final String cipherText;
  final String nonce;
  final String mac;

  TaskModel({
    required this.taskID,
    required this.startDate,
    required this.endDate,
    required this.cipherText,
    required this.nonce,
    required this.mac,
  });

  //entities -> Json
  //암호화시 필요
  static Map<String, dynamic> toJson(Task task) {
    return {
      'taskID': task.taskID,
      'title': task.title,
      'status': task.status,
      'priority': task.priority,
      'startDate': task.startDate.toIso8601String(),
      'endDate': task.endDate.toIso8601String(),
      'detailTask': task.detailTask,
    };
  }

  //Json -> entities
  //복호화 한 후 Task객체로 만들려면 필요
  static Task fromJson({required Map<String, dynamic> mapData}) {
    return Task(
      taskID: mapData['taskID'],
      title: mapData['title'],
      status: mapData['status'],
      priority: mapData['priority'],
      startDate: DateTime.parse(mapData['startDate']),
      endDate: DateTime.parse(mapData['endDate']),
      detailTask: mapData['detailTask'],
    );
  }

  // entities -> DTO

  static TaskModel fromTask(Task task, EncryptedData encryptedData) {
    return TaskModel(
      taskID: task.taskID,
      startDate: task.startDate,
      endDate: task.endDate,
      cipherText: encryptedData.cipherText,
      nonce: encryptedData.nonce,
      mac: encryptedData.mac,
    );
  }

  int fastHash(String string) {
    var hash = 0xcbf29ce484222325;
    var i = 0;
    while (i < string.length) {
      hash ^= string.codeUnitAt(i++);
      hash *= 0x100000001b3;
    }
    return hash.toSigned(64);
  }
}
