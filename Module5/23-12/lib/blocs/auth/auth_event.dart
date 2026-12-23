import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object> get props => [];
}

class SignInEvent extends AuthEvent {
  final String email;
  final String password;
  const SignInEvent(this.email, this.password);
  @override
  List<Object> get props => [email, password];
}

class SignUpEvent extends AuthEvent {
  final String name;
  final String surname;
  final String email;
  final String password;
  final String mobileno;
  final String gender;

  const SignUpEvent({
    required this.name,
    required this.surname,
    required this.email,
    required this.password,
    required this.mobileno,
    required this.gender,
  });

  @override
  List<Object> get props => [name, surname, email, password, mobileno, gender];
}
