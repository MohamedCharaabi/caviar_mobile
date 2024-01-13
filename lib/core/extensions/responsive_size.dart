import 'package:caviar/core/extensions/context.dart';
import 'package:flutter/material.dart';

extension ResponsiveExtension on num {
  double adaptSize(BuildContext context) {
    final height = context.height;
    final width = context.width;
    return height < width ? height.toDoubleValue() : width.toDoubleValue();
  }
}

extension FormatExtension on double {
  /// Return a [double] value with formatted according to provided fractionDigits
  double toDoubleValue({int fractionDigits = 2}) {
    return double.parse(this.toStringAsFixed(fractionDigits));
  }
}
