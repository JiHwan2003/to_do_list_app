import 'dart:async';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:to_do_application/core/failure/failure.dart';
import 'package:to_do_application/core/failure/technical_failure.dart';

Failure mapCoreExceptionToFailure(dynamic e) {
  // A. Firebase SDK 고유의 Exception 처리
  if (e is FirebaseException) {
    switch (e.code) {
      case 'permission-denied':
        // 403 권한 오류
        return PermissionDeniedFailure('데이터 저장 권한이 없습니다.');

      case 'unauthenticated':
        // 401 인증 오류
        return UnauthenticatedFailure('로그인 상태를 확인해주세요.');

      case 'unavailable':
        // 503 서버 일시 중단
        return ServerFailure('Firebase 서비스가 일시적으로 중단되었습니다.');

      case 'not-found':
        // 404 리소스 없음
        return ServerFailure('요청한 리소스를 찾을 수 없습니다.');

      default:
        // 그 외 모든 Firebase 오류 (5xx 포함)
        return ServerFailure('Firebase 오류: ${e.message ?? '알 수 없는 서버 오류'}');
    }
  }

  // B. Dart/IO 및 네트워크 관련 Exception 처리
  else if (e is TimeoutException || e is SocketException) {
    // 0. 네트워크 연결 오류
    return NetworkFailure('네트워크 연결 상태를 확인하거나 잠시 후 다시 시도해주세요.');
  }

  // C. 그 외 모든 예상치 못한 Exception 처리
  else {
    // UnknownFailure (로깅 필요)
    return UnknownFailure('예상치 못한 시스템 오류: ${e.toString()}');
  }
}
