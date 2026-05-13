class AppException implements Exception {
  final String message;
  final String? code;
  AppException(this.message, {this.code});

  @override String toString() => 'AppException: \$message';
}

class NetworkException    extends AppException { NetworkException(super.m); }
class UnauthorizedException extends AppException { UnauthorizedException(super.m); }
class ServerException     extends AppException { ServerException(super.m); }
