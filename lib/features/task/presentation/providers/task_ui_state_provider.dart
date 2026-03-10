import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/features/task/domain/entities/task.dart';
import 'package:to_do_application/features/task/presentation/controllers/task_cache_controller_provider.dart';

final taskUIProvider =
    StateNotifierProvider.autoDispose<TaskUINotifier, Map<String, List<Task>>>(
  (ref) {
    return TaskUINotifier(ref);
  },
);

class TaskUINotifier extends StateNotifier<Map<String, List<Task>>> {
  final Ref ref;

  TaskUINotifier(this.ref) : super({}) {
    _initializeFromRoot();
  }

  void _initializeFromRoot() {
    final key = "${DateTime.now().year} - ${DateTime.now().month}";

    if (state.containsKey(key)) return;

    final rootState = ref.read(taskCacheControllerProvider);
    rootState.whenData((taskList) {
      state = {...state, key: taskList};
    });
  }

  //1달씩 더 불러오는 메서드
  Future<void> loadMoreMonth({required int year, required int month}) async {
    final key = "$year - $month";

    if (state.containsKey(key)) return;

    final taskList = await ref
        .read(taskCacheControllerProvider.notifier)
        .fetchSpecificMonth(year: year, month: month);

    state = {...state, key: taskList};
  }

  //특정 날짜의 task를 가져오는 메서드
  List<Task> fetchSpecificDay({
    required int year,
    required int month,
    required int day,
  }) {
    final key = "$year - $month";

    if (state.containsKey(key)) {
      final taskList = state[key]!;

      final List<Task> resultList = [];

      for (int i = 0; i < taskList.length; i++) {
        final startDate = taskList[i].startDate;
        final endDate = taskList[i].endDate;

        final selectedDate = DateTime(year, month, day);

        //선택날짜가 시작날짜보다는 크거나 같고 끝나는 날짜보다는 작거나 같아야한다.
        if (selectedDate.compareTo(startDate) >= 0 &&
            selectedDate.compareTo(endDate) <= 0) {
          resultList.add(taskList[i]);
        }
      }
      return resultList;
    } else {
      return [];
    }
  }

  //특정 task를 추가하는 메서드
  Future<void> insertNewTask(
    String title,
    int priority,
    DateTime startDate,
    DateTime endDate,
    String detailTask,
  ) async {
    final taskAction = ref.read(taskCacheControllerProvider.notifier);

    final task = await taskAction.addTask(
        title, priority, startDate, endDate, detailTask);

    if (task == null) return;

    final monthList = _getMonthsInRange(startDate, endDate);

    final newState = Map<String, List<Task>>.from(state);

    for (final key in monthList) {
      final currentList = newState[key] ?? [];
      newState[key] = [...currentList, task];
    }
    state = newState;
  }

  //특정 메서드를 삭제하는 메서드
  Future<void> deleteTask({
    required DateTime startDate,
    required DateTime endDate,
    required String taskID,
  }) async {
    final taskAction = ref.read(taskCacheControllerProvider.notifier);
    await taskAction.deleteTask(taskID: taskID);

    final monthList = _getMonthsInRange(startDate, endDate);

    //기존 값 복사
    final newState = Map<String, List<Task>>.from(state);

    for (final month in monthList) {
      if (newState.containsKey(month)) {
        newState[month] = (newState[month] ?? [])
            .where((item) => item.taskID != taskID)
            .toList();
      }
    }

    state = newState;
  }

  //특정 메서드의 status를 바꾸는 메서드
  Future<void> statusToggle({
    required DateTime startDate,
    required DateTime endDate,
    required String taskID,
  }) async {
    final taskAction = ref.read(taskCacheControllerProvider.notifier);

    final newTask = await taskAction.statusToggle(taskID: taskID);

    if (newTask == null) {
      return;
    }

    final monthList = _getMonthsInRange(startDate, endDate);

    final newState = Map<String, List<Task>>.from(state);

    for (final month in monthList) {
      if (newState.containsKey(month)) {
        newState[month] = (newState[month] ?? []).map((item) {
          return item.taskID == taskID ? newTask : item;
        }).toList();
      }
    }

    state = newState;
  }

  //특정 범위 내의 달을 찾아서 반환해주는 메서드
  List<String> _getMonthsInRange(DateTime start, DateTime end) {
    List<String> months = [];

    DateTime temp = DateTime(start.year, start.month, 1);

    while (temp.isBefore(end) ||
        (temp.year == end.year && temp.month == end.month)) {
      months.add("${temp.year} - ${temp.month}");
      temp = DateTime(temp.year, temp.month + 1, 1);
    }
    return months;
  }
}
