import 'package:dio/dio.dart';
// import 'package:get/get.dart';
// import '../../routes/app_routes.dart';

class ApiService {
  final Dio _dio = Dio(BaseOptions(baseUrl: 'https://mpsindramayu.com'));
  ApiService() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          return handler.next(options);
        },
        onResponse: (response, handler) {
          return handler.next(response);
        },
        onError: (error, handler) {
          // if (error.response?.statusCode == 401) {
          //   Get.offAllNamed(AppRoutes.onboarding);
          // }
          return handler.next(error);
        },
      ),
    );
  }

  Future<Map<String, dynamic>> getData(
    String endpoint, {
    Map<String, String>? payload,
    required Map<String, dynamic> headers,
  }) async {
    try {
      final response = await _dio.get(
        endpoint,
        data: payload,
        options: Options(headers: headers),
      );
      return response.data;
    } on DioException catch (e) {
      String message;
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        message = 'Koneksi timeout, coba lagi';
      } else if (e.type == DioExceptionType.badResponse) {
        final errorData = e.response?.data;
        if (errorData is Map<String, dynamic> &&
            errorData.containsKey('message')) {
          message = errorData['message'];
        } else if (errorData is Map<String, dynamic> &&
            errorData.containsKey('error')) {
          message = errorData['error'];
        } else {
          message = 'Terjadi kesalahan pada server';
        }
      } else if (e.type == DioExceptionType.unknown) {
        message = 'Tidak dapat terhubung ke server. Periksa koneksi Anda.';
      } else {
        message = 'Terjadi kesalahan: ${e.message}';
      }
      throw Exception(message);
    }
  }

  Future<Map<String, dynamic>> postData(
    String endpoint, {
    required Map<String, dynamic> payload,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.post(
        endpoint,
        data: payload,
        options: Options(headers: headers),
      );
      return response.data;
    } on DioException catch (e) {
      String message;
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        message = 'Koneksi timeout, coba lagi';
      } else if (e.type == DioExceptionType.badResponse) {
        final errorData = e.response?.data;
        if (errorData is Map<String, dynamic> &&
            errorData.containsKey('message')) {
          message = errorData['message'];
        } else if (errorData is Map<String, dynamic> &&
            errorData.containsKey('error')) {
          message = errorData['error'];
        } else {
          message = 'Terjadi kesalahan pada server';
        }
      } else if (e.type == DioExceptionType.unknown) {
        message = 'Tidak dapat terhubung ke server. Periksa koneksi Anda.';
      } else {
        message = 'Terjadi kesalahan: ${e.message}';
      }
      throw Exception(message);
    }
  }

  Future<Map<String, dynamic>> putData(
    String endpoint, {
    required Map<String, dynamic> payload,
    required Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.put(
        endpoint,
        data: payload,
        options: Options(headers: headers),
      );
      return response.data;
    } on DioException catch (e) {
      String message;
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        message = 'Koneksi timeout, coba lagi';
      } else if (e.type == DioExceptionType.badResponse) {
        final errorData = e.response?.data;
        if (errorData is Map<String, dynamic> &&
            errorData.containsKey('message')) {
          message = errorData['message'];
        } else if (errorData is Map<String, dynamic> &&
            errorData.containsKey('error')) {
          message = errorData['error'];
        } else {
          message = 'Terjadi kesalahan pada server';
        }
      } else if (e.type == DioExceptionType.unknown) {
        message = 'Tidak dapat terhubung ke server. Periksa koneksi Anda.';
      } else {
        message = 'Terjadi kesalahan: ${e.message}';
      }
      throw Exception(message);
    }
  }
}
