/// Response models for the Words to Numbers API.

/// API Response wrapper.
class WordstonumbersResponse {
  final String status;
  final dynamic error;
  final WordstonumbersData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  WordstonumbersResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory WordstonumbersResponse.fromJson(Map<String, dynamic> json) => WordstonumbersResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? WordstonumbersData.fromJson(json['data']) : null,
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

/// Response data for the Words to Numbers API.

class WordstonumbersData {
  String? number;
  String? words;
  String? ordinal;
  num? numberOfDigitsNumeric;
  String? numberOfDigitsWords;
  List<String>? eachNumber;

  WordstonumbersData({
    this.number,
    this.words,
    this.ordinal,
    this.numberOfDigitsNumeric,
    this.numberOfDigitsWords,
    this.eachNumber,
  });

  factory WordstonumbersData.fromJson(Map<String, dynamic> json) => WordstonumbersData(
      number: json['number'],
      words: json['words'],
      ordinal: json['ordinal'],
      numberOfDigitsNumeric: json['numberOfDigits_numeric'],
      numberOfDigitsWords: json['numberOfDigits_words'],
      eachNumber: (json['eachNumber'] as List?)?.cast<String>(),
    );
}

class WordstonumbersRequest {
  String words;

  WordstonumbersRequest({
    required this.words,
  });

  Map<String, dynamic> toJson() => {
      'words': words,
    };
}
