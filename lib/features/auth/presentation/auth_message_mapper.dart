import 'package:to_do_application/features/auth/domain/failure/auth_failure.dart';

String? mapAuthValidationCodeToMessage(
    ValidationFailureCode code, String fieldName) {
  return switch (code) {
    ValidationFailureCode.empty => "$fieldName을(를) 입력해주세요.",
    ValidationFailureCode.invalidFormat => "$fieldName의 형식이 잘못되었습니다.",
  };
}
