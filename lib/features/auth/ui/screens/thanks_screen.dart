import 'package:flutter/material.dart';
import 'package:maher_test/core/configs/assets.dart';
import 'package:maher_test/core/extensions/sized_box.dart';
import 'package:maher_test/features/auth/ui/components/footer.dart';

class ThanksScreen extends StatelessWidget {
  const ThanksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Spacer(),
              _buildTitle(),
              const Spacer(),
              Footer(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Thank you for choosing",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "workiom",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                8.w,
                Image.asset(
                  ImageAssets.appLogo,
                  height: 32,
                ),
              ],
            ),
          ],
        )
      ],
    );
  }
}
