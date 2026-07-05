import 'package:dio/dio.dart';
import '../constants/app_constants.dart';

class LanguageService {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: AppConstants.apiBaseUrl,
      connectTimeout: AppConstants.connectTimeout,
      receiveTimeout: AppConstants.receiveTimeout,
    ),
  );

  Future<Response> getLanguages() {
    return dio.get("/languages");
  }
}
