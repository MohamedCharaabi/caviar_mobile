import 'package:flutter/material.dart';

class ArticleItemPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Path path_0 = Path();
    path_0.moveTo(size.width * 0.9032374, size.height * 0.1719561);
    path_0.lineTo(size.width * 0.9053022, size.height * 0.1517909);
    path_0.cubicTo(
        size.width * 0.9130863,
        size.height * 0.07584316,
        size.width * 0.8888273,
        size.height * 0.002907368,
        size.width * 0.8567410,
        size.height * 0.005826982);
    path_0.lineTo(size.width * 0.4388489, size.height * 0.04385965);
    path_0.lineTo(size.width * 0.09316331, size.height * 0.01143056);
    path_0.cubicTo(
        size.width * 0.03364022,
        size.height * 0.005846684,
        size.width * -0.01026245,
        size.height * 0.1454660,
        size.width * 0.007392446,
        size.height * 0.2841982);
    path_0.lineTo(size.width * 0.02803050, size.height * 0.4463737);
    path_0.cubicTo(
        size.width * 0.03320266,
        size.height * 0.4870158,
        size.width * 0.03320259,
        size.height * 0.5305281,
        size.width * 0.02803029,
        size.height * 0.5711702);
    path_0.lineTo(size.width * 0.008363741, size.height * 0.7257053);
    path_0.cubicTo(
        size.width * -0.009561223,
        size.height * 0.8665561,
        size.width * 0.03592043,
        size.height * 1.007537,
        size.width * 0.09627554,
        size.height * 0.9982105);
    path_0.lineTo(size.width * 0.4820144, size.height * 0.9385965);
    path_0.lineTo(size.width * 0.8904892, size.height * 0.9987579);
    path_0.cubicTo(
        size.width * 0.9515108,
        size.height * 1.007746,
        size.width * 0.9969281,
        size.height * 0.8634667,
        size.width * 0.9775899,
        size.height * 0.7220368);
    path_0.lineTo(size.width * 0.9725468, size.height * 0.6850982);
    path_0.cubicTo(
        size.width * 0.9670360,
        size.height * 0.6448281,
        size.width * 0.9674460,
        size.height * 0.6011421,
        size.width * 0.9736978,
        size.height * 0.5615228);
    path_0.lineTo(size.width * 0.9930360, size.height * 0.4388754);
    path_0.cubicTo(
        size.width * 1.004417,
        size.height * 0.3667526,
        size.width * 0.9804101,
        size.height * 0.2908772,
        size.width * 0.9489137,
        size.height * 0.2994140);
    path_0.cubicTo(
        size.width * 0.9196331,
        size.height * 0.3073491,
        size.width * 0.8960863,
        size.height * 0.2416509,
        size.width * 0.9032374,
        size.height * 0.1719561);
    path_0.close();

    Paint paint_0_fill = Paint()..style = PaintingStyle.fill;
    paint_0_fill.color = Color(0xffD62D2E).withOpacity(1.0);
    canvas.drawPath(path_0, paint_0_fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
