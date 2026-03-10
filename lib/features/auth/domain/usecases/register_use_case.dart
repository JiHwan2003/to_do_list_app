import 'package:dartz/dartz.dart';
import 'package:to_do_application/core/failure/failure.dart';
import 'package:to_do_application/features/auth/domain/failure/auth_failure.dart';
import 'package:to_do_application/features/auth/domain/repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository authRepository;

  RegisterUseCase({required this.authRepository});

  Future<Either<Failure, String>> call(
      {required String email, required String password}) async {
    // 에러 메시지들을 임시로 담을 변수들
    ValidationFailureCode? emailError;
    ValidationFailureCode? passwordError;

    // 1. 이메일 검사
    final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (email.isEmpty) {
      emailError = ValidationFailureCode.empty;
    } else if (!emailRegExp.hasMatch(email)) {
      emailError = ValidationFailureCode.invalidFormat;
    }

    // 2. 비밀번호 검사 (가장 심각한 에러 하나만 담기 위해 else if 사용)
    if (password.isEmpty) {
      passwordError = ValidationFailureCode.empty;
    } else if (password.length < 8) {
      passwordError = ValidationFailureCode.invalidFormat;
    } else if (!password.contains(RegExp(r'[a-z]'))) {
      passwordError = ValidationFailureCode.invalidFormat;
    } else if (!password.contains(RegExp(r'\d'))) {
      passwordError = ValidationFailureCode.invalidFormat;
    }

    // 4. 🔥 하나라도 에러가 있다면 묶어서 반환
    if (emailError != null || passwordError != null) {
      return Left(AuthValidationFailure(
        emailFailure: emailError,
        passwordFailure: passwordError,
      ));
    }

    //3.회원가입한 이력이 있는지
    final register =
        await authRepository.register(email: email, password: password);

    return register.fold(
      (failure) {
        return Left(failure);
      },
      (success) {
        return Right(success);
      },
    );
  }
}
