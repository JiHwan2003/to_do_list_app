import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/features/task/presentation/providers/eisenhower_task_provider.dart';

class StatusTabBar extends ConsumerWidget {
  const StatusTabBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        TextButton(
          onPressed: () {
            ref.read(statusProvider.notifier).state = false;
          },
          child: Text("진행 중"),
        ),
        TextButton(
          onPressed: () {
            ref.read(statusProvider.notifier).state = true;
          },
          child: Text("완료"),
        ),
      ],
    );
  }
}
