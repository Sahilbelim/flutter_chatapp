// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../data/chat_repository.dart';
//
// final contactsProvider =
// StateNotifierProvider<ContactsNotifier, AsyncValue<List<dynamic>>>(
//       (ref) => ContactsNotifier(),
// );
//
// class ContactsNotifier
//     extends StateNotifier<AsyncValue<List<dynamic>>> {
//   ContactsNotifier() : super(const AsyncValue.loading()) {
//     loadContacts();
//   }
//
//   final repo = ChatRepository();
//
//   Future<void> loadContacts() async {
//     try {
//       final contacts = await repo.getContacts();
//       state = AsyncValue.data(contacts);
//     } catch (e, st) {
//       state = AsyncValue.error(e, st);
//     }
//   }
// }

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/chat_repository.dart';

final contactsProvider =
StateNotifierProvider<ContactsNotifier, AsyncValue<List<dynamic>>>(
        (ref) => ContactsNotifier());

class ContactsNotifier
    extends StateNotifier<AsyncValue<List<dynamic>>> {
  ContactsNotifier() : super(const AsyncValue.loading()) {
    loadContacts();
  }

  final repo = ChatRepository();

  Future<void> loadContacts() async {
    try {
      final contacts = await repo.getContacts();
      state = AsyncValue.data(contacts);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> refresh() async {
    await loadContacts();
  }
}