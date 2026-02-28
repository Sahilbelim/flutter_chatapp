import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/token_storage.dart';
import '../../data/repositories/auth_repository.dart';

final authProvider =
StateNotifierProvider<AuthNotifier, bool>((ref) {
  return AuthNotifier();
});

class AuthNotifier extends StateNotifier<bool> {
  AuthNotifier() : super(false);

  final AuthRepository _repo = AuthRepository();

  Future<void> login(String email, String password) async {
    state = true;

    try {
      final response =
      await _repo.login(email: email, password: password);


      await TokenStorage.saveToken(response.accessToken);

    } catch (e) {
      rethrow;
    } finally {
      state = false;
    }
  }

  Future<void> register(
      String name,
      String email,
      String password,
      ) async {
    state = true;

    try {
      final response = await _repo.register(
        name: name,
        email: email,
        password: password,
      );

      await TokenStorage.saveToken(response.accessToken);

    } catch (e) {
      rethrow;
    } finally {
      state = false;
    }
  }
  
}