import 'package:flutter/material.dart';

class AddTaskSequenceArea extends StatelessWidget {
  final int index;
  final Color color;

  const AddTaskSequenceArea(
      {super.key, required this.index, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "일의 순서 : ",
          style: TextStyle(fontSize: 15),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withAlpha(26),
            shape: BoxShape.circle,
          ),
          child: Text(
            "$index",
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }
}
