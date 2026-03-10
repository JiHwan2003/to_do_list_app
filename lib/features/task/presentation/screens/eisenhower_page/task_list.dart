import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/features/task/presentation/providers/eisenhower_task_provider.dart';
import 'package:to_do_application/features/task/presentation/screens/eisenhower_page/task_container.dart';

class TaskList extends ConsumerWidget {
  const TaskList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dailyTasks = ref.watch(dailyTaskProvider);

    return ListView.builder(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: dailyTasks.length,
      itemBuilder: (context, index) {
        final task = dailyTasks[index];
        return TaskContainer(task: task);
      },
    );
  }
}
