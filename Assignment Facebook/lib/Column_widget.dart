import 'package:flutter/material.dart';

import 'FacebookColor.dart';
import 'login_Widget.dart';

class ColumnWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Divider(
          height: 1,
          color: FacebookColor.gray,
          radius: BorderRadius.circular(2),
          thickness: 2,
        ),
        Container(
          padding: EdgeInsetsGeometry.all(12),
          child: LoginWidgetState(
            errorBorder: false,
            filled: false,
            cursor: false,
            side: BorderSide(width: 0, color: FacebookColor.background),
            radius: BorderRadius.circular(0),
            title: "",
            fillColor: FacebookColor.background,
            suffixIcon: Image.asset(
              'assets/images/Group 10.png',
              alignment: AlignmentGeometry.centerRight,
            ),
            prefixIcon: Row(
              spacing: 10,
              children: [
                Image.asset('assets/images/Ellipse6.png'),
                Image.asset('assets/images/Frame4.png'),
              ],
            ),
            borderRadius: false,
            isBorder: true,
          ),
        ),
        Image.asset('assets/images/Rectangle10.png'),
        Container(
          padding: EdgeInsetsGeometry.all(8),
          child: LoginWidgetState(
            errorBorder: false,
            filled: false,
            cursor: false,
            side: BorderSide(width: 0, color: FacebookColor.background),
            radius: BorderRadius.circular(0),
            title: "",
            fillColor: FacebookColor.background,
            suffixIcon: Image.asset('assets/icons/Vector16.png'),
            prefixIcon: Row(
              spacing: 10,
              children: [
                Image.asset('assets/icons/heart-2.png'),
                Image.asset('assets/icons/Chat_Dots.png'),
                Image.asset('assets/icons/Vector15.png'),
              ],
            ),
            borderRadius: false,
            isBorder: true,
          ),
        ),
      ],
    );
  }
}
