import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/presentation/widgets/clickable_animation.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:flutter/material.dart';

class CategorieShip extends StatelessWidget {
  const CategorieShip({
    super.key,
    required this.cat,
    required this.isSelected,
    this.onTap,
  });

  final bool isSelected;

  final String cat;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 15, bottom: 8),
      child: ClickableAnimation(
        onTap: () => onTap?.call(),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 5,
          ),
          decoration: ShapeDecoration(
            color: isSelected
                ? context.theme.colorScheme.secondary
                : context.theme.colorScheme.onSecondaryContainer,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            shadows: fixedShadow(context.theme.shadowColor),
          ),
          alignment: Alignment.center,
          child: Text(
            cat,
            style: context.theme.textTheme.bodyMedium?.copyWith(
              color: Colors.black,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }
}
