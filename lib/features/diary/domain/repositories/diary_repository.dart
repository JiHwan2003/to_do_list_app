import 'package:dartz/dartz.dart';
import 'package:to_do_application/core/failure/failure.dart';
import 'package:to_do_application/features/diary/domain/entities/diary.dart';

abstract class DiaryRepository {
  Future<Either<Failure, Unit>> saveDiaryToIsar({required Diary diary});

  Future<Either<Failure, Diary>> getDiaryToIsar({required String diaryID});
}
