import 'package:dio/dio.dart';
import 'package:hotely/core/exception/api_excpetions.dart';
import 'package:hotely/core/exception/app_exception.dart';
import 'package:hotely/core/services/shared_pref_service.dart';
import 'package:hotely/core/utils/api_constants.dart';
import 'package:hotely/core/utils/constants.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();

  late final Dio _dio;

  factory ApiService() {
    return _instance;
  }

  ApiService._internal() {
    _dio = Dio(BaseOptions(
      method: "POST",
      baseUrl: K_BASE_URL,
      headers: {
        'Content-Type': 'application/json',
        'authtoken': K_API_TOKEN,
        'visitortoken': SharedPref.instance.getString(K_VISITOR_TOKEN_KEY),
      },
      connectTimeout: const Duration(milliseconds: 30000),
    ));
  }

  Dio get dio => _dio;

  Future<T> post<T>({
    required Map<String, dynamic> data,
    required T Function(Map<String, dynamic> json) fromJson,
  }) async {
    try {
      final response = await _dio.post("", data: data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (response.data['status'] == true) {
          return fromJson(response.data['data']);
        } else {
          throw ApiException(message: response.data['message'] ?? 'Unknown API error');
        }
      } else {
        throw ApiException(message: 'HTTP error: ${response.statusCode}');
      }
    } on DioException catch (e) {
      _mapDioException(e);
      throw UnknownApiException(message: 'Unexpected network error occurred.');
    } catch (e) {
      throw ApiException(message: 'Unexpected error: ${e.toString()}');
    }
  }

  void _mapDioException(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      throw TimeoutException(message: 'Connection timed out. Please try again.');
    } else if (e.type == DioExceptionType.badResponse) {
      throw ServerException(message: 'Server returned an invalid response.');
    } else if (e.type == DioExceptionType.connectionError) {
      throw NetworkException(message: 'No internet connection.');
    } else if (e.type == DioExceptionType.cancel) {
      throw ApiException(message: 'Request was cancelled.');
    }
  }
}
