import 'package:isar_community/isar.dart';
import 'package:to_do_application/data/models/encrypted_data.dart';
import 'package:to_do_application/features/diary/domain/entities/diary.dart';

part 'diary_model.g.dart';

@collection
class DiaryIsarModel {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  String diaryID;

  DateTime date;

  final String cipherText;
  final String nonce;
  final String mac;

  DiaryIsarModel({
    required this.diaryID,
    required this.date,
    required this.cipherText,
    required this.nonce,
    required this.mac,
  });

  EncryptedData toEncryptedData() {
    return EncryptedData(cipherText: cipherText, nonce: nonce, mac: mac);
  }

  static DiaryIsarModel fromDiaryEncryptedData(
      {required Diary diary, required EncryptedData encryptedData}) {
    return DiaryIsarModel(
      diaryID: diary.diaryID,
      date: diary.date,
      cipherText: encryptedData.cipherText,
      nonce: encryptedData.nonce,
      mac: encryptedData.mac,
    );
  }
}
