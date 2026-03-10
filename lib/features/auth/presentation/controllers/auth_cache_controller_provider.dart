import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/core/presentation/states/common_state.dart';
import 'package:to_do_application/features/auth/domain/usecases/auth_use_case_provider.dart';
import 'package:to_do_application/features/auth/presentation/states/auth_state.dart';
import 'package:to_do_application/features/task/presentation/controllers/task_action_controller_provider.dart';
import 'package:to_do_application/features/task/presentation/controllers/task_cache_controller_provider.dart';
import 'package:to_do_application/features/user/presentation/controllers/user_action_controller_provider.dart';
import 'package:to_do_application/features/user/presentation/controllers/user_cache_controller_provider.dart';
import 'package:to_do_application/features/user/presentation/states/user_state.dart';

final authCacheControllerProvider =
    AsyncNotifierProvider<AuthCacheNotifier, CommonState>(
        AuthCacheNotifier.new);

class AuthCacheNotifier extends AsyncNotifier<CommonState> {
  @override
  Future<CommonState> build() async {
    return InitialState();
  }

  /*-----------------------------------------------*/
  Future<void> logIn({required String email, required String password}) async {
    state = AsyncValue.loading();
    final usecase = ref.read(logInUseCaseProvider);
    final result = await usecase.call(email: email, password: password);

    result.fold(
      (failure) {
        state = AsyncValue.error(failure, StackTrace.current);
      },
      (userID) async {
        await ref
            .read(userCacheControllerProvider.notifier)
            .getUserToFirebase(userID: userID);

        final user = ref.read(userCacheControllerProvider).maybeMap(
              data: (userState) {
                final commonState = userState.value;
                return commonState is UserGetSuccessState
                    ? commonState.user
                    : null;
              },
              orElse: () => null,
            );

        if (user != null) {
          await ref.read(userActionControllerProvider.notifier).saveUserToIsar(
                userID: userID,
                email: user.email,
                name: user.name,
                nickname: user.nickname,
                birthDate: user.birthDate,
                phoneNum: user.phoneNum,
              );
        }

        state = AsyncValue.data(LogInSuccessState(userID: userID));
      },
    );
  }

  /*-----------------------------------------------*/

  Future<void> register({
    required String email,
    required String password,
    required String name,
    required String nickname,
    required String phoneNum,
    required String birthDate,
  }) async {
    state = AsyncValue.loading();
    final authAction = ref.read(registerUseCaseProvider);
    final userAction = ref.read(userActionControllerProvider.notifier);

    final result = await authAction.call(email: email, password: password);

    await result.fold(
      (failure) {
        state = AsyncValue.error(failure, StackTrace.current);
      },
      (userID) async {
        //Isar DB에 저장
        await userAction.saveUserToIsar(
          userID: userID,
          email: email,
          name: name,
          nickname: nickname,
          birthDate: birthDate,
          phoneNum: phoneNum,
        );

        //Firebase DB에 저장
        await userAction.saveUserToFirebase(
          userID: userID,
          email: email,
          name: name,
          nickname: nickname,
          birthDate: birthDate,
          phoneNum: phoneNum,
        );

        state = AsyncValue.data(RegisterSuccessState(userID: userID));
      },
    );
  }

  /*-----------------------------------------------*/

  Future<void> isLoggedIn() async {
    state = AsyncValue.loading();
    final usecase = ref.read(isLoggedInUseCaseProvider);
    final result = await usecase.call();
    result.fold(
      (failure) {
        state = AsyncValue.error(failure, StackTrace.current);
      },
      (success) {
        state = AsyncValue.data(IsLoggedInSuccessState(userID: success));
      },
    );
  }

  /*-----------------------------------------------*/

  Future<void> logOut() async {
    state = AsyncValue.loading();
    final authAction = ref.read(logOutUseCaseProvider);

    final result = await authAction.call();

    result.fold(
      (failure) {
        state = AsyncValue.error(failure, StackTrace.current);
      },
      (success) async {
        //Isar DB애서 User데이터 초기화
        await ref.read(userActionControllerProvider.notifier).clearUserData();
        await ref.read(taskActionControllerProvider.notifier).clearTaskData();

        //riverPod의 state들을 초기화
        ref.invalidate(userActionControllerProvider);
        ref.invalidate(userCacheControllerProvider);

        ref.invalidate(taskActionControllerProvider);
        ref.invalidate(taskCacheControllerProvider);

        state = AsyncValue.data(InitialState());
      },
    );
  }
}
