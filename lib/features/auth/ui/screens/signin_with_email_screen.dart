import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:maher_test/core/extensions/router.dart';
import 'package:maher_test/core/extensions/sized_box.dart';
import 'package:maher_test/core/ui/widgets/custom_button.dart';
import 'package:maher_test/core/ui/widgets/custom_pass_field.dart';
import 'package:maher_test/core/ui/widgets/custom_text_field.dart';
import 'package:maher_test/features/auth/domain/provider/auth_provider.dart';
import 'package:maher_test/features/auth/ui/components/footer.dart';
import 'package:maher_test/features/auth/ui/components/header.dart';
import 'package:iconsax/iconsax.dart';
import 'package:maher_test/features/auth/ui/screens/create_workspace_screen.dart';

class SigninWithEmailScreen extends ConsumerStatefulWidget {
  const SigninWithEmailScreen({super.key});

  @override
  ConsumerState<SigninWithEmailScreen> createState() =>
      _SigninWithEmailScreenState();
}

class _SigninWithEmailScreenState extends ConsumerState<SigninWithEmailScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isValidEmail = false;

  _loadPasswordPolicy() async {
    await ref.read(authNotifierProvider).getPasswordComplexitySetting();
  }

  void _clearEmail() {
    _emailController.clear();
  }

  bool isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
    );
    return emailRegex.hasMatch(email);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadPasswordPolicy();
    });
    _emailController.addListener(() => setState(() {
          _isValidEmail = isValidEmail(_emailController.text);
        }));
    _passwordController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(22.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Header(),
                    10.h,
                    _buildContent(),
                  ],
                ),
              ),
            ),
            Footer(),
            24.h,
          ],
        ),
      ),
    );
  }

  Widget _buildContent() {
    final policy = ref.watch(authNotifierProvider).passwordPolicy;
    final isLoadingPasswordPolicy =
        ref.watch(authNotifierProvider).isLoadingPasswordPolicy;
    if (isLoadingPasswordPolicy) {
      return Center(child: CircularProgressIndicator());
    }
    if (policy == null) {
      return Text("Failed to load password policy");
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Enter a strong password",
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700),
        ),
        8.h,

        Text(
          "Let's start an amazing journey! 👋",
          style: TextStyle(fontSize: 15, color: Colors.grey.shade700),
        ),

        32.h,

        const Text(
          "Your work email",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),

        CustomTextField(
          suffex: !_isValidEmail
              ? null
              : IconButton(
                  onPressed: _clearEmail,
                  icon: Icon(Iconsax.close_circle),
                ),
          prefix: Icon(Iconsax.sms),
          controller: _emailController,
          label: "Email Address",
          keyboardType: TextInputType.emailAddress,
          isRequired: true,
        ),
        26.h,

        const Text(
          "Your password",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),

        CustomPassField(
          policy: policy,
          controller: _passwordController,
        ),

        12.h,

        _buildStregnthBar(),
        _buildValidationList(),

        30.h,

        /// Confirm Button
        CustomButton(
          text: "Confirm password",
          isEnabled: getwidthFactor == 1 && _isValidEmail,
          onPressed: () {
            context.push(CreateWorkspaceScreen(
              email: _emailController.text,
              password: _passwordController.text,
            ));
          },
        ),
      ],
    );
  }

  Widget _buildStregnthBar() {
    return LinearProgressIndicator(
      minHeight: 6,
      borderRadius: BorderRadius.circular(15),
      // backgroundColor: Colors.grey,
      color: getColor,
      value: getwidthFactor,
    );
  }

  double get getwidthFactor {
    final requirement = ref
        .read(authNotifierProvider)
        .passwordPolicy!
        .getStrengthRequirementsCount;
    final current = ref
        .read(authNotifierProvider)
        .passwordPolicy!
        .getStrength(_passwordController.text);

    return current / requirement;
  }

  Color get getColor {
    final requirement = ref
        .read(authNotifierProvider)
        .passwordPolicy!
        .getStrengthRequirementsCount;
    final current = ref
        .read(authNotifierProvider)
        .passwordPolicy!
        .getStrength(_passwordController.text);

    if (requirement == current) {
      return Colors.green;
    }
    if (current / requirement < 0.5) {
      return Colors.red;
    }
    return Colors.orange;
  }

  IconData get getIcon {
    final requirement = ref
        .read(authNotifierProvider)
        .passwordPolicy!
        .getStrengthRequirementsCount;
    final current = ref
        .read(authNotifierProvider)
        .passwordPolicy!
        .getStrength(_passwordController.text);

    if (requirement == current) {
      return Icons.done;
    }
    if (current / requirement < 0.5) {
      return Icons.warning_amber_rounded;
    }
    return Icons.warning_amber_rounded;
  }

  String get getText {
    final requirement = ref
        .read(authNotifierProvider)
        .passwordPolicy!
        .getStrengthRequirementsCount;
    final current = ref
        .read(authNotifierProvider)
        .passwordPolicy!
        .getStrength(_passwordController.text);

    if (requirement == current) {
      return "Strong password";
    }
    if (current / requirement < 0.5) {
      return "Weak password";
    }
    return "Not Strong enough";
  }

  Widget _buildValidationList() {
    final policy = ref.watch(authNotifierProvider).passwordPolicy;

    if (policy == null) {
      return SizedBox.shrink();
    }

    final requirements = policy.getValidationList(_passwordController.text);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        8.h,
        Row(
          children: [Icon(getIcon, color: getColor), 5.w, Text(getText)],
        ),
        8.h,
        ...requirements.map((req) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 6.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (req.isValidate)
                  const Icon(Icons.check, size: 18, color: Colors.green)
                else
                  const Icon(Icons.close, size: 18, color: Colors.red),
                const SizedBox(width: 6),
                Expanded(
                  // 🔥 Prevent text overflow
                  child: Text(
                    req.text,
                    softWrap: true,
                  ),
                ),
              ],
            ),
          );
        })
      ],
    );
  }
}
