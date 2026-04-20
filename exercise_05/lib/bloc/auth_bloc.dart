import 'package:flutter_bloc/flutter_bloc.dart';

import '../repository/auth_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(this._authRepository) : super(const AuthState()) {
    on<EmailChanged>(_onEmailChanged);
    on<PasswordChanged>(_onPasswordChanged);
    on<LoginSubmitted>(_onLoginSubmitted);
  }

  final AuthRepository _authRepository;

  void _onEmailChanged(EmailChanged event, Emitter<AuthState> emit) {
    emit(
      state.copyWith(
        email: event.email,
        emailError: null,
        generalError: null,
        status: AuthStatus.editing,
      ),
    );
  }

  void _onPasswordChanged(PasswordChanged event, Emitter<AuthState> emit) {
    emit(
      state.copyWith(
        password: event.password,
        passwordError: null,
        generalError: null,
        status: AuthStatus.editing,
      ),
    );
  }

  Future<void> _onLoginSubmitted(
    LoginSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    final emailError = _validateEmail(state.email);
    final passwordError = _validatePassword(state.password);

    if (emailError != null || passwordError != null) {
      emit(
        state.copyWith(
          emailError: emailError,
          passwordError: passwordError,
          generalError: null,
          status: AuthStatus.failure,
          user: null,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        emailError: null,
        passwordError: null,
        generalError: null,
        status: AuthStatus.submitting,
      ),
    );

    try {
      final user = await _authRepository.signIn(
        email: state.email,
        password: state.password,
      );

      emit(state.copyWith(status: AuthStatus.success, user: user));
    } catch (_) {
      emit(
        state.copyWith(
          status: AuthStatus.failure,
          generalError: 'Something went wrong while fetching the user profile.',
        ),
      );
    }
  }

  String? _validateEmail(String email) {
    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

    if (!emailRegex.hasMatch(email.trim())) {
      return 'Please enter a valid email address.';
    }

    return null;
  }

  String? _validatePassword(String password) {
    if (password.length < 8) {
      return 'Password must be at least 8 characters.';
    }

    return null;
  }
}
