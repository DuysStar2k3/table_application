// lib/presentation/providers/auth_provider.dart
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../data/local/auth_local_datasource.dart';

// 1. Datasource
final authLocalDataSourceProvider = Provider((ref) => AuthLocalDataSource());

// 2. Repository
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final ds = ref.watch(authLocalDataSourceProvider);
  return AuthRepositoryImpl(ds);
});

class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDataSource ds;
  AuthRepositoryImpl(this.ds);

  @override
  Future<User?> login(String phone, String password) async {
    final userModel = await ds(phone, password);
    return userModel;
  }
}

// 3. UseCase
final loginUseCaseProvider = Provider((ref) {
  final repo = ref.watch(authRepositoryProvider);
  return LoginUseCase(repo);
});

// 4. State + Notifier
class AuthState {
  final bool loading;
  final User? user;
  final String? error;
  const AuthState({this.loading = false, this.user, this.error});

  AuthState copyWith({bool? loading, User? user, String? error}) {
    return AuthState(
      loading: loading ?? this.loading,
      user: user ?? this.user,
      error: error ?? this.error,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  final LoginUseCase loginUseCase;
  AuthNotifier(this.loginUseCase) : super(const AuthState()) {
    _loadUserOnStart();
  }

  /// load user từ local khi mở app
  Future<void> _loadUserOnStart() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString('user');
    if (jsonStr != null) {
      final map = jsonDecode(jsonStr);
      state = state.copyWith(user: User.fromJson(map));
    }
  }

  Future<void> login(String phone, String password) async {
    state = state.copyWith(loading: true, error: null);

    final user = await loginUseCase(phone, password);

    if (user != null) {
      /// ✅ lưu vào local
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user', jsonEncode(user.toJson()));

      state = state.copyWith(loading: false, user: user);
    } else {
      state = state.copyWith(
        loading: false,
        error: 'Sai số điện thoại hoặc mật khẩu',
      );
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user');
    state = const AuthState();
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final useCase = ref.watch(loginUseCaseProvider);
  return AuthNotifier(useCase);
});
