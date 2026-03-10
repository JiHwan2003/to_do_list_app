import 'package:dartz/dartz.dart';
import 'package:to_do_application/core/failure/failure.dart';
import 'package:to_do_application/features/auth/domain/failure/auth_failure.dart';
import 'package:to_do_application/features/auth/domain/repositories/auth_repository.dart';

class LogInUseCase {
  final AuthRepository authRepository;

  LogInUseCase({required this.authRepository});

  Future<Either<Failure, String>> call(
      {required String email, required String password}) async {
    //1.아이디 형태 확인
    final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (email.isEmpty) {
      return Left(
          AuthValidationFailure(emailFailure: ValidationFailureCode.empty));
    }

    //2.비밀번호 입력 여부 확인
    if (password.isEmpty) {
      return Left(
          AuthValidationFailure(passwordFailure: ValidationFailureCode.empty));
    }

    if (!emailRegExp.hasMatch(email)) {
      return Left(AuthValidationFailure(
          emailFailure: ValidationFailureCode.invalidFormat));
    }

    final result = await authRepository.logIn(email: email, password: password);

    return result.fold(
      (failure) {
        return Left(failure);
      },
      (success) {
        return Right(success);
      },
    );
  }
}
