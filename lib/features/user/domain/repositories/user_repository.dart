import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:to_do_application/core/failure/failure.dart';
import '../entities/user.dart';

abstract class UserRepository {
  Future<Either<Failure, Unit>> saveUserToFirebase(
      {required User user, required String userID});

  Future<Either<Failure, Unit>> saveUserToIsar({required User user});

  Future<Either<Failure, String>> uploadImageAndGetURL(
      {required File file, required String fileName});

  Future<Either<Failure, User>> getUserToFirebase({required String userID});

  Future<Either<Failure, User>> getUserToIsar({required String userID});

  Future<Either<Failure, Unit>> clearUserData();
}
