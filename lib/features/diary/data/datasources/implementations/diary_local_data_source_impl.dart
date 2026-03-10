import 'package:isar_community/isar.dart';
import 'package:to_do_application/features/diary/data/datasources/interfaces/diary_local_data_source.dart';
import 'package:to_do_application/features/diary/data/models/diary_model.dart';

class DiaryLocalDataSourceImpl extends DiaryLocalDataSource {
  final Isar isar;

  DiaryLocalDataSourceImpl({required this.isar});

  @override
  Future<void> saveDiaryToIsar({required DiaryIsarModel model}) async {
    await isar.writeTxn(() async {
      await isar.diaryIsarModels.put(model);
    });
  }

  @override
  Future<DiaryIsarModel?> getDiaryToIsar({required String diaryID}) async {
    final result =
        await isar.diaryIsarModels.filter().diaryIDEqualTo(diaryID).findFirst();

    return result;
  }
}
