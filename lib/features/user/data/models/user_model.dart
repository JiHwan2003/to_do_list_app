import 'package:isar_community/isar.dart';
import 'package:to_do_application/data/models/encrypted_data.dart';
import 'package:to_do_application/features/user/domain/entities/user.dart';

part 'user_model.g.dart';

@collection
class UserIsarModel {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  String userID; //UserProfile에서는 uid를 넣음

  final String cipherText;
  final String nonce;
  final String mac;

  UserIsarModel({
    required this.userID,
    required this.cipherText,
    required this.nonce,
    required this.mac,
  });

  EncryptedData toEncryptedData() {
    return EncryptedData(cipherText: cipherText, nonce: nonce, mac: mac);
  }

  static UserIsarModel fromUser(
      {required User user, required EncryptedData encryptedData}) {
    return UserIsarModel(
      userID: user.userID,
      cipherText: encryptedData.cipherText,
      nonce: encryptedData.nonce,
      mac: encryptedData.mac,
    );
  }
}
