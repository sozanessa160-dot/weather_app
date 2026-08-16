class ApiException implements Exception {
  final String messageKey;
  final String? details;

  const ApiException(this.messageKey, {this.details});

  @override
  String toString() => details ?? messageKey;
}

class NetworkException extends ApiException {
  NetworkException({String? details})
      : super('error.network', details: details);
}

class ServerException extends ApiException {
  final int? statusCode;

  ServerException({this.statusCode, String? details})
      : super('error.server', details: details);
}

class UnknownException extends ApiException {
  UnknownException({String? details})
      : super('error.general', details: details);
}
