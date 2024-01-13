import 'package:flutter/material.dart';

class NextButtonCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width * 0.7746479, size.height * 0.04225014)
      ..cubicTo(
        size.width * 0.6126761,
        size.height * -0.04929915,
        size.width * 0.3943662,
        size.height * 0.04225239,
        size.width * 0.2887324,
        size.height * 0.1267606,
      )
      ..cubicTo(
        size.width * 0.1830986,
        size.height * 0.2112690,
        size.width * 0.05633803,
        size.height * 0.3873225,
        size.width * 0.07042254,
        size.height * 0.5070408,
      )
      ..cubicTo(
        size.width * 0.08450704,
        size.height * 0.6267592,
        size.width * 0.08450690,
        size.height * 0.7676028,
        size.width * 0.1619718,
        size.height * 0.8521113,
      )
      ..cubicTo(
        size.width * 0.2394366,
        size.height * 0.9366183,
        size.width * 0.5492958,
        size.height * 0.8309831,
        size.width * 0.6971831,
        size.height * 0.8309831,
      )
      ..cubicTo(
        size.width * 0.8450704,
        size.height * 0.8309831,
        size.width * 0.8802817,
        size.height * 0.5352085,
        size.width * 0.9154930,
        size.height * 0.4154901,
      )
      ..cubicTo(
        size.width * 0.9507042,
        size.height * 0.2957718,
        size.width * 0.9366197,
        size.height * 0.1337994,
        size.width * 0.7746479,
        size.height * 0.04225014,
      )
      ..close();

    final paint = Paint()
      ..style = PaintingStyle.fill
      ..color = const Color(0xffFCBD12);
    canvas
      ..drawShadow(path, Colors.black, 3, false)
      ..drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
