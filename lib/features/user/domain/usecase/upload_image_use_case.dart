import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:to_do_application/core/failure/failure.dart';
import 'package:to_do_application/features/user/domain/repositories/user_repository.dart';

class UploadImageUseCase {
  final UserRepository userRepository;

  UploadImageUseCase(this.userRepository);

  Future<Either<Failure, String>> call(
      {required File file, required String fileName}) async {
    final result = await userRepository.uploadImageAndGetURL(
        file: file, fileName: fileName);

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
