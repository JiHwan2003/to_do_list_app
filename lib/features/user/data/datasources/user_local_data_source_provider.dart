import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/features/user/data/datasources/implementations/user_local_data_source_impl.dart';
import 'package:to_do_application/infrastructure/isar/isar_provider.dart';

import 'interfaces/user_local_data_source.dart';

final userLocalDataSourceProvider = Provider<UserLocalDataSource>(
  (ref) {
    final isar = ref.read(isarProvider);
    return UserLocalDataSourceImpl(isar: isar);
  },
);
