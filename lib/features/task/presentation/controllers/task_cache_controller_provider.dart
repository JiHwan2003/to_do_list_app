import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/core/failure/technical_failure.dart';
import 'package:to_do_application/features/task/domain/entities/task.dart';
import 'package:to_do_application/features/task/domain/usecases/task_usecase_provider.dart';

final taskCacheControllerProvider =
    AsyncNotifierProvider<TaskCacheNotifier, List<Task>>(TaskCacheNotifier.new);

class TaskCacheNotifier extends AsyncNotifier<List<Task>> {
  @override
  Future<List<Task>> build() async {
    ref.keepAlive();
    return [];
  }

  /*-----------------------------------------------------------*/

  //1. [뿌리용] 이번 달 데이터를 불러와서 state(뿌리)에 고정
  Future<void> fetchCurrentMonthRoot() async {
    final now = DateTime.now();

    state = AsyncLoading<List<Task>>().copyWithPrevious(state);

    final usecase = ref.read(getTaskToIsarUseCaseProvider);
    final result = await usecase.call(year: now.year, month: now.month);

    result.fold(
      (failure) {
        if (failure is UnknownFailure) {}
        state = AsyncValue.error(failure, StackTrace.current);
      },
      (taskList) {
        state = AsyncValue.data(taskList);
      },
    );
  }

  /*-----------------------------------------------------------*/

  //2. [가지용] 특정 달 데이터를 DB에서 가져와 '반환'만 함 (state는 건드리지 않음)
  Future<List<Task>> fetchSpecificMonth({
    required int year,
    required int month,
  }) async {
    final usecase = ref.read(getTaskToIsarUseCaseProvider);
    final result = await usecase.call(year: year, month: month);

    return result.fold(
      (failure) => [],
      (taskList) => taskList,
    );
  }

  /*-----------------------------------------------------------*/

  Future<Task?> addTask(
    String title,
    int priority,
    DateTime startDate,
    DateTime endDate,
    String detailTask,
  ) async {
    state = AsyncLoading<List<Task>>().copyWithPrevious(state);
    final usecase = ref.read(addTaskUseCaseProvider);

    final result = await usecase.call(
      title: title,
      priority: priority,
      startDate: startDate,
      endDate: endDate,
      detailTask: detailTask,
    );

    return result.fold(
      (failure) {
        state = AsyncValue.error(failure, StackTrace.current);
        return null;
      },
      (task) {
        final now = DateTime.now();
        //이번달에 들어오는지 확인하는 로직
        if ((task.endDate.compareTo(DateTime(now.year, now.month, 1)) >= 0) &&
            (task.startDate.compareTo(DateTime(now.year, now.month + 1, 0)) <=
                0)) {
          if (state.hasValue) {
            state = AsyncValue.data([...state.value!, task]);
            return task;
          } else {
            state = AsyncValue.data([task]);
          }
        } else {
          state = AsyncValue.data([...state.value!]);
          return task;
        }
        return null;
      },
    );
  }

  Future<void> deleteTask({required String taskID}) async {
    state = AsyncLoading<List<Task>>().copyWithPrevious(state);

    final usecase = ref.read(deleteTaskUseCaseProvider);

    final result = await usecase.call(taskID: taskID);

    result.fold(
      (failure) {
        state = AsyncValue.error(failure, StackTrace.current);
      },
      (success) {
        final updatedList = (state.valueOrNull ?? [])
            .where((item) => item.taskID != taskID)
            .toList();
        state = AsyncValue.data(updatedList);
      },
    );
  }

  Future<Task?> statusToggle({required String taskID}) async {
    state = AsyncLoading<List<Task>>().copyWithPrevious(state);

    final usecase = ref.read(statueToggleUseCaseProvider);

    final result = await usecase.call(taskID: taskID);

    return result.fold(
      (failure) {
        state = AsyncValue.error(failure, StackTrace.current);
        if (failure is UnknownFailure) {}
        return null;
      },
      (task) {
        final currentState = state.valueOrNull ?? [];
        final updatedList = currentState.map((item) {
          return item.taskID == taskID ? task : item;
        }).toList();

        state = AsyncValue.data(updatedList);

        return task;
      },
    );
  }
}
