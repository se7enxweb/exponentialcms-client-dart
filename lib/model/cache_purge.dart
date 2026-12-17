//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CachePurge {
  /// Returns a new [CachePurge] instance.
  CachePurge({
    required this.dryRun,
    required this.all,
    this.tags = const [],
    required this.http,
    required this.responses,
  });

  bool dryRun;

  bool all;

  List<String> tags;

  /// What the HTTP cache purged (off: it is switched off).
  CachePurgeHttpEnum http;

  /// The response cache is expired as a whole when a purge names any tag.
  CachePurgeResponsesEnum responses;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CachePurge &&
          other.dryRun == dryRun &&
          other.all == all &&
          _deepEquality.equals(other.tags, tags) &&
          other.http == http &&
          other.responses == responses;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (dryRun.hashCode) +
      (all.hashCode) +
      (tags.hashCode) +
      (http.hashCode) +
      (responses.hashCode);

  @override
  String toString() =>
      'CachePurge[dryRun=$dryRun, all=$all, tags=$tags, http=$http, responses=$responses]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'dryRun'] = this.dryRun;
    json[r'all'] = this.all;
    json[r'tags'] = this.tags;
    json[r'http'] = this.http;
    json[r'responses'] = this.responses;
    return json;
  }

  /// Returns a new [CachePurge] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CachePurge? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CachePurge[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CachePurge[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CachePurge(
        dryRun: mapValueOfType<bool>(json, r'dryRun')!,
        all: mapValueOfType<bool>(json, r'all')!,
        tags: json[r'tags'] is Iterable
            ? (json[r'tags'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        http: CachePurgeHttpEnum.fromJson(json[r'http'])!,
        responses: CachePurgeResponsesEnum.fromJson(json[r'responses'])!,
      );
    }
    return null;
  }

  static List<CachePurge> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CachePurge>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CachePurge.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CachePurge> mapFromJson(dynamic json) {
    final map = <String, CachePurge>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CachePurge.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CachePurge-objects as value to a dart map
  static Map<String, List<CachePurge>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CachePurge>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CachePurge.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'dryRun',
    'all',
    'tags',
    'http',
    'responses',
  };
}

/// What the HTTP cache purged (off: it is switched off).
class CachePurgeHttpEnum {
  /// Instantiate a new enum with the provided [value].
  const CachePurgeHttpEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const tags = CachePurgeHttpEnum._(r'tags');
  static const all = CachePurgeHttpEnum._(r'all');
  static const none = CachePurgeHttpEnum._(r'none');
  static const off = CachePurgeHttpEnum._(r'off');

  /// List of all possible values in this [enum][CachePurgeHttpEnum].
  static const values = <CachePurgeHttpEnum>[
    tags,
    all,
    none,
    off,
  ];

  static CachePurgeHttpEnum? fromJson(dynamic value) =>
      CachePurgeHttpEnumTypeTransformer().decode(value);

  static List<CachePurgeHttpEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CachePurgeHttpEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CachePurgeHttpEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [CachePurgeHttpEnum] to String,
/// and [decode] dynamic data back to [CachePurgeHttpEnum].
class CachePurgeHttpEnumTypeTransformer {
  factory CachePurgeHttpEnumTypeTransformer() =>
      _instance ??= const CachePurgeHttpEnumTypeTransformer._();

  const CachePurgeHttpEnumTypeTransformer._();

  String encode(CachePurgeHttpEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a CachePurgeHttpEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  CachePurgeHttpEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'tags':
          return CachePurgeHttpEnum.tags;
        case r'all':
          return CachePurgeHttpEnum.all;
        case r'none':
          return CachePurgeHttpEnum.none;
        case r'off':
          return CachePurgeHttpEnum.off;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [CachePurgeHttpEnumTypeTransformer] instance.
  static CachePurgeHttpEnumTypeTransformer? _instance;
}

/// The response cache is expired as a whole when a purge names any tag.
class CachePurgeResponsesEnum {
  /// Instantiate a new enum with the provided [value].
  const CachePurgeResponsesEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const expired = CachePurgeResponsesEnum._(r'expired');
  static const none = CachePurgeResponsesEnum._(r'none');

  /// List of all possible values in this [enum][CachePurgeResponsesEnum].
  static const values = <CachePurgeResponsesEnum>[
    expired,
    none,
  ];

  static CachePurgeResponsesEnum? fromJson(dynamic value) =>
      CachePurgeResponsesEnumTypeTransformer().decode(value);

  static List<CachePurgeResponsesEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CachePurgeResponsesEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CachePurgeResponsesEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [CachePurgeResponsesEnum] to String,
/// and [decode] dynamic data back to [CachePurgeResponsesEnum].
class CachePurgeResponsesEnumTypeTransformer {
  factory CachePurgeResponsesEnumTypeTransformer() =>
      _instance ??= const CachePurgeResponsesEnumTypeTransformer._();

  const CachePurgeResponsesEnumTypeTransformer._();

  String encode(CachePurgeResponsesEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a CachePurgeResponsesEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  CachePurgeResponsesEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'expired':
          return CachePurgeResponsesEnum.expired;
        case r'none':
          return CachePurgeResponsesEnum.none;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [CachePurgeResponsesEnumTypeTransformer] instance.
  static CachePurgeResponsesEnumTypeTransformer? _instance;
}
