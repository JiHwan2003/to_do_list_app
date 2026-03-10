import 'package:flutter/material.dart';

class AddDiaryTitleArea extends StatelessWidget {
  final TextEditingController titleController;

  const AddDiaryTitleArea({super.key, required this.titleController});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("제목"),
          SizedBox(height: 8),
          Container(
            height: 50,
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.withAlpha(128)),
              borderRadius: BorderRadius.circular(15),
            ),
            child: TextField(
              controller: titleController,
              decoration: InputDecoration(
                hintText: "일기 제목",
                hintStyle: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
