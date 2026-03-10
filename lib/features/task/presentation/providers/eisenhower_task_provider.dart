import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/features/task/domain/entities/task.dart';
import 'package:to_do_application/features/task/presentation/providers/task_ui_state_provider.dart';

//사용자가 지정하는 특정날짜를 관리하는 역할
final selectedDayProvider =
    StateProvider.autoDispose<DateTime>((ref) => DateTime.now());

final statusProvider = StateProvider.autoDispose<bool>((ref) => false);

//final eisenhowerMatrixProvider = StateProvider<int>((ref) => );

/*---------------------------------------------------*/

final dailyTaskProvider = Provider<List<Task>>(
  (ref) {
    final selectedDay = ref.watch(selectedDayProvider);
    final status = ref.watch(statusProvider);

    //ref.watch를 하면 바로 state에 접근하고 구독을 함
    final allTaskMap = ref.watch(taskUIProvider);

    final key = "${selectedDay.year} - ${selectedDay.month}";

    List<Task> monthlyTask = allTaskMap[key] ?? [];

    monthlyTask = monthlyTask.where((task) {
      return task.startDate.compareTo(selectedDay) <= 0 &&
          task.endDate.compareTo(selectedDay) >= 0;
    }).toList();

    return monthlyTask.where((task) => task.status == status).toList();
  },
);
