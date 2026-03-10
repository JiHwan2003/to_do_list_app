import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SelectedDateContainer extends StatefulWidget {
  const SelectedDateContainer({super.key});

  @override
  State<SelectedDateContainer> createState() => _SelectedDateContainerState();
}

class _SelectedDateContainerState extends State<SelectedDateContainer> {
  DateTime selectedDate = DateTime.now();

  bool isSameDate(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  @override
  void initState() {
    super.initState(); //가장 먼저 호출
    selectedDate = DateTime.now();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: EasyDateTimeLinePicker.itemBuilder(
        firstDate: DateTime(2000, 01, 01),
        lastDate: DateTime(2100, 12, 31),
        focusedDate: selectedDate,
        headerOptions: const HeaderOptions(headerType: HeaderType.none),
        onDateChange: (date) {
          setState(() {
            selectedDate = date;
          });
        },
        itemExtent: 64,
        itemBuilder: (context, date, isSelected, isDisabled, isToday, onTap) {
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedDate = date;
              });
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: isSameDate(selectedDate, date)
                      ? Colors.grey[500]!
                      : Colors.transparent,
                  width: 2.0,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(DateFormat('MMM').format(date)),
                  Text(
                    DateFormat('d').format(date),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(DateFormat('EEE').format(date)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
