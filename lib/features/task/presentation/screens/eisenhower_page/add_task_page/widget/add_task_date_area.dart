import 'package:flutter/material.dart';
import 'package:scroll_date_picker/scroll_date_picker.dart';

class AddTaskDateArea extends StatelessWidget {
  final String title;
  final double height;
  final ValueNotifier<DateTime> controller;

  const AddTaskDateArea({
    super.key,
    required this.title,
    required this.height,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<DateTime>(
      valueListenable: controller,
      builder: (context, date, _) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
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
          child: InkWell(
            onTap: () {
              showModalBottomSheet(
                backgroundColor: Colors.white,
                context: context,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(30),
                  ),
                ),
                builder: (BuildContext context) {
                  return SafeArea(
                    child: Container(
                      height: 300,
                      padding: EdgeInsets.only(top: 8, left: 8, right: 8),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Align(
                            alignment: AlignmentGeometry.centerRight,
                            child: TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text("Done"),
                            ),
                          ),
                          Expanded(
                            child: ScrollDatePicker(
                              selectedDate: controller.value,
                              locale: Locale("ko"),
                              maximumDate: DateTime(2100, 12, 31),
                              scrollViewOptions: DatePickerScrollViewOptions(
                                year: ScrollViewDetailOptions(
                                  selectedTextStyle:
                                      TextStyle(fontWeight: FontWeight.normal),
                                  label: "년",
                                  margin: EdgeInsets.only(right: 14),
                                ),
                                month: ScrollViewDetailOptions(
                                  selectedTextStyle:
                                      TextStyle(fontWeight: FontWeight.normal),
                                  label: "월",
                                  margin: EdgeInsets.only(right: 14),
                                ),
                                day: ScrollViewDetailOptions(
                                  selectedTextStyle:
                                      TextStyle(fontWeight: FontWeight.normal),
                                  label: "일",
                                ),
                              ),
                              onDateTimeChanged: (DateTime value) {
                                controller.value = value;
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.calendar_month),
                    SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        title,
                        style: TextStyle(fontSize: 14),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                  ],
                ),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "${controller.value.year}년 ${controller.value.month}월 ${controller.value.day}일",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
