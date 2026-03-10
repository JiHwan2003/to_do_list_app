import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/data/encryption/encryption_service_provider.dart';
import 'package:to_do_application/features/diary/data/datasources/diary_local_data_source_provider.dart';
import 'package:to_do_application/features/diary/data/repositories/diary_repository_impl.dart';
import 'package:to_do_application/features/diary/domain/repositories/diary_repository.dart';

final dairyRepositoryProvider = Provider<DiaryRepository>(
  (ref) {
    final local = ref.read(diaryLocalDataSourceProvider);
    final encryptionService = ref.read(encryptionServiceProvider);
    return DiaryRepositoryImpl(
        diaryLocalDataSource: local, encryptionService: encryptionService);
  },
);
