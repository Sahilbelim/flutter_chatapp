// // // // import 'package:dio/dio.dart';
// // // // import '../../../../core/network/dio_client.dart';
// // // //
// // // // class SearchRepository {
// // // //   final Dio _dio = DioClient().dio;
// // // //
// // // //   Future<List<dynamic>> searchUsers(String query) async {
// // // //     final response = await _dio.get(
// // // //       "/users/search",
// // // //       queryParameters: {"q": query},
// // // //     );
// // // //
// // // //     return response.data["data"]["users"];
// // // //   }
// // // //
// // // //   Future<List<dynamic>> getAllUsers() async {
// // // //     final response = await _dio.get("/users/search?q=all");
// // // //
// // // //     return response.data["data"]["users"];
// // // //   }
// // // //
// // // //   Future<void> sendRequest(String userId) async {
// // // //     await _dio.post(
// // // //       "/requests/send",
// // // //       data: {"toUserId": userId},
// // // //     );
// // // //   }
// // // // }
// // //
// // // import 'package:dio/dio.dart';
// // // import '../../../../core/network/dio_client.dart';
// // //
// // // class SearchRepository {
// // //   final Dio _dio = DioClient().dio;
// // //
// // //   Future<List<dynamic>> searchUsers(String query) async {
// // //     final response = await _dio.get(
// // //       "/users/search",
// // //       queryParameters: {"q": query},
// // //     );
// // //
// // //     return response.data["data"]["users"];
// // //   }
// // //
// // //   Future<void> sendRequest(String userId) async {
// // //     await _dio.post(
// // //       "/requests/send",
// // //       data: {"toUserId": userId},
// // //     );
// // //   }
// // //
// // //   // Future<List<dynamic>> getAllUsers() async {
// // //   //   final response = await _dio.get("/users/search?q=abc");
// // //   //   // or create /users endpoint
// // //   //   return response.data["data"]["users"];
// // //   // }
// // //
// // //   Future<List<dynamic>> getAllUsers() async {
// // //     final response = await _dio.get("/users/search", queryParameters: {"q": "aaa"});
// // //     return response.data["data"]["users"];
// // //   }
// // // }
// //
// // import 'package:dio/dio.dart';
// // import '../../../../core/network/dio_client.dart';
// //
// // class SearchRepository {
// //   final Dio _dio = DioClient().dio;
// //
// //   Future<List<dynamic>> searchUsers(String query) async {
// //     final response = await _dio.get(
// //       "/users/search",
// //       queryParameters: {"q": query},
// //     );
// //
// //     return response.data["data"]["users"];
// //   }
// //
// //   /// ✅ PROPER ALL USERS ENDPOINT
// //   Future<List<dynamic>> getAllUsers() async {
// //     final response = await _dio.get("/users"); // 🔥 MAKE SURE backend has this
// //
// //     return response.data["data"]["users"];
// //   }
// //
// //   Future<void> sendRequest(String userId) async {
// //     await _dio.post(
// //       "/requests/send",
// //       data: {"toUserId": userId},
// //     );
// //   }
// // }
//
//
// import 'package:dio/dio.dart';
// import '../../../../core/network/dio_client.dart';
//
// class SearchRepository {
//   final Dio _dio = DioClient().dio;
//
//   Future<List<dynamic>> getAllUsers() async {
//     final response = await _dio.get("/users");
//     return response.data["data"]["users"];
//   }
//
//   Future<List<dynamic>> searchUsers(String query) async {
//     final response = await _dio.get(
//       "/users/search",
//       queryParameters: {"q": query},
//     );
//
//     return response.data["data"]["users"];
//   }
//
//   Future<void> sendRequest(String userId) async {
//     await _dio.post(
//       "/requests/send",
//       data: {"toUserId": userId},
//     );
//   }
// }

import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';

class SearchRepository {
  final Dio _dio = DioClient().dio;

  Future<List<dynamic>> getAllUsers() async {
    final response = await _dio.get("/users");
    return response.data["data"]["users"];
  }

  Future<List<dynamic>> searchUsers(String query) async {
    final response = await _dio.get(
      "/users/search",
      queryParameters: {"q": query},
    );
    return response.data["data"]["users"];
  }

  Future<void> sendRequest(String userId) async {
    await _dio.post(
      "/requests/send",
      data: {"toUserId": userId},
    );
  }

  Future<void> removeContact(String userId) async {
    await _dio.delete("/requests/remove/$userId");
  }
}