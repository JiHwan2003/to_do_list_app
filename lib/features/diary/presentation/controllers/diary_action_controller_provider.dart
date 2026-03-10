import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/core/presentation/states/common_state.dart';
import 'package:to_do_application/features/diary/domain/usecases/diary_usecase_provider.dart';
import 'package:to_do_application/features/diary/presentation/states/diary_state.dart';

final diaryActionControllerProvider =
    AsyncNotifierProvider<DiaryActionNotifier, CommonState>(
        DiaryActionNotifier.new);

class DiaryActionNotifier extends AsyncNotifier<CommonState> {
  @override
  Future<CommonState> build() async {
    return DiaryInitialState();
  }

  Future<void> saveDiaryToIsar({
    required String title,
    required DateTime date,
    required String content,
  }) async {
    final usecase = ref.read(saveDiaryToIsarUseCaseProvider);

    final result =
        await usecase.call(title: title, date: date, content: content);

    result.fold(
      (failure) {
        state = AsyncValue.error(failure, StackTrace.current);
      },
      (success) {
        state = AsyncValue.data(SaveDiarySuccessState());
      },
    );
  }
}
