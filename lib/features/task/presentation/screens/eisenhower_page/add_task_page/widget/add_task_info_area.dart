import 'package:flutter/material.dart';

class AddTaskInfoArea extends StatelessWidget {
  final double height;
  final TextEditingController controller;

  const AddTaskInfoArea({
    super.key,
    required this.height,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height * 0.2,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(30),
            blurRadius: 20,
            offset: Offset(0, 2),
          )
        ],
      ),
      child: TextField(
        minLines: null,
        maxLines: null, //자동으로 늘어남
        expands: true,
        textAlignVertical: TextAlignVertical.top,
        keyboardType: TextInputType.multiline,
        controller: controller,
        decoration: InputDecoration(
          hintText: "세부 정보",
          hintStyle: TextStyle(fontSize: 14, color: Colors.grey),
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.all(16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
