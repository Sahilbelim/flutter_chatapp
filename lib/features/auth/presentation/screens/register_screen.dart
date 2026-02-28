// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import '../../../../core/constants/app_colors.dart';
// import '../providers/auth_provider.dart';
//
// class RegisterScreen extends ConsumerStatefulWidget {
//   const RegisterScreen({super.key});
//
//   @override
//   ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
// }
//
// class _RegisterScreenState extends ConsumerState<RegisterScreen> {
//
//   final _formKey = GlobalKey<FormState>();
//
//   final nameController = TextEditingController();
//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//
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
//             child: Container(
//               width: 400,
//               padding: const EdgeInsets.all(30),
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.2),
//                 borderRadius: BorderRadius.circular(30),
//               ),
//               child: Form(
//                 key: _formKey,
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//
//                     const Text(
//                       "Create Account",
//                       style: TextStyle(
//                         fontSize: 28,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//
//                     const SizedBox(height: 30),
//
//                     /// NAME
//                     TextFormField(
//                       controller: nameController,
//                       decoration: const InputDecoration(
//                         hintText: "Full Name",
//                       ),
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return "Name is required";
//                         }
//                         if (value.length < 3) {
//                           return "Minimum 3 characters";
//                         }
//                         return null;
//                       },
//                     ),
//
//                     const SizedBox(height: 20),
//
//                     /// EMAIL
//                     TextFormField(
//                       controller: emailController,
//                       decoration: const InputDecoration(
//                         hintText: "Email",
//                       ),
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return "Email is required";
//                         }
//                         if (!value.contains("@")) {
//                           return "Enter valid email";
//                         }
//                         return null;
//                       },
//                     ),
//
//                     const SizedBox(height: 20),
//
//                     /// PASSWORD
//                     TextFormField(
//                       controller: passwordController,
//                       obscureText: true,
//                       decoration: const InputDecoration(
//                         hintText: "Password",
//                       ),
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return "Password required";
//                         }
//                         if (value.length < 6) {
//                           return "Minimum 6 characters";
//                         }
//                         return null;
//                       },
//                     ),
//
//                     const SizedBox(height: 30),
//
//                     /// REGISTER BUTTON
//                     SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton(
//                         onPressed: loading
//                             ? null
//                             : () async {
//
//                           if (!_formKey.currentState!.validate()) {
//                             return;
//                           }
//
//                           try {
//                             await ref
//                                 .read(authProvider.notifier)
//                                 .register(
//                               nameController.text.trim(),
//                               emailController.text.trim(),
//                               passwordController.text.trim(),
//                             );
//
//                             if (!mounted) return;
//
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               const SnackBar(
//                                 content: Text("Account created successfully 🎉"),
//                               ),
//                             );
//
//                             context.go("/home");
//
//                           } catch (e) {
//
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(
//                                 content: Text(
//                                   "Registration failed: ${e.toString()}",
//                                 ),
//                               ),
//                             );
//                           }
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: AppColors.primary,
//                           padding: const EdgeInsets.symmetric(
//                             vertical: 16,
//                           ),
//                         ),
//                         child: loading
//                             ? const CircularProgressIndicator(
//                           color: Colors.white,
//                         )
//                             : const Text(
//                           "Register",
//                           style: TextStyle(fontSize: 16),
//                         ),
//                       ),
//                     ),
//
//                     const SizedBox(height: 20),
//
//                     /// LOGIN LINK
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         const Text("Already have an account? "),
//                         GestureDetector(
//                           onTap: () {
//                             context.go("/login");
//                           },
//                           child: const Text(
//                             "Login",
//                             style: TextStyle(
//                               color: AppColors.primary,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/gradient_button.dart';
import '../providers/auth_provider.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {

  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    final loading = ref.watch(authProvider);

    return Scaffold(
      body: Stack(
        children: [

          /// Gradient Background
          Container(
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
          ),

          /// Blur Overlay
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
            child: Container(color: Colors.transparent),
          ),

          Center(
            child: SingleChildScrollView(
              child: Container(
                width: 420,
                padding: const EdgeInsets.symmetric(
                    horizontal: 32, vertical: 40),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.18),
                  borderRadius: BorderRadius.circular(35),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.3),
                  ),
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      /// Header
                      const Text(
                        "Create Account",
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        "Sign up and start chatting",
                        style: TextStyle(
                          color: Colors.black.withOpacity(0.6),
                        ),
                      ),

                      const SizedBox(height: 35),

                      _buildInput(
                        controller: nameController,
                        label: "Full Name",
                        icon: Icons.person_outline,
                      ),

                      const SizedBox(height: 20),

                      _buildInput(
                        controller: emailController,
                        label: "Email Address",
                        icon: Icons.email_outlined,
                      ),

                      const SizedBox(height: 20),

                      _buildInput(
                        controller: passwordController,
                        label: "Password",
                        icon: Icons.lock_outline,
                        obscure: obscurePassword,
                        suffix: IconButton(
                          icon: Icon(
                            obscurePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              obscurePassword = !obscurePassword;
                            });
                          },
                        ),
                      ),

                      const SizedBox(height: 35),

                      /// Gradient Button
                      GradientButton(
                        text: "Register",
                        loading: loading,
                        onPressed: () async {
                          if (!_formKey.currentState!.validate()) return;

                          try {
                            await ref
                                .read(authProvider.notifier)
                                .register(
                              nameController.text.trim(),
                              emailController.text.trim(),
                              passwordController.text.trim(),
                            );

                            if (!mounted) return;

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content:
                                Text("Account created successfully 🎉"),
                              ),
                            );

                            context.go("/home");

                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  e.toString()
                                      .replaceAll("Exception: ", ""),
                                ),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        },
                      ),

                      const SizedBox(height: 30),

                      /// Divider
                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: Colors.white.withOpacity(0.4),
                            ),
                          ),
                          const Padding(
                            padding:
                            EdgeInsets.symmetric(horizontal: 10),
                            child: Text("OR"),
                          ),
                          Expanded(
                            child: Divider(
                              color: Colors.white.withOpacity(0.4),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      /// Login Link
                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.center,
                        children: [
                          const Text("Already have an account? "),
                          GestureDetector(
                            onTap: () {
                              context.go("/login");
                            },
                            child: const Text(
                              "Login",
                              style: TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInput({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscure = false,
    Widget? suffix,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "$label is required";
        }
        return null;
      },
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        suffixIcon: suffix,
        filled: true,
        fillColor: Colors.white.withOpacity(0.25),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: BorderSide.none,
        ),
        errorStyle: const TextStyle(color: Colors.red),
      ),
    );
  }
}