abstract class Failure {
  Failure({required this.defaultMessage, required this.code});
  final String defaultMessage;
  final int code;
}

class UnknowFailure implements Failure {
  @override
  int get code => -1;

  @override
  String get defaultMessage => '';
}

class AuthenticationFailure implements Failure {
  @override
  int get code => 0;

  @override
  String get defaultMessage => '';
}

class AuthorizationFailure implements Failure {
  @override
  int get code => 300;

  @override
  String get defaultMessage => '';
}

class NoDataFailure implements Failure {
  @override
  int get code => 404;

  @override
  String get defaultMessage => '';
}

// connection exist but can't connect to server
class CantConnectToServerFailure implements Failure {
  @override
  int get code => 400;

  @override
  String get defaultMessage => '';
}

// connected to server but fail to generate the right data
class ServerSideFailure implements Failure {
  @override
  int get code => 500;

  @override
  String get defaultMessage => '';
}

// No connection to connect to server
class NoInternetConnectionFailure implements Failure {
  @override
  int get code => 600;

  @override
  String get defaultMessage => '';
}
