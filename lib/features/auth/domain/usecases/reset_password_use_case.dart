import 'package:dartz/dartz.dart';
import 'package:to_do_application/core/failure/failure.dart';
import 'package:to_do_application/features/auth/domain/failure/auth_failure.dart';
import 'package:to_do_application/features/auth/domain/repositories/auth_repository.dart';

class ResetPasswordUseCase {
  final AuthRepository authRepository;

  ResetPasswordUseCase({required this.authRepository});

  Future<Either<Failure, Unit>> call({required String email}) async {
    //1.이메일 형식 확인
    final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (email.isEmpty) {
      return Left(
          AuthValidationFailure(emailFailure: ValidationFailureCode.empty));
    }
    if (!emailRegExp.hasMatch(email)) {
      return Left(AuthValidationFailure(
          emailFailure: ValidationFailureCode.invalidFormat));
    }

    final result = await authRepository.resetPassword(email: email);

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
