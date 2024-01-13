import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/presentation/features/onboarding/widgets/vertical_cut.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class LinearCut extends HookWidget {
  const LinearCut({this.animationController, super.key});
  final AnimationController? animationController;

  @override
  Widget build(BuildContext context) {
    final width = context.width;
    const duration = Duration(seconds: 2);
    return Stack(
      children: [
        ClipPath(
          clipper: LinearPageClipper(),
          child: Container(
            width: width,
            color: Colors.black,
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
                ),
              ],
            ),
          ),
        )
            .animate(
              controller: animationController,
              autoPlay: false,
            )
            .rotate(
              begin: 0,
              end: -.05,
              duration: duration,
              alignment: Alignment.topRight,
            )
            .slideY(
              delay: 500.milliseconds,
              begin: 0,
              end: 1.3,
              duration: duration,
            ),
        ClipPath(
          clipper: LinearPageClipperSecond(),
          child: Container(
            width: width,
            color: Colors.black,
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
                ),
              ],
            ),
          ),
        )
            .animate(
              controller: animationController,
              autoPlay: false,
            )
            .rotate(
                begin: 0,
                end: .08,
                duration: duration,
                alignment: const Alignment(-1, -1))
            .slideY(begin: 0, end: 1, duration: 4.seconds),
      ],
    );
  }
}

class LinearPageClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final width = size.width;
    final height = size.height;

    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(0, height * 0.7)
      ..lineTo(width, height * 0.3)
      ..lineTo(width, 0)
      ..close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => true;
}

class LinearPageClipperSecond extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final width = size.width;
    final height = size.height;

    final path = Path()
      ..moveTo(0, height * 0.69)
      ..lineTo(0, height)
      ..lineTo(width, height)
      ..lineTo(width, height * 0.29)
      ..close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => true;
}
