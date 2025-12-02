class TenantRegestrition {
  final String adminEmailAddress;
  final String adminFirstName;
  final String adminLastName;
  final String adminPassword;
  final String? captchaResponse; // nullable
  final int editionId;
  final String name;
  final String tenancyName;

  TenantRegestrition({
    required this.adminEmailAddress,
    required this.adminFirstName,
    required this.adminLastName,
    required this.adminPassword,
    this.captchaResponse,
    required this.editionId,
    required this.name,
    required this.tenancyName,
  });

  factory TenantRegestrition.fromJson(Map<String, dynamic> json) {
    return TenantRegestrition(
      adminEmailAddress: json['adminEmailAddress'] as String,
      adminFirstName: json['adminFirstName'] as String,
      adminLastName: json['adminLastName'] as String,
      adminPassword: json['adminPassword'] as String,
      captchaResponse: json['captchaResponse'] as String?,
      editionId: json['editionId'] as int,
      name: json['name'] as String,
      tenancyName: json['tenancyName'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'adminEmailAddress': adminEmailAddress,
      'adminFirstName': adminFirstName,
      'adminLastName': adminLastName,
      'adminPassword': adminPassword,
      'captchaResponse': captchaResponse,
      'editionId': editionId,
      'name': name,
      'tenancyName': tenancyName,
    };
  }
}
