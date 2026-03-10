import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/features/task/domain/usecases/add_task_use_case.dart';
import 'package:to_do_application/features/task/domain/usecases/clear_task_data_use_case.dart';
import 'package:to_do_application/features/task/domain/usecases/delete_task_use_case.dart';
import 'package:to_do_application/features/task/domain/usecases/status_toggle_use_case.dart';
import 'package:to_do_application/infrastructure/uuid/uuid_service_provider.dart';
import '../../data/repositories/task_repository_provider.dart';
import 'get_task_to_isar_use_case.dart';

final addTaskUseCaseProvider = Provider<AddTaskUseCase>((ref) {
  final taskRepository = ref.read(taskRepositoryProvider);
  final uuidService = ref.read(uuidServiceProvier);
  return AddTaskUseCase(
    taskRepository: taskRepository,
    uuidService: uuidService,
  );
});

final deleteTaskUseCaseProvider = Provider<DeleteTaskUseCase>((ref) {
  final taskRepository = ref.read(taskRepositoryProvider);
  return DeleteTaskUseCase(taskRepository: taskRepository);
});

final getTaskToIsarUseCaseProvider = Provider<GetTaskToIsarUseCase>((ref) {
  final taskRepository = ref.read(taskRepositoryProvider);
  return GetTaskToIsarUseCase(taskRepository: taskRepository);
});

final clearTaskDataUseCaseProvider = Provider<ClearTaskDataUseCase>((ref) {
  final taskRepository = ref.read(taskRepositoryProvider);
  return ClearTaskDataUseCase(taskRepository: taskRepository);
});

final statueToggleUseCaseProvider = Provider<StatusToggleUseCase>((ref) {
  final taskRepository = ref.read(taskRepositoryProvider);
  return StatusToggleUseCase(taskRepository: taskRepository);
});
