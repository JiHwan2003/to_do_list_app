import 'package:dartz/dartz.dart';
import 'package:to_do_application/core/failure/failure.dart';
import 'package:to_do_application/features/auth/domain/repositories/auth_repository.dart';

class IsLoggedInUseCase {
  final AuthRepository authRepository;

  IsLoggedInUseCase({required this.authRepository});

  Future<Either<Failure, String>> call() async {
    final result = await authRepository.isLoggedIn();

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
