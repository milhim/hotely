import 'package:hotely/core/exception/app_exception.dart';

class NetworkException extends ApiException {
  NetworkException({required super.message});
}

class TimeoutException extends ApiException {
  TimeoutException({required super.message});
}

class ServerException extends ApiException {
  ServerException({required super.message});
}

class UnknownApiException extends ApiException {
  UnknownApiException({required super.message});
}
