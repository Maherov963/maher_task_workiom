class LoginModel {
  final String ianaTimeZone;
  final String password;
  final bool rememberClient;
  final String? returnUrl;
  final bool singleSignIn;
  final String tenantName;
  final String userNameOrEmailAddress;

  LoginModel({
    required this.ianaTimeZone,
    required this.password,
    required this.rememberClient,
    this.returnUrl,
    required this.singleSignIn,
    required this.tenantName,
    required this.userNameOrEmailAddress,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      ianaTimeZone: json['ianaTimeZone'] as String,
      password: json['password'] as String,
      rememberClient: json['rememberClient'] as bool,
      returnUrl: json['returnUrl'] as String?,
      singleSignIn: json['singleSignIn'] as bool,
      tenantName: json['tenantName'] as String,
      userNameOrEmailAddress: json['userNameOrEmailAddress'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ianaTimeZone': ianaTimeZone,
      'password': password,
      'rememberClient': rememberClient,
      'returnUrl': returnUrl,
      'singleSignIn': singleSignIn,
      'tenantName': tenantName,
      'userNameOrEmailAddress': userNameOrEmailAddress,
    };
  }
}
