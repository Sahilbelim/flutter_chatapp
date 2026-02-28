// import 'package:flutter/material.dart';
//
// class ProfileScreen extends StatelessWidget {
//   const ProfileScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return const Scaffold(
//       body: Center(child: Text("Profile Screen")),
//     );
//   }
// // }
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import 'package:test_chat/core/network/token_storage.dart';
// import 'package:test_chat/main.dart';
// import '../../../../core/constants/app_colors.dart';
// import '../../../../core/widgets/glass_card.dart';
// import '../../../../core/widgets/gradient_button.dart';
// import '../providers/profile_provider.dart';
//
// class ProfileScreen extends ConsumerWidget {
//   const ProfileScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//
//     final profileState = ref.watch(profileProvider);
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
//         child: profileState.when(
//           loading: () => const Center(child: CircularProgressIndicator()),
//           // error: (e, _) => Center(child: Text("Error: $e")),
//           error: (e, _) {
//             Future.microtask(() {
//               context.go("/login");
//             });
//
//             return const Center(
//               child: CircularProgressIndicator(),
//             );
//           },
//           data: (user) {
//             final nameController =
//             TextEditingController(text: user.name);
//             final bioController =
//             TextEditingController(text: user.bio ?? "");
//
//             return Center(
//               child: SingleChildScrollView(
//                 child: SizedBox(
//                   width: 450,
//                   child: GlassCard(
//                     child: Padding(
//                       padding: const EdgeInsets.all(30),
//                       child: Column(
//                         children: [
//
//                           /// Avatar
//                           CircleAvatar(
//                             radius: 45,
//                             backgroundColor:
//                             AppColors.primary.withOpacity(0.2),
//                             child: Text(
//                               user.name[0],
//                               style: const TextStyle(
//                                 fontSize: 30,
//                                 fontWeight: FontWeight.bold,
//                                 color: AppColors.primary,
//                               ),
//                             ),
//                           ),
//
//                           const SizedBox(height: 20),
//
//                           const Text(
//                             "My Profile",
//                             style: TextStyle(
//                               fontSize: 24,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//
//                           const SizedBox(height: 30),
//
//                           _buildInput(
//                             controller: nameController,
//                             label: "Name",
//                           ),
//
//                           const SizedBox(height: 20),
//
//                           _buildInput(
//                             controller: TextEditingController(text: user.email),
//                             label: "Email",
//                             readOnly: true,
//                           ),
//
//                           const SizedBox(height: 20),
//
//                           _buildInput(
//                             controller: bioController,
//                             label: "Bio",
//                           ),
//
//                           const SizedBox(height: 30),
//
//                           GradientButton(
//                             text: "Update Profile",
//                             onPressed: () async {
//                               await ref
//                                   .read(profileProvider.notifier)
//                                   .update(
//                                 nameController.text,
//                                 bioController.text,
//                               );
//
//                               ScaffoldMessenger.of(context)
//                                   .showSnackBar(
//                                 const SnackBar(
//                                   content: Text("Profile Updated ✅"),
//                                 ),
//                               );
//                             },
//                           ),
//
//                           const SizedBox(height: 20),
//
//                           GradientButton(
//                             text: "Logout",
//                             // onPressed: () async {
//                             //   await ref
//                             //       .read(profileProvider.notifier)
//                             //       .logout();
//                             //
//                             //   if (!context.mounted) return;
//                             //   context.go("/login");
//                             // },
//                             onPressed: () async {
//
//                               await TokenStorage.clearToken();
//
//                               if (!context.mounted) return;
//
//                               // 🔥 Rebuild entire app (clears all Riverpod state)
//                               MyApp.restartApp(context);
//
//                               context.go("/login");
//                             },
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
//
//   Widget _buildInput({
//     required TextEditingController controller,
//     required String label,
//     bool readOnly = false,
//   }) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.25),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: TextField(
//         controller: controller,
//         readOnly: readOnly,
//         decoration: InputDecoration(
//           labelText: label,
//           border: InputBorder.none,
//           contentPadding:
//           const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
//         ),
//       ),
//     );
//   }
// }
//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import '../../../../core/constants/app_colors.dart';
// import '../../../../core/widgets/glass_card.dart';
// import '../../../../core/widgets/gradient_button.dart';
// import '../providers/profile_provider.dart';
//
// class ProfileScreen extends ConsumerWidget {
//   const ProfileScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final profileState = ref.watch(profileProvider);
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
//         child: profileState.when(
//           loading: () =>
//           const Center(child: CircularProgressIndicator()),
//
//           /// ✅ FIXED: No auto logout on error
//           error: (e, _) => Center(
//             child: Text(
//               "Failed to load profile",
//               style: const TextStyle(color: Colors.white),
//             ),
//           ),
//
//           data: (user) {
//             final nameController =
//             TextEditingController(text: user.name);
//             final bioController =
//             TextEditingController(text: user.bio ?? "");
//
//             return Center(
//               child: SingleChildScrollView(
//                 child: SizedBox(
//                   width: 450,
//                   child: GlassCard(
//                     child: Padding(
//                       padding: const EdgeInsets.all(30),
//                       child: Column(
//                         children: [
//
//                           /// Avatar
//                           CircleAvatar(
//                             radius: 45,
//                             backgroundColor:
//                             AppColors.primary.withOpacity(0.2),
//                             child: Text(
//                               user.name.isNotEmpty
//                                   ? user.name[0]
//                                   : "?",
//                               style: const TextStyle(
//                                 fontSize: 30,
//                                 fontWeight: FontWeight.bold,
//                                 color: AppColors.primary,
//                               ),
//                             ),
//                           ),
//
//                           const SizedBox(height: 20),
//
//                           const Text(
//                             "My Profile",
//                             style: TextStyle(
//                               fontSize: 24,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//
//                           const SizedBox(height: 30),
//
//                           _buildInput(
//                             controller: nameController,
//                             label: "Name",
//                           ),
//
//                           const SizedBox(height: 20),
//
//                           _buildInput(
//                             controller: TextEditingController(
//                                 text: user.email),
//                             label: "Email",
//                             readOnly: true,
//                           ),
//
//                           const SizedBox(height: 20),
//
//                           _buildInput(
//                             controller: bioController,
//                             label: "Bio",
//                           ),
//
//                           const SizedBox(height: 30),
//
//                           GradientButton(
//                             text: "Update Profile",
//                             onPressed: () async {
//                               await ref
//                                   .read(profileProvider.notifier)
//                                   .update(
//                                 nameController.text,
//                                 bioController.text,
//                               );
//
//                               if (!context.mounted) return;
//
//                               ScaffoldMessenger.of(context)
//                                   .showSnackBar(
//                                 const SnackBar(
//                                   content:
//                                   Text("Profile Updated ✅"),
//                                 ),
//                               );
//                             },
//                           ),
//
//                           const SizedBox(height: 20),
//
//                           /// ✅ Proper Logout
//                           GradientButton(
//                             text: "Logout",
//                             onPressed: () async {
//                               await ref
//                                   .read(profileProvider.notifier)
//                                   .logout();
//
//                               if (!context.mounted) return;
//
//                               context.go("/login");
//                             },
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
//
//   Widget _buildInput({
//     required TextEditingController controller,
//     required String label,
//     bool readOnly = false,
//   }) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.25),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: TextField(
//         controller: controller,
//         readOnly: readOnly,
//         decoration: InputDecoration(
//           labelText: label,
//           border: InputBorder.none,
//           contentPadding:
//           const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
//         ),
//       ),
//     );
//   }
// }
//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import 'package:test_chat/features/profile/presentation/providers/profile_provider.dart';
// import '../../../../core/constants/app_colors.dart';
// import '../../../../core/widgets/glass_card.dart';
// import '../../../../core/widgets/gradient_button.dart';
//
// class ProfileScreen extends ConsumerWidget {
//   const ProfileScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final profileState = ref.watch(profileProvider);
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
//         child: profileState.when(
//           loading: () =>
//           const Center(child: CircularProgressIndicator()),
//
//           /// ❌ NO AUTO LOGOUT HERE
//           error: (e, _) => Center(
//             child: Text(
//               "Failed to load profile",
//               style: const TextStyle(color: Colors.white),
//             ),
//           ),
//
//           data: (user) {
//             final nameController =
//             TextEditingController(text: user.name);
//             final bioController =
//             TextEditingController(text: user.bio ?? "");
//
//             return Center(
//               child: SingleChildScrollView(
//                 child: SizedBox(
//                   width: 450,
//                   child: GlassCard(
//                     child: Padding(
//                       padding: const EdgeInsets.all(30),
//                       child: Column(
//                         children: [
//
//                           CircleAvatar(
//                             radius: 45,
//                             backgroundColor:
//                             AppColors.primary.withOpacity(0.2),
//                             child: Text(
//                               user.name.isNotEmpty
//                                   ? user.name[0]
//                                   : "?",
//                               style: const TextStyle(
//                                 fontSize: 30,
//                                 fontWeight: FontWeight.bold,
//                                 color: AppColors.primary,
//                               ),
//                             ),
//                           ),
//
//                           const SizedBox(height: 20),
//
//                           const Text(
//                             "My Profile",
//                             style: TextStyle(
//                               fontSize: 24,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//
//                           const SizedBox(height: 30),
//
//                           _buildInput(
//                             controller: nameController,
//                             label: "Name",
//                           ),
//
//                           const SizedBox(height: 20),
//
//                           _buildInput(
//                             controller: TextEditingController(
//                                 text: user.email),
//                             label: "Email",
//                             readOnly: true,
//                           ),
//
//                           const SizedBox(height: 20),
//
//                           _buildInput(
//                             controller: bioController,
//                             label: "Bio",
//                           ),
//
//                           const SizedBox(height: 30),
//
//                           GradientButton(
//                             text: "Update Profile",
//                             onPressed: () async {
//                               await ref
//                                   .read(profileProvider.notifier)
//                                   .update(
//                                 nameController.text,
//                                 bioController.text,
//                               );
//
//                               if (!context.mounted) return;
//
//                               ScaffoldMessenger.of(context)
//                                   .showSnackBar(
//                                 const SnackBar(
//                                   content:
//                                   Text("Profile Updated ✅"),
//                                 ),
//                               );
//                             },
//                           ),
//
//                           const SizedBox(height: 20),
//
//                           GradientButton(
//                             text: "Logout",
//                             onPressed: () async {
//                               await ref
//                                   .read(profileProvider.notifier)
//                                   .logout();
//
//                               if (!context.mounted) return;
//
//                               context.go("/login");
//                             },
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
//
//   Widget _buildInput({
//     required TextEditingController controller,
//     required String label,
//     bool readOnly = false,
//   }) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.25),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: TextField(
//         controller: controller,
//         readOnly: readOnly,
//         decoration: InputDecoration(
//           labelText: label,
//           border: InputBorder.none,
//           contentPadding:
//           const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
//         ),
//       ),
//     );
//   }
// }
//
// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import 'package:test_chat/features/profile/presentation/providers/profile_provider.dart';
// import '../../../../core/constants/app_colors.dart';
// import '../../../../core/widgets/glass_card.dart';
//
// class ProfileScreen extends ConsumerWidget {
//   const ProfileScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final profileState = ref.watch(profileProvider);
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
//         child: SafeArea(
//           child: profileState.when(
//             loading: () =>
//             const Center(child: CircularProgressIndicator()),
//
//             error: (e, _) => const Center(
//               child: Text(
//                 "Unable to load profile",
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 16,
//                 ),
//               ),
//             ),
//
//             data: (user) {
//               final nameController =
//               TextEditingController(text: user.name);
//               final bioController =
//               TextEditingController(text: user.bio ?? "");
//
//               return Center(
//                 child: SingleChildScrollView(
//                   padding: const EdgeInsets.symmetric(
//                       horizontal: 24, vertical: 30),
//                   child: ConstrainedBox(
//                     constraints: const BoxConstraints(
//                       maxWidth: 420,
//                     ),
//                     child: GlassCard(
//                       child: Padding(
//                         padding: const EdgeInsets.all(28),
//                         child: Column(
//                           crossAxisAlignment:
//                           CrossAxisAlignment.center,
//                           children: [
//
//                             /// ===== Avatar =====
//                             Container(
//                               padding: const EdgeInsets.all(4),
//                               decoration: BoxDecoration(
//                                 shape: BoxShape.circle,
//                                 border: Border.all(
//                                   color: Colors.white
//                                       .withOpacity(0.3),
//                                 ),
//                               ),
//                               child: CircleAvatar(
//                                 radius: 48,
//                                 backgroundColor:
//                                 AppColors.primary
//                                     .withOpacity(0.15),
//                                 child: Text(
//                                   user.name.isNotEmpty
//                                       ? user.name[0]
//                                       .toUpperCase()
//                                       : "?",
//                                   style: const TextStyle(
//                                     fontSize: 34,
//                                     fontWeight:
//                                     FontWeight.bold,
//                                     color:
//                                     AppColors.primary,
//                                   ),
//                                 ),
//                               ),
//                             ),
//
//                             const SizedBox(height: 20),
//
//                             /// ===== Title =====
//                             const Text(
//                               "Profile",
//                               style: TextStyle(
//                                 fontSize: 22,
//                                 fontWeight:
//                                 FontWeight.w600,
//                                 letterSpacing: 0.5,
//                               ),
//                             ),
//
//                             const SizedBox(height: 30),
//
//                             /// ===== Name =====
//                             _buildInput(
//                               controller:
//                               nameController,
//                               label: "Full Name",
//                             ),
//
//                             const SizedBox(height: 18),
//
//                             /// ===== Email =====
//                             _buildInput(
//                               controller:
//                               TextEditingController(
//                                   text:
//                                   user.email),
//                               label: "Email Address",
//                               readOnly: true,
//                             ),
//
//                             const SizedBox(height: 18),
//
//                             /// ===== Bio =====
//                             _buildInput(
//                               controller:
//                               bioController,
//                               label: "Bio",
//                               maxLines: 3,
//                             ),
//
//                             const SizedBox(height: 30),
//
//                             /// ===== Update Button =====
//                             _buildGlassButton(
//                               text: "Save Changes",
//                               color:
//                               AppColors.primary,
//                               onPressed: () async {
//                                 await ref
//                                     .read(
//                                     profileProvider
//                                         .notifier)
//                                     .update(
//                                   nameController
//                                       .text
//                                       .trim(),
//                                   bioController
//                                       .text
//                                       .trim(),
//                                 );
//
//                                 if (!context
//                                     .mounted) return;
//
//                                 ScaffoldMessenger.of(
//                                     context)
//                                     .showSnackBar(
//                                   const SnackBar(
//                                     content: Text(
//                                       "Profile updated successfully",
//                                     ),
//                                   ),
//                                 );
//                               },
//                             ),
//
//                             const SizedBox(height: 16),
//
//                             /// ===== Logout Button =====
//                             _buildGlassButton(
//                               text: "Logout",
//                               color:
//                               Colors.redAccent,
//                               onPressed: () async {
//                                 // await ref
//                                 //     .read(
//                                 //     profileProvider
//                                 //         .notifier)
//                                 //     .logout();
//                                 await ref
//                                     .read(profileProvider.notifier)
//                                     .logout(ref);
//
//                                 if (!context
//                                     .mounted) return;
//
//                                 context.go("/login");
//                               },
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
//
//   /// ===============================
//   /// Glass Input Field
//   /// ===============================
//   Widget _buildInput({
//     required TextEditingController controller,
//     required String label,
//     bool readOnly = false,
//     int maxLines = 1,
//   }) {
//     return ClipRRect(
//       borderRadius: BorderRadius.circular(18),
//       child: BackdropFilter(
//         filter: ImageFilter.blur(
//             sigmaX: 25, sigmaY: 25),
//         child: Container(
//           padding: const EdgeInsets.symmetric(
//               horizontal: 16),
//           decoration: BoxDecoration(
//             color: Colors.white
//                 .withOpacity(0.18),
//             borderRadius:
//             BorderRadius.circular(18),
//             border: Border.all(
//               color: Colors.white
//                   .withOpacity(0.25),
//             ),
//           ),
//           child: TextField(
//             controller: controller,
//             readOnly: readOnly,
//             maxLines: maxLines,
//             style: const TextStyle(
//               fontSize: 15,
//             ),
//             decoration: InputDecoration(
//               labelText: label,
//               border: InputBorder.none,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   /// ===============================
//   /// Glass Button
//   /// ===============================
//   Widget _buildGlassButton({
//     required String text,
//     required Color color,
//     required VoidCallback onPressed,
//   }) {
//     return GestureDetector(
//       onTap: onPressed,
//       child: ClipRRect(
//         borderRadius:
//         BorderRadius.circular(22),
//         child: BackdropFilter(
//           filter: ImageFilter.blur(
//               sigmaX: 30, sigmaY: 30),
//           child: Container(
//             width: double.infinity,
//             padding:
//             const EdgeInsets.symmetric(
//               vertical: 14,
//             ),
//             decoration: BoxDecoration(
//               color: color.withOpacity(0.15),
//               borderRadius:
//               BorderRadius.circular(22),
//               border: Border.all(
//                 color:
//                 color.withOpacity(0.5),
//               ),
//             ),
//             alignment: Alignment.center,
//             child: Text(
//               text,
//               style: TextStyle(
//                 fontSize: 15,
//                 fontWeight:
//                 FontWeight.w600,
//                 color: color,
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
import 'package:test_chat/features/profile/presentation/providers/profile_provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/glass_card.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(profileProvider);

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
        child: SafeArea(
          child: profileState.when(
            loading: () =>
            const Center(child: CircularProgressIndicator()),

            error: (e, _) => const Center(
              child: Text(
                "Unable to load profile",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
            ),

            data: (user) {
              /// 🔥 IMPORTANT FIX
              if (user == null) {
                return const Center(
                  child: Text(
                    "No profile available",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                );
              }

              final nameController =
              TextEditingController(text: user.name);

              final bioController =
              TextEditingController(text: user.bio ?? "");

              final emailController =
              TextEditingController(text: user.email);

              return Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24, vertical: 30),
                  child: ConstrainedBox(
                    constraints:
                    const BoxConstraints(maxWidth: 420),
                    child: GlassCard(
                      child: Padding(
                        padding:
                        const EdgeInsets.all(28),
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.center,
                          children: [

                            /// Avatar
                            Container(
                              padding:
                              const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white
                                      .withOpacity(0.3),
                                ),
                              ),
                              child: CircleAvatar(
                                radius: 48,
                                backgroundColor:
                                AppColors.primary
                                    .withOpacity(0.15),
                                child: Text(
                                  user.name.isNotEmpty
                                      ? user.name[0]
                                      .toUpperCase()
                                      : "?",
                                  style:
                                  const TextStyle(
                                    fontSize: 34,
                                    fontWeight:
                                    FontWeight.bold,
                                    color:
                                    AppColors.primary,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),

                            const Text(
                              "Profile",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight:
                                FontWeight.w600,
                              ),
                            ),

                            const SizedBox(height: 30),

                            _buildInput(
                              controller:
                              nameController,
                              label: "Full Name",
                            ),

                            const SizedBox(height: 18),

                            _buildInput(
                              controller:
                              emailController,
                              label: "Email Address",
                              readOnly: true,
                            ),

                            const SizedBox(height: 18),

                            _buildInput(
                              controller:
                              bioController,
                              label: "Bio",
                              maxLines: 3,
                            ),

                            const SizedBox(height: 30),

                            _buildGlassButton(
                              text: "Save Changes",
                              color: AppColors.primary,
                              onPressed: () async {
                                await ref
                                    .read(profileProvider
                                    .notifier)
                                    .update(
                                  nameController.text
                                      .trim(),
                                  bioController.text
                                      .trim(),
                                );

                                if (!context.mounted)
                                  return;

                                ScaffoldMessenger.of(
                                    context)
                                    .showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      "Profile updated successfully",
                                    ),
                                  ),
                                );
                              },
                            ),

                            const SizedBox(height: 16),

                            _buildGlassButton(
                              text: "Logout",
                              color: Colors.redAccent,
                              onPressed: () async {
                                await ref
                                    .read(profileProvider
                                    .notifier)
                                    .logout();

                                if (!context.mounted)
                                  return;

                                context.go("/login");
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildInput({
    required TextEditingController controller,
    required String label,
    bool readOnly = false,
    int maxLines = 1,
  }) {
    return ClipRRect(
      borderRadius:
      BorderRadius.circular(18),
      child: BackdropFilter(
        filter: ImageFilter.blur(
            sigmaX: 25, sigmaY: 25),
        child: Container(
          padding:
          const EdgeInsets.symmetric(
              horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white
                .withOpacity(0.18),
            borderRadius:
            BorderRadius.circular(18),
            border: Border.all(
              color: Colors.white
                  .withOpacity(0.25),
            ),
          ),
          child: TextField(
            controller: controller,
            readOnly: readOnly,
            maxLines: maxLines,
            decoration: InputDecoration(
              labelText: label,
              border: InputBorder.none,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGlassButton({
    required String text,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: ClipRRect(
        borderRadius:
        BorderRadius.circular(22),
        child: BackdropFilter(
          filter: ImageFilter.blur(
              sigmaX: 30, sigmaY: 30),
          child: Container(
            width: double.infinity,
            padding:
            const EdgeInsets.symmetric(
                vertical: 14),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius:
              BorderRadius.circular(22),
              border: Border.all(
                color:
                color.withOpacity(0.5),
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              text,
              style: TextStyle(
                fontSize: 15,
                fontWeight:
                FontWeight.w600,
                color: color,
              ),
            ),
          ),
        ),
      ),
    );
  }
}