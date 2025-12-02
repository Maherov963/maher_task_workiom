import 'package:flutter/material.dart';
import 'package:maher_test/core/extensions/router.dart';

class Header extends StatelessWidget {
  const Header({super.key, this.title});
  final String? title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(
            Icons.arrow_back_ios_new,
            size: 20,
            color: Color(0xFF4F8CFF),
          ),
        ),
        const SizedBox(width: 6),
        if (title != null)
          Text(
            title!,
            style: TextStyle(
              color: Color(0xFF4F8CFF),
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
      ],
    );
  }
}
