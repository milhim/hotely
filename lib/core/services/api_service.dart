import 'package:dio/dio.dart';
import 'package:hotely/core/exception/app_exception.dart';
import 'package:hotely/core/utils/api_constants.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();

  late final Dio _dio;

  factory ApiService() {
    return _instance;
  }

  ApiService._internal() {
    _dio = Dio(BaseOptions(
      baseUrl: K_BASE_URL,
      headers: {'Content-Type': 'application/json', 'authtoken': K_API_TOKEN},
      connectTimeout: const Duration(milliseconds: 15000),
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
      throw ApiException(message: e.message ?? 'Network error');
    } catch (e) {
      throw ApiException(message: 'Unexpected error: ${e.toString()}');
    }
  }
}
