// // import 'package:dio/dio.dart';
// // import '../../../../core/network/dio_client.dart';
// // import '../models/user_model.dart';
// //
// // class ProfileRepository {
// //   final Dio _dio = DioClient().dio;
// //
// //   // Future<UserModel> getProfile() async {
// //   //   final response = await _dio.get("/users/profile");
// //   //   return UserModel.fromJson(response.data);
// //   // }
// //
// //   Future<UserModel> getProfile() async {
// //     final response = await _dio.get("/users/profile");
// //
// //     return UserModel.fromJson(
// //       response.data["data"]["user"],
// //     );
// //   }
// //
// //   Future<void> updateProfile({
// //     required String name,
// //     required String bio,
// //   }) async {
// //     await _dio.put(
// //       "/users/profile",
// //       data: {
// //         "name": name,
// //         "bio": bio,
// //       },
// //     );
// //   }
// //
// //   Future<void> logout() async {
// //     await _dio.post("/auth/logout");
// //   }
// // }
//
// import 'package:dio/dio.dart';
// import '../../../../core/network/dio_client.dart';
// import '../models/user_model.dart';
//
// class ProfileRepository {
//   final Dio _dio = DioClient().dio;
//
//   Future<UserModel> getProfile() async {
//     final response = await _dio.get("/users/profile");
//
//     return UserModel.fromJson(
//       response.data["data"]["user"],
//     );
//   }
//
//   Future<void> updateProfile({
//     required String name,
//     required String bio,
//   }) async {
//     await _dio.put(
//       "/users/profile",
//       data: {
//         "name": name,
//         "bio": bio,
//       },
//     );
//   }
//
//   Future<void> logout() async {
//     await _dio.post("/auth/logout");
//   }
// }
//
// import 'package:dio/dio.dart';
// import '../../../../core/network/dio_client.dart';
// import '../models/user_model.dart';
//
// class ProfileRepository {
//   final Dio _dio = DioClient().dio;
//
//   Future<UserModel> getProfile() async {
//     final response = await _dio.get("/users/profile");
//
//     // ✅ CORRECT PARSING BASED ON YOUR POSTMAN COLLECTION
//     final userJson = response.data["data"]["user"];
//
//     return UserModel.fromJson(userJson);
//   }
//
//   Future<void> updateProfile({
//     required String name,
//     required String bio,
//   }) async {
//     await _dio.put(
//       "/users/profile",
//       data: {
//         "name": name,
//         "bio": bio,
//       },
//     );
//   }
//
//   Future<void> logout() async {
//     await _dio.post("/auth/logout");
//   }
// }

import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../models/user_model.dart';

class ProfileRepository {
  final Dio _dio = DioClient().dio;

  Future<UserModel> getProfile() async {
    final response = await _dio.get("/users/profile");

    final userJson = response.data["data"]["user"];

    return UserModel.fromJson(userJson);
  }

  Future<void> updateProfile({
    required String name,
    required String bio,
  }) async {
    await _dio.put(
      "/users/profile",
      data: {
        "name": name,
        "bio": bio,
      },
    );
  }

  Future<void> logout() async {
    await _dio.post("/auth/logout");
  }
}