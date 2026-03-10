import 'dart:async';
import 'package:isar_community/isar.dart';
import 'package:to_do_application/features/user/data/datasources/interfaces/user_local_data_source.dart';
import 'package:to_do_application/features/user/data/models/user_model.dart';

class UserLocalDataSourceImpl implements UserLocalDataSource {
  final Isar isar;

  UserLocalDataSourceImpl({
    required this.isar,
  });

  @override
  //회원가입 시 사용, 정보 수정 시 사용
  Future<void> saveUserToIsar({required UserIsarModel userIsarModel}) async {
    await isar.writeTxn(() async {
      await isar.userIsarModels.put(userIsarModel);
    });
  }

  /*----------------------------------------------------*/

  @override
  Future<UserIsarModel?> getUserToIsar({required String userID}) async {
    final result =
        await isar.userIsarModels.filter().userIDEqualTo(userID).findFirst();

    return result;
  }

  @override
  Future<void> clearUserData() async {
    await isar.writeTxn(() async {
      await isar.userIsarModels.clear();
    });
  }
}
