part of 'login_cubit.dart';

@immutable
class LoginState {
  final bool obscurePassword;
  final bool isLoggedIn;
  final String? error;

  const LoginState({
    this.obscurePassword = true,
    this.isLoggedIn = false,
    this.error,
  });

  LoginState copyWith({
    bool? obscurePassword,
    bool? isLoggedIn,
    String? error,
  }) {
    return LoginState(
      obscurePassword: obscurePassword ?? this.obscurePassword,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      error: error,
    );
  }
}
