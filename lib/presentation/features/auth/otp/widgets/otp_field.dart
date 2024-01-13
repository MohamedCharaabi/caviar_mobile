import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/presentation/widgets/custom_container.dart';
import 'package:flutter/material.dart';

class OtpField extends StatelessWidget {
  const OtpField({required this.onChanged, required this.focusNode, super.key});

  final ValueChanged<String> onChanged;
  final FocusNode focusNode;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 53.15,
      height: 50,
      decoration: ShapeDecoration(
        color: context.theme.colorScheme.primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        shadows: fixedShadow(context.theme.shadowColor),
      ),
      child: TextField(
        focusNode: focusNode,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        cursorColor: Colors.white,
        style: context.theme.textTheme.bodySmall
            ?.copyWith(color: Colors.white, fontSize: 18),
        decoration: const InputDecoration(
          border: InputBorder.none,
          counterText: "",
          contentPadding: EdgeInsets.symmetric(horizontal: 15),
        ),
        maxLength: 1,
        onChanged: onChanged,
      ),
    );
  }
}
