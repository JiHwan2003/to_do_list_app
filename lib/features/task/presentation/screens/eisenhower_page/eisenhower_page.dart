import 'package:flutter/material.dart';
import 'package:to_do_application/features/task/presentation/screens/eisenhower_page/eisenhower_header.dart';
import 'package:to_do_application/features/task/presentation/screens/eisenhower_page/eisenhower_area/eisenhower_matrix.dart';
import 'package:to_do_application/features/task/presentation/screens/eisenhower_page/status_tab_bar.dart';
import 'package:to_do_application/features/task/presentation/screens/eisenhower_page/task_list.dart';

class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;
    final double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CalendarHeader(height: height, width: width),
                EisenhowerMatrix(),
                StatusTabBar(),
                Divider(),
                SizedBox(height: 8),
                TaskList(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
