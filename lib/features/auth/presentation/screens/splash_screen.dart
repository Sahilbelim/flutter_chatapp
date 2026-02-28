// // import 'package:flutter/material.dart';
// // import 'package:go_router/go_router.dart';
// // import '../../../../core/network/token_storage.dart';
// //
// // class SplashScreen extends StatefulWidget {
// //   const SplashScreen({super.key});
// //
// //   @override
// //   State<SplashScreen> createState() => _SplashScreenState();
// // }
// //
// // class _SplashScreenState extends State<SplashScreen> {
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     checkLogin();
// //   }
// //
// //   Future<void> checkLogin() async {
// //     await Future.delayed(const Duration(seconds: 1));
// //     final token = await TokenStorage.getToken();
// //
// //     if (!mounted) return;
// //
// //     if (token != null) {
// //       context.go("/home");
// //     } else {
// //       context.go("/login");
// //     }
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return const Scaffold(
// //       body: Center(
// //         child: CircularProgressIndicator(),
// //       ),
// //     );
// //   }
// // }
//
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import '../../../../core/network/token_storage.dart';
//
// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});
//
//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }
//
// class _SplashScreenState extends State<SplashScreen> {
//
//   @override
//   void initState() {
//     super.initState();
//     _checkLogin();
//   }
//
//   Future<void> _checkLogin() async {
//
//     final token = await TokenStorage.getToken();
//
//     await Future.delayed(const Duration(milliseconds: 800));
//
//     if (!mounted) return;
//
//     if (token != null) {
//       context.go("/home");
//     } else {
//       context.go("/login");
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return const Scaffold(
//       body: Center(child: CircularProgressIndicator()),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/network/token_storage.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  Future<void> _checkAuth() async {

    final token = await TokenStorage.getToken();

    await Future.delayed(const Duration(milliseconds: 700));

    if (!mounted) return;

    if (token != null) {
      context.go("/home");
    } else {
      context.go("/login");
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}