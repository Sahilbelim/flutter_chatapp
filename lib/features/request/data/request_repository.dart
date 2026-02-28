// import 'package:dio/dio.dart';
// import '../../../core/network/dio_client.dart';
//
// class RequestRepository {
//   final Dio _dio = DioClient().dio;
//
//   Future<List<dynamic>> getPendingRequests() async {
//     final response = await _dio.get("/requests/pending");
//     return response.data["data"]["requests"] ?? [];
//   }
//
//   Future<int> getPendingCount() async {
//     final response = await _dio.get("/requests/pending");
//     return response.data["results"] ?? 0;
//   }
//
//   Future<void> acceptRequest(String requestId) async {
//     await _dio.put("/requests/accept/$requestId");
//   }
//
//   Future<void> rejectRequest(String requestId) async {
//     await _dio.put("/requests/reject/$requestId");
//   }
// }

import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';

class RequestRepository {
  final Dio _dio = DioClient().dio;

  Future<List<dynamic>> getPendingRequests() async {
    final response = await _dio.get("/requests/pending");
    return response.data["data"]["requests"];
  }

  // Future<void> acceptRequest(String requestId) async {
  //   await _dio.put("/requests/accept/$requestId");
  // }
  Future<void> acceptRequest(String requestId) async {
    try {
      final response =
      await _dio.put("/requests/accept/$requestId");

      print("ACCEPT RESPONSE: ${response.data}");
    } on DioException catch (e) {
      print("ACCEPT ERROR: ${e.response?.data}");
      rethrow;
    }
  }
  Future<void> rejectRequest(String requestId) async {
    await _dio.put("/requests/reject/$requestId");
  }
}