// // // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // // import '../../data/search_repository.dart';
// // //
// // // final searchProvider =
// // // StateNotifierProvider<SearchNotifier, AsyncValue<List<dynamic>>>(
// // //       (ref) => SearchNotifier(),
// // // );
// // //
// // // class SearchNotifier extends StateNotifier<AsyncValue<List<dynamic>>> {
// // //   SearchNotifier() : super(const AsyncValue.loading()) {
// // //     loadAllUsers();
// // //   }
// // //
// // //   final repo = SearchRepository();
// // //
// // //   Future<void> loadAllUsers() async {
// // //     try {
// // //       final users = await repo.getAllUsers();
// // //       state = AsyncValue.data(users);
// // //     } catch (e) {
// // //       state = AsyncValue.error(e, StackTrace.current);
// // //     }
// // //   }
// // //
// // //   Future<void> search(String query) async {
// // //     if (query.length < 3) return;
// // //
// // //     state = const AsyncValue.loading();
// // //     try {
// // //       final users = await repo.searchUsers(query);
// // //       state = AsyncValue.data(users);
// // //     } catch (e) {
// // //       state = AsyncValue.error(e, StackTrace.current);
// // //     }
// // //   }
// // //
// // //   Future<void> sendRequest(String userId) async {
// // //     await repo.sendRequest(userId);
// // //   }
// // // }
// //
// // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import '../../data/search_repository.dart';
// //
// // final searchProvider =
// // StateNotifierProvider<SearchNotifier, AsyncValue<List<dynamic>>>(
// //       (ref) => SearchNotifier(),
// // );
// //
// // class SearchNotifier extends StateNotifier<AsyncValue<List<dynamic>>> {
// //   SearchNotifier() : super(const AsyncValue.data([]));
// //
// //   final repo = SearchRepository();
// //
// //   // Future<void> search(String query) async {
// //   //   if (query.length < 3) {
// //   //     state = const AsyncValue.data([]);
// //   //     return;
// //   //   }
// //   //
// //   //   state = const AsyncValue.loading();
// //   //
// //   //   try {
// //   //     final users = await repo.searchUsers(query);
// //   //     state = AsyncValue.data(users);
// //   //   } catch (e) {
// //   //     state = AsyncValue.error(e, StackTrace.current);
// //   //   }
// //   // }
// //
// //   // Future<void> search(String query) async {
// //   //   if (query.length < 3) {
// //   //     await searchAllUsers();
// //   //     return;
// //   //   }
// //   //
// //   //   state = const AsyncValue.loading();
// //   //
// //   //   try {
// //   //     final users = await repo.searchUsers(query);
// //   //     state = AsyncValue.data(users);
// //   //   } catch (e) {
// //   //     state = AsyncValue.error(e, StackTrace.current);
// //   //   }
// //   // }
// //
// //   Future<void> search(String query) async {
// //     state = const AsyncValue.loading();
// //
// //     try {
// //       final users = await repo.searchUsers(query);
// //       state = AsyncValue.data(users);
// //     } catch (e) {
// //       state = AsyncValue.error(e, StackTrace.current);
// //     }
// //   }
// //
// //   Future<void> sendRequest(String userId) async {
// //     await repo.sendRequest(userId);
// //   }
// //
// //   // Future<void> searchAllUsers() async {
// //   //   state = const AsyncLoading();
// //   //   try {
// //   //     final users = await repo.getAllUsers();
// //   //     state = AsyncData(users);
// //   //   } catch (e) {
// //   //     state = AsyncError(e, StackTrace.current);
// //   //   }
// //   // }
// //
// //   Future<void> searchAllUsers() async {
// //     state = const AsyncValue.loading();
// //
// //     try {
// //       final users = await repo.searchUsers("");
// //       state = AsyncValue.data(users);
// //     } catch (e) {
// //       state = AsyncValue.error(e, StackTrace.current);
// //     }
// //   }
// // }
//
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../data/search_repository.dart';
//
// final searchProvider =
// StateNotifierProvider<SearchNotifier, AsyncValue<List<dynamic>>>(
//       (ref) => SearchNotifier(),
// );
//
// class SearchNotifier extends StateNotifier<AsyncValue<List<dynamic>>> {
//   SearchNotifier() : super(const AsyncValue.loading()) {
//     loadAllUsers(); // 🔥 Load default users on start
//   }
//
//   final repo = SearchRepository();
//
//   /// ✅ LOAD ALL USERS (Default)
//   Future<void> loadAllUsers() async {
//     try {
//       final users = await repo.getAllUsers();
//       state = AsyncValue.data(users);
//     } catch (e, st) {
//       state = AsyncValue.error(e, st);
//     }
//   }
//
//   /// ✅ SEARCH USERS
//   Future<void> search(String query) async {
//     final trimmed = query.trim();
//
//     /// 🔥 If empty → show all users
//     if (trimmed.isEmpty) {
//       await loadAllUsers();
//       return;
//     }
//
//     /// 🔥 If less than 2 letters → do nothing (prevent backend 400)
//     if (trimmed.length < 2) {
//       state = const AsyncValue.data([]);
//       return;
//     }
//
//     state = const AsyncValue.loading();
//
//     try {
//       final users = await repo.searchUsers(trimmed);
//       state = AsyncValue.data(users);
//     } catch (e, st) {
//       state = AsyncValue.error(e, st);
//     }
//   }
//
//   Future<void> sendRequest(String userId) async {
//     await repo.sendRequest(userId);
//   }
// }
//
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../data/search_repository.dart';
//
// final searchProvider =
// StateNotifierProvider<SearchNotifier, AsyncValue<List<dynamic>>>(
//       (ref) => SearchNotifier(),
// );
//
// class SearchNotifier extends StateNotifier<AsyncValue<List<dynamic>>> {
//   SearchNotifier() : super(const AsyncValue.loading()) {
//     loadAllUsers();
//   }
//
//   final repo = SearchRepository();
//
//   /// Track requested userIds locally
//   final Set<String> _requestedUsers = {};
//
//   Set<String> get requestedUsers => _requestedUsers;
//
//   Future<void> loadAllUsers() async {
//     try {
//       final users = await repo.getAllUsers();
//       state = AsyncValue.data(users);
//     } catch (e, st) {
//       state = AsyncValue.error(e, st);
//     }
//   }
//
//   Future<void> search(String query) async {
//     final trimmed = query.trim();
//
//     if (trimmed.isEmpty) {
//       await loadAllUsers();
//       return;
//     }
//
//     if (trimmed.length < 2) {
//       state = const AsyncValue.data([]);
//       return;
//     }
//
//     state = const AsyncValue.loading();
//
//     try {
//       final users = await repo.searchUsers(trimmed);
//       state = AsyncValue.data(users);
//     } catch (e, st) {
//       state = AsyncValue.error(e, st);
//     }
//   }
//
//   Future<void> sendRequest(String userId) async {
//     if (_requestedUsers.contains(userId)) return;
//
//     await repo.sendRequest(userId);
//
//     _requestedUsers.add(userId);
//
//     // Trigger UI rebuild
//     state = state;
//   }
// }
//
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../data/search_repository.dart';
//
// final searchProvider =
// StateNotifierProvider<SearchNotifier, AsyncValue<List<dynamic>>>(
//       (ref) => SearchNotifier(),
// );
//
// class SearchNotifier extends StateNotifier<AsyncValue<List<dynamic>>> {
//   SearchNotifier() : super(const AsyncValue.loading()) {
//     loadAllUsers();
//   }
//
//   final repo = SearchRepository();
//
//   final Set<String> _requestedUsers = {};
//   Set<String> get requestedUsers => _requestedUsers;
//
//   Future<void> loadAllUsers() async {
//     state = const AsyncValue.loading();
//     try {
//       final users = await repo.getAllUsers();
//       state = AsyncValue.data(users);
//     } catch (e, st) {
//       state = AsyncValue.error(e, st);
//     }
//   }
//
//   Future<void> search(String query) async {
//     final trimmed = query.trim();
//
//     /// 🔥 EMPTY → show all users
//     if (trimmed.isEmpty) {
//       await loadAllUsers();
//       return;
//     }
//
//     /// 🔥 1 LETTER → do nothing (don't call API)
//     if (trimmed.length < 2) {
//       state = const AsyncValue.data([]);
//       return;
//     }
//
//     state = const AsyncValue.loading();
//
//     try {
//       final users = await repo.searchUsers(trimmed);
//       state = AsyncValue.data(users);
//     } catch (e, st) {
//       state = AsyncValue.error(e, st);
//     }
//   }
//
//   Future<void> sendRequest(String userId) async {
//     if (_requestedUsers.contains(userId)) return;
//
//     await repo.sendRequest(userId);
//
//     _requestedUsers.add(userId);
//     state = state; // rebuild
//   }
// }

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/search_repository.dart';

final searchProvider =
StateNotifierProvider<SearchNotifier, AsyncValue<List<dynamic>>>(
      (ref) => SearchNotifier(),
);

class SearchNotifier extends StateNotifier<AsyncValue<List<dynamic>>> {
  SearchNotifier() : super(const AsyncValue.loading()) {
    loadAllUsers();
  }

  final repo = SearchRepository();

  Future<void> loadAllUsers() async {
    state = const AsyncValue.loading();
    try {
      final users = await repo.getAllUsers();
      state = AsyncValue.data(users);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> search(String query) async {
    final trimmed = query.trim();

    if (trimmed.isEmpty) {
      await loadAllUsers();
      return;
    }

    if (trimmed.length < 2) {
      state = const AsyncValue.data([]);
      return;
    }

    state = const AsyncValue.loading();

    try {
      final users = await repo.searchUsers(trimmed);
      state = AsyncValue.data(users);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> sendRequest(String userId) async {
    await repo.sendRequest(userId);
    await loadAllUsers();
  }

  Future<void> removeContact(String userId) async {
    await repo.removeContact(userId);
    await loadAllUsers();
  }

  void updateUserRelation(String userId, String newRelation) {
    state = state.whenData((users) {
      return users.map((user) {
        if (user["_id"] == userId) {
          return {
            ...user,
            "relationStatus": newRelation,
          };
        }
        return user;
      }).toList();
    });
  }
}