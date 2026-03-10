import 'package:flutter/material.dart';

class AddTaskTitleArea extends StatelessWidget {
  final String title;
  final GlobalKey formKey;
  final TextEditingController controller;

  const AddTaskTitleArea({
    super.key,
    required this.title,
    required this.formKey,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          hintText: title,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        validator: (String? value) {
          if (value == null || value.isEmpty) {
            return "$title을 입력하세요";
          }
          return null;
        },
      ),
    );
  }
}
