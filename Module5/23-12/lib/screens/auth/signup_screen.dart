import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jsoncrud11/blocs/auth/auth_bloc.dart';
import 'package:jsoncrud11/screens/auth/signin_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController name = TextEditingController();
  final TextEditingController surname = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController pass = TextEditingController();
  final TextEditingController mobileno = TextEditingController();
  final TextEditingController gender = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Signup")),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error), backgroundColor: Colors.red),
            );
          } else if (state is AuthSuccess && state.message == "Signup Success") {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Signup completed! Please login.")),
            );
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const SigninScreen()),
            );
          }
        },
        builder: (context, state) {
          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextFormField(
                    controller: name,
                    decoration: const InputDecoration(hintText: "Enter Name"),
                  ),
                  TextFormField(
                    controller: surname,
                    decoration: const InputDecoration(hintText: "Enter Surname"),
                  ),
                  TextFormField(
                    controller: email,
                    decoration: const InputDecoration(hintText: "Enter Email"),
                  ),
                  TextFormField(
                    controller: pass,
                    decoration: const InputDecoration(hintText: "Enter Pass"),
                    obscureText: true,
                  ),
                  TextFormField(
                    controller: mobileno,
                    decoration: const InputDecoration(hintText: "Enter Mobile"),
                  ),
                  TextFormField(
                    controller: gender,
                    decoration: const InputDecoration(hintText: "Enter Gender"),
                  ),
                  const SizedBox(height: 24),
                  if (state is AuthLoading)
                    const CircularProgressIndicator()
                  else
                    ElevatedButton(
                      onPressed: () {
                        context.read<AuthBloc>().add(
                          SignUpEvent(
                            name: name.text,
                            surname: surname.text,
                            email: email.text,
                            password: pass.text,
                            mobileno: mobileno.text,
                            gender: gender.text,
                          ),
                        );
                      },
                      child: const Text("Signup"),
                    ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const SigninScreen()),
                      );
                    },
                    child: const Text("Do you want to Signin?"),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
