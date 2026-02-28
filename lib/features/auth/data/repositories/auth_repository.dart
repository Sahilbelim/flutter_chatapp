import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../models/login_response.dart';

class AuthRepository {
  final Dio _dio = DioClient().dio;

  // Future<LoginResponse> login({
  //   required String email,
  //   required String password,
  // }) async {
  //   final response = await _dio.post(
  //     "/auth/login",
  //     data: {
  //       "email": email,
  //       "password": password,
  //     },
  //   );
  //
  //   return LoginResponse.fromJson(response.data);
  // }



  Future<LoginResponse> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        "/auth/login",
        data: {
          "email": email,
          "password": password,
        },
      );

      return LoginResponse.fromJson(response.data);
    } on DioException catch (e) {
      if (e.response != null) {
        final message = e.response?.data["message"] ??
            "Login failed. Please try again.";
        throw Exception(message);
      } else {
        throw Exception("Network error. Please check connection.");
      }
    }
  }

  Future<LoginResponse> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await _dio.post(
      "/auth/register",
      data: {
        "name": name,
        "email": email,
        "password": password,
      },
    );

    return LoginResponse.fromJson(response.data);
  }


}