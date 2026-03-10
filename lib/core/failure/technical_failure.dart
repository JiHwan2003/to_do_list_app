import 'package:to_do_application/core/failure/failure.dart';

abstract class TechnicalFailure extends Failure {
  final String message;
  TechnicalFailure([this.message = 'An unexpected error occurred.']);
}

// 1. 통신 및 네트워크 오류
class NetworkFailure extends TechnicalFailure {
  NetworkFailure([super.message = '인터넷 연결 상태를 확인해주세요.']);
}

// 2. 서버 및 시스템 오류 (4xx, 5xx)
class ServerFailure extends TechnicalFailure {
  final int? statusCode;

  ServerFailure([super.message = "서버 및 시스템 오류가 발생했습니다.", this.statusCode]);
}

// 3. 인증 및 권한 오류
class UnauthenticatedFailure extends TechnicalFailure {
  UnauthenticatedFailure([super.message = '로그인이 필요합니다.']);
}

class PermissionDeniedFailure extends TechnicalFailure {
  PermissionDeniedFailure([super.message = '인증 및 권한 오류가 발생했습니다.']);
}

class DataNotFoundFailure extends TechnicalFailure {
  DataNotFoundFailure([super.message = '해당 값을 찾을 수 없습니다.']);
}

class UnknownFailure extends TechnicalFailure {
  UnknownFailure([super.message = '알 수 없는 오류입니다.']);
}
