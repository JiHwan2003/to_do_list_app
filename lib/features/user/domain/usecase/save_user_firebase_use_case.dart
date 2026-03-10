import 'package:dartz/dartz.dart';
import 'package:to_do_application/core/failure/failure.dart';
import 'package:to_do_application/features/user/domain/entities/user.dart';
import 'package:to_do_application/features/user/domain/repositories/user_repository.dart';

class SaveUserFirebaseUseCase {
  final UserRepository userRepository;

  SaveUserFirebaseUseCase({required this.userRepository});

  Future<Either<Failure, Unit>> call({
    required String userID,
    required String email,
    required String name,
    required String nickname,
    required String phoneNum,
    required String birthDate,
    String? profilePhoto,
  }) async {
    final User user = User(
      userID: userID,
      email: email,
      name: name,
      nickname: nickname,
      birthDate: birthDate,
      phoneNum: phoneNum,
      profilePhoto: profilePhoto,
    );

    final result =
        await userRepository.saveUserToFirebase(user: user, userID: userID);

    return result.fold(
      (failure) {
        return Left(failure);
      },
      (success) {
        return Right(unit);
      },
    );
  }
}
