import 'package:facebook/FacebookColor.dart';
import 'package:facebook/Login_From.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  static const String loginName = 'Login';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: FacebookColor.background,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 25,
          children: [
            Container(
              alignment: AlignmentGeometry.bottomCenter,
              child: Image.asset("assets/images/f.png"),
            ),
            Login_From(),
            TextButton(
              onPressed: () {},
              child: Text(
                "Forgotten Password ?",
                style: TextStyle(
                  color: FacebookColor.gray,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SizedBox(height: 200),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(16),
                ),
                minimumSize: Size(double.infinity, 50),
                padding: EdgeInsets.symmetric(vertical: 16),
                backgroundColor: FacebookColor.background,
                side: BorderSide(color: FacebookColor.blue),
              ),
              onPressed: () {},
              child: Text(
                "Create Account",
                style: TextStyle(
                  color: FacebookColor.blue,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            Image.asset('assets/images/Group1.png', height: 40, width: 98),
          ],
        ),
      ),
    );
  }
}
