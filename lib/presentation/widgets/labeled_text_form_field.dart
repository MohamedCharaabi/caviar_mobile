import 'package:caviar/core/extensions/context.dart';
import 'package:flutter/material.dart';

class LabeledTextFormField extends StatelessWidget {
  const LabeledTextFormField({
    required this.label,
    super.key,
    this.controller,
    this.keyboardType,
    this.suffixWidget,
    this.readOnly = false,
    this.initialValue,
    this.onTap,
  });

  final String label;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final Widget? suffixWidget;
  final bool readOnly;
  final String? initialValue;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: context.theme.textTheme.bodyMedium,
        ),
        // const Gutter(),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          cursorColor: context.theme.colorScheme.secondary,
          keyboardType: keyboardType,
          readOnly: readOnly,
          initialValue: controller == null ? initialValue : null,
          style: context.theme.textTheme.titleSmall,
          onTap: onTap,
          decoration: InputDecoration(
            suffix: suffixWidget,
            suffixIconConstraints: const BoxConstraints(
              minWidth: 2,
              minHeight: 2,
            ),
            contentPadding:
                const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(55),
              borderSide:
                  BorderSide(color: context.theme.colorScheme.onPrimary),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(55),
              borderSide:
                  BorderSide(color: context.theme.colorScheme.secondary),
            ),
            fillColor: context.theme.colorScheme.background,
            filled: true,
          ),
        ),
      ],
    );
  }
}
