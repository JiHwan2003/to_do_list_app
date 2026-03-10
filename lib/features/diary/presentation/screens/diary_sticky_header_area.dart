import 'package:flutter/material.dart';
import 'package:to_do_application/features/diary/presentation/screens/diary_date_area.dart';

class DiaryStickyHeaderArea extends SliverPersistentHeaderDelegate {
  DiaryStickyHeaderArea();

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Column(
      children: [
        Container(
          height: 125,
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFFF2F2F2),
          ),
          child: DiaryDateArea(),
        ),
      ],
    );
  }

  @override
  double get maxExtent => 125;

  @override
  double get minExtent => 125;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      false;
}
