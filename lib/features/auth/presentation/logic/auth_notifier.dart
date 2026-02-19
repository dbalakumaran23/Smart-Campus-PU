import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/get_current_user_usecase.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/signup_usecase.dart';
import 'auth_dependency_injection.dart';

// State definition
class AuthState {
  final User? user;
  final bool isLoading;
  final String? error;

  const AuthState({this.user, this.isLoading = false, this.error});

  factory AuthState.initial() => const AuthState();
  
  AuthState copyWith({User? user, bool? isLoading, String? error}) {
    return AuthState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      error: error, // Error is nullable, so if not passed it remains null unless explicitly set
    );
  }
}

// Notifier
class AuthNotifier extends Notifier<AuthState> {
  // UseCases are accessed via ref.read inside methods or ref.watch in build if needed.
  // We don't need constructor injection.

  @override
  AuthState build() {
    // Check current user on initialization (after build frame)
    Future.microtask(() => checkCurrentUser());
    return AuthState.initial();
  }

  Future<void> checkCurrentUser() async {
    state = state.copyWith(isLoading: true);
    final getCurrentUserUseCase = ref.read(getCurrentUserUseCaseProvider);
    final result = await getCurrentUserUseCase(NoParams());
    result.fold(
      (failure) => state = state.copyWith(isLoading: false),
      (user) => state = state.copyWith(isLoading: false, user: user),
    );
  }

  Future<void> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    final loginUseCase = ref.read(loginUseCaseProvider);
    final result = await loginUseCase(LoginParams(email: email, password: password));
    result.fold(
      (failure) => state = state.copyWith(isLoading: false, error: failure.message),
      (user) => state = state.copyWith(isLoading: false, user: user),
    );
  }

  Future<void> signUp(String email, String password, UserRole role) async {
    state = state.copyWith(isLoading: true, error: null);
    final signUpUseCase = ref.read(signUpUseCaseProvider);
    final result = await signUpUseCase(SignUpParams(email: email, password: password, role: role));
    result.fold(
      (failure) => state = state.copyWith(isLoading: false, error: failure.message),
      (user) => state = state.copyWith(isLoading: false, user: user),
    );
  }

  Future<void> logout() async {
    state = state.copyWith(isLoading: true, error: null);
    final logoutUseCase = ref.read(logoutUseCaseProvider);
    final result = await logoutUseCase(NoParams());
    result.fold(
      (failure) => state = state.copyWith(isLoading: false, error: failure.message),
      (_) => state = const AuthState(), // Reset state on logout
    );
  }
}

// Provider
final authStateProvider = NotifierProvider<AuthNotifier, AuthState>(AuthNotifier.new);
