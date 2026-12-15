/// Response models for the Celebrity Lookup API.

/// API Response wrapper.
class CelebritylookupResponse {
  final String status;
  final dynamic error;
  final CelebritylookupData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  CelebritylookupResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory CelebritylookupResponse.fromJson(Map<String, dynamic> json) => CelebritylookupResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? CelebritylookupData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Celebrity Lookup API.

class CelebritylookupData {
  String? query;
  num? count;
  List<CelebritylookupDataPeopleItem>? people;
  String? dataAsOf;

  CelebritylookupData({
    this.query,
    this.count,
    this.people,
    this.dataAsOf,
  });

  factory CelebritylookupData.fromJson(Map<String, dynamic> json) => CelebritylookupData(
      query: json['query'],
      count: json['count'],
      people: (json['people'] as List?)?.map((e) => CelebritylookupDataPeopleItem.fromJson(e)).toList(),
      dataAsOf: json['dataAsOf'],
    );
}

class CelebritylookupDataPeopleItem {
  String? id;
  String? name;
  String? description;
  String? gender;
  String? birthDate;
  String? birthPlace;
  num? age;
  bool? isAlive;
  dynamic deathDate;
  dynamic ageAtDeath;
  List<String>? nationality;
  List<String>? occupations;
  num? heightCm;
  num? netWorthUsd;
  num? netWorthYear;
  List<dynamic>? notableWorks;
  List<String>? awards;
  List<String>? education;
  String? website;
  List<dynamic>? alsoKnownAs;

  CelebritylookupDataPeopleItem({
    this.id,
    this.name,
    this.description,
    this.gender,
    this.birthDate,
    this.birthPlace,
    this.age,
    this.isAlive,
    this.deathDate,
    this.ageAtDeath,
    this.nationality,
    this.occupations,
    this.heightCm,
    this.netWorthUsd,
    this.netWorthYear,
    this.notableWorks,
    this.awards,
    this.education,
    this.website,
    this.alsoKnownAs,
  });

  factory CelebritylookupDataPeopleItem.fromJson(Map<String, dynamic> json) => CelebritylookupDataPeopleItem(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      gender: json['gender'],
      birthDate: json['birthDate'],
      birthPlace: json['birthPlace'],
      age: json['age'],
      isAlive: json['isAlive'],
      deathDate: json['deathDate'],
      ageAtDeath: json['ageAtDeath'],
      nationality: (json['nationality'] as List?)?.cast<String>(),
      occupations: (json['occupations'] as List?)?.cast<String>(),
      heightCm: json['heightCm'],
      netWorthUsd: json['netWorthUsd'],
      netWorthYear: json['netWorthYear'],
      notableWorks: (json['notableWorks'] as List?)?.cast<dynamic>(),
      awards: (json['awards'] as List?)?.cast<String>(),
      education: (json['education'] as List?)?.cast<String>(),
      website: json['website'],
      alsoKnownAs: (json['alsoKnownAs'] as List?)?.cast<dynamic>(),
    );
}

class CelebritylookupRequest {
  String? name;
  String? id;
  int? limit;

  CelebritylookupRequest({
    this.name,
    this.id,
    this.limit,
  });

  Map<String, dynamic> toJson() => {
      if (name != null) 'name': name,
      if (id != null) 'id': id,
      if (limit != null) 'limit': limit,
    };
}
