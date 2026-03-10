import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import '../interfaces/auth_remote_data_source.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth auth;

  AuthRemoteDataSourceImpl({required this.auth});

  /*------------------------------------------------*/

  @override
  Future<String?> login(
      {required String email, required String password}) async {
    final userCredential = await auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final User? user = userCredential.user;

    if (user == null) {
      return null;
    }

    final userID = user.uid;

    return userID;
  }

  /*------------------------------------------------*/

  //이메일 중복 회원가입 걸러내는 기능도 함
  @override
  Future<String?> register(
      {required String email, required String password}) async {
    final userCredential = await auth.createUserWithEmailAndPassword(
        email: email, password: password);

    final User? user = userCredential.user;

    if (user == null) {
      return null;
    }

    final userID = user.uid;
    return userID;
  }

  /*------------------------------------------------*/

  @override
  Future<void> resetPassword({required String email}) async {
    await auth.sendPasswordResetEmail(email: email);
  }

  /*------------------------------------------------*/

  @override
  Future<String?> isLoggedIn() async {
    final currentUser = auth.currentUser;

    if (currentUser == null) {
      return null;
    }

    final currentUserUID = currentUser.uid;

    return currentUserUID;
  }

  @override
  Future<void> logOut() async {
    await auth.signOut();
  }
}
