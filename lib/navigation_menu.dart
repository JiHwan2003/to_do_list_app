import 'package:flutter/material.dart';
import 'package:to_do_application/features/task/presentation/screens/eisenhower_page/eisenhower_page.dart';
import 'package:to_do_application/features/diary/presentation/screens/diary_page.dart';
import 'package:to_do_application/features/user/presentation/screens/information_page/info_page.dart';
import 'package:to_do_application/features/task/presentation/screens/home_page/home_page.dart';

class NavigationMenu extends StatefulWidget {
  const NavigationMenu({super.key});

  @override
  State<NavigationMenu> createState() => _NavigationMenuState();
}

class _NavigationMenuState extends State<NavigationMenu> {
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomePage(),
      const CalendarPage(),
      const DiaryPage(),
      const InfoPage(),
    ];

    return Scaffold(
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        child: BottomAppBar(
          height: 60,
          shape: const CircularNotchedRectangle(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                onPressed: () {
                  setState(() {
                    currentPage = 0;
                  });
                },
                icon: const Icon(Icons.home),
              ),
              IconButton(
                onPressed: () {
                  setState(() {
                    currentPage = 1;
                  });
                },
                icon: const Icon(Icons.calendar_month_rounded),
              ),
              IconButton(
                onPressed: () {
                  setState(() {
                    currentPage = 2;
                  });
                },
                icon: const Icon(Icons.menu_book_rounded),
              ),
              IconButton(
                onPressed: () {
                  setState(() {
                    currentPage = 3;
                  });
                },
                icon: const Icon(Icons.person),
              )
            ],
          ),
        ),
      ),
      body: pages[currentPage],
    );
  }
}
