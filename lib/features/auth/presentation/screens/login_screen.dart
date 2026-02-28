// // import 'package:flutter/material.dart';
// // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import 'package:go_router/go_router.dart';
// // import '../../../../core/constants/app_colors.dart';
// // import '../providers/auth_provider.dart';
// //
// // class LoginScreen extends ConsumerWidget {
// //   LoginScreen({super.key});
// //
// //   final emailController = TextEditingController();
// //   final passwordController = TextEditingController();
// //
// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     final loading = ref.watch(authProvider);
// //
// //     return Scaffold(
// //       body: Container(
// //         decoration: const BoxDecoration(
// //           gradient: LinearGradient(
// //             colors: [
// //               AppColors.gradientStart,
// //               AppColors.gradientEnd,
// //             ],
// //             begin: Alignment.topLeft,
// //             end: Alignment.bottomRight,
// //           ),
// //         ),
// //         child: Center(
// //           child: Container(
// //             padding: const EdgeInsets.all(30),
// //             width: 400,
// //             decoration: BoxDecoration(
// //               color: Colors.white.withOpacity(0.2),
// //               borderRadius: BorderRadius.circular(30),
// //             ),
// //             child: Column(
// //               mainAxisSize: MainAxisSize.min,
// //               children: [
// //                 const Text(
// //                   "Welcome Back",
// //                   style: TextStyle(
// //                     fontSize: 28,
// //                     fontWeight: FontWeight.bold,
// //                   ),
// //                 ),
// //                 const SizedBox(height: 30),
// //
// //                 TextField(
// //                   controller: emailController,
// //                   decoration: const InputDecoration(
// //                     hintText: "Email",
// //                   ),
// //                 ),
// //
// //                 const SizedBox(height: 20),
// //
// //                 TextField(
// //                   controller: passwordController,
// //                   obscureText: true,
// //                   decoration: const InputDecoration(
// //                     hintText: "Password",
// //                   ),
// //                 ),
// //
// //                 const SizedBox(height: 30),
// //
// //                 ElevatedButton(
// //                   onPressed: loading
// //                       ? null
// //                       : () async {
// //                     await ref
// //                         .read(authProvider.notifier)
// //                         .login(
// //                       emailController.text,
// //                       passwordController.text,
// //                     );
// //                   },
// //                   style: ElevatedButton.styleFrom(
// //                     backgroundColor: AppColors.primary,
// //                     padding: const EdgeInsets.symmetric(
// //                         horizontal: 50, vertical: 15),
// //                   ),
// //                   child: loading
// //                       ? const CircularProgressIndicator()
// //                       : const Text("Login"),
// //                 ),
// //                 GestureDetector(
// //                   onTap: () {
// //                     context.go("/register");
// //                   },
// //                   child: const Text(
// //                     "Create Account",
// //                     style: TextStyle(
// //                       color: AppColors.primary,
// //                       fontWeight: FontWeight.bold,
// //                     ),
// //                   ),
// //                 )
// //               ],
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import '../../../../core/constants/app_colors.dart';
// import '../../../../core/widgets/glass_card.dart';
// import '../../../../core/widgets/gradient_button.dart';
// import '../providers/auth_provider.dart';
//
// class LoginScreen extends ConsumerStatefulWidget {
//   const LoginScreen({super.key});
//
//   @override
//   ConsumerState<LoginScreen> createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends ConsumerState<LoginScreen> {
//
//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     final loading = ref.watch(authProvider);
//
//     return Scaffold(
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [
//               AppColors.gradientStart,
//               AppColors.gradientEnd,
//             ],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: Center(
//           child: SingleChildScrollView(
//             child: SizedBox(
//               width: 400,
//               child: GlassCard(
//                 child: Padding(
//                   padding: const EdgeInsets.all(32),
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//
//                       const Text(
//                         "Welcome Back",
//                         style: TextStyle(
//                           fontSize: 30,
//                           fontWeight: FontWeight.bold,
//                           color: AppColors.textDark,
//                         ),
//                       ),
//
//                       const SizedBox(height: 8),
//
//                       Text(
//                         "Login to continue chatting",
//                         style: TextStyle(
//                           color: Colors.black.withOpacity(0.6),
//                         ),
//                       ),
//
//                       const SizedBox(height: 30),
//
//                       _buildInputField(
//                         controller: emailController,
//                         hint: "Email",
//                         icon: Icons.email_outlined,
//                       ),
//
//                       const SizedBox(height: 20),
//
//                       _buildInputField(
//                         controller: passwordController,
//                         hint: "Password",
//                         icon: Icons.lock_outline,
//                         obscure: true,
//                       ),
//
//                       const SizedBox(height: 30),
//
//                       GradientButton(
//                         text: "Login",
//                         loading: loading,
//                         onPressed: () async {
//                           await ref
//                               .read(authProvider.notifier)
//                               .login(
//                             emailController.text.trim(),
//                             passwordController.text.trim(),
//                           );
//                         },
//                       ),
//
//                       const SizedBox(height: 20),
//
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           const Text("Don't have an account? "),
//                           GestureDetector(
//                             onTap: () {
//                               context.go("/register");
//                             },
//                             child: const Text(
//                               "Create Account",
//                               style: TextStyle(
//                                 color: AppColors.primary,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                         ],
//                       )
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildInputField({
//     required TextEditingController controller,
//     required String hint,
//     required IconData icon,
//     bool obscure = false,
//   }) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.25),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: TextField(
//         controller: controller,
//         obscureText: obscure,
//         decoration: InputDecoration(
//           prefixIcon: Icon(icon),
//           hintText: hint,
//           border: InputBorder.none,
//           contentPadding: const EdgeInsets.symmetric(vertical: 18),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:test_chat/features/chat/presentation/providers/chat_provider.dart';
import 'package:test_chat/features/chat_list/presentation/providers/chat_list_provider.dart';
import 'package:test_chat/features/profile/presentation/providers/profile_provider.dart';
import 'package:test_chat/features/request/presentation/providers/request_provider.dart';
import 'package:test_chat/features/search/presentation/providers/search_provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/gradient_button.dart';
import '../providers/auth_provider.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {

  final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final loading = ref.watch(authProvider);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.gradientStart,
              AppColors.gradientEnd,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: SizedBox(
              width: 400,
              child: GlassCard(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [

                        const Text(
                          "Welcome Back",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark,
                          ),
                        ),

                        const SizedBox(height: 30),

                        _buildInputField(
                          controller: emailController,
                          hint: "Email",
                          icon: Icons.email_outlined,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Email is required";
                            }
                            if (!RegExp(r'\S+@\S+\.\S+')
                                .hasMatch(value)) {
                              return "Enter valid email";
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 20),

                        _buildInputField(
                          controller: passwordController,
                          hint: "Password",
                          icon: Icons.lock_outline,
                          obscure: true,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Password required";
                            }
                            if (value.length < 6) {
                              return "Minimum 6 characters";
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 30),

                        GradientButton(
                          text: "Login",
                          loading: loading,
                          onPressed: () async {

                            if (!_formKey.currentState!.validate()) {
                              return;
                            }

                            try {

                              await ref.read(authProvider.notifier).login(
                                emailController.text.trim(),
                                passwordController.text.trim(),
                              );

// 🔥 RESET ALL USER RELATED PROVIDERS
                              ref.invalidate(profileProvider);
                              ref.invalidate(chatListProvider);
                              ref.invalidate(chatProvider);
                              ref.invalidate(searchProvider);
                              ref.invalidate(requestProvider);

                              if (!mounted) return;

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Login Successful 🎉"),
                                ),
                              );


                              context.go("/home");

//                               await ref
//                                   .read(authProvider.notifier)
//                                   .login(
//                                 emailController.text.trim(),
//                                 passwordController.text.trim(),
//                               );
//
// // 🔥 VERY IMPORTANT
//                               ref.invalidate(profileProvider);
//                               ref.invalidate(chatListProvider);
//                               ref.invalidate(chatProvider);
//
//                               if (!mounted) return;
//
//
//                               context.go("/home");

                            } catch (e) {

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    e.toString().replaceAll("Exception: ", ""),
                                  ),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }
                          },
                        ),

                        const SizedBox(height: 20),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Don't have an account? "),
                            GestureDetector(
                              onTap: () {
                                context.go("/register");
                              },
                              child: const Text(
                                "Create Account",
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool obscure = false,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      validator: validator,
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        hintText: hint,
        filled: true,
        fillColor: Colors.white.withOpacity(0.25),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
        errorStyle: const TextStyle(color: Colors.red),
      ),
    );
  }
}