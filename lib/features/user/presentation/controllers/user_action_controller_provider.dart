import 'dart:async';
import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/core/failure/technical_failure.dart';
import 'package:to_do_application/core/presentation/states/common_state.dart';
import 'package:to_do_application/features/user/domain/usecase/user_use_case_provider.dart';
import 'package:to_do_application/features/user/presentation/controllers/user_cache_controller_provider.dart';
import 'package:to_do_application/features/user/presentation/states/user_state.dart';

final userActionControllerProvider =
    AsyncNotifierProvider<UserActionNotifier, CommonState>(
        UserActionNotifier.new);

class UserActionNotifier extends AsyncNotifier<CommonState> {
  @override
  Future<CommonState> build() async {
    return InitialState();
  }

  /*-----------------------------------------------*/

  Future<void> saveUserToFirebase({
    required String userID,
    required String email,
    required String name,
    required String nickname,
    required String birthDate,
    required String phoneNum,
    String? profilePhoto,
  }) async {
    state = AsyncValue.loading();
    final usecase = ref.read(saveUserFirebaseUseCaseProvider);
    final result = await usecase.call(
      userID: userID,
      email: email,
      name: name,
      nickname: nickname,
      birthDate: birthDate,
      phoneNum: phoneNum,
      profilePhoto: profilePhoto,
    );
    result.fold(
      (failure) {
        state = AsyncValue.error(failure, StackTrace.current);
      },
      (success) {
        state = AsyncValue.data(
            UserSaveSuccessState(message: 'user Firestore에 저장 성공'));
      },
    );
  }

  /*-----------------------------------------------*/

  Future<void> saveUserToIsar({
    required String userID,
    required String email,
    required String name,
    required String nickname,
    required String birthDate,
    required String phoneNum,
    String? profilePhoto,
  }) async {
    state = AsyncValue.loading();
    final usecase = ref.read(saveUserIsarUseCaseProvider);
    final result = await usecase.call(
      userID: userID,
      email: email,
      name: name,
      nickname: nickname,
      birthDate: birthDate,
      phoneNum: phoneNum,
    );

    result.fold(
      (failure) {
        state = AsyncValue.error(failure, StackTrace.current);
      },
      (success) {
        state =
            AsyncValue.data(UserSaveSuccessState(message: 'user Isar 저장 성공'));
      },
    );
  }

  /*-----------------------------------------------*/

  Future<void> uploadImageAndGetURL({required File file}) async {
    final uploadImage = ref.read(uploadImageUsecaseProvider);

    final fileName = 'images/${DateTime.now().millisecondsSinceEpoch}.png';

    final result = await uploadImage.call(file: file, fileName: fileName);

    result.fold(
      (failure) {},
      (success) {
        final fileURL = success;

        final userState = ref.read(userCacheControllerProvider);

        userState.whenData(
          (commonState) async {
            if (commonState is UserGetSuccessState) {
              await ref
                  .read(userActionControllerProvider.notifier)
                  .saveUserToIsar(
                    userID: commonState.user.userID,
                    email: commonState.user.email,
                    name: commonState.user.name,
                    nickname: commonState.user.nickname,
                    birthDate: commonState.user.birthDate,
                    phoneNum: commonState.user.phoneNum,
                    profilePhoto: fileURL,
                  );
            }
          },
        );
      },
    );
  }

  /*-----------------------------------------------*/

  Future<void> clearUserData() async {
    state = AsyncValue.loading();

    final usecase = ref.read(clearUserDataUseCaseProvider);

    final result = await usecase.call();

    result.fold(
      (failure) {
        if (failure is UnknownFailure) {}
        state = AsyncValue.error(failure, StackTrace.current);
      },
      (success) {
        state =
            AsyncValue.data(ClearUserDataSuccessState(message: "유저 데이터 삭제 성공"));
      },
    );
  }
}
