import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/data/encryption/encryption_service_provider.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_datasource_provider.dart';
import 'task_repository_impl.dart';

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  final local = ref.watch(taskLocalDataSourceProvider);
  final encryptionService = ref.read(encryptionServiceProvider);
  return TaskRepositoryImpl(local, encryptionService);
});
