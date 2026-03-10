import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/core/presentation/states/common_state.dart';
import 'package:to_do_application/features/auth/domain/usecases/auth_use_case_provider.dart';
import 'package:to_do_application/features/auth/presentation/states/auth_state.dart';

final authActionControllerProvider =
    AsyncNotifierProvider<AuthActionNotifier, CommonState>(
        AuthActionNotifier.new);

class AuthActionNotifier extends AsyncNotifier<CommonState> {
  @override
  Future<CommonState> build() async {
    return InitialState();
  }

  /*-----------------------------------------------*/

  Future<void> resetPassword({required String email}) async {
    state = AsyncValue.loading();
    final usecase = ref.read(resetPasswordUseCaseProvider);
    final result = await usecase.call(email: email);

    result.fold(
      (failure) {
        state = AsyncValue.error(failure, StackTrace.current);
      },
      (success) {
        state = AsyncValue.data(ResetPasswordSuccessState());
      },
    );
  }
}
