import 'package:flutter/material.dart';

import 'FacebookColor.dart';

class HomeScreenWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ///  TODO: Stack Images ,icon
        Stack(
          alignment: Alignment.bottomCenter,
          children: [
            ///todo :Column3Smell
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadiusGeometry.only(
                      bottomLeft: Radius.circular(0),
                      topLeft: Radius.circular(16),
                      bottomRight: Radius.circular(0),
                      topRight: Radius.circular(16),
                    ),
                    child: Image.asset('assets/images/pmx.png'),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: FacebookColor.blue,
                iconColor: FacebookColor.background,
                shape: CircleBorder(
                  side: BorderSide(width: 4, color: Colors.white),
                ),
              ),
              onPressed: () {},
              child: Icon(Icons.add, size: 25),
            ),
          ],
        ),

        ///  TODO:Create Story Text
        Text(
          "Create a\n Story",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
