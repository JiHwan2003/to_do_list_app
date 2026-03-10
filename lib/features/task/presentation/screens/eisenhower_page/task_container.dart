import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:to_do_application/features/task/domain/entities/task.dart';
import 'package:to_do_application/features/task/presentation/providers/task_ui_state_provider.dart';

class TaskContainer extends ConsumerWidget {
  final Task task;

  const TaskContainer({
    super.key,
    required this.task,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Color selectColor(int num) {
      switch (num) {
        case 1:
          return Color(0xFFF28b82);

        case 2:
          return Color(0xFF81C995);

        case 3:
          return Color(0xFFFDD663);

        case 4:
          return Color(0xFFAECBFA);

        default:
          return Colors.white;
      }
    }

    return Slidable(
      key: ValueKey(task.taskID),
      endActionPane: ActionPane(
        extentRatio: 0.2,
        dismissible: DismissiblePane(onDismissed: () async {
          await ref.read(taskUIProvider.notifier).deleteTask(
                startDate: task.startDate,
                endDate: task.endDate,
                taskID: task.taskID,
              );
        }),
        motion: BehindMotion(),
        children: [
          CustomSlidableAction(
            onPressed: (context) {},
            backgroundColor: Colors.transparent,
            child: Container(
              margin: EdgeInsets.only(bottom: 16),
              child: GestureDetector(
                onTap: () {},
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.pink[300],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(
                      Icons.delete_forever,
                      size: 40,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      startActionPane: ActionPane(
        extentRatio: 0.2,
        dismissible: DismissiblePane(onDismissed: () async {
          await ref.read(taskUIProvider.notifier).statusToggle(
                startDate: task.startDate,
                endDate: task.endDate,
                taskID: task.taskID,
              );
        }),
        motion: BehindMotion(),
        children: [
          CustomSlidableAction(
            onPressed: (context) {},
            backgroundColor: Colors.transparent,
            child: Container(
              margin: EdgeInsets.only(bottom: 16),
              child: GestureDetector(
                onTap: () {},
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF4DB6AC),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(
                      Icons.task_alt,
                      size: 40,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      child: Container(
        width: double.infinity,
        height: 100,
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        margin: EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(25),
              blurRadius: 15,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              height: double.infinity,
              width: 10,
              decoration: BoxDecoration(
                color: selectColor(task.priority),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        task.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.calendar_month,
                        color: Colors.grey,
                        size: 14,
                      ),
                      SizedBox(width: 8),
                      Text(
                        "${task.startDate.year}-${task.startDate.month}-${task.startDate.day} ~ ${task.endDate.year}-${task.endDate.month}-${task.endDate.day}",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                      )
                    ],
                  ),
                  Text(
                    task.detailTask ?? "",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
