import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:to_do_application/features/diary/presentation/screens/diary_container.dart';
import 'package:to_do_application/features/diary/presentation/screens/diary_sticky_header_area.dart';
import 'package:to_do_application/features/diary/presentation/screens/diary_header_area.dart';

class DiaryPage extends StatelessWidget {
  const DiaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.go("/addDiaryPage");
        },
        backgroundColor: Colors.black,
        child: Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
      backgroundColor: const Color(0xFFF2F2F2),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            DiaryHeaderArea(),
            SliverPersistentHeader(
              pinned: true,
              delegate: DiaryStickyHeaderArea(),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (_, i) => DiaryContainer(
                  title: '$i',
                ),
                childCount: 2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
