import '../../models/user_model.dart';

abstract class UserLocalDataSource {
  Future<void> saveUserToIsar({required UserIsarModel userIsarModel});

  Future<UserIsarModel?> getUserToIsar({required String userID});

  Future<void> clearUserData();
}
