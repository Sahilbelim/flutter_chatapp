// // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import '../../data/request_repository.dart';
// //
// // final requestCountProvider =
// // StateNotifierProvider<RequestCountNotifier, int>((ref) {
// //   return RequestCountNotifier();
// // });
// //
// // class RequestCountNotifier extends StateNotifier<int> {
// //   RequestCountNotifier() : super(0) {
// //     loadCount();
// //   }
// //
// //   final RequestRepository _repo = RequestRepository();
// //
// //   Future<void> loadCount() async {
// //     try {
// //       final count = await _repo.getPendingCount();
// //       state = count;
// //     } catch (_) {
// //       state = 0;
// //     }
// //   }
// // }
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../data/request_repository.dart';
//
// final requestCountProvider =
// StateNotifierProvider<RequestCountNotifier, int>(
//         (ref) => RequestCountNotifier());
//
// class RequestCountNotifier extends StateNotifier<int> {
//   RequestCountNotifier() : super(0) {
//     load();
//   }
//
//   final RequestRepository _repo = RequestRepository();
//
//   Future<void> load() async {
//     try {
//       state = await _repo.getPendingCount();
//     } catch (_) {
//       state = 0;
//     }
//   }
// }