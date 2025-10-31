abstract class AppException implements Exception {
  final String message;

  AppException({required this.message});
}

class AuthException extends AppException {
  AuthException({required super.message});
}

class ApiException extends AppException {
  ApiException({required super.message});
}

class HomeException extends AppException {
  HomeException({required super.message});
}
