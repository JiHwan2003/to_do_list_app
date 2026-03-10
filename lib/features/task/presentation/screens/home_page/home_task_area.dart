import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/features/task/presentation/providers/home_task_provider.dart';
import 'package:to_do_application/features/task/presentation/screens/home_page/home_task_container.dart';

class HomeTaskArea extends ConsumerWidget {
  const HomeTaskArea({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final taskState = ref.watch(homePriorityTaskProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: taskState.isEmpty
          ? Column(
              children: [
                SizedBox(height: 32),
                Center(
                  child: Text(
                    "할일이 없습니다",
                    style: TextStyle(fontSize: 24),
                  ),
                ),
              ],
            )
          : ListView.builder(
              padding: EdgeInsets.zero,
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: taskState.length,
              itemBuilder: (context, index) {
                final task = taskState[index];
                return HomeTaskContainer(
                  title: task.title,
                  startDate: task.startDate,
                  endDate: task.endDate,
                );
              },
            ),
    );
  }
}
