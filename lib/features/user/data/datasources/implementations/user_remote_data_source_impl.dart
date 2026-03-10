import 'dart:async';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:to_do_application/features/user/data/datasources/interfaces/user_remote_data_source.dart';

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  FirebaseFirestore firestore;
  FirebaseStorage storage;

  UserRemoteDataSourceImpl({
    required this.firestore,
    required this.storage,
  });
  //회원가입 시 사용, 인터넷이 연결되어 있고 사용자의 정보가 바뀔 때 사용
  @override
  Future<void> saveUserToFirebase(
      {required Map<String, dynamic> mapData, required String userID}) async {
    await firestore.collection('users').doc(userID).set(mapData);
  }

  /*----------------------------------------------------*/

  //로그인 시
  @override
  Future<Map<String, dynamic>?> getUserToFirebase(
      {required String userID}) async {
    final docSnapshot = await firestore.collection('users').doc(userID).get();

    if (docSnapshot.exists == false) {
      return null;
    }
    return docSnapshot.data();
  }

  @override
  Future<String> uploadImageAndGetURL(
      {required File file, required String fileName}) async {
    TaskSnapshot snapshot = await storage.ref().child(fileName).putFile(file);

    String downloadURL = await snapshot.ref.getDownloadURL();

    return downloadURL;
  }
}
