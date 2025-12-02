import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:maher_test/core/extensions/router.dart';
import 'package:maher_test/core/extensions/sized_box.dart';
import 'package:maher_test/core/ui/widgets/custom_button.dart';
import 'package:maher_test/core/ui/widgets/language_dropdown.dart';
import 'package:maher_test/core/utils/states_handler.dart';
import 'package:maher_test/features/auth/domain/provider/auth_provider.dart';
import 'package:maher_test/features/auth/ui/components/continue_google_button.dart';
import 'package:maher_test/features/auth/ui/components/footer.dart';
import 'package:maher_test/features/auth/ui/screens/signin_with_email_screen.dart';

import '../components/header.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Header(title: 'Sign in'),
              24.h,
              _buildTitle(),
              const Spacer(),
              ContinueGoogleButton(onPressed: () {}),
              24.h,
              Center(child: Text("Or", style: TextStyle(color: Colors.grey))),
              24.h,
              CustomButton(
                  text: "Continue with email",
                  isLoading:
                      ref.watch(authNotifierProvider).isLoadinggetEditions,
                  onPressed: () async {
                    final res = await ref
                        .read(authNotifierProvider)
                        .getEditionsForSelect();
                    if (res is DataState && context.mounted) {
                      context.push(SigninWithEmailScreen());
                    }
                  }),
              24.h,
              _buildTerms(),
              const Spacer(),
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Create your free account",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        6.h,
        const Text(
          "Let's start an amazing journey! 👋🏻",
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget _buildTerms() {
    return Center(
      child: Text.rich(
        TextSpan(
          text: "By signing up you agree to our ",
          style: TextStyle(color: Colors.grey.shade600),
          children: [
            TextSpan(
              text: "Terms Of Service",
              style: TextStyle(
                decoration: TextDecoration.underline,
                fontWeight: FontWeight.w600,
              ),
            ),
            const TextSpan(text: " and "),
            TextSpan(
              text: "Privacy Policy",
              style: TextStyle(
                decoration: TextDecoration.underline,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildFooter() {
    return Center(
      child: Column(
        children: [
          LanguageDropdown(
            initialValue: "English",
            options: ["English", "العربية"],
          ),
          14.h,
          Footer(),
          20.h,
        ],
      ),
    );
  }
}
