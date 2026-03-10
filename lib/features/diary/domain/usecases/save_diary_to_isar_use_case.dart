import 'package:dartz/dartz.dart';
import 'package:to_do_application/core/failure/failure.dart';
import 'package:to_do_application/features/diary/domain/entities/diary.dart';
import 'package:to_do_application/features/diary/domain/repositories/diary_repository.dart';
import 'package:to_do_application/infrastructure/uuid/uuid_service.dart';

class SaveDiaryToIsarUseCase {
  final DiaryRepository diaryRepository;

  final UuidService uuidService;

  SaveDiaryToIsarUseCase(
      {required this.diaryRepository, required this.uuidService});

  Future<Either<Failure, Unit>> call({
    required String title,
    required DateTime date,
    required String content,
  }) async {
    final diaryID = uuidService.generate();

    final Diary diary = Diary(
      diaryID: diaryID,
      title: title,
      date: date,
      content: content,
    );

    final result = await diaryRepository.saveDiaryToIsar(diary: diary);

    return result.fold(
      (failure) {
        return Left(failure);
      },
      (success) {
        return Right(unit);
      },
    );
  }
}
