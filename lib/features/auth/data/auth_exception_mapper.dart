import 'package:firebase_auth/firebase_auth.dart';
import 'package:to_do_application/core/failure/failure.dart';
import 'package:to_do_application/data/utils/core_exception_mapper.dart';
import 'package:to_do_application/features/auth/domain/failure/auth_failure.dart';

//datasources -> repository로 가는 길에 사용
Failure mapAuthExceptionToFailure(dynamic e) {
  if (e is FirebaseAuthException) {
    switch (e.code) {
      //로그인 시 발생할 수 있는 Failure
      case "user-not-found":
      case "wrong-password":
      case "invalid-credential":
      case "user-disabled":
        return LogInFailure();

      //회원가입 시 발생할 수 있는 Failure
      case "email-already-in-use":
        return RegisterFailure();

      default:
        return mapCoreExceptionToFailure(e);
    }
  }
  return mapCoreExceptionToFailure(e);
}
