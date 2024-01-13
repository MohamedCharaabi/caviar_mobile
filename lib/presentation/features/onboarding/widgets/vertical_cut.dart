import 'dart:developer';
import 'dart:math' as math;

import 'package:caviar/core/extensions/context.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class VerticalPageCut extends HookWidget {
  final AnimationController? animationController;

  const VerticalPageCut({this.animationController, super.key});

  @override
  Widget build(BuildContext context) {
    final width = context.width;

    final animation = useAnimation(
      Tween<double>(begin: 0, end: 1).animate(
        animationController != null
            ? CurvedAnimation(
                parent: animationController!,
                curve: Curves.slowMiddle,
              )
            : const AlwaysStoppedAnimation(1),
      ),
    );

    return ClipPath(
      clipper: PageClipper(animation: animation),
      child: Container(
        color: Colors.red,
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              width: width * .7,
              height: width * .7,
              decoration: const BoxDecoration(
                color: Colors.orange,
                shape: BoxShape.circle,
              ),
              child: CustomPaint(
                painter: OrangePainter(),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class OrangePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;
    final random = math.Random();
    for (var i = 0; i < 18; i++) {
      final randomPointX = random.nextInt(size.width.toInt()).toDouble();
      final randomPointY = random.nextInt(size.height.toInt()).toDouble();
      final randomOffset = Offset(randomPointX, randomPointY);

      final randomRadius = random.nextDouble() * 3;

      canvas.drawCircle(randomOffset, randomRadius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class PageClipper extends CustomClipper<Path> {
  PageClipper({required this.animation, super.reclip});

  final double animation;
  @override
  Path getClip(Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final width = size.width;
    final height = size.height;

    final leftTopPoint = Offset(
        0,
        animation > .99
            ? animation * height
            : animation > .2
                ? animation * (height / 2)
                : 0);
    final rightTopPoint = Offset(
        width,
        animation > .99
            ? animation * height
            : animation > .2
                ? animation * (height / 2)
                : 0);

    if (animation < .2) {
      final path = Path()
        ..moveTo(0, 0)
        ..lineTo(0, size.height)
        ..lineTo(size.width, size.height)
        // ..lineTo(
        //     // animation > .6 ?
        //     size.width + (animation * 100)
        //     // : size.width
        //     ,
        //     0)
        // ..quadraticBezierTo(
        //   size.width / 2,
        //   (size.height / 0.5) * animation,
        //   // animation > .6 ?
        //   -(animation * 100)
        //   //  : 0
        //   ,
        //   0,
        // )

        ..lineTo(rightTopPoint.dx, rightTopPoint.dy)
        ..lineTo(width * .65, 0)
        ..lineTo(width * .65, animation * height)
        // ..lineTo(center.dx, (height * animation) + (height * .1))
        ..lineTo(width * .35, animation * height)
        ..lineTo(width * .35, 0)
        ..close();
      return path;
    }

    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(0, size.height)
      ..lineTo(size.width, size.height)
      ..lineTo(rightTopPoint.dx, rightTopPoint.dy)
      ..quadraticBezierTo(
          width * .65, rightTopPoint.dy + 100, width * .65, animation * height)
      ..lineTo(width * .65, animation * height)
      ..lineTo(center.dx, (height * animation) + (height * .1))
      ..lineTo(width * .35, animation * height)
      ..quadraticBezierTo(
          width * .35, leftTopPoint.dy + 100, leftTopPoint.dx, leftTopPoint.dy)
      ..close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => true;
}
