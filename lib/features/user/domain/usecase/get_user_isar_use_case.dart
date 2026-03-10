import 'package:dartz/dartz.dart';
import 'package:to_do_application/core/failure/failure.dart';
import 'package:to_do_application/features/user/domain/entities/user.dart';
import '../repositories/user_repository.dart';

class GetUserIsarUseCase {
  final UserRepository userRepository;

  GetUserIsarUseCase({required this.userRepository});

  Future<Either<Failure, User>> call({required String userID}) async {
    final result = await userRepository.getUserToIsar(userID: userID);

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
