import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:flutter/material.dart';

class DefaultButton extends StatelessWidget {
  const DefaultButton({required this.text, super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 15),
      decoration: ShapeDecoration(
        color: context.theme.colorScheme.secondary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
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
