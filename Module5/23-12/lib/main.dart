import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jsoncrud11/blocs/auth/auth_bloc.dart';
import 'package:jsoncrud11/blocs/product/product_bloc.dart';
import 'package:jsoncrud11/screens/auth/signin_screen.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(create: (context) => AuthBloc()),
        BlocProvider<ProductBloc>(create: (context) => ProductBloc()..add(FetchProducts())),
      ],
      child: const MaterialApp(
        home: SigninScreen(),
        debugShowCheckedModeBanner: false,
      ),
    ),
  );
}
