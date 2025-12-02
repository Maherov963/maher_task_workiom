class PasswordPolicy {
  final bool requireDigit;
  final bool requireLowercase;
  final bool requireNonAlphanumeric;
  final bool requireUppercase;
  final int requiredLength;

  PasswordPolicy({
    required this.requireDigit,
    required this.requireLowercase,
    required this.requireNonAlphanumeric,
    required this.requireUppercase,
    required this.requiredLength,
  });

  factory PasswordPolicy.fromJson(Map<String, dynamic> json) {
    return PasswordPolicy(
      requireDigit: json['requireDigit'] as bool,
      requireLowercase: json['requireLowercase'] as bool,
      requireNonAlphanumeric: json['requireNonAlphanumeric'] as bool,
      requireUppercase: json['requireUppercase'] as bool,
      requiredLength: json['requiredLength'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'requireDigit': requireDigit,
      'requireLowercase': requireLowercase,
      'requireNonAlphanumeric': requireNonAlphanumeric,
      'requireUppercase': requireUppercase,
      'requiredLength': requiredLength,
    };
  }

  List<ValidationPolicyItem> getValidationList(String password) {
    return [
      ValidationPolicyItem(
        text: 'Password must have at least $requiredLength characters',
        isValidate: password.length >= requiredLength,
      ),
      if (requireDigit)
        ValidationPolicyItem(
          text: 'Password must have at least one digit',
          isValidate: requireDigit ? password.contains(RegExp(r'[0-9]')) : true,
        ),
      if (requireLowercase)
        ValidationPolicyItem(
          text: 'Password must have at least one lowercase letter',
          isValidate:
              requireLowercase ? password.contains(RegExp(r'[a-z]')) : true,
        ),
      if (requireNonAlphanumeric)
        ValidationPolicyItem(
          text: 'Password must have at least one special character',
          isValidate: requireNonAlphanumeric
              ? password.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>]'))
              : true,
        ),
      if (requireUppercase)
        ValidationPolicyItem(
          text: 'Password must have at least one uppercase letter',
          isValidate:
              requireUppercase ? password.contains(RegExp(r'[A-Z]')) : true,
        ),
    ];
  }

  int get getStrengthRequirementsCount {
    int count = 1;
    if (requireDigit) count++;
    if (requireLowercase) count++;
    if (requireNonAlphanumeric) count++;
    if (requireUppercase) count++;
    return count;
  }

  int getStrength(String text) {
    int strength = 0;
    if (text.length >= requiredLength) strength++;
    if (requireDigit && text.contains(RegExp(r'\d'))) strength++;
    if (requireLowercase && text.contains(RegExp(r'[a-z]'))) strength++;
    if (requireNonAlphanumeric && text.contains(RegExp(r'[^a-zA-Z0-9]'))) {
      strength++;
    }
    if (requireUppercase && text.contains(RegExp(r'[A-Z]'))) strength++;
    return strength;
  }
}

class ValidationPolicyItem {
  final String text;
  final bool isValidate;

  const ValidationPolicyItem({required this.text, required this.isValidate});
}
