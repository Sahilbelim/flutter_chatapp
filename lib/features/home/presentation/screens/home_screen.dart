// // import 'package:flutter/material.dart';
// // import '../../../chat/presentation/screens/chat_list_screen.dart';
// // import '../../../request/presentation/screens/request_screen.dart';
// // import '../../../profile/presentation/screens/profile_screen.dart';
// // import '../../../../core/constants/app_colors.dart';
// //
// // class HomeScreen extends StatefulWidget {
// //   const HomeScreen({super.key});
// //
// //   @override
// //   State<HomeScreen> createState() => _HomeScreenState();
// // }
// //
// // class _HomeScreenState extends State<HomeScreen> {
// //
// //   int currentIndex = 0;
// //
// //   final pages = [
// //     const ChatListScreen(),
// //     const RequestScreen(),
// //     const ProfileScreen(),
// //   ];
// //
// //   @override
// //   Widget build(BuildContext context) {
// //
// //     return Scaffold(
// //       body: pages[currentIndex],
// //
// //       bottomNavigationBar: Container(
// //         decoration: BoxDecoration(
// //           color: Colors.white.withOpacity(0.9),
// //           borderRadius: const BorderRadius.vertical(
// //             top: Radius.circular(25),
// //           ),
// //         ),
// //         child: BottomNavigationBar(
// //           currentIndex: currentIndex,
// //           onTap: (index) {
// //             setState(() {
// //               currentIndex = index;
// //             });
// //           },
// //           backgroundColor: Colors.transparent,
// //           selectedItemColor: AppColors.primary,
// //           unselectedItemColor: Colors.grey,
// //           items: const [
// //             BottomNavigationBarItem(
// //               icon: Icon(Icons.chat_bubble_outline),
// //               label: "Chats",
// //             ),
// //             BottomNavigationBarItem(
// //               icon: Icon(Icons.person_add_alt_1),
// //               label: "Requests",
// //             ),
// //             BottomNavigationBarItem(
// //               icon: Icon(Icons.person_outline),
// //               label: "Profile",
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
//
// import 'dart:ui';
// import 'package:flutter/material.dart';
// import '../../../chat/presentation/screens/chat_list_screen.dart';
// import '../../../request/presentation/screens/request_screen.dart';
// import '../../../profile/presentation/screens/profile_screen.dart';
// import '../../../../core/constants/app_colors.dart';
//
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//
//   int currentIndex = 0;
//
//   final pages = const [
//     ChatListScreen(),
//     RequestScreen(),
//     ProfileScreen(),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       extendBody: true, // Important for floating effect
//       body: pages[currentIndex],
//
//       bottomNavigationBar: Padding(
//         padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(35),
//           child: BackdropFilter(
//             filter: ImageFilter.blur(sigmaX: 25, sigmaY: 25),
//             child: Container(
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.15),
//                 borderRadius: BorderRadius.circular(35),
//                 border: Border.all(
//                   color: Colors.white.withOpacity(0.3),
//                 ),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   _navItem(Icons.chat_bubble_outline, "Chats", 0),
//                   _navItem(Icons.person_add_alt_1, "Requests", 1),
//                   _navItem(Icons.person_outline, "Profile", 2),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _navItem(IconData icon, String label, int index) {
//     final bool isSelected = currentIndex == index;
//
//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           currentIndex = index;
//         });
//       },
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 250),
//         padding: const EdgeInsets.symmetric(
//             horizontal: 18, vertical: 12),
//         decoration: BoxDecoration(
//           gradient: isSelected
//               ? const LinearGradient(
//             colors: [
//               AppColors.primary,
//               AppColors.primaryDark,
//             ],
//           )
//               : null,
//           borderRadius: BorderRadius.circular(30),
//         ),
//         child: Row(
//           children: [
//             Icon(
//               icon,
//               color: isSelected
//                   ? Colors.white
//                   : Colors.black.withOpacity(0.6),
//             ),
//             if (isSelected) ...[
//               const SizedBox(width: 8),
//               Text(
//                 label,
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ]
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// import 'dart:ui';
// import 'package:flutter/material.dart';
// import '../../../chat/presentation/screens/chat_list_screen.dart';
// import '../../../request/presentation/screens/request_screen.dart';
// import '../../../profile/presentation/screens/profile_screen.dart';
// import '../../../../core/constants/app_colors.dart';
//
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//
//   int currentIndex = 0;
//   final PageController _pageController = PageController();
//
//   final pages = const [
//     ChatListScreen(),
//     RequestScreen(),
//     ProfileScreen(),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       extendBody: true,
//
//       /// 🔥 Smooth Page Transition
//       body: PageView(
//         controller: _pageController,
//         physics: const BouncingScrollPhysics(),
//         onPageChanged: (index) {
//           setState(() => currentIndex = index);
//         },
//         children: pages,
//       ),
//
//       /// 🔥 Glass Floating Navigation
//       // bottomNavigationBar: Padding(
//       //   padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
//       //   child: ClipRRect(
//       //     borderRadius: BorderRadius.circular(40),
//       //     child: BackdropFilter(
//       //       filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
//       //       child: Container(
//       //         height: 75,
//       //         decoration: BoxDecoration(
//       //           color: Colors.white.withOpacity(0.12),
//       //           borderRadius: BorderRadius.circular(40),
//       //           border: Border.all(
//       //             color: Colors.white.withOpacity(0.25),
//       //           ),
//       //         ),
//       //         child: Stack(
//       //           children: [
//       //
//       //             /// 🔥 Animated Moving Pill
//       //             AnimatedAlign(
//       //               duration: const Duration(milliseconds: 350),
//       //               curve: Curves.easeInOut,
//       //               alignment: Alignment(
//       //                 -1 + (currentIndex * 1.0),
//       //                 0,
//       //               ),
//       //               child: Padding(
//       //                 padding: const EdgeInsets.symmetric(horizontal: 10),
//       //                 child: Container(
//       //                   width: MediaQuery.of(context).size.width / 3 - 35,
//       //                   height: 55,
//       //                   decoration: BoxDecoration(
//       //                     gradient: const LinearGradient(
//       //                       colors: [
//       //                         AppColors.primary,
//       //                         AppColors.primaryDark,
//       //                       ],
//       //                     ),
//       //                     borderRadius: BorderRadius.circular(30),
//       //                     boxShadow: [
//       //                       BoxShadow(
//       //                         color: AppColors.primary.withOpacity(0.4),
//       //                         blurRadius: 20,
//       //                         spreadRadius: 1,
//       //                       )
//       //                     ],
//       //                   ),
//       //                 ),
//       //               ),
//       //             ),
//       //
//       //             /// 🔥 Icons Row
//       //             Row(
//       //               mainAxisAlignment: MainAxisAlignment.spaceAround,
//       //               children: [
//       //                 _navItem(Icons.chat_bubble_outline, 0),
//       //                 _navItem(Icons.person_add_alt_1, 1),
//       //                 _navItem(Icons.person_outline, 2),
//       //               ],
//       //             ),
//       //           ],
//       //         ),
//       //       ),
//       //     ),
//       //   ),
//       // ),
//
//       bottomNavigationBar: Padding(
//         padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(45),
//           child: BackdropFilter(
//             filter: ImageFilter.blur(sigmaX: 60, sigmaY: 60), // 🔥 stronger blur
//             child: Container(
//               height: 80,
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.08), // softer glass
//                 borderRadius: BorderRadius.circular(45),
//                 border: Border.all(
//                   color: Colors.white.withOpacity(0.25),
//                 ),
//               ),
//               child: Stack(
//                 alignment: Alignment.center,
//                 children: [
//
//                   /// 🌊 Light Glass Pill (Low Opacity)
//                   AnimatedAlign(
//                     duration: const Duration(milliseconds: 400),
//                     curve: Curves.easeInOutCubic,
//                     alignment: Alignment(
//                       -1 + (currentIndex * 1.0),
//                       0,
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 12),
//                       child: Container(
//                         width: MediaQuery.of(context).size.width / 3 - 40,
//                         height: 58,
//                         decoration: BoxDecoration(
//                           color: AppColors.primary.withOpacity(0.18), // 🔥 LOW opacity
//                           borderRadius: BorderRadius.circular(35),
//                           border: Border.all(
//                             color: AppColors.primary.withOpacity(0.35),
//                           ),
//                           boxShadow: [
//                             BoxShadow(
//                               color: AppColors.primary.withOpacity(0.25),
//                               blurRadius: 25,
//                               spreadRadius: 1,
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//
//                   /// Icons
//                   Row(
//                     children: [
//                       _navItem(Icons.chat_bubble_outline, 0),
//                       _navItem(Icons.person_add_alt_1, 1),
//                       _navItem(Icons.person_outline, 2),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//
//     );
//   }
//
//   Widget _navItem(IconData icon, int index) {
//
//     final bool isSelected = currentIndex == index;
//
//     return Expanded(
//       child: GestureDetector(
//         onTap: () {
//           setState(() => currentIndex = index);
//           _pageController.animateToPage(
//             index,
//             duration: const Duration(milliseconds: 400),
//             curve: Curves.easeInOut,
//           );
//         },
//         child: Container(
//           alignment: Alignment.center,
//           child: AnimatedSwitcher(
//             duration: const Duration(milliseconds: 250),
//             child: Icon(
//               icon,
//               key: ValueKey(isSelected),
//               color: isSelected
//                   ? Colors.white
//                   : Colors.white.withOpacity(0.6),
//               size: 26,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// import 'dart:ui';
// import 'package:flutter/material.dart';
// import '../../../chat/presentation/screens/chat_list_screen.dart';
// import '../../../request/presentation/screens/request_screen.dart';
// import '../../../profile/presentation/screens/profile_screen.dart';
// import '../../../../core/constants/app_colors.dart';
//
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//
//   int currentIndex = 0;
//   final PageController _pageController = PageController();
//
//   final pages = const [
//     ChatListScreen(),
//     RequestScreen(),
//     ProfileScreen(),
//   ];
//
//   String get _title {
//     switch (currentIndex) {
//       case 0:
//         return "Chatfy";
//       case 1:
//         return "Requests";
//       case 2:
//         return "Profile";
//       default:
//         return "Chatfy";
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       extendBody: true,
//       extendBodyBehindAppBar: true,
//
//       /// 🔥 GLASS TOP NAVIGATION
//       // appBar: PreferredSize(
//       //   preferredSize: const Size.fromHeight(80),
//       //   child: ClipRRect(
//       //     child: BackdropFilter(
//       //       filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
//       //       child: AppBar(
//       //         backgroundColor: Colors.white.withOpacity(0.07),
//       //         elevation: 0,
//       //         centerTitle: true,
//       //         title: AnimatedSwitcher(
//       //           duration: const Duration(milliseconds: 300),
//       //           child: Text(
//       //             _title,
//       //             key: ValueKey(_title),
//       //             style: const TextStyle(
//       //               fontSize: 22,
//       //               fontWeight: FontWeight.bold,
//       //               letterSpacing: 1,
//       //             ),
//       //           ),
//       //         ),
//       //         actions: [
//       //           if (currentIndex == 0)
//       //             IconButton(
//       //               icon: const Icon(Icons.search),
//       //               onPressed: () {},
//       //             ),
//       //           if (currentIndex == 1)
//       //             IconButton(
//       //               icon: const Icon(Icons.notifications_none),
//       //               onPressed: () {},
//       //             ),
//       //           const SizedBox(width: 10),
//       //         ],
//       //       ),
//       //     ),
//       //   ),
//       // ),
//       // appBar: PreferredSize(
//       //   preferredSize: const Size.fromHeight(85),
//       //   child: Padding(
//       //     padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
//       //     child: ClipRRect(
//       //       borderRadius: BorderRadius.circular(30),
//       //       child: BackdropFilter(
//       //         filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
//       //         child: Container(
//       //           decoration: BoxDecoration(
//       //             color: Colors.white.withOpacity(0.12),
//       //             borderRadius: BorderRadius.circular(30),
//       //             border: Border.all(
//       //               color: Colors.white.withOpacity(0.25),
//       //             ),
//       //           ),
//       //           child: AppBar(
//       //             backgroundColor: Colors.transparent,
//       //             elevation: 0,
//       //             centerTitle: true,
//       //             title: AnimatedSwitcher(
//       //               duration: const Duration(milliseconds: 300),
//       //               child: Text(
//       //                 _title,
//       //                 key: ValueKey(_title),
//       //                 style: const TextStyle(
//       //                   fontSize: 20,
//       //                   fontWeight: FontWeight.w700,
//       //                   color: Colors.black,
//       //                 ),
//       //               ),
//       //             ),
//       //             actions: [
//       //               Container(
//       //                 margin: const EdgeInsets.only(right: 10),
//       //                 decoration: BoxDecoration(
//       //                   shape: BoxShape.circle,
//       //                   color: Colors.white.withOpacity(0.2),
//       //                 ),
//       //                 child: IconButton(
//       //                   icon: const Icon(
//       //                     Icons.notifications_none,
//       //                     color: Colors.black,
//       //                   ),
//       //                   onPressed: () {},
//       //                 ),
//       //               ),
//       //             ],
//       //           ),
//       //         ),
//       //       ),
//       //     ),
//       //   ),
//       // ),
//
//       appBar: PreferredSize(
//         preferredSize: const Size.fromHeight(85),
//         child: Padding(
//           padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
//           child: ClipRRect(
//             borderRadius: BorderRadius.circular(28),
//             child: BackdropFilter(
//               filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(0.10),
//                   borderRadius: BorderRadius.circular(28),
//                   border: Border.all(
//                     color: Colors.white.withOpacity(0.25),
//                   ),
//                 ),
//                 child: AppBar(
//                   automaticallyImplyLeading: false,
//                   backgroundColor: Colors.transparent,
//                   elevation: 0,
//                   centerTitle: false, // 🔥 LEFT ALIGN
//                   titleSpacing: 20,
//                   title: Text(
//                     _title,
//                     style: const TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.w700,
//                       color: Colors.black,
//                     ),
//                   ),
//                   actions: [
//                     Container(
//                       margin: const EdgeInsets.only(right: 12),
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.white.withOpacity(0.2),
//                       ),
//                       child: IconButton(
//                         icon: const Icon(
//                           Icons.notifications_none,
//                           color: Colors.black,
//                         ),
//                         onPressed: () {},
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//       /// 🔥 SMOOTH PAGE TRANSITION
//       body: Padding(
//         padding: const EdgeInsets.only(top: 90),
//         child: PageView(
//           controller: _pageController,
//           physics: const BouncingScrollPhysics(),
//           onPageChanged: (index) {
//             setState(() => currentIndex = index);
//           },
//           children: pages,
//         ),
//       ),
//
//       /// 🔥 PREMIUM GLASS BOTTOM NAVIGATION
//       bottomNavigationBar: Padding(
//         padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(45),
//           child: BackdropFilter(
//             filter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
//             child: Container(
//               height: 80,
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.08),
//                 borderRadius: BorderRadius.circular(45),
//                 border: Border.all(
//                   color: Colors.white.withOpacity(0.25),
//                 ),
//               ),
//               child: Stack(
//                 alignment: Alignment.center,
//                 children: [
//
//                   /// 🌊 LOW OPACITY GLASS ACTIVE PILL
//                   AnimatedAlign(
//                     duration: const Duration(milliseconds: 400),
//                     curve: Curves.easeInOutCubic,
//                     alignment: Alignment(
//                       -1 + (currentIndex * 1.0),
//                       0,
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 12),
//                       child: Container(
//                         width: MediaQuery.of(context).size.width / 3 - 40,
//                         height: 58,
//                         decoration: BoxDecoration(
//                           color: AppColors.primary.withOpacity(0.18),
//                           borderRadius: BorderRadius.circular(35),
//                           border: Border.all(
//                             color: AppColors.primary.withOpacity(0.35),
//                           ),
//                           boxShadow: [
//                             BoxShadow(
//                               color: AppColors.primary.withOpacity(0.25),
//                               blurRadius: 25,
//                               spreadRadius: 1,
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//
//                   /// ICONS
//                   Row(
//                     children: [
//                       _navItem(Icons.chat_bubble_outline, 0),
//                       _navItem(Icons.person_add_alt_1, 1),
//                       _navItem(Icons.person_outline, 2),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _navItem(IconData icon, int index) {
//
//     final bool isSelected = currentIndex == index;
//
//     return Expanded(
//       child: GestureDetector(
//         onTap: () {
//           setState(() => currentIndex = index);
//           _pageController.animateToPage(
//             index,
//             duration: const Duration(milliseconds: 400),
//             curve: Curves.easeInOutCubic,
//           );
//         },
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 250),
//           alignment: Alignment.center,
//           child: Icon(
//             icon,
//             color: isSelected
//                 ? AppColors.primary
//                 : Colors.white.withOpacity(0.6),
//             size: isSelected ? 28 : 24,
//           ),
//         ),
//       ),
//     );
//   }
// }

//
// import 'dart:ui';
// import 'package:flutter/material.dart';
// import '../../../chat/presentation/screens/chat_list_screen.dart';
// import '../../../request/presentation/screens/request_screen.dart';
// import '../../../profile/presentation/screens/profile_screen.dart';
// import '../../../search/presentation/screens/search_user_screen.dart';
// import '../../../../core/constants/app_colors.dart';
//
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//
//   int currentIndex = 0;
//   final PageController _pageController = PageController();
//
//   final pages = const [
//     ChatListScreen(),
//     // SearchUserScreen(),   // 🔥 Middle is now Search
//     SearchScreen(),
//    ProfileScreen(),
//   ];
//
//   String get _title {
//     switch (currentIndex) {
//       case 0:
//         return "Chatfy";
//       case 1:
//         return "Search";
//       case 2:
//         return "Profile";
//       default:
//         return "Chatfy";
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       extendBody: true,
//       extendBodyBehindAppBar: true,
//
//       /// 🌈 FULL GRADIENT BACKGROUND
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
//         child: Padding(
//           padding: const EdgeInsets.only(top: 110),
//           child: PageView(
//             controller: _pageController,
//             physics: const BouncingScrollPhysics(),
//             onPageChanged: (index) {
//               setState(() => currentIndex = index);
//             },
//             children: pages,
//           ),
//         ),
//       ),
//
//       /// 🔝 GLASS APPBAR
//       // appBar: PreferredSize(
//       //   preferredSize: const Size.fromHeight(90),
//       //   child: Padding(
//       //     padding: const EdgeInsets.fromLTRB(16, 40, 16, 0),
//       //     child: ClipRRect(
//       //       borderRadius: BorderRadius.circular(28),
//       //       child: BackdropFilter(
//       //         filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
//       //         child: Container(
//       //           decoration: BoxDecoration(
//       //             color: Colors.white.withOpacity(0.15),
//       //             borderRadius: BorderRadius.circular(28),
//       //             border: Border.all(
//       //               color: Colors.white.withOpacity(0.3),
//       //             ),
//       //           ),
//       //           child: AppBar(
//       //             backgroundColor: Colors.transparent,
//       //             elevation: 0,
//       //             centerTitle: false,
//       //             title: Text(
//       //               _title,
//       //               style: const TextStyle(
//       //                 fontSize: 20,
//       //                 fontWeight: FontWeight.w700,
//       //                 color: Colors.black,
//       //               ),
//       //             ),
//       //             actions: [
//       //               Container(
//       //                 margin: const EdgeInsets.only(right: 12),
//       //                 decoration: BoxDecoration(
//       //                   shape: BoxShape.circle,
//       //                   color: Colors.white.withOpacity(0.2),
//       //                 ),
//       //                 child: IconButton(
//       //                   icon: const Icon(
//       //                     Icons.notifications_none,
//       //                     color: Colors.black,
//       //                   ),
//       //                   onPressed: () {
//       //                     /// 🔔 OPEN REQUEST PAGE
//       //                     Navigator.push(
//       //                       context,
//       //                       MaterialPageRoute(
//       //                         builder: (_) => const RequestScreen(),
//       //                       ),
//       //                     );
//       //                   },
//       //                 ),
//       //               ),
//       //             ],
//       //           ),
//       //         ),
//       //       ),
//       //     ),
//       //   ),
//       // ),
//
//       appBar: PreferredSize(
//         preferredSize: const Size.fromHeight(70),
//         child: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(40),
//               child: BackdropFilter(
//                 filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
//                 child: Container(
//                   height: 60,
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.12),
//                     borderRadius: BorderRadius.circular(40),
//                     border: Border.all(
//                       color: Colors.white.withOpacity(0.25),
//                     ),
//                   ),
//                   child: Row(
//                     children: [
//
//                       const SizedBox(width: 20),
//
//                       /// TITLE
//                       Expanded(
//                         child: Text(
//                           _title,
//                           style: const TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.w700,
//                             color: Colors.black,
//                           ),
//                         ),
//                       ),
//
//                       /// NOTIFICATION BUTTON
//                       Container(
//                         margin: const EdgeInsets.only(right: 8),
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           color: Colors.white.withOpacity(0.18),
//                         ),
//                         child: IconButton(
//                           icon: const Icon(
//                             Icons.notifications_none,
//                             size: 20,
//                             color: Colors.black,
//                           ),
//                           onPressed: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (_) => const RequestScreen(),
//                               ),
//                             );
//                           },
//                         ),
//                       ),
//
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//       /// 🔥 GLASS BOTTOM NAVIGATION
//       bottomNavigationBar: Padding(
//         padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(45),
//           child: BackdropFilter(
//             filter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
//             child: Container(
//               height: 80,
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.08),
//                 borderRadius: BorderRadius.circular(45),
//                 border: Border.all(
//                   color: Colors.white.withOpacity(0.25),
//                 ),
//               ),
//               child: Row(
//                 children: [
//                   _navItem(Icons.chat_bubble_outline, 0),
//                   _navItem(Icons.search, 1),   // 🔎 Search
//                   _navItem(Icons.person_outline, 2),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _navItem(IconData icon, int index) {
//
//     final bool isSelected = currentIndex == index;
//
//     return Expanded(
//       child: GestureDetector(
//         onTap: () {
//           setState(() => currentIndex = index);
//           _pageController.animateToPage(
//             index,
//             duration: const Duration(milliseconds: 400),
//             curve: Curves.easeInOutCubic,
//           );
//         },
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 250),
//           alignment: Alignment.center,
//           child: Icon(
//             icon,
//             color: isSelected
//                 ? AppColors.primary
//                 : Colors.white.withOpacity(0.6),
//             size: isSelected ? 28 : 24,
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../chat_list/presentation/screens/chat_list_screen.dart';
import '../../../search/presentation/screens/search_user_screen.dart';
import '../../../request/presentation/screens/request_screen.dart';
import '../../../profile/presentation/screens/profile_screen.dart';
import '../../../request/presentation/providers/request_provider.dart';
import '../../../../core/constants/app_colors.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int currentIndex = 0;
  final PageController _pageController = PageController();

  final pages = const [
    ChatListScreen(),
    SearchScreen(),
    RequestsScreen(),
    ProfileScreen(),
  ];

  String get _title {
    switch (currentIndex) {
      case 0:
        return "Chats";
      case 1:
        return "Search";
      case 2:
        return "Requests";
      case 3:
        return "Profile";
      default:
        return "Chatfy";
    }
  }

  @override
  Widget build(BuildContext context) {
    final requestState = ref.watch(requestProvider);

    int requestCount = 0;

    requestState.whenData((data) {
      requestCount = data.length;
    });

    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,

      /// 🌈 Gradient Background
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
        child: Padding(
          padding: const EdgeInsets.only(top: 20),
          child: PageView(
            controller: _pageController,
            physics: const BouncingScrollPhysics(),
            onPageChanged: (index) {
              setState(() => currentIndex = index);
            },
            children: pages,
          ),
        ),
      ),

      /// 🔝 Glass AppBar
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(40),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
                child: Container(
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(40),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.25),
                    ),
                  ),
                  child: Row(
                    children: [
                      const SizedBox(width: 20),

                      Expanded(
                        child: Text(
                          _title,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                      ),

                      /// 🔔 Notification Badge
                      Stack(
                        children: [
                          Container(
                            margin: const EdgeInsets.only(right: 12),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.18),
                            ),
                            child: IconButton(
                              icon: const Icon(
                                Icons.notifications_none,
                                size: 20,
                                color: Colors.black,
                              ),
                              onPressed: () {
                                setState(() => currentIndex = 2);
                                _pageController.animateToPage(
                                  2,
                                  duration:
                                  const Duration(milliseconds: 400),
                                  curve: Curves.easeInOut,
                                );
                              },
                            ),
                          ),

                          if (requestCount > 0)
                            Positioned(
                              right: 6,
                              top: 6,
                              child: Container(
                                padding: const EdgeInsets.all(5),
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  requestCount.toString(),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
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
        ),
      ),

      /// 🔥 Bottom Navigation
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(45),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
            child: Container(
              height: 80,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),
                borderRadius: BorderRadius.circular(45),
                border: Border.all(
                  color: Colors.white.withOpacity(0.25),
                ),
              ),
              child: Row(
                children: [
                  _navItem(Icons.chat_bubble_outline, 0),
                  _navItem(Icons.search, 1),
                  _navItem(Icons.notifications_none, 2),
                  _navItem(Icons.person_outline, 3),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, int index) {
    final bool isSelected = currentIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() => currentIndex = index);
          _pageController.animateToPage(
            index,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOutCubic,
          );
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          alignment: Alignment.center,
          child: Icon(
            icon,
            color: isSelected
                ? AppColors.primary
                : Colors.white.withOpacity(0.6),
            size: isSelected ? 28 : 24,
          ),
        ),
      ),
    );
  }
}