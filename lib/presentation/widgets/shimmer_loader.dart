import 'package:flutter/material.dart';

const defaultColor = Color(0xFFE0E0E0);

class ShimmerLoader extends StatelessWidget {
  const ShimmerLoader({
    super.key,
    this.width = 50,
    this.height = 15,
    this.radius = 12,
    this.color = defaultColor,
  });

  final double width;
  final double height;
  final double radius;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: ShapeDecoration(
        color: color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }
}
