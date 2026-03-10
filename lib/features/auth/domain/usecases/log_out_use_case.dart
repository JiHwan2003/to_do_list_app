import 'package:dartz/dartz.dart';
import 'package:to_do_application/core/failure/failure.dart';
import 'package:to_do_application/features/auth/domain/repositories/auth_repository.dart';

class LogOutUseCase {
  final AuthRepository authRepository;

  LogOutUseCase({required this.authRepository});

  Future<Either<Failure, Unit>> call() async {
    final result = await authRepository.logOut();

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
