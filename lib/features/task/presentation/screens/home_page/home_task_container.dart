import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/features/task/presentation/providers/home_task_provider.dart';

class HomeTaskContainer extends ConsumerStatefulWidget {
  final String title;
  final DateTime startDate;
  final DateTime endDate;

  const HomeTaskContainer({
    super.key,
    required this.title,
    required this.startDate,
    required this.endDate,
  });

  @override
  ConsumerState<HomeTaskContainer> createState() => _HomeTaskContainerState();
}

class _HomeTaskContainerState extends ConsumerState<HomeTaskContainer> {
  var value = false;

  @override
  Widget build(BuildContext context) {
    final quadrantState = ref.watch(homeQuadrantProvider);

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

    return Container(
      width: double.infinity,
      height: 75,
      margin: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(25),
            blurRadius: 15,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Checkbox(
            value: value,
            activeColor: selectColor(quadrantState),
            onChanged: (bool) {
              setState(() {
                value = !value;
              });
            },
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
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
                    "${widget.startDate.year}-${widget.startDate.month}-${widget.startDate.day} ~ ${widget.endDate.year}-${widget.endDate.month}-${widget.endDate.day}",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  )
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
