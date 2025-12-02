import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:maher_test/features/auth/domain/models/password_policy.dart';

class CustomPassField extends StatefulWidget {
  final PasswordPolicy policy;
  final TextEditingController controller;

  const CustomPassField({
    super.key,
    required this.policy,
    required this.controller,
  });

  @override
  State<CustomPassField> createState() => _CustomPassFieldState();
}

class _CustomPassFieldState extends State<CustomPassField> {
  bool obscure = true;

  String? _validatePassword(String? value) {
    final password = value ?? "";

    if (password.length < widget.policy.requiredLength) {
      return "Password must be at least ${widget.policy.requiredLength} characters.";
    }

    if (widget.policy.requireUppercase &&
        !password.contains(RegExp(r'[A-Z]'))) {
      return "Password must contain at least one uppercase letter (A–Z).";
    }

    if (widget.policy.requireLowercase &&
        !password.contains(RegExp(r'[a-z]'))) {
      return "Password must contain at least one lowercase letter (a–z).";
    }

    if (widget.policy.requireDigit && !password.contains(RegExp(r'[0-9]'))) {
      return "Password must contain at least one digit (0–9).";
    }

    if (widget.policy.requireNonAlphanumeric &&
        !password.contains(RegExp(r'[!@#\$%^&*(),.?\":{}|<>]'))) {
      return "Password must contain a special character.";
    }

    return null; // Valid
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: obscure,
      obscuringCharacter: '*',
      decoration: InputDecoration(
        hintText: "Password",
        prefixIcon: Icon(Iconsax.lock_1),
        suffixIcon: IconButton(
          icon: Icon(
            obscure ? Iconsax.eye_slash : Iconsax.eye,
            color: Colors.grey,
          ),
          onPressed: () => setState(() => obscure = !obscure),
        ),
        border: UnderlineInputBorder(),
      ),
      validator: _validatePassword,
    );
  }
}
