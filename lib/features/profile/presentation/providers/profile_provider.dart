// // // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // // import '../../../../core/network/token_storage.dart';
// // // import '../../data/models/user_model.dart';
// // // import '../../data/repositories/profile_repository.dart';
// // //
// // // // final profileProvider =
// // // // StateNotifierProvider<ProfileNotifier, AsyncValue<UserModel>>((ref) {
// // // //   return ProfileNotifier();
// // // // });
// // // //
// // // // class ProfileNotifier extends StateNotifier<AsyncValue<UserModel>> {
// // // //
// // // //   // ProfileNotifier() : super(const AsyncLoading()) {
// // // //   //   loadProfile();
// // // //   // }
// // // //
// // // //   ProfileNotifier() : super(const AsyncLoading()) {
// // // //     _init();
// // // //   }
// // // //
// // // //   Future<void> _init() async {
// // // //     final token = await TokenStorage.getToken();
// // // //
// // // //     if (token == null) {
// // // //       state = const AsyncError("Not authenticated", StackTrace.empty);
// // // //       return;
// // // //     }
// // // //
// // // //     await loadProfile();
// // // //   }
// // // //
// // // //   final ProfileRepository _repo = ProfileRepository();
// // // //
// // // //   Future<void> loadProfile() async {
// // // //     try {
// // // //       final user = await _repo.getProfile();
// // // //       state = AsyncData(user);
// // // //     } catch (e) {
// // // //       state = AsyncError(e, StackTrace.current);
// // // //     }
// // // //   }
// // // //
// // // //   Future<void> update(String name, String bio) async {
// // // //     await _repo.updateProfile(name: name, bio: bio);
// // // //     await loadProfile();
// // // //   }
// // // //
// // // //   Future<void> logout() async {
// // // //     await _repo.logout();
// // // //     await TokenStorage.clearToken();
// // // //
// // // //   }
// // // // }
// // //
// // // class ProfileNotifier extends StateNotifier<AsyncValue<UserModel>> {
// // //   ProfileNotifier() : super(const AsyncLoading()) {
// // //     loadProfile();
// // //   }
// // //
// // //   final ProfileRepository _repo = ProfileRepository();
// // //
// // //   Future<void> loadProfile() async {
// // //     try {
// // //       final user = await _repo.getProfile();
// // //       state = AsyncData(user);
// // //     } catch (e, st) {
// // //       state = AsyncError(e, st);
// // //     }
// // //   }
// // //
// // //   Future<void> update(String name, String bio) async {
// // //     await _repo.updateProfile(name: name, bio: bio);
// // //     await loadProfile();
// // //   }
// // //
// // //   Future<void> logout() async {
// // //     await _repo.logout();
// // //     await TokenStorage.clearToken();
// // //   }
// // // }
// //
// // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import '../../../../core/network/token_storage.dart';
// // import '../../data/models/user_model.dart';
// // import '../../data/repositories/profile_repository.dart';
// //
// // final profileProvider =
// // StateNotifierProvider<ProfileNotifier, AsyncValue<UserModel>>(
// //       (ref) => ProfileNotifier(),
// // );
// //
// // class ProfileNotifier
// //     extends StateNotifier<AsyncValue<UserModel>> {
// //   ProfileNotifier() : super(const AsyncLoading()) {
// //     loadProfile();
// //   }
// //
// //   final ProfileRepository _repo = ProfileRepository();
// //
// //   Future<void> loadProfile() async {
// //     try {
// //       final user = await _repo.getProfile();
// //       state = AsyncData(user);
// //     } catch (e, st) {
// //       state = AsyncError(e, st);
// //     }
// //   }
// //
// //   Future<void> update(String name, String bio) async {
// //     await _repo.updateProfile(name: name, bio: bio);
// //     await loadProfile();
// //   }
// //
// //   Future<void> logout() async {
// //     await _repo.logout();
// //     await TokenStorage.clearToken();
// //   }
// // }
// //
// // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import '../../../../core/network/token_storage.dart';
// // import '../../data/models/user_model.dart';
// // import '../../data/repositories/profile_repository.dart';
// //
// // final profileProvider =
// // StateNotifierProvider<ProfileNotifier, AsyncValue<UserModel>>(
// //       (ref) => ProfileNotifier(),
// // );
// //
// // class ProfileNotifier extends StateNotifier<AsyncValue<UserModel>> {
// //   ProfileNotifier() : super(const AsyncLoading()) {
// //     loadProfile();
// //   }
// //
// //   final ProfileRepository _repo = ProfileRepository();
// //
// //   Future<void> loadProfile() async {
// //     try {
// //       final user = await _repo.getProfile();
// //       state = AsyncData(user);
// //     } catch (e, st) {
// //       state = AsyncError(e, st);
// //     }
// //   }
// //
// //   Future<void> update(String name, String bio) async {
// //     await _repo.updateProfile(name: name, bio: bio);
// //     await loadProfile();
// //   }
// //
// //   Future<void> logout() async {
// //     try {
// //       await _repo.logout();
// //     } catch (_) {}
// //     await TokenStorage.clearToken();
// //   }
// // }
// //
// // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import 'package:test_chat/core/socket/socket_service.dart';
// // import 'package:test_chat/features/chat/presentation/providers/chat_provider.dart';
// // import 'package:test_chat/features/chat_list/presentation/providers/chat_list_provider.dart';
// // import '../../../../core/network/token_storage.dart';
// // import '../../data/models/user_model.dart';
// // import '../../data/repositories/profile_repository.dart';
// //
// // final profileProvider =
// // StateNotifierProvider<ProfileNotifier, AsyncValue<UserModel>>(
// //       (ref) => ProfileNotifier(),
// // );
// //
// // class ProfileNotifier extends StateNotifier<AsyncValue<UserModel>> {
// //   ProfileNotifier() : super(const AsyncLoading()) {
// //     loadProfile();
// //   }
// //
// //   final ProfileRepository _repo = ProfileRepository();
// //
// //   Future<void> loadProfile() async {
// //     try {
// //       final user = await _repo.getProfile();
// //       state = AsyncData(user);
// //     } catch (e, st) {
// //       state = AsyncError(e, st);
// //     }
// //   }
// //
// //   Future<void> update(String name, String bio) async {
// //     try {
// //       await _repo.updateProfile(name: name, bio: bio);
// //       await loadProfile();
// //     } catch (e, st) {
// //       state = AsyncError(e, st);
// //     }
// //   }
// //
// //   // Future<void> logout() async {
// //   //   try {
// //   //     await _repo.logout();
// //   //   } catch (_) {}
// //   //
// //   //   await TokenStorage.clearToken();
// //   // }
// //   Future<void> logout(WidgetRef ref) async {
// //     try {
// //       // Disconnect socket
// //       SocketService().dispose();
// //
// //       // Clear token
// //       await TokenStorage.clearToken();
// //
// //       // Invalidate ALL important providers
// //       ref.invalidate(profileProvider);
// //       ref.invalidate(chatProvider);
// //       ref.invalidate(chatListProvider);
// //
// //     } catch (_) {}
// //   }
// // }
//
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:test_chat/core/socket/socket_service.dart';
// import 'package:test_chat/features/auth/presentation/providers/auth_provider.dart';
// import 'package:test_chat/features/chat/presentation/providers/chat_provider.dart';
// import 'package:test_chat/features/chat_list/presentation/providers/chat_list_provider.dart';
// import '../../../../core/network/token_storage.dart';
// import '../../data/models/user_model.dart';
// import '../../data/repositories/profile_repository.dart';
//
// final profileProvider =
// StateNotifierProvider<ProfileNotifier, AsyncValue<UserModel?>>(
//       (ref) {
//     // 🔥 This makes profile auto rebuild when login/logout happens
//     ref.watch(authProvider);
//
//     return ProfileNotifier(ref);
//   },
// );
//
// class ProfileNotifier
//     extends StateNotifier<AsyncValue<UserModel?>> {
//   final Ref ref;
//   final ProfileRepository _repo = ProfileRepository();
//
//   ProfileNotifier(this.ref)
//       : super(const AsyncLoading()) {
//     _init();
//   }
//
//   /// 🔥 Initialize profile only if user is logged in
//   Future<void> _init() async {
//     final authState = ref.read(authProvider);
//
//     if (authState.value == null) {
//       state = const AsyncData(null);
//       return;
//     }
//
//     await loadProfile();
//   }
//
//   /// ===============================
//   /// LOAD PROFILE
//   /// ===============================
//   Future<void> loadProfile() async {
//     try {
//       state = const AsyncLoading();
//
//       final user = await _repo.getProfile();
//
//       state = AsyncData(user);
//     } catch (e, st) {
//       state = AsyncError(e, st);
//     }
//   }
//
//   /// ===============================
//   /// UPDATE PROFILE
//   /// ===============================
//   Future<void> update(String name, String bio) async {
//     try {
//       await _repo.updateProfile(
//         name: name,
//         bio: bio,
//       );
//
//       await loadProfile();
//     } catch (e, st) {
//       state = AsyncError(e, st);
//     }
//   }
//
//   /// ===============================
//   /// LOGOUT
//   /// ===============================
//   Future<void> logout() async {
//     try {
//       // Disconnect socket
//       SocketService().dispose();
//
//       // Clear token
//       await TokenStorage.clearToken();
//
//       // Reset providers
//       ref.invalidate(profileProvider);
//       ref.invalidate(chatProvider);
//       ref.invalidate(chatListProvider);
//       ref.invalidate(authProvider);
//
//     } catch (_) {}
//   }
// }
//
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:test_chat/core/socket/socket_service.dart';
// import 'package:test_chat/features/auth/presentation/providers/auth_provider.dart';
// import 'package:test_chat/features/chat/presentation/providers/chat_provider.dart';
// import 'package:test_chat/features/chat_list/presentation/providers/chat_list_provider.dart';
// import '../../../../core/network/token_storage.dart';
// import '../../data/models/user_model.dart';
// import '../../data/repositories/profile_repository.dart';
//
// final profileProvider =
// StateNotifierProvider<ProfileNotifier, AsyncValue<UserModel?>>(
//       (ref) {
//     // 🔥 rebuild when login/logout happens
//     final isLoggedIn = ref.watch(authProvider);
//
//     return ProfileNotifier(ref, isLoggedIn);
//   },
// );
//
// class ProfileNotifier
//     extends StateNotifier<AsyncValue<UserModel?>> {
//   final Ref ref;
//   final bool isLoggedIn;
//   final ProfileRepository _repo = ProfileRepository();
//
//   ProfileNotifier(this.ref, this.isLoggedIn)
//       : super(const AsyncLoading()) {
//     _init();
//   }
//
//   Future<void> _init() async {
//     if (!isLoggedIn) {
//       state = const AsyncData(null);
//       return;
//     }
//
//     await loadProfile();
//   }
//
//   /// ===============================
//   /// LOAD PROFILE
//   /// ===============================
//   Future<void> loadProfile() async {
//     try {
//       state = const AsyncLoading();
//
//       final user = await _repo.getProfile();
//
//       state = AsyncData(user);
//     } catch (e, st) {
//       state = AsyncError(e, st);
//     }
//   }
//
//   /// ===============================
//   /// UPDATE PROFILE
//   /// ===============================
//   Future<void> update(String name, String bio) async {
//     try {
//       await _repo.updateProfile(
//         name: name,
//         bio: bio,
//       );
//
//       await loadProfile();
//     } catch (e, st) {
//       state = AsyncError(e, st);
//     }
//   }
//
//   /// ===============================
//   /// LOGOUT
//   /// ===============================
//   Future<void> logout() async {
//     try {
//       SocketService().dispose();
//       await TokenStorage.clearToken();
//
//       ref.invalidate(profileProvider);
//       ref.invalidate(chatProvider);
//       ref.invalidate(chatListProvider);
//       ref.invalidate(authProvider);
//
//     } catch (_) {}
//   }
// }

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test_chat/core/socket/socket_service.dart';
import 'package:test_chat/features/chat/presentation/providers/chat_provider.dart';
import 'package:test_chat/features/chat_list/presentation/providers/chat_list_provider.dart';
import '../../../../core/network/token_storage.dart';
import '../../data/models/user_model.dart';
import '../../data/repositories/profile_repository.dart';

final profileProvider =
StateNotifierProvider.autoDispose<ProfileNotifier, AsyncValue<UserModel>>(
      (ref) => ProfileNotifier(ref),
);

class ProfileNotifier extends StateNotifier<AsyncValue<UserModel>> {
  final Ref ref;
  final ProfileRepository _repo = ProfileRepository();

  ProfileNotifier(this.ref) : super(const AsyncLoading()) {
    loadProfile();
  }

  Future<void> loadProfile() async {
    try {
      state = const AsyncLoading();
      final user = await _repo.getProfile();
      state = AsyncData(user);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> update(String name, String bio) async {
    try {
      await _repo.updateProfile(name: name, bio: bio);
      await loadProfile();
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> logout() async {
    try {
      SocketService().dispose();
      await TokenStorage.clearToken();

      // 🔥 Clear ALL state
      ref.invalidate(profileProvider);
      ref.invalidate(chatProvider);
      ref.invalidate(chatListProvider);

    } catch (_) {}
  }
}