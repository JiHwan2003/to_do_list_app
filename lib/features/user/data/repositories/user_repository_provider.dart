import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/features/user/data/datasources/user_local_data_source_provider.dart';
import 'package:to_do_application/features/user/data/datasources/user_remote_data_source_provider.dart';
import 'package:to_do_application/features/user/data/repositories/user_repository_impl.dart';
import 'package:to_do_application/features/user/domain/repositories/user_repository.dart';

import '../../../../data/encryption/encryption_service_provider.dart';

final userRepositoryProvider = Provider<UserRepository>((ref) {
  final local = ref.read(userLocalDataSourceProvider);
  final remote = ref.read(userRemoteDataSourceProvider);
  final encryptionService = ref.read(encryptionServiceProvider);
  return UserRepositoryImpl(
    userLocalDataSource: local,
    userRemoteDataSource: remote,
    encryptionService: encryptionService,
  );
});
