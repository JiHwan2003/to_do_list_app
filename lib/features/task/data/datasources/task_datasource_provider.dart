import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/features/task/data/datasources/implementations/task_local_data_source_impl.dart';
import 'package:to_do_application/infrastructure/firebase/firestore_provider.dart';

import '../../../../infrastructure/flutter_secure_storage/flutter_secure_storage_provider.dart';
import '../../../../infrastructure/isar/isar_provider.dart';
import 'interfaces/task_local_data_source.dart';

final taskLocalDataSourceProvider = Provider<TaskLocalDataSource>(
  (ref) {
    final isar = ref.read(isarProvider);
    final storage = ref.read(flutterSecureStorageProvider);
    final firestore = ref.read(firestoreProvider);
    return TaskLocalDataSourceImpl(isar, storage, firestore);
  },
);
