import 'package:dartz/dartz.dart';
import 'package:to_do_application/core/failure/failure.dart';

abstract class AuthRepository {
  Future<Either<Failure, String>> logIn(
      {required String email, required String password});

  Future<Either<Failure, String>> register(
      {required String email, required String password});

  Future<Either<Failure, Unit>> resetPassword({required String email});

  Future<Either<Failure, String>> isLoggedIn();

  Future<Either<Failure, Unit>> logOut();
}
