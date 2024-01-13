import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/domain/entities/failure/failure.dart';
import 'package:flutter/material.dart';

class FailureMessages {
  FailureMessages({required this.context});

  final BuildContext context;

  String convertFailureMessageToCurrentLocale(Failure failure) {
    switch (failure.code) {
      case 0:
        return _pleaseConnectFirst;

      case 300:
        return _youAreNotAuthorizedToContinue;
      case 404:
        return _noData;

      case 500:
        return _errorOccuredOnServerSide;
      case 400:
        return _couldNotConnectToServer;
      case 600:
        return _offlineError;
      default:
        return _anErrorOccuredPleaseTryAgain;
    }
  }

  String get _pleaseConnectFirst => context.loc.no_data_found;
  String get _youAreNotAuthorizedToContinue => context.loc.no_data_found;
  String get _anErrorOccuredPleaseTryAgain => context.loc.no_data_found;
  String get _noData => context.loc.no_data_found;
  String get _couldNotConnectToServer => context.loc.no_data_found;
  String get _errorOccuredOnServerSide => context.loc.no_data_found;
  String get _offlineError => context.loc.no_data_found;
}
