import 'package:dartz/dartz.dart';
import 'package:to_do_application/core/failure/failure.dart';
import 'package:to_do_application/features/diary/domain/entities/diary.dart';
import 'package:to_do_application/features/diary/domain/repositories/diary_repository.dart';

class GetDiaryIsarUseCase {
  final DiaryRepository diaryRepository;

  GetDiaryIsarUseCase({required this.diaryRepository});

  Future<Either<Failure, Diary>> call({required String diaryID}) async {
    final result = await diaryRepository.getDiaryToIsar(diaryID: diaryID);

    return result.fold(
      (failure) {
        return Left(failure);
      },
      (diary) {
        return Right(diary);
      },
    );
  }
}
