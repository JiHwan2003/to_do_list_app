import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/core/presentation/states/common_state.dart';
import 'package:to_do_application/features/task/domain/usecases/task_usecase_provider.dart';
import 'package:to_do_application/features/task/presentation/states/task_state.dart';

final taskActionControllerProvider =
    AsyncNotifierProvider<TaskActionNotifier, CommonState>(
        TaskActionNotifier.new);

class TaskActionNotifier extends AsyncNotifier<CommonState> {
  //AsyncNotifier에서는 build()가 매개변수가 없어야 하지만
  //FamilyAsyncNotifier에서는 build에서 매개변수를 받을 수 있다
  //build()는 초기값을 다룬다.
  @override
  Future<CommonState> build() async {
    return InitialState();
  }

  Future<void> clearTaskData() async {
    final usecase = ref.read(clearTaskDataUseCaseProvider);

    final result = await usecase.call();

    result.fold(
      (failure) {
        state = AsyncValue.error(failure, StackTrace.current);
      },
      (success) {
        state = AsyncValue.data(ClearTaskDataSuccessState("초기화 성공"));
      },
    );
  }
}
