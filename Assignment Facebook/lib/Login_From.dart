import 'package:flutter/material.dart';

import 'FacebookColor.dart';
import 'Home _Screen.dart';
import 'login_Widget.dart';

class Login_From extends StatefulWidget {
  final _formKey = GlobalKey<FormState>();

  @override
  State<StatefulWidget> createState() {
    return Login_From_State();
  }
}

class Login_From_State extends State<Login_From> {
  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget._formKey,
      child: Column(
        spacing: 20,
        children: [
          LoginWidgetState(
            errorBorder: true,
            filled: true,
            cursor: true,
            side: BorderSide(width: 2, color: FacebookColor.gray),
            radius: BorderRadius.circular(16),
            title: "Mobile Number or Email Address",
            fillColor: Color(0x78d6dff1),
            suffixIcon: Text(""),
            prefixIcon: Text(""),
            borderRadius: true,
            isBorder: false,
          ),
          LoginWidgetState(
            errorBorder: true,
            filled: true,
            cursor: true,
            side: BorderSide(width: 2, color: Color(0xff898f9c)),
            radius: BorderRadius.circular(16),
            title: "Password",
            fillColor: Color(0x78d6dff1),
            suffixIcon: IconButton(
              onPressed: () {},
              icon: Image.asset("assets/icons/Subtract(1).png"),
            ),
            prefixIcon: Text(""),
            borderRadius: true,
            isBorder: false,
          ),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              minimumSize: Size(double.infinity, 40),
              padding: EdgeInsets.symmetric(vertical: 16),
              backgroundColor: FacebookColor.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(16),
              ),
            ),

            /// todo: check
            onPressed: () {
              if (widget._formKey.currentState!.validate()) {
                Navigator.pushReplacementNamed(context, Home_Screen.HomeName);
              }
            },
            child: Text(
              "Login",
              style: TextStyle(
                color: FacebookColor.background,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
