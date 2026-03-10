import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/features/user/data/repositories/user_repository_provider.dart';
import 'package:to_do_application/features/user/domain/usecase/clear_user_data_use_case.dart';
import 'package:to_do_application/features/user/domain/usecase/get_user_isar_use_case.dart';
import 'package:to_do_application/features/user/domain/usecase/save_user_firebase_use_case.dart';
import 'package:to_do_application/features/user/domain/usecase/save_user_isar_use_case.dart';
import 'package:to_do_application/features/user/domain/usecase/upload_image_use_case.dart';

import 'get_user_firebase_use_case.dart';

final saveUserFirebaseUseCaseProvider =
    Provider<SaveUserFirebaseUseCase>((ref) {
  final userRepository = ref.read(userRepositoryProvider);
  return SaveUserFirebaseUseCase(userRepository: userRepository);
});

final saveUserIsarUseCaseProvider = Provider<SaveUserIsarUseCase>((ref) {
  final userRepository = ref.read(userRepositoryProvider);
  return SaveUserIsarUseCase(userRepository);
});

final uploadImageUsecaseProvider = Provider<UploadImageUseCase>((ref) {
  final userRepository = ref.read(userRepositoryProvider);
  return UploadImageUseCase(userRepository);
});

final getUserFirebaseUseCaseProvider = Provider<GetUserFirebaseUseCase>((ref) {
  final userRepository = ref.read(userRepositoryProvider);
  return GetUserFirebaseUseCase(userRepository: userRepository);
});

final getUserIsarUseCaseProvider = Provider<GetUserIsarUseCase>((ref) {
  final userRepository = ref.read(userRepositoryProvider);
  return GetUserIsarUseCase(userRepository: userRepository);
});

final clearUserDataUseCaseProvider = Provider<ClearUserDataUseCase>((ref) {
  final userRepository = ref.read(userRepositoryProvider);
  return ClearUserDataUseCase(userRepository: userRepository);
});
