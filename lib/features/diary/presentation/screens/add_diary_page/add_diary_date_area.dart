import 'package:flutter/material.dart';
import 'package:scroll_date_picker/scroll_date_picker.dart';

class AddDiaryDateArea extends StatelessWidget {
  final ValueNotifier<DateTime> dateController;

  const AddDiaryDateArea({super.key, required this.dateController});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<DateTime>(
      valueListenable: dateController,
      builder: (context, date, _) {
        return Container(
          height: 50,
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.grey.withAlpha(128)),
            borderRadius: BorderRadius.circular(15),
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
                              selectedDate: dateController.value,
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
                                dateController.value = value;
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
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "${dateController.value.year}년 ${dateController.value.month}월 ${dateController.value.day}일",
                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
