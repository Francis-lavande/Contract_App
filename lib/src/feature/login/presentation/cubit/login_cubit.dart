import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(const LoginState());

  void togglePassword() {
    emit(state.copyWith(obscurePassword: !state.obscurePassword));
  }

  void login(String email, String password) {
    if (email == "test@gmail.com" && password == "123456") {
      emit(state.copyWith(isLoggedIn: true));
    } else {
      emit(state.copyWith(error: "Invalid email or password"));
    }
  }
}
