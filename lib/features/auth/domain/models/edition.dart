class EditionModel {
  final Edition edition;
  final List<FeatureValue> featureValues;

  EditionModel({
    required this.edition,
    required this.featureValues,
  });

  factory EditionModel.fromJson(Map<String, dynamic> json) {
    return EditionModel(
      edition: Edition.fromJson(json['edition']),
      featureValues: (json['featureValues'] as List<dynamic>)
          .map((e) => FeatureValue.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'edition': edition.toJson(),
      'featureValues': featureValues.map((e) => e.toJson()).toList(),
    };
  }
}

class Edition {
  final String name;
  final String? displayName;
  final String? publicDescription;
  final String? internalDescription;
  final bool? isPublished;
  final bool? isRegistrable;
  final int? type;
  final int? minimumUsersCount;
  final double? monthlyPrice;
  final double? annualPrice;
  final int? waitingDayAfterExpire;
  final int? trialDayCount;
  final int? countAllowExtendTrial;
  final bool? hasTrial;
  final bool? disableWorkspaceAfterExpire;
  final bool? isMostPopular;
  final bool? doNotSendVerifyEmail;
  final dynamic expiringEdition;
  final String? seatsText;
  final String? buttonText;
  final String? buttonLink;
  final String? starterLineText;
  final String? editionColor;
  final int id;

  Edition({
    required this.name,
    required this.displayName,
    required this.publicDescription,
    this.internalDescription,
    required this.isPublished,
    required this.isRegistrable,
    required this.type,
    this.minimumUsersCount,
    this.monthlyPrice,
    this.annualPrice,
    this.waitingDayAfterExpire,
    this.trialDayCount,
    this.countAllowExtendTrial,
    required this.hasTrial,
    required this.disableWorkspaceAfterExpire,
    this.isMostPopular,
    this.doNotSendVerifyEmail,
    this.expiringEdition,
    this.seatsText,
    this.buttonText,
    this.buttonLink,
    this.starterLineText,
    this.editionColor,
    required this.id,
  });

  factory Edition.fromJson(Map<String, dynamic> json) {
    return Edition(
      name: json['name'],
      displayName: json['displayName'],
      publicDescription: json['publicDescription'],
      internalDescription: json['internalDescription'],
      isPublished: json['isPublished'],
      isRegistrable: json['isRegistrable'],
      type: json['type'],
      minimumUsersCount: json['minimumUsersCount'],
      monthlyPrice: json['monthlyPrice'] != null
          ? (json['monthlyPrice'] as num).toDouble()
          : null,
      annualPrice: json['annualPrice'] != null
          ? (json['annualPrice'] as num).toDouble()
          : null,
      waitingDayAfterExpire: json['waitingDayAfterExpire'],
      trialDayCount: json['trialDayCount'],
      countAllowExtendTrial: json['countAllowExtendTrial'],
      hasTrial: json['hasTrial'],
      disableWorkspaceAfterExpire: json['disableWorkspaceAfterExpire'],
      isMostPopular: json['isMostPopular'],
      doNotSendVerifyEmail: json['doNotSendVerifyEmail'],
      expiringEdition: json['expiringEdition'],
      seatsText: json['seatsText'],
      buttonText: json['buttonText'],
      buttonLink: json['buttonLink'],
      starterLineText: json['starterLineText'],
      editionColor: json['editionColor'],
      id: json['id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'displayName': displayName,
      'publicDescription': publicDescription,
      'internalDescription': internalDescription,
      'isPublished': isPublished,
      'isRegistrable': isRegistrable,
      'type': type,
      'minimumUsersCount': minimumUsersCount,
      'monthlyPrice': monthlyPrice,
      'annualPrice': annualPrice,
      'waitingDayAfterExpire': waitingDayAfterExpire,
      'trialDayCount': trialDayCount,
      'countAllowExtendTrial': countAllowExtendTrial,
      'hasTrial': hasTrial,
      'disableWorkspaceAfterExpire': disableWorkspaceAfterExpire,
      'isMostPopular': isMostPopular,
      'doNotSendVerifyEmail': doNotSendVerifyEmail,
      'expiringEdition': expiringEdition,
      'seatsText': seatsText,
      'buttonText': buttonText,
      'buttonLink': buttonLink,
      'starterLineText': starterLineText,
      'editionColor': editionColor,
      'id': id,
    };
  }
}

class FeatureValue {
  final String name;
  final String value;

  FeatureValue({
    required this.name,
    required this.value,
  });

  factory FeatureValue.fromJson(Map<String, dynamic> json) {
    return FeatureValue(
      name: json['name'],
      value: json['value'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'value': value,
    };
  }
}
