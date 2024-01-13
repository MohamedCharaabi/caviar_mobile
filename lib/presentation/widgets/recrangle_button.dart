import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:flutter/material.dart';

class RectangleButton extends StatelessWidget {
  const RectangleButton({
    super.key,
    this.width,
    required this.text,
  });

  final double? width;
  final String text;

  @override
  Widget build(BuildContext context) {
    final w = width ?? context.width;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18),
      width: w,
      decoration: ShapeDecoration(
        color: context.theme.colorScheme.secondary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        shadows: fixedShadow(context.theme.shadowColor),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: context.theme.textTheme.bodyMedium
            ?.copyWith(color: Colors.black, fontSize: 18),
      ),
    );
  }
}
