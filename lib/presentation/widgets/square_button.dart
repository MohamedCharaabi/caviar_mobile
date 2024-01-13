import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:flutter/material.dart';

class SquareButton extends StatelessWidget {
  const SquareButton({
    required this.width,
    required this.icon,
    this.color,
    this.iconColor,
    this.onPressed,
    super.key,
  });

  final double width;
  final IconData icon;
  final VoidCallback? onPressed;
  final Color? color;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        width: width,
        height: width,
        decoration: ShapeDecoration(
          color: color ?? context.theme.colorScheme.secondary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
          shadows: fixedShadow(context.theme.shadowColor),
        ),
        alignment: Alignment.center,
        child: Icon(
          icon,
          color: iconColor ?? Colors.black,
        ),
      ),
    );
  }
}
