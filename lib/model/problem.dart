//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class Problem {
  /// Returns a new [Problem] instance.
  Problem({
    required this.type,
    required this.title,
    required this.status,
    this.detail,
    required this.code,
    this.requestId,
  });

  String type;

  String title;

  int status;

  String? detail;

  ProblemCodeEnum code;

  String? requestId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Problem &&
          other.type == type &&
          other.title == title &&
          other.status == status &&
          other.detail == detail &&
          other.code == code &&
          other.requestId == requestId;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (type.hashCode) +
      (title.hashCode) +
      (status.hashCode) +
      (detail == null ? 0 : detail!.hashCode) +
      (code.hashCode) +
      (requestId == null ? 0 : requestId!.hashCode);

  @override
  String toString() =>
      'Problem[type=$type, title=$title, status=$status, detail=$detail, code=$code, requestId=$requestId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'type'] = this.type;
    json[r'title'] = this.title;
    json[r'status'] = this.status;
    if (this.detail != null) {
      json[r'detail'] = this.detail;
    } else {
      json[r'detail'] = null;
    }
    json[r'code'] = this.code;
    if (this.requestId != null) {
      json[r'requestId'] = this.requestId;
    } else {
      json[r'requestId'] = null;
    }
    return json;
  }

  /// Returns a new [Problem] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Problem? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "Problem[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "Problem[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return Problem(
        type: mapValueOfType<String>(json, r'type')!,
        title: mapValueOfType<String>(json, r'title')!,
        status: mapValueOfType<int>(json, r'status')!,
        detail: mapValueOfType<String>(json, r'detail'),
        code: ProblemCodeEnum.fromJson(json[r'code'])!,
        requestId: mapValueOfType<String>(json, r'requestId'),
      );
    }
    return null;
  }

  static List<Problem> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <Problem>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Problem.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Problem> mapFromJson(dynamic json) {
    final map = <String, Problem>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Problem.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Problem-objects as value to a dart map
  static Map<String, List<Problem>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<Problem>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Problem.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'type',
    'title',
    'status',
    'code',
  };
}

class ProblemCodeEnum {
  /// Instantiate a new enum with the provided [value].
  const ProblemCodeEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const badRequest = ProblemCodeEnum._(r'bad_request');
  static const unauthorized = ProblemCodeEnum._(r'unauthorized');
  static const forbidden = ProblemCodeEnum._(r'forbidden');
  static const notFound = ProblemCodeEnum._(r'not_found');
  static const notAcceptable = ProblemCodeEnum._(r'not_acceptable');
  static const rateLimited = ProblemCodeEnum._(r'rate_limited');
  static const disabled = ProblemCodeEnum._(r'disabled');
  static const internal = ProblemCodeEnum._(r'internal');

  /// List of all possible values in this [enum][ProblemCodeEnum].
  static const values = <ProblemCodeEnum>[
    badRequest,
    unauthorized,
    forbidden,
    notFound,
    notAcceptable,
    rateLimited,
    disabled,
    internal,
  ];

  static ProblemCodeEnum? fromJson(dynamic value) =>
      ProblemCodeEnumTypeTransformer().decode(value);

  static List<ProblemCodeEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ProblemCodeEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ProblemCodeEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ProblemCodeEnum] to String,
/// and [decode] dynamic data back to [ProblemCodeEnum].
class ProblemCodeEnumTypeTransformer {
  factory ProblemCodeEnumTypeTransformer() =>
      _instance ??= const ProblemCodeEnumTypeTransformer._();

  const ProblemCodeEnumTypeTransformer._();

  String encode(ProblemCodeEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a ProblemCodeEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ProblemCodeEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'bad_request':
          return ProblemCodeEnum.badRequest;
        case r'unauthorized':
          return ProblemCodeEnum.unauthorized;
        case r'forbidden':
          return ProblemCodeEnum.forbidden;
        case r'not_found':
          return ProblemCodeEnum.notFound;
        case r'not_acceptable':
          return ProblemCodeEnum.notAcceptable;
        case r'rate_limited':
          return ProblemCodeEnum.rateLimited;
        case r'disabled':
          return ProblemCodeEnum.disabled;
        case r'internal':
          return ProblemCodeEnum.internal;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ProblemCodeEnumTypeTransformer] instance.
  static ProblemCodeEnumTypeTransformer? _instance;
}
