import 'package:maher_test/core/configs/base_url.dart';

const getCurrentLoginInformationsLink =
    "${apiUrl}services/app/Session/GetCurrentLoginInformations";
const getEditionsForSelectLink =
    "${apiUrl}services/app/TenantRegistration/GetEditionsForSelect";
const getPasswordComplexitySettingLink =
    "${apiUrl}services/app/Profile/GetPasswordComplexitySetting";
const isTenantAvailableLink = "${apiUrl}services/app/Account/IsTenantAvailable";
String registerTenantLink({String? timezone}) {
  final params = <String>[
    'timezone=$timezone',
  ];

  return "${apiUrl}services/app/TenantRegistration/RegisterTenant?${params.join('&')}";
}

const authenticateLink = "${apiUrl}TokenAuth/Authenticate";
