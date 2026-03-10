import 'dart:async';
import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:to_do_application/core/failure/failure.dart';
import 'package:to_do_application/data/encryption/encryption_service.dart';
import 'package:to_do_application/core/failure/technical_failure.dart';
import 'package:to_do_application/features/user/data/datasources/interfaces/user_local_data_source.dart';
import 'package:to_do_application/features/user/data/datasources/interfaces/user_remote_data_source.dart';
import 'package:to_do_application/features/user/data/models/user_firestore_model.dart';
import 'package:to_do_application/features/user/data/user_exception_mapper.dart';
import 'package:to_do_application/features/user/domain/entities/user.dart';
import 'package:to_do_application/features/user/domain/repositories/user_repository.dart';
import '../models/user_model.dart';

class UserRepositoryImpl implements UserRepository {
  final UserLocalDataSource userLocalDataSource;

  final UserRemoteDataSource userRemoteDataSource;

  final EncryptionService encryptionService;

  UserRepositoryImpl({
    required this.userLocalDataSource,
    required this.userRemoteDataSource,
    required this.encryptionService,
  });

  /*------------------------------------------------*/

  //회원가입 시 또는 로그인 사용
  @override
  Future<Either<Failure, Unit>> saveUserToFirebase(
      {required User user, required String userID}) async {
    try {
      //1.User 타입의 객체를 DTO객체로
      final userModel = UserFirestoreModel.fromUser(user: user);

      //2.DTO객체를 map타입의 객체로
      final mapData = userModel.toJson();

      //3.저장
      await userRemoteDataSource.saveUserToFirebase(
          mapData: mapData, userID: userID);

      return Right(unit);
    } catch (e) {
      return Left(mapUserExceptionToFailure(e));
    }
  }

  /*------------------------------------------------*/

  @override
  Future<Either<Failure, Unit>> saveUserToIsar({required User user}) async {
    try {
      final encryptedData =
          await encryptionService.encrypt(mapData: user.toJson());

      final userIsarModel =
          UserIsarModel.fromUser(user: user, encryptedData: encryptedData);

      await userLocalDataSource.saveUserToIsar(userIsarModel: userIsarModel);

      return Right(unit);
    } catch (e) {
      return Left(mapUserExceptionToFailure(e));
    }
  }

  /*------------------------------------------------*/

  @override
  Future<Either<Failure, String>> uploadImageAndGetURL(
      {required File file, required String fileName}) async {
    try {
      final url = await userRemoteDataSource.uploadImageAndGetURL(
          file: file, fileName: fileName);
      return Right(url);
    } catch (e) {
      return Left(mapUserExceptionToFailure(e));
    }
  }

  /*------------------------------------------------*/

  @override
  Future<Either<Failure, User>> getUserToFirebase(
      {required String userID}) async {
    try {
      final json = await userRemoteDataSource.getUserToFirebase(userID: userID);

      if (json == null) {
        return Left(DataNotFoundFailure());
      }

      final userFirestoreModel = UserFirestoreModel.fromJson(json: json);

      final user = userFirestoreModel.toUser();

      return Right(user);
    } catch (e) {
      return Left(mapUserExceptionToFailure(e));
    }
  }

  /*------------------------------------------------*/

  @override
  Future<Either<Failure, User>> getUserToIsar({required String userID}) async {
    try {
      final userIsarModel =
          await userLocalDataSource.getUserToIsar(userID: userID);

      if (userIsarModel == null) {
        return Left(DataNotFoundFailure());
      }

      final mapDataUser = await encryptionService.decrypt(
          encryptedData: userIsarModel.toEncryptedData());

      final user = User.fromJson(mapDataUser);

      return Right(user);
    } catch (e) {
      return Left(mapUserExceptionToFailure(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> clearUserData() async {
    try {
      await userLocalDataSource.clearUserData();

      return Right(unit);
    } catch (e) {
      return Left(mapUserExceptionToFailure(e));
    }
  }
}
