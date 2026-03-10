import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/features/diary/data/repositories/diary_repository_provider.dart';
import 'package:to_do_application/features/diary/domain/usecases/save_diary_to_isar_use_case.dart';
import 'package:to_do_application/infrastructure/uuid/uuid_service_provider.dart';

final saveDiaryToIsarUseCaseProvider = Provider<SaveDiaryToIsarUseCase>(
  (ref) {
    final repository = ref.read(dairyRepositoryProvider);
    final uuidService = ref.read(uuidServiceProvier);

    return SaveDiaryToIsarUseCase(
        diaryRepository: repository, uuidService: uuidService);
  },
);
