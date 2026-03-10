import 'package:to_do_application/features/diary/data/models/diary_model.dart';

abstract class DiaryLocalDataSource {
  Future<void> saveDiaryToIsar({required DiaryIsarModel model});

  Future<DiaryIsarModel?> getDiaryToIsar({required String diaryID});
}
