import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:flutter/material.dart';

class BottomNavItem extends StatelessWidget {
  const BottomNavItem({
    required this.icon,
    required this.isSelected,
    required this.onTab,
    super.key,
  });
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTab;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          height: isSelected ? kBottomNavigationBarHeight - 12 : 0,
          width: isSelected ? kBottomNavigationBarHeight - 12 : 0,
          decoration: ShapeDecoration(
            color: isSelected
                ? context.theme.colorScheme.secondary
                : Colors.transparent,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
            shadows: isSelected ? fixedShadow(context.theme.shadowColor) : null,
          ),
        ),
        InkWell(
          onTap: onTab,
          child: SizedBox(
            height: kBottomNavigationBarHeight - 12,
            width: kBottomNavigationBarHeight - 12,
            child: Icon(icon, color: context.theme.colorScheme.onPrimary),
          ),
        )
      ],
    );
  }
}
