import 'package:flutter/material.dart';
import 'package:maher_test/core/configs/assets.dart';
import 'package:maher_test/core/extensions/sized_box.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Stay organized with ",
          style: TextStyle(color: Colors.grey.shade700),
        ),
        12.w,
        Image.asset(
          ImageAssets.appLogo,
          height: 20,
        ),
        8.w,
        Text(
          "workiom",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
