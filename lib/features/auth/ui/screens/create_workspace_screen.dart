import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:iconsax/iconsax.dart';
import 'package:maher_test/core/extensions/router.dart';
import 'package:maher_test/core/extensions/sized_box.dart';
import 'package:maher_test/core/ui/widgets/custom_button.dart';
import 'package:maher_test/core/ui/widgets/custom_text_field.dart';
import 'package:maher_test/core/utils/states_handler.dart';
import 'package:maher_test/features/auth/domain/models/tenant_regestrition.dart';
import 'package:maher_test/features/auth/domain/provider/auth_provider.dart';
import 'package:maher_test/features/auth/ui/components/footer.dart';
import 'package:maher_test/features/auth/ui/components/header.dart';
import 'package:maher_test/features/auth/ui/screens/thanks_screen.dart';

class CreateWorkspaceScreen extends ConsumerStatefulWidget {
  final String email;
  final String password;
  const CreateWorkspaceScreen({
    required this.email,
    required this.password,
    super.key,
  });

  @override
  ConsumerState<CreateWorkspaceScreen> createState() =>
      _CreateWorkspaceScreenState();
}

class _CreateWorkspaceScreenState extends ConsumerState<CreateWorkspaceScreen> {
  final TextEditingController _workspaceController = TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();

  bool isFormValid = false;
  bool isWorkspaceValid = false;

  Timer? _debounce;

  @override
  void initState() {
    super.initState();

    _workspaceController.addListener(() {
      _debounceCheck(_workspaceController.text);
    });

    _firstNameController.addListener(_validateForm);
    _lastNameController.addListener(_validateForm);
  }

  @override
  void dispose() {
    _workspaceController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _debounceCheck(String value) {
    if (_debounce?.isActive ?? false) _debounce?.cancel();

    _debounce = Timer(const Duration(milliseconds: 500), () async {
      await _checkTenant(value);
    });
  }

  Future<void> _checkTenant(String tenantName) async {
    if (tenantName.isEmpty) {
      setState(() {
        isWorkspaceValid = false;
      });
      _validateForm();
      return;
    }

    final result =
        await ref.read(authNotifierProvider).isTenantAvailable(tenantName);

    if (result is DataState && mounted) {
      setState(() {
        isWorkspaceValid = result.data == null;
      });

      _validateForm();
    }
  }

  bool validateLetters(String text) {
    return RegExp(r'^[a-zA-Z]+$').hasMatch(text);
  }

  void _validateForm() {
    setState(() {
      isFormValid = isWorkspaceValid &&
          validateLetters(_firstNameController.text) &&
          validateLetters(_lastNameController.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Header(),
                    const Text(
                      "Enter your company name",
                      style:
                          TextStyle(fontSize: 26, fontWeight: FontWeight.w700),
                    ),
                    6.h,
                    Text(
                      "Let's start an amazing journey! 👋",
                      style: TextStyle(color: Colors.grey[700], fontSize: 15),
                    ),
                    32.h,
                    const Text(
                      "Your company or team name",
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                    CustomTextField(
                      controller: _workspaceController,
                      isRequired: true,
                      prefix: const Icon(Iconsax.people),
                      suffixText: ".workiom.com",
                      label: "Workspace name",
                    ),
                    _buildTenantCheck(),
                    22.h,
                    const Text(
                      "Your first name",
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                    CustomTextField(
                      controller: _firstNameController,
                      label: "Enter your First name",
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z]')),
                      ],
                      prefix: const Icon(Icons.format_align_left_sharp),
                    ),
                    26.h,
                    const Text(
                      "Your last name",
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                    CustomTextField(
                      controller: _lastNameController,
                      label: "Enter your Last name",
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z]')),
                      ],
                      prefix: const Icon(Icons.format_align_left_sharp),
                    ),
                    40.h,
                    CustomButton(
                      onPressed: _createworkspace,
                      isLoading: ref
                          .watch(authNotifierProvider)
                          .isLoadingregisterTenant,
                      text: "Create Workspace",
                      isEnabled: isFormValid,
                    ),
                  ],
                ),
              ),
            ),
            const Footer(),
            20.h,
          ],
        ),
      ),
    );
  }

  Widget _buildTenantCheck() {
    if (ref.watch(authNotifierProvider).isLoadingCheckTenant) {
      return Row(
        children: const [
          SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2)),
          SizedBox(width: 8),
          Text("Checking availability...")
        ],
      );
    } else if (_workspaceController.text.isNotEmpty) {
      return Row(
        children: [
          Icon(
            isWorkspaceValid ? Icons.check_circle : Icons.cancel,
            color: isWorkspaceValid ? Colors.green : Colors.red,
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(
            isWorkspaceValid
                ? "Workspace name is available"
                : "Workspace name is already taken",
            style:
                TextStyle(color: isWorkspaceValid ? Colors.green : Colors.red),
          ),
        ],
      );
    }
    return SizedBox.shrink();
  }

  void _createworkspace() async {
    final id = ref.read(authNotifierProvider).editions!.first.edition.id;
    final tenant = TenantRegestrition(
      adminEmailAddress: widget.email,
      adminFirstName: _firstNameController.text,
      adminLastName: _lastNameController.text,
      adminPassword: widget.password,
      editionId: id,
      name: _workspaceController.text,
      tenancyName: _workspaceController.text,
    );
    final timezone = await getUserIanaTimeZone();

    final res =
        await ref.read(authNotifierProvider).registerTenant(timezone, tenant);
    if (res is DataState && mounted) {
      context.push(ThanksScreen());
    }
  }
}

Future<String> getUserIanaTimeZone() async {
  // return "Europe/Istanbul";
  return await FlutterTimezone.getLocalTimezone();
}
