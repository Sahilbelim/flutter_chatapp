// // import 'package:flutter/material.dart';
// // import 'package:go_router/go_router.dart';
// // import 'package:test_chat/features/auth/presentation/screens/register_screen.dart';
// // import '../../features/auth/presentation/screens/login_screen.dart';
// // import '../../features/home/presentation/screens/home_screen.dart';
// // import '../../features/auth/presentation/screens/splash_screen.dart';
// // import '../network/token_storage.dart';
// //
// // class AppRouter {
// //   static final router = GoRouter(
// //     initialLocation: "/",
// //     // redirect: (context, state) async {
// //     //   final token = await TokenStorage.getToken();
// //     //   final isLoggedIn = token != null;
// //     //
// //     //   if (!isLoggedIn && state.fullPath != "/login") {
// //     //     return "/login";
// //     //   }
// //     //
// //     //   if (isLoggedIn && state.fullPath == "/login") {
// //     //     return "/home";
// //     //   }
// //     //
// //     //   return null;
// //     // },
// //     redirect: (context, state) async {
// //       final token = await TokenStorage.getToken();
// //       final isLoggedIn = token != null;
// //
// //       final isAuthRoute =
// //           state.fullPath == "/login" ||
// //               state.fullPath == "/register";
// //
// //       if (!isLoggedIn && !isAuthRoute) {
// //         return "/login";
// //       }
// //
// //       if (isLoggedIn && isAuthRoute) {
// //         return "/home";
// //       }
// //
// //       return null;
// //     },
// //     routes: [
// //       GoRoute(
// //         path: "/",
// //         builder: (context, state) => const SplashScreen(),
// //       ),
// //       GoRoute(
// //         path: "/login",
// //         builder: (context, state) => LoginScreen(),
// //       ),
// //       GoRoute(
// //         path: "/home",
// //         builder: (context, state) => const HomeScreen(),
// //       ),
// //       GoRoute(
// //         path: "/register",
// //         builder: (context, state) => const RegisterScreen(),
// //       ),
// //     ],
// //   );
// // }
//
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import '../../features/auth/presentation/screens/login_screen.dart';
// import '../../features/auth/presentation/screens/register_screen.dart';
// import '../../features/auth/presentation/screens/splash_screen.dart';
// import '../../features/home/presentation/screens/home_screen.dart';
//
// class AppRouter {
//
//   static final router = GoRouter(
//     initialLocation: "/",
//     routes: [
//
//       GoRoute(
//         path: "/",
//         builder: (context, state) => const SplashScreen(),
//       ),
//
//       GoRoute(
//         path: "/login",
//         builder: (context, state) => const LoginScreen(),
//       ),
//
//       GoRoute(
//         path: "/register",
//         builder: (context, state) => const RegisterScreen(),
//       ),
//
//       GoRoute(
//         path: "/home",
//         builder: (context, state) => const HomeScreen(),
//       ),
//     ],
//   );
// }

import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';

class AppRouter {

  static final router = GoRouter(
    initialLocation: "/",
    routes: [

      GoRoute(
        path: "/",
        builder: (context, state) => const SplashScreen(),
      ),

      GoRoute(
        path: "/login",
        builder: (context, state) => const LoginScreen(),
      ),

      GoRoute(
        path: "/register",
        builder: (context, state) => const RegisterScreen(),
      ),

      GoRoute(
        path: "/home",
        builder: (context, state) => const HomeScreen(),
      ),
    ],
  );
}