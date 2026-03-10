import 'package:flutter/material.dart';

class AddDiaryContentArea extends StatelessWidget {
  final TextEditingController contentController;

  const AddDiaryContentArea({super.key, required this.contentController});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("내용"),
          SizedBox(height: 8),
          Container(
            height: 400,
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.withAlpha(128)),
              borderRadius: BorderRadius.circular(15),
            ),
            child: TextField(
              minLines: null,
              maxLines: null,
              expands: true,
              textAlignVertical: TextAlignVertical.top,
              keyboardType: TextInputType.multiline,
              controller: contentController,
              decoration: InputDecoration(
                hintText: "자유롭게 작성해보세요.",
                hintStyle: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: EdgeInsets.all(16),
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
