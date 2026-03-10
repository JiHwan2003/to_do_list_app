import 'dart:io';

abstract class UserRemoteDataSource {
  Future<void> saveUserToFirebase(
      {required Map<String, dynamic> mapData, required String userID});

  Future<Map<String, dynamic>?> getUserToFirebase({required String userID});

  Future<String> uploadImageAndGetURL(
      {required File file, required String fileName});
}
