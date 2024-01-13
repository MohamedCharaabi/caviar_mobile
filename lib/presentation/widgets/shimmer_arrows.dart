import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

enum ArrowDirection { up, down, left, right }

class ShimmerArrows extends HookWidget {
  const ShimmerArrows({this.direction = ArrowDirection.down, super.key});
  final ArrowDirection direction;

  @override
  Widget build(BuildContext context) {
    final icon = Icon(
      direction == ArrowDirection.right
          ? Icons.keyboard_arrow_right
          : direction == ArrowDirection.left
              ? Icons.keyboard_arrow_left
              : direction == ArrowDirection.up
                  ? Icons.keyboard_arrow_up
                  : Icons.keyboard_arrow_down,
      color: Colors.white,
      size: 30,
    );

    final controller = useAnimationController(
      duration: const Duration(seconds: 1),
      lowerBound: -0.5,
      upperBound: 1.5,
    )..repeat(min: -0.5, max: 1.5, period: const Duration(seconds: 1));

    final scaleController = useAnimationController(
      duration: const Duration(seconds: 1),
      reverseDuration: const Duration(seconds: 1),
    )
      // ..reverse()
      ..repeat(
        reverse: true,
        min: 0,
        max: 1,
        period: const Duration(seconds: 1),
      );

    Gradient gradient() => LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: const [
            Colors.amberAccent,
            Color.fromARGB(255, 255, 230, 0),
            Colors.amber,
          ],
          stops: const [0.0, 0.3, 1],
          transform: _SlideGradientTransform(controller.value),
        );

    return AnimatedBuilder(
      animation: controller,
      builder: (_, child) {
        return ShaderMask(
          shaderCallback: (bounds) => gradient().createShader(bounds),
          child: child,
        );
      },
      child: (direction == ArrowDirection.right ||
              direction == ArrowDirection.left)
          ? Row(
              children: [
                for (var i = 3; i > 0; i--)
                  Align(widthFactor: .4, child: icon)
                      .animate(
                        // controller: scaleController,
                        // autoPlay: false,
                        delay: Duration(milliseconds: 100 * i),
                      )
                      .scaleXY(
                        begin: .8,
                        end: 1,
                        duration: const Duration(seconds: 1),
                        // delay: Duration(milliseconds: 100 * i),
                      ),
              ],
            )
          : Column(
              children: [
                Align(heightFactor: .4, child: icon),
                Align(heightFactor: .4, child: icon),
                Align(heightFactor: .4, child: icon),
              ],
            ),
    );
  }
}

class _SlideGradientTransform extends GradientTransform {
  const _SlideGradientTransform(this.percent);

  final double percent;

  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) =>
      Matrix4.translationValues(0, -(bounds.height * percent), 0);
}
