import 'package:firebase_core/firebase_core.dart';
import 'package:firebaseex/homepage.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

void main()
{
  runApp(MaterialApp(home:MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp>
{
  final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email']);

  @override
  Widget build(BuildContext context)
  {
    return Scaffold(appBar: AppBar(title: Text("Google Login"), actions:
    [
      IconButton(onPressed: () async
      {
        await _googleSignIn.signOut();
      },
          icon: Icon(Icons.logout))
    ],), body: Center
      (
      child: ElevatedButton
        (
        onPressed: ()
        {
          _handleSignIn(context);
        }, child: Text("Login With Gmail"),
      ),
    ),);
  }

  void _handleSignIn(BuildContext context)async
  {
    try {
      GoogleSignInAccount? googleaccount = await _googleSignIn.signIn();

      if (googleaccount != null)
      {
        GoogleSignInAuthentication googleSignInAuthentication = await googleaccount
            .authentication;

        final accessToken = googleSignInAuthentication.accessToken;
        final idToken = googleSignInAuthentication.idToken;

        print("$accessToken");
        print("$idToken");

        if (accessToken != null) {
          print("Name is :" + googleaccount.displayName.toString());
          print("Email is :" + googleaccount.email.toString());
          print("Photo is :" + googleaccount.photoUrl.toString());
        }
      }
    }
    catch(e)
    {
      print(e);
    }
  }
}


// void main() async
// {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp();
//   runApp(MyApp());
// }
//
// class MyApp extends StatefulWidget
// {
//   const MyApp({super.key});
//
//   @override
//   State<MyApp> createState() => _MyAppState();
// }
//
// class _MyAppState extends State<MyApp>
// {
//   final Future<FirebaseApp> _initailization = Firebase.initializeApp();
//
//   @override
//   Widget build(BuildContext context) {
//     return FutureBuilder
//       (
//         future: _initailization,
//         builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
//           if (snapshot.hasError)
//           {
//             print("something went wrong");
//           }
//           if (snapshot.connectionState == ConnectionState.done)
//           {
//             return MaterialApp
//               (
//               home: HomePage(),
//             );
//           }
//
//           return CircularProgressIndicator();
//         });
//
//   }
// }
