import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/presentation/features/auth/otp/widgets/otp_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class OtpForm extends HookWidget {
  const OtpForm({required this.onChanged, super.key});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final focusNode1 = useFocusNode();
    final focusNode2 = useFocusNode();
    final focusNode3 = useFocusNode();
    final focusNode4 = useFocusNode();
    context.loc.no_data_found;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: <Widget>[
        OtpField(
          onChanged: (String value) {
            if (value.isNotEmpty) {
              focusNode2.requestFocus();
            }
          },
          focusNode: focusNode1,
        ),
        OtpField(
          onChanged: (String value) {
            if (value.isNotEmpty) {
              focusNode3.requestFocus();
            }
          },
          focusNode: focusNode2,
        ),
        OtpField(
          focusNode: focusNode3,
          onChanged: (String value) {
            if (value.isNotEmpty) {
              focusNode4.requestFocus();
            }
          },
        ),
        OtpField(
          onChanged: (String value) {
            if (value.isEmpty) {
              focusNode3.requestFocus();
            }
          },
          focusNode: focusNode4,
        )
      ],
    );
  }
}
