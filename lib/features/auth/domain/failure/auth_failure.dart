import 'package:to_do_application/core/failure/failure.dart';

enum ValidationFailureCode { empty, invalidFormat }

abstract class AuthFailure extends Failure {}

class AuthValidationFailure extends AuthFailure {
  final ValidationFailureCode? emailFailure;
  final ValidationFailureCode? passwordFailure;

  AuthValidationFailure({this.emailFailure, this.passwordFailure});
}

class LogInFailure extends AuthFailure {
  final String? message;

  LogInFailure({this.message});
}

class RegisterFailure extends AuthFailure {
  final String? message;

  RegisterFailure({this.message});
}

class ResetPasswordFailure extends AuthFailure {
  final String? message;

  ResetPasswordFailure({this.message});
}
