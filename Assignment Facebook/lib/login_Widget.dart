import 'package:facebook/FacebookColor.dart';
import 'package:flutter/material.dart';

class LoginWidgetState extends StatelessWidget {
  String title;
  Color fillColor;
  bool cursor;
  Widget prefixIcon;
  Widget suffixIcon;
  bool borderRadius;
  bool errorBorder;
  BorderRadius radius;
  BorderSide side;
  bool isBorder;
  bool filled;

  LoginWidgetState({
    required this.title,
    required this.fillColor,
    required this.prefixIcon,
    required this.suffixIcon,
    required this.borderRadius,
    required this.isBorder,
    required this.cursor,
    required this.radius,
    required this.side,
    required this.filled,
    required this.errorBorder,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter some text';
        }
        return null;
      },
      cursorColor: cursor ? FacebookColor.blue : null,
      decoration: InputDecoration(
        errorBorder: errorBorder
            ? OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(width: 2, color: Colors.red),
              )
            : null,
        filled: filled,
        border: isBorder
            ? InputBorder.none
            : OutlineInputBorder(
                borderRadius: borderRadius
                    ? BorderRadius.circular(16)
                    : BorderRadius.circular(0),
              ),
        hintText: title,
        hintStyle: TextStyle(
          height: 1,
          fontSize: 17,
          color: FacebookColor.gray,
          fontWeight: FontWeight.bold,
        ),
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        fillColor: fillColor,
        enabledBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: side,
        ),
      ),
    );
  }
}
