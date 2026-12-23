import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'auth_event.dart';
import 'auth_state.dart';

export 'auth_event.dart';
export 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<SignInEvent>(_onSignIn);
    on<SignUpEvent>(_onSignUp);
  }

  Future<void> _onSignIn(SignInEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      var url = Uri.parse("https://shivaay.us.cc/hetvi/signin.php");
      var response = await http.post(url, body: {
        "email": event.email,
        "pass": event.password,
      });

      var data = json.decode(response.body);
      if (data == 0) {
        emit(const AuthFailure("Login Failed. Please check your credentials."));
      } else {
        emit(const AuthSuccess("Login Success"));
      }
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> _onSignUp(SignUpEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      var url = Uri.parse("https://shivaay.us.cc/hetvi/signup.php");
      var response = await http.post(url, body: {
        "name": event.name,
        "surname": event.surname,
        "email": event.email,
        "pass": event.password,
        "mobileno": event.mobileno,
        "gender": event.gender,
      });

      emit(const AuthSuccess("Signup Success"));
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }
}
