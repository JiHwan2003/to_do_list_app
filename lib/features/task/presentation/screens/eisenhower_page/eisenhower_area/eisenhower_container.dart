import 'package:flutter/material.dart';
import 'package:to_do_application/features/task/presentation/screens/eisenhower_page/add_task_page/add_task_page.dart';

class EisenhowerContainer extends StatelessWidget {
  final int index;
  final String title;
  final Color color;

  const EisenhowerContainer({
    super.key,
    required this.index,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: index,
      //transitionOnUserGestures: true,
      child: Material(
        color: Colors.transparent,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: color.withAlpha(52), width: 1.5),
            boxShadow: [
              BoxShadow(
                color: color.withAlpha(20),
                blurRadius: 15,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: Stack(
            children: [
              // 1. 숫자와 타이틀을 정중앙에 배치 (전체 영역 기준)
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min, // 콘텐츠 크기만큼만 차지
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: color.withAlpha(26),
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        "$index",
                        style: TextStyle(
                          color: color,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      title,
                      style: TextStyle(
                        color: Colors.grey[800],
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ],
                ),
              ),

              // 2. 더하기 버튼을 우측 상단에 고정
              Positioned(
                top: 2, // 상단 여백
                right: 2, // 우측 여백
                child: IconButton(
                  constraints: BoxConstraints(), //최소 크기 제한
                  padding: EdgeInsets.zero, //기본 여백 제거
                  onPressed: () => _navigateToPopup(context, index, color),
                  icon: Icon(
                    Icons.add,
                    color: Colors.grey,
                    size: 24,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void _navigateToPopup(BuildContext context, int index, Color color) {
  Navigator.push(
    context,
    PageRouteBuilder(
      opaque: false,
      barrierDismissible: true,
      barrierColor: Colors.black.withAlpha(128),
      transitionDuration: Duration(milliseconds: 400),
      reverseTransitionDuration: Duration(milliseconds: 400),
      pageBuilder: (context, animation, secondaryAnimation) {
        return AddTaskPage(index: index, color: color);
      },
    ),
  );
}
