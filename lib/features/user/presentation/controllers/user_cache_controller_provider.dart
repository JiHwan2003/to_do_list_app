import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/core/presentation/states/common_state.dart';
import 'package:to_do_application/features/user/domain/usecase/user_use_case_provider.dart';
import 'package:to_do_application/features/user/presentation/states/user_state.dart';

final userCacheControllerProvider =
    AsyncNotifierProvider<UserCacheNotifier, CommonState>(
        UserCacheNotifier.new);

class UserCacheNotifier extends AsyncNotifier<CommonState> {
  @override
  Future<CommonState> build() async {
    return InitialState();
  }
  /*-----------------------------------------------*/

  Future<void> getUserToFirebase({required String userID}) async {
    state = AsyncValue.loading();
    final usecase = ref.read(getUserFirebaseUseCaseProvider);
    final result = await usecase.call(userID: userID);

    result.fold(
      (failure) {
        state = AsyncValue.error(failure, StackTrace.current);
      },
      (success) {
        state = AsyncValue.data(UserGetSuccessState(user: success));
      },
    );
  }

  /*-----------------------------------------------*/

  Future<void> getUserToIsar({required String userID}) async {
    state = AsyncValue.loading();
    final usecase = ref.read(getUserIsarUseCaseProvider);
    final result = await usecase.call(userID: userID);

    result.fold(
      (failure) => state = AsyncValue.error(failure, StackTrace.current),
      (success) {
        state = AsyncValue.data(UserGetSuccessState(user: success));

        ref.keepAlive();
      },
    );
  }
}
