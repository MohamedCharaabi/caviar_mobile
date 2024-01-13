import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class ClickableAnimation extends HookWidget {
  const ClickableAnimation({
    required this.child,
    this.enabled = true,
    super.key,
    this.onTap,
    this.borderRadius,
  });

  final VoidCallback? onTap;
  final bool enabled;
  final Widget child;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final animationController = useAnimationController(
      duration: const Duration(milliseconds: 200),
    );
    final animation =
        Tween<double>(begin: 1, end: .9).animate(animationController);

    return InkWell(
      borderRadius: borderRadius,
      onTap: () {
        if (enabled) {
          animationController
              .forward()
              .whenComplete(animationController.reverse);
        }

        onTap?.call();
      },
      child: ScaleTransition(
        scale: animation,
        child: child,
      ),
    );
  }
}
