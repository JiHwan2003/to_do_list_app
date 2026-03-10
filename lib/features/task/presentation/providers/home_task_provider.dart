import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/features/task/domain/entities/task.dart';
import 'package:to_do_application/features/task/presentation/controllers/task_cache_controller_provider.dart';

final homeQuadrantProvider = StateProvider<int>((ref) => 1);

/*---------------------------------------------------*/

final homeTodayTaskProvider = Provider<List<Task>>(
  (ref) {
    final selectedDate = DateTime.now();

    final allTaskAsync = ref.watch(taskCacheControllerProvider);
    final allTasks = allTaskAsync.valueOrNull ?? [];

    return allTasks.where((task) {
      final bool date = task.startDate.compareTo(selectedDate) <= 0 &&
          task.endDate.compareTo(selectedDate) >= 0;
      return date;
    }).toList();
  },
);

final homePriorityTaskProvider = Provider<List<Task>>(
  (ref) {
    final selectedQuadrant = ref.watch(homeQuadrantProvider);
    final homeTodayTask = ref.watch(homeTodayTaskProvider);

    return homeTodayTask.where((task) {
      return selectedQuadrant == task.priority;
    }).toList();
  },
);

final homeStatusProvider = Provider<int>(
  (ref) {
    final homePriorityTask = ref.watch(homePriorityTaskProvider);

    return homePriorityTask
        .where(
          (task) {
            return task.status == true;
          },
        )
        .toList()
        .length;
  },
);
