import 'package:flutter/material.dart';
import 'package:to_do_application/features/task/presentation/screens/eisenhower_page/eisenhower_area/eisenhower_container.dart';

class EisenhowerMatrix extends StatelessWidget {
  const EisenhowerMatrix({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: CustomPaint(
        // painter: AxisPainter(),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Padding(
              padding: EdgeInsets.only(
                left: 10,
                bottom: 10,
                right: 10,
                top: 10,
              ),
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,
                childAspectRatio: 1,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  EisenhowerContainer(
                    index: 2,
                    title: "Plan",
                    color: Color(0xFF4D96FF),
                  ),
                  EisenhowerContainer(
                    index: 1,
                    title: "Do",
                    color: Color(0xFFFF6B6B),
                  ),
                  EisenhowerContainer(
                    index: 4,
                    title: "Eliminate",
                    color: Color(0xFF6BCB77),
                  ),
                  EisenhowerContainer(
                    index: 3,
                    title: "Delegate",
                    color: Color(0xFFFFD93D),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

/*

class AxisPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey
      ..strokeWidth = 1.2 //선 두께
      ..strokeCap = StrokeCap.round //선의 끝부분 둥글게
      ..style = PaintingStyle.stroke;

    double leftMargin = 20.0;
    double rightMargin = 20.0;

    //1.y축 그리기
    //canvas.drawLine(시작점, 끝점, 붓의설정)
    canvas.drawLine(
        Offset(leftMargin, size.height), Offset(leftMargin, 0), paint);

    // var yPath = Path();
    // yPath.moveTo(leftMargin - 5, 10);
    // yPath.lineTo(leftMargin, 0);
    // yPath.lineTo(leftMargin + 5, 10);
    // canvas.drawPath(yPath, paint);

    canvas.drawLine(Offset(leftMargin, size.height),
        Offset(size.width - rightMargin, size.height), paint);

    // var xPath = Path();
    // //moveTo 움직이는 역할
    // xPath.moveTo(size.width - rightMargin - 10, size.height - 5);
    // //lineTo 그리는 역할
    // xPath.lineTo(size.width - rightMargin, size.height);
    // xPath.lineTo(size.width - rightMargin - 10, size.height + 5);
    // canvas.drawPath(xPath, paint);

    TextPainter(
      text: TextSpan(
        text: '중요도',
        style: TextStyle(
          color: Colors.grey[600],
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.2,
        ),
      ),
      textDirection: TextDirection.ltr,
    )
      ..layout()
      ..paint(canvas, Offset(leftMargin + 10, 0));

    TextPainter(
      text: TextSpan(
          text: '긴급도', style: TextStyle(color: Colors.black, fontSize: 12)),
      textDirection: TextDirection.ltr,
    )
      ..layout()
      ..paint(canvas, Offset(size.width - 40, size.height - leftMargin - 20));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

*/
