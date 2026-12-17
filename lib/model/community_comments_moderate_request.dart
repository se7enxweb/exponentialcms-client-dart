//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CommunityCommentsModerateRequest {
  /// Returns a new [CommunityCommentsModerateRequest] instance.
  CommunityCommentsModerateRequest({
    required this.action,
  });

  CommunityCommentsModerateRequestActionEnum action;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CommunityCommentsModerateRequest && other.action == action;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (action.hashCode);

  @override
  String toString() => 'CommunityCommentsModerateRequest[action=$action]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'action'] = this.action;
    return json;
  }

  /// Returns a new [CommunityCommentsModerateRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CommunityCommentsModerateRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CommunityCommentsModerateRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CommunityCommentsModerateRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CommunityCommentsModerateRequest(
        action: CommunityCommentsModerateRequestActionEnum.fromJson(
            json[r'action'])!,
      );
    }
    return null;
  }

  static List<CommunityCommentsModerateRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CommunityCommentsModerateRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CommunityCommentsModerateRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CommunityCommentsModerateRequest> mapFromJson(
      dynamic json) {
    final map = <String, CommunityCommentsModerateRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CommunityCommentsModerateRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CommunityCommentsModerateRequest-objects as value to a dart map
  static Map<String, List<CommunityCommentsModerateRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CommunityCommentsModerateRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CommunityCommentsModerateRequest.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'action',
  };
}

class CommunityCommentsModerateRequestActionEnum {
  /// Instantiate a new enum with the provided [value].
  const CommunityCommentsModerateRequestActionEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const hide_ = CommunityCommentsModerateRequestActionEnum._(r'hide');
  static const reveal = CommunityCommentsModerateRequestActionEnum._(r'reveal');

  /// List of all possible values in this [enum][CommunityCommentsModerateRequestActionEnum].
  static const values = <CommunityCommentsModerateRequestActionEnum>[
    hide_,
    reveal,
  ];

  static CommunityCommentsModerateRequestActionEnum? fromJson(dynamic value) =>
      CommunityCommentsModerateRequestActionEnumTypeTransformer().decode(value);

  static List<CommunityCommentsModerateRequestActionEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CommunityCommentsModerateRequestActionEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CommunityCommentsModerateRequestActionEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [CommunityCommentsModerateRequestActionEnum] to String,
/// and [decode] dynamic data back to [CommunityCommentsModerateRequestActionEnum].
class CommunityCommentsModerateRequestActionEnumTypeTransformer {
  factory CommunityCommentsModerateRequestActionEnumTypeTransformer() =>
      _instance ??=
          const CommunityCommentsModerateRequestActionEnumTypeTransformer._();

  const CommunityCommentsModerateRequestActionEnumTypeTransformer._();

  String encode(CommunityCommentsModerateRequestActionEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a CommunityCommentsModerateRequestActionEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  CommunityCommentsModerateRequestActionEnum? decode(dynamic data,
      {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'hide':
          return CommunityCommentsModerateRequestActionEnum.hide_;
        case r'reveal':
          return CommunityCommentsModerateRequestActionEnum.reveal;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [CommunityCommentsModerateRequestActionEnumTypeTransformer] instance.
  static CommunityCommentsModerateRequestActionEnumTypeTransformer? _instance;
}
