import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

extension ContextExtension on BuildContext {
  AppLocalizations get loc => AppLocalizations.of(this);

  String translateToCurrentLocale(String key) {
    final currentLocale = Localizations.localeOf(this).languageCode;
    loc.no_data_found;

    if (currentLocale == 'en') {
    } else if (currentLocale == 'fr') {
      return key;
    }
    // ar
    return key;
  }

  ThemeData get theme => Theme.of(this);

  double get height => MediaQuery.of(this).size.height;
  double get width => MediaQuery.of(this).size.width;
  double get statusBarHeight => MediaQuery.of(this).padding.top;

  bool get isSmallPhone => width <= 375 && height <= 667;
}
