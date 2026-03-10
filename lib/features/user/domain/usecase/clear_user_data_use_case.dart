import 'package:dartz/dartz.dart';
import 'package:to_do_application/core/failure/failure.dart';
import 'package:to_do_application/features/user/domain/repositories/user_repository.dart';

class ClearUserDataUseCase {
  final UserRepository userRepository;

  ClearUserDataUseCase({required this.userRepository});

  Future<Either<Failure, Unit>> call() async {
    final result = await userRepository.clearUserData();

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
