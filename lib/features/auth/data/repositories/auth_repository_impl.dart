import 'package:dartz/dartz.dart';
import 'package:to_do_application/core/failure/failure.dart';
import 'package:to_do_application/core/failure/technical_failure.dart';
import 'package:to_do_application/features/auth/data/auth_exception_mapper.dart';
import 'package:to_do_application/features/auth/data/datasources/interfaces/auth_remote_data_source.dart';
import '../../domain/repositories/auth_repository.dart';

//repositoryImpl은 datasources에서 받은 값을
//비즈니스로직에서 이해하고 사용할 있게 오류나 예외들을 가공하는 역할을 한다
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource authRemoteDataSource;

  AuthRepositoryImpl({required this.authRemoteDataSource});

  @override
  Future<Either<Failure, String>> logIn(
      {required String email, required String password}) async {
    try {
      final result =
          await authRemoteDataSource.login(email: email, password: password);

      if (result == null) {
        return Left(DataNotFoundFailure());
      }

      return Right(result);
    } catch (e) {
      return Left(mapAuthExceptionToFailure(e));
    }
  }

  /*-----------------------------------------*/

  @override
  Future<Either<Failure, String>> register(
      {required String email, required String password}) async {
    try {
      final result =
          await authRemoteDataSource.register(email: email, password: password);

      if (result == null) {
        return Left(DataNotFoundFailure());
      }

      return Right(result);
    } catch (e) {
      return Left(mapAuthExceptionToFailure(e));
    }
  }

  /*-----------------------------------------*/

  @override
  Future<Either<Failure, Unit>> resetPassword({required String email}) async {
    try {
      await authRemoteDataSource.resetPassword(email: email);

      return Right(unit);
    } catch (e) {
      return Left(mapAuthExceptionToFailure(e));
    }
  }

  /*-----------------------------------------*/

  @override
  Future<Either<Failure, String>> isLoggedIn() async {
    try {
      final result = await authRemoteDataSource.isLoggedIn();

      if (result == null) {
        return Left(DataNotFoundFailure());
      }

      return Right(result);
    } catch (e) {
      return Left(mapAuthExceptionToFailure(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> logOut() async {
    try {
      await authRemoteDataSource.logOut();

      return Right(unit);
    } catch (e) {
      return Left(mapAuthExceptionToFailure(e));
    }
  }
}
