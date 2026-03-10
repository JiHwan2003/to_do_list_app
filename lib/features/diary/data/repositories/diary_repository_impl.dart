import 'package:dartz/dartz.dart';
import 'package:to_do_application/core/failure/failure.dart';
import 'package:to_do_application/core/failure/technical_failure.dart';
import 'package:to_do_application/data/encryption/encryption_service.dart';
import 'package:to_do_application/features/diary/data/datasources/interfaces/diary_local_data_source.dart';
import 'package:to_do_application/features/diary/data/diary_exception_mapper.dart';
import 'package:to_do_application/features/diary/data/models/diary_model.dart';
import 'package:to_do_application/features/diary/domain/entities/diary.dart';
import 'package:to_do_application/features/diary/domain/repositories/diary_repository.dart';

class DiaryRepositoryImpl implements DiaryRepository {
  final DiaryLocalDataSource diaryLocalDataSource;

  final EncryptionService encryptionService;

  DiaryRepositoryImpl({
    required this.diaryLocalDataSource,
    required this.encryptionService,
  });

  @override
  Future<Either<Failure, Unit>> saveDiaryToIsar({required Diary diary}) async {
    try {
      final encryptedData =
          await encryptionService.encrypt(mapData: diary.toJson());

      final model = DiaryIsarModel.fromDiaryEncryptedData(
          diary: diary, encryptedData: encryptedData);

      await diaryLocalDataSource.saveDiaryToIsar(model: model);

      return Right(unit);
    } catch (e) {
      return Left(mapDiaryExceptionToFailure(e));
    }
  }

  @override
  Future<Either<Failure, Diary>> getDiaryToIsar(
      {required String diaryID}) async {
    try {
      final diaryIsarModel =
          await diaryLocalDataSource.getDiaryToIsar(diaryID: diaryID);

      if (diaryIsarModel == null) return Left(DataNotFoundFailure());

      final mapData = await encryptionService.decrypt(
          encryptedData: diaryIsarModel.toEncryptedData());

      final result = Diary.fromJson(mapData);

      return Right(result);
    } catch (e) {
      return Left(mapDiaryExceptionToFailure(e));
    }
  }
}
