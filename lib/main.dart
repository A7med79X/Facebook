import 'package:facebook/Home%20_Screen.dart';
import 'package:facebook/Login_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: LoginScreen.loginName,
      routes: {
        LoginScreen.loginName: (context) => LoginScreen(),
        Home_Screen.HomeName: (context) {
          return Home_Screen();
        },
      },
    );
  }
}
