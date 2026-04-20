import 'package:equatable/equatable.dart';

import '../models/vault_user.dart';

enum AuthStatus { initial, editing, submitting, success, failure }

class AuthState extends Equatable {
  const AuthState({
    this.email = '',
    this.password = '',
    this.emailError,
    this.passwordError,
    this.generalError,
    this.user,
    this.status = AuthStatus.initial,
  });

  static const Object _sentinel = Object();

  final String email;
  final String password;
  final String? emailError;
  final String? passwordError;
  final String? generalError;
  final VaultUser? user;
  final AuthStatus status;

  AuthState copyWith({
    String? email,
    String? password,
    Object? emailError = _sentinel,
    Object? passwordError = _sentinel,
    Object? generalError = _sentinel,
    Object? user = _sentinel,
    AuthStatus? status,
  }) {
    return AuthState(
      email: email ?? this.email,
      password: password ?? this.password,
      emailError: identical(emailError, _sentinel)
          ? this.emailError
          : emailError as String?,
      passwordError: identical(passwordError, _sentinel)
          ? this.passwordError
          : passwordError as String?,
      generalError: identical(generalError, _sentinel)
          ? this.generalError
          : generalError as String?,
      user: identical(user, _sentinel) ? this.user : user as VaultUser?,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [
    email,
    password,
    emailError,
    passwordError,
    generalError,
    user,
    status,
  ];
}
