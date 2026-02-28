// // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import '../../data/request_repository.dart';
// //
// // final requestProvider =
// // StateNotifierProvider<RequestNotifier, AsyncValue<List<dynamic>>>(
// //         (ref) => RequestNotifier());
// //
// // class RequestNotifier extends StateNotifier<AsyncValue<List<dynamic>>> {
// //   RequestNotifier() : super(const AsyncLoading()) {
// //     loadRequests();
// //   }
// //
// //   final RequestRepository _repo = RequestRepository();
// //
// //   Future<void> loadRequests() async {
// //     try {
// //       final data = await _repo.getPendingRequests();
// //       state = AsyncData(data);
// //     } catch (e) {
// //       state = AsyncError(e, StackTrace.current);
// //     }
// //   }
// //
// //   Future<void> accept(String id) async {
// //     await _repo.acceptRequest(id);
// //     await loadRequests();
// //   }
// //
// //   Future<void> reject(String id) async {
// //     await _repo.rejectRequest(id);
// //     await loadRequests();
// //   }
// // }
//
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../../../core/network/token_storage.dart';
// import '../../data/request_repository.dart';
//
// final requestProvider =
// StateNotifierProvider<RequestNotifier, AsyncValue<List<dynamic>>>(
//         (ref) => RequestNotifier());
//
// class RequestNotifier extends StateNotifier<AsyncValue<List<dynamic>>> {
//   RequestNotifier() : super(const AsyncLoading()) {
//     _init();
//   }
//
//   final RequestRepository _repo = RequestRepository();
//
//   Future<void> _init() async {
//     final token = await TokenStorage.getToken();
//
//     if (token == null) {
//       state = const AsyncError("Not authenticated", StackTrace.empty);
//       return;
//     }
//
//     await loadRequests();
//   }
//
//   Future<void> loadRequests() async {
//     try {
//       final data = await _repo.getPendingRequests();
//       state = AsyncData(data);
//     } catch (e) {
//       state = const AsyncError(
//           "Session expired. Please login again.",
//           StackTrace.empty);
//     }
//   }
//
//   Future<void> accept(String id) async {
//     await _repo.acceptRequest(id);
//     await loadRequests();
//   }
//
//   Future<void> reject(String id) async {
//     await _repo.rejectRequest(id);
//     await loadRequests();
//   }
// }

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/request_repository.dart';

final requestProvider =
StateNotifierProvider<RequestNotifier, AsyncValue<List<dynamic>>>(
      (ref) => RequestNotifier(),
);

class RequestNotifier extends StateNotifier<AsyncValue<List<dynamic>>> {
  RequestNotifier() : super(const AsyncValue.loading()) {
    loadPendingRequests();
  }

  final repo = RequestRepository();

  Future<void> loadPendingRequests() async {
    try {
      final requests = await repo.getPendingRequests();
      state = AsyncValue.data(requests);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  // Future<void> accept(String requestId) async {
  //   await repo.acceptRequest(requestId);
  //   await loadPendingRequests();
  // }

  Future<void> accept(String requestId) async {
    try {
      await repo.acceptRequest(requestId);

      // Reload pending list
      await loadPendingRequests();

    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> reject(String requestId) async {
    await repo.rejectRequest(requestId);
    await loadPendingRequests();
  }
}