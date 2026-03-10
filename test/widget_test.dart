// import 'package:flutter_test/flutter_test.dart';
// import 'package:mockito/annotations.dart';
// import 'package:mockito/mockito.dart';
// import 'package:to_do_application/core/encryption/encryption_service.dart';
// import 'package:to_do_application/data/secret_key/secret_key_store.dart'; // 무조건 추상화 클래스여야 함
// import 'package:to_do_application/features/task/data/datasources/interfaces/task_local_data_source.dart';
// import 'package:to_do_application/features/task/data/models/task_encrypted_object.dart';
// import 'package:to_do_application/features/task/data/repositories/task_repository_impl.dart';
// import 'package:to_do_application/features/task/domain/entities/task_data_model.dart';

// import 'widget_test.mocks.dart';

// @GenerateNiceMocks([
//   MockSpec<TaskLocalDataSource>(),
//   MockSpec<EncryptionService>(),
//   MockSpec<SecretKeyStore>(),
// ])
// void main() {
//   late MockTaskLocalDataSource mockTaskLocalDataSource;
//   late MockEncryptionService mockEncryptionService;
//   late MockSecretKeyStore mockSecretKeyStore;
//   late TaskRepositoryImpl repository;

//   TestWidgetsFlutterBinding.ensureInitialized();

//   setUp(() {
//     mockTaskLocalDataSource = MockTaskLocalDataSource();
//     mockEncryptionService = MockEncryptionService();
//     mockSecretKeyStore = MockSecretKeyStore();
//     repository = TaskRepositoryImpl(
//         mockTaskLocalDataSource, mockEncryptionService, mockSecretKeyStore);
//   });

//   group('TaskRepository Class test', () {
//     test('updateTask method test', () async {
//       //     final selectedMonth = DateTime(2025, 9);

//       //     final encodedTasks = [
//       //       TaskEncryptedObject()..objectId = '1',
//       //       TaskEncryptedObject()..objectId = '2',
//       //       TaskEncryptedObject()..objectId = '3',
//       //     ];

//       //     final task1 = Task(
//       //       objectId: '1',
//       //       title: 'take  me homeee',
//       //       status: 'pending',
//       //       startDate: DateTime(2025, 9, 15),
//       //       endDate: DateTime(2025, 9, 20),
//       //       allDay: false,
//       //     );

//       //     final task2 = Task(
//       //       objectId: '2',
//       //       title: 'take  me california',
//       //       status: 'pending',
//       //       startDate: DateTime(2025, 10, 15),
//       //       endDate: DateTime(2025, 11, 20),
//       //       allDay: false,
//       //     );

//       //     final task3 = Task(
//       //       objectId: '3',
//       //       title: 'take  me homeee',
//       //       status: 'pending',
//       //       startDate: DateTime(2025, 12, 15),
//       //       endDate: DateTime(2025, 12, 25),
//       //       allDay: false,
//       //     );

//       //     when(mockTaskLocalDataSource.getTaskToIsar(selectedMonth))
//       //         .thenAnswer((_) async => encodedTasks);

//       //     when(mockEncryptionService.decrypt(any, any))
//       //         .thenAnswer((_) async => task1);

//       //     when(mockEncryptionService.decrypt(any, any))
//       //         .thenAnswer((_) async => task2);

//       //     when(mockEncryptionService.decrypt(any, any))
//       //         .thenAnswer((_) async => task3);

//       //     final result = await repository.getTaskToIsar(selectedMonth);

//       //     expect(result, equals([task1, task2]));

//       //     verify(mockTaskLocalDataSource.getTaskToIsar(selectedMonth)).called(1);
//       //     verify(mockEncryptionService.decrypt(
//       //             TaskEncryptedObject()..objectId = '1', Task.fromJson))
//       //         .called(1);
//       //     verify(mockEncryptionService.decrypt(
//       //             TaskEncryptedObject()..objectId = '2', Task.fromJson))
//       //         .called(1);
//       //     verify(mockEncryptionService.decrypt(
//       //             TaskEncryptedObject()..objectId = '3', Task.fromJson))
//       //         .called(1);
//     });
//   });
// }
