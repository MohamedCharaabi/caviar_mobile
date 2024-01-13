import 'package:flutter/widgets.dart';

extension WidgetExtension on Widget {
  Widget hPadding(double value) => Padding(
        padding: EdgeInsets.symmetric(horizontal: value),
        child: this,
      );

  Widget vPadding(double value) => Padding(
        padding: EdgeInsets.symmetric(vertical: value),
        child: this,
      );
}
