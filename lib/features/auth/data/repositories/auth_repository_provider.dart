import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/features/auth/data/datasources/auth_remote_data_source_provider.dart';
import 'package:to_do_application/features/auth/data/repositories/auth_repository_impl.dart';

import '../../domain/repositories/auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) {
    final authRemoteDataSource = ref.read(authRemoteDataSourceProvider);
    return AuthRepositoryImpl(authRemoteDataSource: authRemoteDataSource);
  },
);
