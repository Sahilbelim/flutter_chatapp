// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../../../core/constants/app_colors.dart';
// import '../providers/search_provider.dart';
//
// class SearchScreen extends ConsumerStatefulWidget {
//   const SearchScreen({super.key});
//
//   @override
//   ConsumerState<SearchScreen> createState() => _SearchScreenState();
// }
//
// class _SearchScreenState extends ConsumerState<SearchScreen> {
//
//   final TextEditingController _controller = TextEditingController();
//
//   @override
//   // Widget build(BuildContext context) {
//   //
//   //   final usersState = ref.watch(searchProvider);
//   //
//   //   return Scaffold(
//   //     backgroundColor: Colors.transparent,
//   //     body: Container(
//   //       decoration: const BoxDecoration(
//   //         gradient: LinearGradient(
//   //           colors: [
//   //             AppColors.gradientStart,
//   //             AppColors.gradientEnd,
//   //           ],
//   //           begin: Alignment.topLeft,
//   //           end: Alignment.bottomRight,
//   //         ),
//   //       ),
//   //       child: Column(
//   //         children: [
//   //
//   //           const SizedBox(height: 20),
//   //
//   //           /// 🔍 GLASS SEARCH BAR
//   //           Padding(
//   //             padding: const EdgeInsets.symmetric(horizontal: 20),
//   //             child: ClipRRect(
//   //               borderRadius: BorderRadius.circular(30),
//   //               child: BackdropFilter(
//   //                 filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
//   //                 child: Container(
//   //                   padding: const EdgeInsets.symmetric(horizontal: 15),
//   //                   decoration: BoxDecoration(
//   //                     color: Colors.white.withOpacity(0.2),
//   //                     borderRadius: BorderRadius.circular(30),
//   //                   ),
//   //                   child: Row(
//   //                     children: [
//   //
//   //                       const Icon(Icons.search),
//   //
//   //                       const SizedBox(width: 10),
//   //
//   //                       Expanded(
//   //                         child: TextField(
//   //                           controller: _controller,
//   //                           decoration: const InputDecoration(
//   //                             hintText: "Search users...",
//   //                             border: InputBorder.none,
//   //                           ),
//   //                           onChanged: (value) {
//   //                             if (value.length >= 3) {
//   //                               ref
//   //                                   .read(searchProvider.notifier)
//   //                                   .search(value);
//   //                             }
//   //                           },
//   //                         ),
//   //                       ),
//   //
//   //                       IconButton(
//   //                         icon: const Icon(Icons.arrow_forward),
//   //                         onPressed: () {
//   //                           if (_controller.text.length >= 3) {
//   //                             ref
//   //                                 .read(searchProvider.notifier)
//   //                                 .search(_controller.text);
//   //                           }
//   //                         },
//   //                       ),
//   //                     ],
//   //                   ),
//   //                 ),
//   //               ),
//   //             ),
//   //           ),
//   //
//   //           const SizedBox(height: 20),
//   //
//   //           /// 👥 USER LIST
//   //           Expanded(
//   //             child: usersState.when(
//   //               // data: (users) => ListView.builder(
//   //               //   padding: const EdgeInsets.symmetric(horizontal: 20),
//   //               //   itemCount: users.length,
//   //               //   itemBuilder: (context, index) {
//   //               //
//   //               //     final user = users[index];
//   //               //
//   //               //     return _userTile(user);
//   //               //   },
//   //               // ),
//   //               data: (users) {
//   //                 if (users.isEmpty) {
//   //                   return const Center(
//   //                     child: Text(
//   //                       "Type at least 3 letters to search users",
//   //                       style: TextStyle(
//   //                         fontSize: 16,
//   //                         fontWeight: FontWeight.w500,
//   //                       ),
//   //                     ),
//   //                   );
//   //                 }
//   //
//   //                 return ListView.builder(
//   //                   padding: const EdgeInsets.symmetric(horizontal: 20),
//   //                   itemCount: users.length,
//   //                   itemBuilder: (context, index) {
//   //                     final user = users[index];
//   //                     return _userTile(user);
//   //                   },
//   //                 );
//   //               },
//   //               loading: () =>
//   //               const Center(child: CircularProgressIndicator()),
//   //               error: (e, _) =>
//   //                   Center(child: Text("Error: ${e.toString()}")),
//   //             ),
//   //           ),
//   //         ],
//   //       ),
//   //     ),
//   //   );
//   // }
//
//   @override
//   Widget build(BuildContext context) {
//     final usersState = ref.watch(searchProvider);
//
//     return Column(
//       children: [
//
//         const SizedBox(height: 20),
//
//         /// 🔍 GLASS SEARCH BAR
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 20),
//           child: ClipRRect(
//             borderRadius: BorderRadius.circular(30),
//             child: BackdropFilter(
//               filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
//               child: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 15),
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(0.2),
//                   borderRadius: BorderRadius.circular(30),
//                 ),
//                 child: Row(
//                   children: [
//
//                     const Icon(Icons.search),
//
//                     const SizedBox(width: 10),
//
//                     Expanded(
//                       child: TextField(
//                         controller: _controller,
//                         decoration: const InputDecoration(
//                           hintText: "Search users...",
//                           border: InputBorder.none,
//                         ),
//                         onChanged: (value) {
//                           if (value.length >= 3) {
//                             ref.read(searchProvider.notifier).search(value);
//                           }
//                         },
//                       ),
//                     ),
//
//                     IconButton(
//                       icon: const Icon(Icons.arrow_forward),
//                       onPressed: () {
//                         if (_controller.text.length >= 3) {
//                           ref
//                               .read(searchProvider.notifier)
//                               .search(_controller.text);
//                         }
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//
//         const SizedBox(height: 20),
//
//         /// 👥 USER LIST
//         Expanded(
//           child: usersState.when(
//             data: (users) {
//               if (users.isEmpty) {
//                 return const Center(
//                   child: Text(
//                     "Type at least 3 letters to search users",
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 );
//               }
//
//               return ListView.builder(
//                 padding: const EdgeInsets.symmetric(horizontal: 20),
//                 itemCount: users.length,
//                 itemBuilder: (context, index) {
//                   final user = users[index];
//                   return _userTile(user);
//                 },
//               );
//             },
//             loading: () =>
//             const Center(child: CircularProgressIndicator()),
//             error: (e, _) =>
//                 Center(child: Text("Error: ${e.toString()}")),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _userTile(dynamic user) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 15),
//       padding: const EdgeInsets.all(15),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.2),
//         borderRadius: BorderRadius.circular(25),
//       ),
//       child: Row(
//         children: [
//
//           CircleAvatar(
//             radius: 25,
//             child: Text(user["name"][0]),
//           ),
//
//           const SizedBox(width: 15),
//
//           Expanded(
//             child: Text(
//               user["name"],
//               style: const TextStyle(
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ),
//
//           ElevatedButton(
//             onPressed: () async {
//               await ref
//                   .read(searchProvider.notifier)
//                   .sendRequest(user["_id"]);
//
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(
//                   content: Text("Request sent ✅"),
//                 ),
//               );
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: AppColors.primary,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(20),
//               ),
//             ),
//             child: const Text("Add"),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../../../core/constants/app_colors.dart';
// import '../providers/search_provider.dart';
//
// class SearchScreen extends ConsumerStatefulWidget {
//   const SearchScreen({super.key});
//
//   @override
//   ConsumerState<SearchScreen> createState() => _SearchScreenState();
// }
//
// class _SearchScreenState extends ConsumerState<SearchScreen> {
//
//   final TextEditingController _controller = TextEditingController();
//
//   @override
//   void initState() {
//     super.initState();
//
//     /// ✅ LOAD ALL USERS BY DEFAULT
//     Future.microtask(() {
//       ref.read(searchProvider.notifier).searchAllUsers();
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     final usersState = ref.watch(searchProvider);
//
//     return SafeArea(
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 20),
//         child: Column(
//           children: [
//
//             const SizedBox(height: 10),
//
//             /// 🔍 GLASS SEARCH BAR
//             ClipRRect(
//               borderRadius: BorderRadius.circular(30),
//               child: BackdropFilter(
//                 filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 15),
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.25),
//                     borderRadius: BorderRadius.circular(30),
//                   ),
//                   child: Row(
//                     children: [
//
//                       const Icon(Icons.search),
//
//                       const SizedBox(width: 10),
//
//                       Expanded(
//                         child: TextField(
//                           controller: _controller,
//                           decoration: const InputDecoration(
//                             hintText: "Search users...",
//                             border: InputBorder.none,
//                           ),
//                           onChanged: (value) {
//                             if (value.length >= 3) {
//                               ref.read(searchProvider.notifier).search(value);
//                             } else if (value.isEmpty) {
//                               ref.read(searchProvider.notifier).searchAllUsers();
//                             }
//                           },
//                         ),
//                       ),
//
//                       IconButton(
//                         icon: const Icon(Icons.arrow_forward),
//                         onPressed: () {
//                           if (_controller.text.length >= 3) {
//                             ref.read(searchProvider.notifier)
//                                 .search(_controller.text);
//                           }
//                         },
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 20),
//
//             /// 👥 USER LIST
//             Expanded(
//               child: usersState.when(
//                 data: (users) {
//
//                   if (users.isEmpty) {
//                     return const Center(
//                       child: Text(
//                         "No users found",
//                         style: TextStyle(fontSize: 16),
//                       ),
//                     );
//                   }
//
//                   return ListView.builder(
//                     itemCount: users.length,
//                     itemBuilder: (context, index) {
//                       final user = users[index];
//                       return _userTile(user);
//                     },
//                   );
//                 },
//                 loading: () =>
//                 const Center(child: CircularProgressIndicator()),
//                 error: (e, _) =>
//                     Center(child: Text("Error: $e")),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _userTile(dynamic user) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 15),
//       padding: const EdgeInsets.all(15),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.2),
//         borderRadius: BorderRadius.circular(25),
//       ),
//       child: Row(
//         children: [
//
//           CircleAvatar(
//             radius: 25,
//             backgroundColor: AppColors.primary.withOpacity(0.2),
//             child: Text(
//               user["name"][0].toUpperCase(),
//               style: const TextStyle(fontWeight: FontWeight.bold),
//             ),
//           ),
//
//           const SizedBox(width: 15),
//
//           Expanded(
//             child: Text(
//               user["name"],
//               style: const TextStyle(
//                 fontWeight: FontWeight.w600,
//                 fontSize: 16,
//               ),
//             ),
//           ),
//
//           ElevatedButton(
//             onPressed: () async {
//               await ref
//                   .read(searchProvider.notifier)
//                   .sendRequest(user["_id"]);
//
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(
//                   content: Text("Request sent ✅"),
//                 ),
//               );
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: AppColors.primary,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(20),
//               ),
//             ),
//             child: const Text("Add"),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../../../core/constants/app_colors.dart';
// import '../providers/search_provider.dart';
//
// class SearchScreen extends ConsumerStatefulWidget {
//
//
//   const SearchScreen({super.key});
//
//   @override
//   ConsumerState<SearchScreen> createState() => _SearchScreenState();
// }
//
// class _SearchScreenState extends ConsumerState<SearchScreen>
//     with SingleTickerProviderStateMixin {
//
//   final TextEditingController _controller = TextEditingController();
//
//   @override
//   void initState() {
//     super.initState();
//     Future.microtask(() {
//       ref.read(searchProvider.notifier).searchAllUsers();
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final usersState = ref.watch(searchProvider);
//
//     return SafeArea(
//       child: Column(
//         children: [
//
//           const SizedBox(height: 10),
//
//           /// 🔍 GLASS SEARCH BAR (LIKE IMAGE)
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(35),
//               child: BackdropFilter(
//                 filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
//                 child: Container(
//                   height: 55,
//                   padding: const EdgeInsets.symmetric(horizontal: 18),
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.18),
//                     borderRadius: BorderRadius.circular(35),
//                     border: Border.all(
//                       color: Colors.white.withOpacity(0.25),
//                     ),
//                   ),
//                   child: Row(
//                     children: [
//                       const Icon(Icons.search, size: 20),
//                       const SizedBox(width: 10),
//                       Expanded(
//                         child: TextField(
//                           controller: _controller,
//                           decoration: const InputDecoration(
//                             hintText: "Search Users",
//                             border: InputBorder.none,
//                           ),
//                           onChanged: (value) {
//                             ref.read(searchProvider.notifier).search(value);
//                           },
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//
//           const SizedBox(height: 20),
//
//           /// 👥 USERS LIST
//           Expanded(
//             child: usersState.when(
//               data: (users) {
//                 if (users.isEmpty) {
//                   return const Center(
//                     child: Text("No users found"),
//                   );
//                 }
//
//                 return ListView.builder(
//                   padding: const EdgeInsets.symmetric(horizontal: 20),
//                   itemCount: users.length,
//                   itemBuilder: (context, index) {
//                     return _userCard(users[index]);
//                   },
//                 );
//               },
//               loading: () =>
//               const Center(child: CircularProgressIndicator()),
//               error: (e, _) =>
//                   Center(child: Text("Error: $e")),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _userCard(dynamic user) {
//     final String name = user["name"];
//     final String email = user["email"];
//     final String initial = name[0].toUpperCase();
//
//     return Container(
//       margin: const EdgeInsets.only(bottom: 18),
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.18),
//         borderRadius: BorderRadius.circular(30),
//         border: Border.all(
//           color: Colors.white.withOpacity(0.25),
//         ),
//       ),
//       child: Row(
//         children: [
//
//           /// 🟣 Animated Initial Avatar
//           AnimatedContainer(
//             duration: const Duration(milliseconds: 400),
//             height: 55,
//             width: 55,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               gradient: LinearGradient(
//                 colors: [
//                   AppColors.primary.withOpacity(0.8),
//                   AppColors.primary.withOpacity(0.4),
//                 ],
//               ),
//             ),
//             alignment: Alignment.center,
//             child: Text(
//               initial,
//               style: const TextStyle(
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white,
//               ),
//             ),
//           ),
//
//           const SizedBox(width: 18),
//
//           /// NAME + EMAIL
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   name,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   email,
//                   style: TextStyle(
//                     fontSize: 13,
//                     color: Colors.black.withOpacity(0.6),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           /// REQUEST BUTTON
//           GestureDetector(
//             onTap: () async {
//               await ref
//                   .read(searchProvider.notifier)
//                   .sendRequest(user["_id"]);
//
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(content: Text("Request Sent ✅")),
//               );
//             },
//             child: Container(
//               padding:
//               const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//               decoration: BoxDecoration(
//                 color: AppColors.primary,
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: const Text(
//                 "Request",
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 13,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// import 'dart:ui';
// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../../../core/constants/app_colors.dart';
// import '../providers/search_provider.dart';
//
// class SearchScreen extends ConsumerStatefulWidget {
//   const SearchScreen({super.key});
//
//   @override
//   ConsumerState<SearchScreen> createState() => _SearchScreenState();
// }
//
// class _SearchScreenState extends ConsumerState<SearchScreen> {
//
//   final TextEditingController _controller = TextEditingController();
//   Timer? _debounce;
//
//   @override
//   void initState() {
//     super.initState();
//
//     /// ✅ Load all users by default
//     Future.microtask(() {
//       ref.read(searchProvider.notifier).search("");
//     });
//   }
//
//   @override
//   void dispose() {
//     _debounce?.cancel();
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final usersState = ref.watch(searchProvider);
//
//     return SafeArea(
//       child: Column(
//         children: [
//
//           const SizedBox(height: 10),
//
//           /// 🔍 GLASS SEARCH BAR
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(35),
//               child: BackdropFilter(
//                 filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
//                 child: Container(
//                   height: 55,
//                   padding: const EdgeInsets.symmetric(horizontal: 18),
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.18),
//                     borderRadius: BorderRadius.circular(35),
//                     border: Border.all(
//                       color: Colors.white.withOpacity(0.25),
//                     ),
//                   ),
//                   child: Row(
//                     children: [
//                       const Icon(Icons.search, size: 20),
//                       const SizedBox(width: 10),
//                       Expanded(
//                         child: TextField(
//                           controller: _controller,
//                           decoration: const InputDecoration(
//                             hintText: "Search Users",
//                             border: InputBorder.none,
//                           ),
//                           onChanged: (value) {
//
//                             /// 🔥 Debounce logic
//                             if (_debounce?.isActive ?? false) {
//                               _debounce!.cancel();
//                             }
//
//                             _debounce = Timer(
//                               const Duration(milliseconds: 500),
//                                   () {
//                                 ref
//                                     .read(searchProvider.notifier)
//                                     .search(value);
//                               },
//                             );
//                           },
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//
//           const SizedBox(height: 20),
//
//           /// 👥 USERS LIST
//           Expanded(
//             child: usersState.when(
//               data: (users) {
//
//                 if (users.isEmpty) {
//                   return const Center(
//                     child: Text(
//                       "No users found",
//                       style: TextStyle(fontSize: 16),
//                     ),
//                   );
//                 }
//
//                 return ListView.builder(
//                   padding: const EdgeInsets.symmetric(horizontal: 20),
//                   itemCount: users.length,
//                   itemBuilder: (context, index) {
//                     return _userCard(users[index]);
//                   },
//                 );
//               },
//               loading: () =>
//               const Center(child: CircularProgressIndicator()),
//               error: (e, _) =>
//                   Center(child: Text("Error: $e")),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _userCard(dynamic user) {
//     final String name = user["name"];
//     final String email = user["email"];
//     final String initial = name.isNotEmpty
//         ? name[0].toUpperCase()
//         : "?";
//
//     return Container(
//       margin: const EdgeInsets.only(bottom: 18),
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.18),
//         borderRadius: BorderRadius.circular(30),
//         border: Border.all(
//           color: Colors.white.withOpacity(0.25),
//         ),
//       ),
//       child: Row(
//         children: [
//
//           /// 🟣 Capital Animated Avatar
//           AnimatedContainer(
//             duration: const Duration(milliseconds: 300),
//             height: 55,
//             width: 55,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               gradient: LinearGradient(
//                 colors: [
//                   AppColors.primary.withOpacity(0.8),
//                   AppColors.primary.withOpacity(0.4),
//                 ],
//               ),
//             ),
//             alignment: Alignment.center,
//             child: Text(
//               initial,
//               style: const TextStyle(
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white,
//               ),
//             ),
//           ),
//
//           const SizedBox(width: 18),
//
//           /// NAME + EMAIL
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   name,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   email,
//                   style: TextStyle(
//                     fontSize: 13,
//                     color: Colors.black.withOpacity(0.6),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           /// REQUEST BUTTON
//           GestureDetector(
//             onTap: () async {
//               await ref
//                   .read(searchProvider.notifier)
//                   .sendRequest(user["_id"]);
//
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(content: Text("Request Sent ✅")),
//               );
//             },
//             child: Container(
//               padding: const EdgeInsets.symmetric(
//                   horizontal: 16, vertical: 8),
//               decoration: BoxDecoration(
//                 color: AppColors.primary,
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: const Text(
//                 "Request",
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 13,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// import 'dart:ui';
// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../../../core/constants/app_colors.dart';
// import '../providers/search_provider.dart';
//
// class SearchScreen extends ConsumerStatefulWidget {
//   const SearchScreen({super.key});
//
//   @override
//   ConsumerState<SearchScreen> createState() => _SearchScreenState();
// }
//
// class _SearchScreenState extends ConsumerState<SearchScreen> {
//
//   final TextEditingController _controller = TextEditingController();
//   Timer? _debounce;
//
//   @override
//   void dispose() {
//     _debounce?.cancel();
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final usersState = ref.watch(searchProvider);
//
//     return SafeArea(
//       child: Column(
//         children: [
//
//           const SizedBox(height: 10),
//
//           /// 🔍 GLASS SEARCH BAR
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(35),
//               child: BackdropFilter(
//                 filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
//                 child: Container(
//                   height: 55,
//                   padding: const EdgeInsets.symmetric(horizontal: 18),
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.18),
//                     borderRadius: BorderRadius.circular(35),
//                     border: Border.all(
//                       color: Colors.white.withOpacity(0.25),
//                     ),
//                   ),
//                   child: Row(
//                     children: [
//                       const Icon(Icons.search, size: 20),
//                       const SizedBox(width: 10),
//                       Expanded(
//                         child: TextField(
//                           controller: _controller,
//                           decoration: const InputDecoration(
//                             hintText: "Search Users",
//                             border: InputBorder.none,
//                           ),
//                           onChanged: (value) {
//
//                             /// 🔥 Debounce (500ms)
//                             if (_debounce?.isActive ?? false) {
//                               _debounce!.cancel();
//                             }
//
//                             _debounce = Timer(
//                               const Duration(milliseconds: 500),
//                                   () {
//                                 ref
//                                     .read(searchProvider.notifier)
//                                     .search(value);
//                               },
//                             );
//                           },
//                         ),
//                       ),
//
//                       /// 🔥 Clear Button
//                       if (_controller.text.isNotEmpty)
//                         GestureDetector(
//                           onTap: () {
//                             _controller.clear();
//                             ref
//                                 .read(searchProvider.notifier)
//                                 .loadAllUsers();
//                             setState(() {});
//                           },
//                           child: const Icon(Icons.close, size: 18),
//                         ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//
//           const SizedBox(height: 20),
//
//           /// 👥 USERS LIST
//           Expanded(
//             child: usersState.when(
//               data: (users) {
//
//                 /// 🔥 Show message if 1 letter typed
//                 if (_controller.text.length == 1) {
//                   return const Center(
//                     child: Text(
//                       "Type at least 2 letters",
//                       style: TextStyle(fontSize: 14),
//                     ),
//                   );
//                 }
//
//                 if (users.isEmpty) {
//                   return const Center(
//                     child: Text(
//                       "No users found",
//                       style: TextStyle(fontSize: 16),
//                     ),
//                   );
//                 }
//
//                 return ListView.builder(
//                   padding: const EdgeInsets.symmetric(horizontal: 20),
//                   itemCount: users.length,
//                   itemBuilder: (context, index) {
//                     return _userCard(users[index]);
//                   },
//                 );
//               },
//               loading: () =>
//               const Center(child: CircularProgressIndicator()),
//               error: (e, _) =>
//                   Center(child: Text("Error: $e")),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // Widget _userCard(dynamic user) {
//   //   final String name = user["name"] ?? "";
//   //   final String email = user["email"] ?? "";
//   //   final String initial =
//   //   name.isNotEmpty ? name[0].toUpperCase() : "?";
//   //
//   //   return Container(
//   //     margin: const EdgeInsets.only(bottom: 18),
//   //     padding: const EdgeInsets.all(18),
//   //     decoration: BoxDecoration(
//   //       color: Colors.white.withOpacity(0.18),
//   //       borderRadius: BorderRadius.circular(30),
//   //       border: Border.all(
//   //         color: Colors.white.withOpacity(0.25),
//   //       ),
//   //     ),
//   //     child: Row(
//   //       children: [
//   //
//   //         /// 🟣 Initial Avatar
//   //         Container(
//   //           height: 55,
//   //           width: 55,
//   //           decoration: BoxDecoration(
//   //             shape: BoxShape.circle,
//   //             gradient: LinearGradient(
//   //               colors: [
//   //                 AppColors.primary.withOpacity(0.8),
//   //                 AppColors.primary.withOpacity(0.4),
//   //               ],
//   //             ),
//   //           ),
//   //           alignment: Alignment.center,
//   //           child: Text(
//   //             initial,
//   //             style: const TextStyle(
//   //               fontSize: 22,
//   //               fontWeight: FontWeight.bold,
//   //               color: Colors.white,
//   //             ),
//   //           ),
//   //         ),
//   //
//   //         const SizedBox(width: 18),
//   //
//   //         /// NAME + EMAIL
//   //         Expanded(
//   //           child: Column(
//   //             crossAxisAlignment: CrossAxisAlignment.start,
//   //             children: [
//   //               Text(
//   //                 name,
//   //                 style: const TextStyle(
//   //                   fontSize: 16,
//   //                   fontWeight: FontWeight.w700,
//   //                 ),
//   //               ),
//   //               const SizedBox(height: 4),
//   //               Text(
//   //                 email,
//   //                 style: TextStyle(
//   //                   fontSize: 13,
//   //                   color: Colors.black.withOpacity(0.6),
//   //                 ),
//   //               ),
//   //             ],
//   //           ),
//   //         ),
//   //
//   //         /// REQUEST BUTTON
//   //         GestureDetector(
//   //           onTap: () async {
//   //             await ref
//   //                 .read(searchProvider.notifier)
//   //                 .sendRequest(user["_id"]);
//   //
//   //             ScaffoldMessenger.of(context).showSnackBar(
//   //               const SnackBar(content: Text("Request Sent ✅")),
//   //             );
//   //           },
//   //           child: Container(
//   //             padding: const EdgeInsets.symmetric(
//   //                 horizontal: 16, vertical: 8),
//   //             decoration: BoxDecoration(
//   //               color: AppColors.primary,
//   //               borderRadius: BorderRadius.circular(20),
//   //             ),
//   //             child: const Text(
//   //               "Request",
//   //               style: TextStyle(
//   //                 color: Colors.white,
//   //                 fontSize: 13,
//   //                 fontWeight: FontWeight.w600,
//   //               ),
//   //             ),
//   //           ),
//   //         ),
//   //       ],
//   //     ),
//   //   );
//   // }
//
//   Widget _userCard(dynamic user) {
//     final String name = user["name"] ?? "";
//     final String email = user["email"] ?? "";
//     final String userId = user["_id"];
//
//     final bool isRequested =
//     ref.watch(searchProvider.notifier).requestedUsers.contains(userId);
//
//     final String initial =
//     name.isNotEmpty ? name[0].toUpperCase() : "?";
//
//     return Container(
//       margin: const EdgeInsets.only(bottom: 18),
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.18),
//         borderRadius: BorderRadius.circular(30),
//         border: Border.all(
//           color: Colors.white.withOpacity(0.25),
//         ),
//       ),
//       child: Row(
//         children: [
//
//           /// 🟣 Avatar
//           Container(
//             height: 55,
//             width: 55,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               gradient: LinearGradient(
//                 colors: [
//                   AppColors.primary.withOpacity(0.8),
//                   AppColors.primary.withOpacity(0.4),
//                 ],
//               ),
//             ),
//             alignment: Alignment.center,
//             child: Text(
//               initial,
//               style: const TextStyle(
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white,
//               ),
//             ),
//           ),
//
//           const SizedBox(width: 18),
//
//           /// NAME + EMAIL
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   name,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   email,
//                   style: TextStyle(
//                     fontSize: 13,
//                     color: Colors.black.withOpacity(0.6),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           /// 🔥 TOGGLE BUTTON
//           GestureDetector(
//             onTap: isRequested
//                 ? null
//                 : () async {
//
//               await ref
//                   .read(searchProvider.notifier)
//                   .sendRequest(userId);
//
//               /// 🔥 POPUP DIALOG
//               showDialog(
//                 context: context,
//                 builder: (_) => AlertDialog(
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   title: const Text("Request Sent"),
//                   content: Text(
//                     "You have sent a request to $name",
//                   ),
//                   actions: [
//                     TextButton(
//                       onPressed: () {
//                         Navigator.pop(context);
//                       },
//                       child: const Text("OK"),
//                     ),
//                   ],
//                 ),
//               );
//             },
//             child: AnimatedContainer(
//               duration: const Duration(milliseconds: 300),
//               padding: const EdgeInsets.symmetric(
//                   horizontal: 18, vertical: 8),
//               decoration: BoxDecoration(
//                 color: isRequested
//                     ? Colors.grey.shade400
//                     : AppColors.primary,
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Text(
//                 isRequested ? "Requested" : "Request",
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontSize: 13,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// import 'dart:ui';
// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../../../core/constants/app_colors.dart';
// import '../providers/search_provider.dart';
//
// class SearchScreen extends ConsumerStatefulWidget {
//   const SearchScreen({super.key});
//
//   @override
//   ConsumerState<SearchScreen> createState() => _SearchScreenState();
// }
//
// class _SearchScreenState extends ConsumerState<SearchScreen> {
//   final TextEditingController _controller = TextEditingController();
//   Timer? _debounce;
//
//   @override
//   void dispose() {
//     _debounce?.cancel();
//     _controller.dispose();
//     super.dispose();
//   }
//
//   void _onSearchChanged(String value) {
//     setState(() {}); // refresh clear button
//
//     if (_debounce?.isActive ?? false) {
//       _debounce!.cancel();
//     }
//
//     _debounce = Timer(
//       const Duration(milliseconds: 500),
//           () {
//         ref.read(searchProvider.notifier).search(value);
//       },
//     );
//   }
//
//   void _clearSearch() {
//     _controller.clear();
//     ref.read(searchProvider.notifier).loadAllUsers();
//     setState(() {});
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final usersState = ref.watch(searchProvider);
//     final query = _controller.text.trim();
//
//     return SafeArea(
//       child: Column(
//         children: [
//           const SizedBox(height: 10),
//
//           /// 🔍 SEARCH BAR
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(35),
//               child: BackdropFilter(
//                 filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
//                 child: Container(
//                   height: 55,
//                   padding: const EdgeInsets.symmetric(horizontal: 18),
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.18),
//                     borderRadius: BorderRadius.circular(35),
//                     border: Border.all(
//                       color: Colors.white.withOpacity(0.25),
//                     ),
//                   ),
//                   child: Row(
//                     children: [
//                       const Icon(Icons.search, size: 20),
//                       const SizedBox(width: 10),
//                       Expanded(
//                         child: TextField(
//                           controller: _controller,
//                           decoration: const InputDecoration(
//                             hintText: "Search Users",
//                             border: InputBorder.none,
//                           ),
//                           onChanged: _onSearchChanged,
//                         ),
//                       ),
//                       if (_controller.text.isNotEmpty)
//                         GestureDetector(
//                           onTap: _clearSearch,
//                           child: const Icon(Icons.close, size: 18),
//                         ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//
//           const SizedBox(height: 20),
//
//           /// 👥 USERS LIST
//           Expanded(
//             child: usersState.when(
//               data: (users) {
//                 /// 1 LETTER MESSAGE
//                 if (query.length == 1) {
//                   return const Center(
//                     child: Text(
//                       "Type at least 2 letters",
//                       style: TextStyle(fontSize: 14),
//                     ),
//                   );
//                 }
//
//                 /// NO USERS FOUND (only when searching)
//                 if (query.length >= 2 && users.isEmpty) {
//                   return const Center(
//                     child: Text(
//                       "No users found",
//                       style: TextStyle(fontSize: 16),
//                     ),
//                   );
//                 }
//
//                 /// INITIAL EMPTY STATE
//                 if (users.isEmpty) {
//                   return const SizedBox();
//                 }
//
//                 return ListView.builder(
//                   padding: const EdgeInsets.symmetric(horizontal: 20),
//                   itemCount: users.length,
//                   itemBuilder: (context, index) {
//                     return _userCard(users[index]);
//                   },
//                 );
//               },
//               loading: () =>
//               const Center(child: CircularProgressIndicator()),
//               error: (_, __) =>
//               const Center(child: Text("Something went wrong")),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // Widget _userCard(dynamic user) {
//   //   final String name = user["name"] ?? "";
//   //   final String email = user["email"] ?? "";
//   //   final String userId = user["_id"];
//   //
//   //   final bool isRequested =
//   //   ref.watch(searchProvider.notifier).requestedUsers.contains(userId);
//   //
//   //   final String initial =
//   //   name.isNotEmpty ? name[0].toUpperCase() : "?";
//   //
//   //   return Container(
//   //     margin: const EdgeInsets.only(bottom: 18),
//   //     padding: const EdgeInsets.all(18),
//   //     decoration: BoxDecoration(
//   //       color: Colors.white.withOpacity(0.18),
//   //       borderRadius: BorderRadius.circular(30),
//   //       border: Border.all(
//   //         color: Colors.white.withOpacity(0.25),
//   //       ),
//   //     ),
//   //     child: Row(
//   //       children: [
//   //         /// 🟣 AVATAR
//   //         Container(
//   //           height: 55,
//   //           width: 55,
//   //           decoration: BoxDecoration(
//   //             shape: BoxShape.circle,
//   //             gradient: LinearGradient(
//   //               colors: [
//   //                 AppColors.primary.withOpacity(0.8),
//   //                 AppColors.primary.withOpacity(0.4),
//   //               ],
//   //             ),
//   //           ),
//   //           alignment: Alignment.center,
//   //           child: Text(
//   //             initial,
//   //             style: const TextStyle(
//   //               fontSize: 22,
//   //               fontWeight: FontWeight.bold,
//   //               color: Colors.white,
//   //             ),
//   //           ),
//   //         ),
//   //
//   //         const SizedBox(width: 18),
//   //
//   //         /// NAME + EMAIL
//   //         Expanded(
//   //           child: Column(
//   //             crossAxisAlignment: CrossAxisAlignment.start,
//   //             children: [
//   //               Text(
//   //                 name,
//   //                 style: const TextStyle(
//   //                   fontSize: 16,
//   //                   fontWeight: FontWeight.w700,
//   //                 ),
//   //               ),
//   //               const SizedBox(height: 4),
//   //               Text(
//   //                 email,
//   //                 style: TextStyle(
//   //                   fontSize: 13,
//   //                   color: Colors.black.withOpacity(0.6),
//   //                 ),
//   //               ),
//   //             ],
//   //           ),
//   //         ),
//   //
//   //         /// REQUEST BUTTON
//   //         GestureDetector(
//   //           onTap: isRequested
//   //               ? null
//   //               : () async {
//   //             await ref
//   //                 .read(searchProvider.notifier)
//   //                 .sendRequest(userId);
//   //
//   //             if (!mounted) return;
//   //
//   //             showDialog(
//   //               context: context,
//   //               builder: (_) => AlertDialog(
//   //                 shape: RoundedRectangleBorder(
//   //                   borderRadius: BorderRadius.circular(20),
//   //                 ),
//   //                 title: const Text("Request Sent"),
//   //                 content:
//   //                 Text("You have sent a request to $name"),
//   //                 actions: [
//   //                   TextButton(
//   //                     onPressed: () =>
//   //                         Navigator.pop(context),
//   //                     child: const Text("OK"),
//   //                   ),
//   //                 ],
//   //               ),
//   //             );
//   //           },
//   //           child: AnimatedContainer(
//   //             duration: const Duration(milliseconds: 300),
//   //             padding: const EdgeInsets.symmetric(
//   //                 horizontal: 18, vertical: 8),
//   //             decoration: BoxDecoration(
//   //               color: isRequested
//   //                   ? Colors.grey.shade400
//   //                   : AppColors.primary,
//   //               borderRadius: BorderRadius.circular(20),
//   //             ),
//   //             child: Text(
//   //               isRequested ? "Requested" : "Request",
//   //               style: const TextStyle(
//   //                 color: Colors.white,
//   //                 fontSize: 13,
//   //                 fontWeight: FontWeight.w600,
//   //               ),
//   //             ),
//   //           ),
//   //         ),
//   //       ],
//   //     ),
//   //   );
//   // }
//
//   Widget _userCard(dynamic user) {
//     final String name = user["name"] ?? "";
//     final String email = user["email"] ?? "";
//     final String userId = user["_id"];
//     final String relation = user["relationStatus"] ?? "none";
//
//     final String initial =
//     name.isNotEmpty ? name[0].toUpperCase() : "?";
//
//     return Container(
//       margin: const EdgeInsets.only(bottom: 18),
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(30),
//         color: Colors.white.withOpacity(0.15),
//         border: Border.all(
//           color: Colors.white.withOpacity(0.25),
//         ),
//
//         /// 🔥 INNER SHADOW EFFECT
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.25),
//             blurRadius: 12,
//             spreadRadius: -6,
//             offset: const Offset(0, 6),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           /// 🟣 AVATAR
//           Container(
//             height: 55,
//             width: 55,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               gradient: LinearGradient(
//                 colors: [
//                   AppColors.primary.withOpacity(0.8),
//                   AppColors.primary.withOpacity(0.4),
//                 ],
//               ),
//             ),
//             alignment: Alignment.center,
//             child: Text(
//               initial,
//               style: const TextStyle(
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white,
//               ),
//             ),
//           ),
//
//           const SizedBox(width: 18),
//
//           /// NAME + EMAIL (ellipsis)
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   name,
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   email,
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: TextStyle(
//                     fontSize: 13,
//                     color: Colors.black.withOpacity(0.6),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           const SizedBox(width: 12),
//
//           _buildActionButton(userId, relation),
//         ],
//       ),
//     );
//   }
//   Widget _buildActionButton(String userId, String relation) {
//     Color color;
//     String text;
//     bool disabled = false;
//
//     switch (relation) {
//       case "pending":
//         color = Colors.redAccent;
//         text = "Requested";
//         break;
//
//       case "contact":
//         color = Colors.orange;
//         text = "Remove";
//         break;
//
//       case "blocked":
//         color = Colors.grey;
//         text = "Blocked";
//         disabled = true;
//         break;
//
//       default:
//         color = AppColors.primary;
//         text = "Request";
//     }
//
//     return GestureDetector(
//       onTap: disabled
//           ? null
//           : () async {
//         if (relation == "none") {
//           await ref
//               .read(searchProvider.notifier)
//               .sendRequest(userId);
//         } else if (relation == "contact") {
//           await ref
//               .read(searchProvider.notifier)
//               .removeContact(userId);
//         }
//       },
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 250),
//         padding: const EdgeInsets.symmetric(
//             horizontal: 18, vertical: 8),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(20),
//           color: color.withOpacity(0.15),
//           border: Border.all(
//             color: color.withOpacity(0.6),
//           ),
//         ),
//         child: Text(
//           text,
//           style: TextStyle(
//             color: color,
//             fontSize: 13,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// import 'dart:ui';
// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../../../core/constants/app_colors.dart';
// import '../providers/search_provider.dart';
//
// class SearchScreen extends ConsumerStatefulWidget {
//   const SearchScreen({super.key});
//
//   @override
//   ConsumerState<SearchScreen> createState() => _SearchScreenState();
// }
//
// class _SearchScreenState extends ConsumerState<SearchScreen> {
//   final TextEditingController _controller = TextEditingController();
//   Timer? _debounce;
//
//   /// 🔥 Local relation state for instant toggle
//   final Map<String, String> _localRelation = {};
//
//   @override
//   void dispose() {
//     _debounce?.cancel();
//     _controller.dispose();
//     super.dispose();
//   }
//
//   void _onSearchChanged(String value) {
//     setState(() {});
//
//     _debounce?.cancel();
//     _debounce = Timer(const Duration(milliseconds: 500), () {
//       ref.read(searchProvider.notifier).search(value);
//     });
//   }
//
//   void _clearSearch() {
//     _controller.clear();
//     ref.read(searchProvider.notifier).loadAllUsers();
//     setState(() {});
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final usersState = ref.watch(searchProvider);
//     final query = _controller.text.trim();
//
//     return SafeArea(
//       child: Column(
//         children: [
//           const SizedBox(height: 10),
//
//           /// 🔍 SEARCH BAR
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(35),
//               child: BackdropFilter(
//                 filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
//                 child: Container(
//                   height: 55,
//                   padding: const EdgeInsets.symmetric(horizontal: 18),
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.18),
//                     borderRadius: BorderRadius.circular(35),
//                     border: Border.all(
//                       color: Colors.white.withOpacity(0.25),
//                     ),
//                   ),
//                   child: Row(
//                     children: [
//                       const Icon(Icons.search, size: 20),
//                       const SizedBox(width: 10),
//                       Expanded(
//                         child: TextField(
//                           controller: _controller,
//                           decoration: const InputDecoration(
//                             hintText: "Search Users",
//                             border: InputBorder.none,
//                           ),
//                           onChanged: _onSearchChanged,
//                         ),
//                       ),
//                       if (_controller.text.isNotEmpty)
//                         GestureDetector(
//                           onTap: _clearSearch,
//                           child: const Icon(Icons.close, size: 18),
//                         ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//
//           const SizedBox(height: 20),
//
//           /// 👥 USERS LIST
//           Expanded(
//             child: usersState.when(
//               data: (users) {
//                 if (query.length == 1) {
//                   return const Center(
//                     child: Text("Type at least 2 letters"),
//                   );
//                 }
//
//                 if (query.length >= 2 && users.isEmpty) {
//                   return const Center(
//                     child: Text("No users found"),
//                   );
//                 }
//
//                 if (users.isEmpty) return const SizedBox();
//
//                 /// 🔥 ONE BIG GLASS CONTAINER
//                 return Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 20),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(35),
//                     child: BackdropFilter(
//                       filter:
//                       ImageFilter.blur(sigmaX: 50, sigmaY: 50),
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(
//                             vertical: 20),
//                         decoration: BoxDecoration(
//                           borderRadius:
//                           BorderRadius.circular(35),
//                           color:
//                           Colors.white.withOpacity(0.12),
//                           border: Border.all(
//                             color:
//                             Colors.white.withOpacity(0.25),
//                           ),
//
//                           /// 🔥 TOP INNER LIGHT SHADOW
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.white
//                                   .withOpacity(0.35),
//                               blurRadius: 30,
//                               spreadRadius: -15,
//                               offset:
//                               const Offset(0, -12),
//                             ),
//                           ],
//                         ),
//                         child: ListView.builder(
//                           shrinkWrap: true,
//                           physics:
//                           const BouncingScrollPhysics(),
//                           itemCount: users.length,
//                           itemBuilder: (context, index) {
//                             return _userCard(
//                                 users[index]);
//                           },
//                         ),
//                       ),
//                     ),
//                   ),
//                 );
//               },
//               loading: () =>
//               const Center(child: CircularProgressIndicator()),
//               error: (_, __) =>
//               const Center(child: Text("Something went wrong")),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   /// USER CARD (NO SHADOW HERE)
//   Widget _userCard(dynamic user) {
//     final String name = user["name"] ?? "";
//     final String email = user["email"] ?? "";
//     final String userId = user["_id"];
//
//     final String relation =
//         _localRelation[userId] ??
//             user["relationStatus"] ??
//             "none";
//
//     final String initial =
//     name.isNotEmpty ? name[0].toUpperCase() : "?";
//
//     return Container(
//       margin:
//       const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(30),
//         color: Colors.white.withOpacity(0.18),
//         border: Border.all(
//           color: Colors.white.withOpacity(0.25),
//         ),
//       ),
//       child: Row(
//         children: [
//           /// AVATAR
//           Container(
//             height: 55,
//             width: 55,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               gradient: LinearGradient(
//                 colors: [
//                   AppColors.primary.withOpacity(0.8),
//                   AppColors.primary.withOpacity(0.4),
//                 ],
//               ),
//             ),
//             alignment: Alignment.center,
//             child: Text(
//               initial,
//               style: const TextStyle(
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white,
//               ),
//             ),
//           ),
//
//           const SizedBox(width: 18),
//
//           /// NAME + EMAIL
//           Expanded(
//             child: Column(
//               crossAxisAlignment:
//               CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   name,
//                   maxLines: 1,
//                   overflow:
//                   TextOverflow.ellipsis,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight:
//                     FontWeight.w700,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   email,
//                   maxLines: 1,
//                   overflow:
//                   TextOverflow.ellipsis,
//                   style: TextStyle(
//                     fontSize: 13,
//                     color: Colors.black
//                         .withOpacity(0.6),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           const SizedBox(width: 12),
//
//           _buildActionButton(userId, relation),
//         ],
//       ),
//     );
//   }
//
//   /// BUTTON WITH INSTANT TOGGLE
//   Widget _buildActionButton(
//       String userId, String relation) {
//     Color color = _getColor(relation);
//     String text = _getText(relation);
//     bool disabled = relation == "blocked";
//
//     return GestureDetector(
//       onTap: disabled
//           ? null
//           : () async {
//         if (relation == "none") {
//           setState(() {
//             _localRelation[userId] =
//             "pending";
//           });
//           await ref
//               .read(searchProvider.notifier)
//               .sendRequest(userId);
//         } else if (relation ==
//             "pending") {
//           setState(() {
//             _localRelation[userId] =
//             "none";
//           });
//         } else if (relation ==
//             "contact") {
//           setState(() {
//             _localRelation[userId] =
//             "none";
//           });
//           await ref
//               .read(searchProvider.notifier)
//               .removeContact(userId);
//         }
//       },
//       child: AnimatedContainer(
//         duration:
//         const Duration(milliseconds: 250),
//         padding: const EdgeInsets.symmetric(
//             horizontal: 18, vertical: 8),
//         decoration: BoxDecoration(
//           borderRadius:
//           BorderRadius.circular(20),
//           color: color.withOpacity(0.15),
//           border: Border.all(
//             color: color.withOpacity(0.6),
//           ),
//         ),
//         child: Text(
//           text,
//           style: TextStyle(
//             color: color,
//             fontSize: 13,
//             fontWeight:
//             FontWeight.w600,
//           ),
//         ),
//       ),
//     );
//   }
//
//   Color _getColor(String relation) {
//     switch (relation) {
//       case "pending":
//         return Colors.redAccent;
//       case "contact":
//         return Colors.orange;
//       case "blocked":
//         return Colors.grey;
//       default:
//         return AppColors.primary;
//     }
//   }
//
//   String _getText(String relation) {
//     switch (relation) {
//       case "pending":
//         return "Requested";
//       case "contact":
//         return "Remove";
//       case "blocked":
//         return "Blocked";
//       default:
//         return "Request";
//     }
//   }
// }
//
// import 'dart:ui';
// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../../../core/constants/app_colors.dart';
// import '../providers/search_provider.dart';
//
// class SearchScreen extends ConsumerStatefulWidget {
//   const SearchScreen({super.key});
//
//   @override
//   ConsumerState<SearchScreen> createState() => _SearchScreenState();
// }
//
// class _SearchScreenState extends ConsumerState<SearchScreen> {
//   final TextEditingController _controller = TextEditingController();
//   Timer? _debounce;
//
//   final Map<String, String> _localRelation = {};
//
//   @override
//   void dispose() {
//     _debounce?.cancel();
//     _controller.dispose();
//     super.dispose();
//   }
//
//   void _onSearchChanged(String value) {
//     setState(() {});
//     _debounce?.cancel();
//     _debounce = Timer(const Duration(milliseconds: 500), () {
//       ref.read(searchProvider.notifier).search(value);
//     });
//   }
//
//   void _clearSearch() {
//     _controller.clear();
//     ref.read(searchProvider.notifier).loadAllUsers();
//     setState(() {});
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final usersState = ref.watch(searchProvider);
//     final query = _controller.text.trim();
//
//     return SafeArea(
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 20),
//         child: Column(
//           children: [
//
//             const SizedBox(height: 12),
//
//             /// 🔍 SEARCH BAR
//             ClipRRect(
//               borderRadius: BorderRadius.circular(35),
//               child: BackdropFilter(
//                 filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
//                 child: Container(
//                   height: 55,
//                   padding: const EdgeInsets.symmetric(horizontal: 18),
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.18),
//                     borderRadius: BorderRadius.circular(35),
//                     border: Border.all(
//                       color: Colors.white.withOpacity(0.25),
//                     ),
//                   ),
//                   child: Row(
//                     children: [
//                       const Icon(Icons.search, size: 20),
//                       const SizedBox(width: 10),
//                       Expanded(
//                         child: TextField(
//                           controller: _controller,
//                           decoration: const InputDecoration(
//                             hintText: "Search Users",
//                             border: InputBorder.none,
//                           ),
//                           onChanged: _onSearchChanged,
//                         ),
//                       ),
//                       if (_controller.text.isNotEmpty)
//                         GestureDetector(
//                           onTap: _clearSearch,
//                           child: const Icon(Icons.close, size: 18),
//                         ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 18),
//
//             /// 👥 USERS LIST
//             Expanded(
//               child: usersState.when(
//                 data: (users) {
//                   if (query.length == 1) {
//                     return const Center(
//                       child: Text("Type at least 2 letters"),
//                     );
//                   }
//
//                   if (query.length >= 2 && users.isEmpty) {
//                     return const Center(
//                       child: Text("No users found"),
//                     );
//                   }
//
//                   if (users.isEmpty) return const SizedBox();
//
//                   return ClipRRect(
//                     borderRadius: BorderRadius.circular(35),
//                     child: BackdropFilter(
//                       filter:
//                       ImageFilter.blur(sigmaX: 50, sigmaY: 50),
//                       child: Container(
//                         padding: const EdgeInsets.all(20), // 🔥 equal all sides
//                         margin: const EdgeInsets.only(
//                             bottom: 16), // 🔥 space above bottom nav
//                         decoration: BoxDecoration(
//                           borderRadius:
//                           BorderRadius.circular(35),
//                           color:
//                           Colors.white.withOpacity(0.12),
//                           border: Border.all(
//                             color:
//                             Colors.white.withOpacity(0.25),
//                           ),
//
//                           /// 🔥 balanced inner glow (top soft)
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.white
//                                   .withOpacity(0.25),
//                               blurRadius: 30,
//                               spreadRadius: -18,
//                               offset:
//                               const Offset(0, -10),
//                             ),
//                           ],
//                         ),
//                         child: ListView.separated(
//                           physics:
//                           const BouncingScrollPhysics(),
//                           itemCount: users.length,
//                           separatorBuilder: (_, __) =>
//                           const SizedBox(height: 14),
//                           itemBuilder: (context, index) {
//                             return _userCard(
//                                 users[index]);
//                           },
//                         ),
//                       ),
//                     ),
//                   );
//                 },
//                 loading: () =>
//                 const Center(child: CircularProgressIndicator()),
//                 error: (_, __) =>
//                 const Center(child: Text("Something went wrong")),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   /// USER CARD (no side margins anymore)
//   Widget _userCard(dynamic user) {
//     final String name = user["name"] ?? "";
//     final String email = user["email"] ?? "";
//     final String userId = user["_id"];
//
//     final String relation =
//         _localRelation[userId] ??
//             user["relationStatus"] ??
//             "none";
//
//     final String initial =
//     name.isNotEmpty ? name[0].toUpperCase() : "?";
//
//     return Container(
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(28),
//         color: Colors.white.withOpacity(0.18),
//         border: Border.all(
//           color: Colors.white.withOpacity(0.25),
//         ),
//       ),
//       child: Row(
//         children: [
//
//           /// Avatar
//           Container(
//             height: 55,
//             width: 55,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               gradient: LinearGradient(
//                 colors: [
//                   AppColors.primary.withOpacity(0.8),
//                   AppColors.primary.withOpacity(0.4),
//                 ],
//               ),
//             ),
//             alignment: Alignment.center,
//             child: Text(
//               initial,
//               style: const TextStyle(
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white,
//               ),
//             ),
//           ),
//
//           const SizedBox(width: 16),
//
//           /// Name + Email
//           Expanded(
//             child: Column(
//               crossAxisAlignment:
//               CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   name,
//                   maxLines: 1,
//                   overflow:
//                   TextOverflow.ellipsis,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight:
//                     FontWeight.w700,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   email,
//                   maxLines: 1,
//                   overflow:
//                   TextOverflow.ellipsis,
//                   style: TextStyle(
//                     fontSize: 13,
//                     color: Colors.black
//                         .withOpacity(0.6),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           const SizedBox(width: 10),
//
//           _buildActionButton(userId, relation),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildActionButton(
//       String userId, String relation) {
//     Color color = _getColor(relation);
//     String text = _getText(relation);
//     bool disabled = relation == "blocked";
//
//     return GestureDetector(
//       onTap: disabled
//           ? null
//           : () async {
//         if (relation == "none") {
//           setState(() {
//             _localRelation[userId] =
//             "pending";
//           });
//           await ref
//               .read(searchProvider.notifier)
//               .sendRequest(userId);
//         } else if (relation ==
//             "pending") {
//           setState(() {
//             _localRelation[userId] =
//             "none";
//           });
//         } else if (relation ==
//             "contact") {
//           setState(() {
//             _localRelation[userId] =
//             "none";
//           });
//           await ref
//               .read(searchProvider.notifier)
//               .removeContact(userId);
//         }
//       },
//       child: AnimatedContainer(
//         duration:
//         const Duration(milliseconds: 250),
//         padding: const EdgeInsets.symmetric(
//             horizontal: 18, vertical: 8),
//         decoration: BoxDecoration(
//           borderRadius:
//           BorderRadius.circular(20),
//           color: color.withOpacity(0.15),
//           border: Border.all(
//             color: color.withOpacity(0.6),
//           ),
//         ),
//         child: Text(
//           text,
//           style: TextStyle(
//             color: color,
//             fontSize: 13,
//             fontWeight:
//             FontWeight.w600,
//           ),
//         ),
//       ),
//     );
//   }
//
//   Color _getColor(String relation) {
//     switch (relation) {
//       case "pending":
//         return Colors.redAccent;
//       case "contact":
//         return Colors.orange;
//       case "blocked":
//         return Colors.grey;
//       default:
//         return AppColors.primary;
//     }
//   }
//
//   String _getText(String relation) {
//     switch (relation) {
//       case "pending":
//         return "Requested";
//       case "contact":
//         return "Remove";
//       case "blocked":
//         return "Blocked";
//       default:
//         return "Request";
//     }
//   }
// }

import 'dart:ui';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../providers/search_provider.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(searchProvider.notifier).loadAllUsers();
    });
  }

  void _onSearchChanged(String value) {
    setState(() {});
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      ref.read(searchProvider.notifier).search(value);
    });
  }

  void _clearSearch() {
    _controller.clear();
    ref.read(searchProvider.notifier).loadAllUsers();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final usersState = ref.watch(searchProvider);
    final query = _controller.text.trim();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 12),

            /// SEARCH BAR
            ClipRRect(
              borderRadius: BorderRadius.circular(35),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
                child: Container(
                  height: 55,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(35),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.25),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.search, size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _controller,
                          decoration: const InputDecoration(
                            hintText: "Search Users",
                            border: InputBorder.none,
                          ),
                          onChanged: _onSearchChanged,
                        ),
                      ),
                      if (_controller.text.isNotEmpty)
                        GestureDetector(
                          onTap: _clearSearch,
                          child: const Icon(Icons.close, size: 18),
                        ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 18),

            /// USER LIST
            Expanded(
              child: usersState.when(
                data: (users) {
                  if (query.length == 1) {
                    return const Center(
                      child: Text("Type at least 2 letters"),
                    );
                  }

                  if (query.length >= 2 && users.isEmpty) {
                    return const Center(
                      child: Text("No users found"),
                    );
                  }

                  if (users.isEmpty) return const SizedBox();

                  return ClipRRect(
                    borderRadius: BorderRadius.circular(35),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(35),
                          color: Colors.white.withOpacity(0.12),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.25),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.white.withOpacity(0.25),
                              blurRadius: 30,
                              spreadRadius: -18,
                              offset: const Offset(0, -10),
                            ),
                          ],
                        ),
                        child: ListView.separated(
                          physics: const BouncingScrollPhysics(),
                          itemCount: users.length,
                          separatorBuilder: (_, __) =>
                          const SizedBox(height: 14),
                          itemBuilder: (context, index) {
                            return _userCard(users[index]);
                          },
                        ),
                      ),
                    ),
                  );
                },
                loading: () =>
                const Center(child: CircularProgressIndicator()),
                error: (_, __) =>
                const Center(child: Text("Something went wrong")),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _userCard(dynamic user) {
    final String name = user["name"] ?? "";
    final String email = user["email"] ?? "";
    final String userId = user["_id"];
    final String relation = user["relationStatus"] ?? "none";

    final String initial =
    name.isNotEmpty ? name[0].toUpperCase() : "?";

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        color: Colors.white.withOpacity(0.18),
        border: Border.all(
          color: Colors.white.withOpacity(0.25),
        ),
      ),
      child: Row(
        children: [
          Container(
            height: 55,
            width: 55,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  AppColors.primary.withOpacity(0.8),
                  AppColors.primary.withOpacity(0.4),
                ],
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              initial,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  email,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.black.withOpacity(0.6),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 10),

          _buildActionButton(userId, relation),
        ],
      ),
    );
  }

  Widget _buildActionButton(String userId, String relation) {
    final notifier = ref.read(searchProvider.notifier);

    return GestureDetector(
      onTap: () async {
        if (relation == "none") {
          notifier.updateUserRelation(userId, "pending");
          await notifier.sendRequest(userId);
        } else if (relation == "pending") {
          notifier.updateUserRelation(userId, "none");
        } else if (relation == "contact") {
          notifier.updateUserRelation(userId, "none");
          await notifier.removeContact(userId);
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding:
        const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: _getColor(relation).withOpacity(0.15),
          border: Border.all(
            color: _getColor(relation).withOpacity(0.6),
          ),
        ),
        child: Text(
          _getText(relation),
          style: TextStyle(
            color: _getColor(relation),
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Color _getColor(String relation) {
    switch (relation) {
      case "pending":
        return Colors.redAccent;
      case "contact":
        return Colors.orange;
      case "blocked":
        return Colors.grey;
      default:
        return AppColors.primary;
    }
  }

  String _getText(String relation) {
    switch (relation) {
      case "pending":
        return "Requested";
      case "contact":
        return "Remove";
      case "blocked":
        return "Blocked";
      default:
        return "Request";
    }
  }
}