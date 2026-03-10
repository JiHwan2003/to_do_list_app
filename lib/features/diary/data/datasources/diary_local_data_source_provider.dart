import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/features/diary/data/datasources/implementations/diary_local_data_source_impl.dart';
import 'package:to_do_application/features/diary/data/datasources/interfaces/diary_local_data_source.dart';
import 'package:to_do_application/infrastructure/isar/isar_provider.dart';

final diaryLocalDataSourceProvider = Provider<DiaryLocalDataSource>(
  (ref) {
    final isar = ref.read(isarProvider);
    return DiaryLocalDataSourceImpl(isar: isar);
  },
);
