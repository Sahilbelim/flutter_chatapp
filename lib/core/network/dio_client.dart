// // import 'package:dio/dio.dart';
// // import '../config/app_config.dart';
// // import 'token_storage.dart';
// //
// // class DioClient {
// //   final Dio dio = Dio(
// //     BaseOptions(
// //       baseUrl: AppConfig.baseUrl,
// //       connectTimeout: const Duration(seconds: 10),
// //       receiveTimeout: const Duration(seconds: 10),
// //     ),
// //   );
// //
// //   DioClient() {
// //     dio.interceptors.add(
// //       InterceptorsWrapper(
// //         onRequest: (options, handler) async {
// //           final token = await TokenStorage.getToken();
// //           if (token != null) {
// //             options.headers["Authorization"] = "Bearer $token";
// //           }
// //           return handler.next(options);
// //         },
// //       ),
// //     );
// //   }
// // }
// // import 'package:dio/dio.dart';
// // import '../config/app_config.dart';
// // import 'token_storage.dart';
// //
// // class DioClient {
// //   final Dio dio;
// //
// //   DioClient()
// //       : dio = Dio(
// //     BaseOptions(
// //       baseUrl: AppConfig.baseUrl,
// //       connectTimeout: const Duration(seconds: 10),
// //       receiveTimeout: const Duration(seconds: 10),
// //     ),
// //   ) {
// //     dio.interceptors.add(
// //       InterceptorsWrapper(
// //
// //         /// 🔹 Attach Token Automatically
// //         onRequest: (options, handler) async {
// //           final token = await TokenStorage.getToken();
// //
// //           if (token != null) {
// //             options.headers["Authorization"] = "Bearer $token";
// //           }
// //
// //           return handler.next(options);
// //         },
// //
// //         /// 🔹 Handle Errors Globally
// //         onError: (DioException error, handler) async {
// //
// //           // 🔥 If Unauthorized → clear token
// //           if (error.response?.statusCode == 401) {
// //             await TokenStorage.clearToken();
// //           }
// //
// //           return handler.next(error);
// //         },
// //       ),
// //     );
// //   }
// // }
//
// import 'package:dio/dio.dart';
// import 'package:go_router/go_router.dart';
// import '../config/app_config.dart';
// import 'token_storage.dart';
// import '../router/app_router.dart';
//
// class DioClient {
//   final Dio dio;
//
//   DioClient()
//       : dio = Dio(
//     BaseOptions(
//       baseUrl: AppConfig.baseUrl,
//       connectTimeout: const Duration(seconds: 10),
//       receiveTimeout: const Duration(seconds: 10),
//     ),
//   ) {
//     dio.interceptors.add(
//       InterceptorsWrapper(
//         onRequest: (options, handler) async {
//           final token = await TokenStorage.getToken();
//
//           if (token != null) {
//             options.headers["Authorization"] = "Bearer $token";
//           }
//
//           return handler.next(options);
//         },
//
//         onError: (DioException error, handler) async {
//
//           if (error.response?.statusCode == 401) {
//
//             await TokenStorage.clearToken();
//
//             // 🔥 Force redirect to login
//             AppRouter.router.go("/login");
//           }
//
//           return handler.next(error);
//         },
//       ),
//     );
//   }
// // }
//
// import 'package:dio/dio.dart';
// import '../config/app_config.dart';
// import 'token_storage.dart';
// import '../router/app_router.dart';
//
// class DioClient {
//   final Dio dio;
//
//   DioClient()
//       : dio = Dio(
//     BaseOptions(
//       baseUrl: AppConfig.baseUrl,
//       connectTimeout: const Duration(seconds: 10),
//       receiveTimeout: const Duration(seconds: 10),
//     ),
//   ) {
//
//     dio.interceptors.add(
//       InterceptorsWrapper(
//
//         onRequest: (options, handler) async {
//           final token = await TokenStorage.getToken();
//
//           if (token != null) {
//             options.headers["Authorization"] = "Bearer $token";
//           }
//
//           return handler.next(options);
//         },
//
//         onError: (DioException error, handler) async {
//
//           if (error.response?.statusCode == 401) {
//
//             await TokenStorage.clearToken();
//
//             // Force redirect
//             AppRouter.router.go("/login");
//           }
//
//           return handler.next(error);
//         },
//       ),
//     );
//   }
// }
//
// import 'package:dio/dio.dart';
// import '../config/app_config.dart';
// import 'token_storage.dart';
//
// class DioClient {
//   final Dio dio;
//
//   DioClient()
//       : dio = Dio(
//     BaseOptions(
//       baseUrl: AppConfig.baseUrl,
//       connectTimeout: const Duration(seconds: 10),
//       receiveTimeout: const Duration(seconds: 10),
//     ),
//   ) {
//     dio.interceptors.add(
//       InterceptorsWrapper(
//         onRequest: (options, handler) async {
//           final token = await TokenStorage.getToken();
//
//           if (token != null) {
//             options.headers["Authorization"] = "Bearer $token";
//           }
//
//           return handler.next(options);
//         },
//
//         onError: (DioException error, handler) async {
//           // ❌ DO NOT auto logout here
//           return handler.next(error);
//         },
//       ),
//     );
//   }
// }

import 'package:dio/dio.dart';
import '../config/app_config.dart';
import 'token_storage.dart';

class DioClient {
  late final Dio dio;

  DioClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          "Content-Type": "application/json",
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(

        /// ✅ Attach token automatically
        onRequest: (options, handler) async {
          final token = await TokenStorage.getToken();

          if (token != null && token.isNotEmpty) {
            options.headers["Authorization"] = "Bearer $token";
          }

          return handler.next(options);
        },

        /// ✅ Better error handling
        onError: (DioException error, handler) {

          // Print useful debug info
          print("❌ API ERROR:");
          print("URL: ${error.requestOptions.path}");
          print("Status Code: ${error.response?.statusCode}");
          print("Response: ${error.response?.data}");

          // DO NOT clear token automatically
          return handler.next(error);
        },
      ),
    );
  }
}