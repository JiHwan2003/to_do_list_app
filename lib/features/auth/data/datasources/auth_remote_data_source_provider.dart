import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/features/auth/data/datasources/implementations/auth_remote_data_source_impl.dart';
import 'package:to_do_application/features/auth/data/datasources/interfaces/auth_remote_data_source.dart';
import 'package:to_do_application/features/shared/providers/firebase_provider.dart';

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>(
  (ref) {
    final auth = ref.read(firebaseAuthProvider);
    return AuthRemoteDataSourceImpl(auth: auth);
  },
);
