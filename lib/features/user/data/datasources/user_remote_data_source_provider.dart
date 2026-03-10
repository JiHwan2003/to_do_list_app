import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/features/user/data/datasources/implementations/user_remote_data_source_impl.dart';
import 'package:to_do_application/infrastructure/firebase/firebase_storage_provider.dart';
import 'package:to_do_application/infrastructure/firebase/firestore_provider.dart';

import 'interfaces/user_remote_data_source.dart';

final userRemoteDataSourceProvider = Provider<UserRemoteDataSource>(
  (ref) {
    final firestore = ref.read(firestoreProvider);
    final storage = ref.read(firebaseStorageProvider);
    return UserRemoteDataSourceImpl(firestore: firestore, storage: storage);
  },
);
