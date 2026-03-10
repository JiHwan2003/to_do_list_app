import 'package:flutter/material.dart';

class AddTaskCategoryArea extends StatelessWidget {
  const AddTaskCategoryArea({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text("카테고리 : "),
      ],
    );
  }
}
