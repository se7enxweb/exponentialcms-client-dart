//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class HealthReady {
  /// Returns a new [HealthReady] instance.
  HealthReady({
    required this.status,
    this.checks = const [],
  });

  HealthReadyStatusEnum status;

  /// The checks by name; empty for a request without setup/system_info.
  List<HealthCheck> checks;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HealthReady &&
          other.status == status &&
          _deepEquality.equals(other.checks, checks);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (status.hashCode) + (checks.hashCode);

  @override
  String toString() => 'HealthReady[status=$status, checks=$checks]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'status'] = this.status;
    json[r'checks'] = this.checks;
    return json;
  }

  /// Returns a new [HealthReady] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static HealthReady? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "HealthReady[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "HealthReady[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return HealthReady(
        status: HealthReadyStatusEnum.fromJson(json[r'status'])!,
        checks: HealthCheck.listFromJson(json[r'checks']),
      );
    }
    return null;
  }

  static List<HealthReady> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <HealthReady>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = HealthReady.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, HealthReady> mapFromJson(dynamic json) {
    final map = <String, HealthReady>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = HealthReady.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of HealthReady-objects as value to a dart map
  static Map<String, List<HealthReady>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<HealthReady>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = HealthReady.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'status',
    'checks',
  };
}

class HealthReadyStatusEnum {
  /// Instantiate a new enum with the provided [value].
  const HealthReadyStatusEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const ok = HealthReadyStatusEnum._(r'ok');
  static const down = HealthReadyStatusEnum._(r'down');

  /// List of all possible values in this [enum][HealthReadyStatusEnum].
  static const values = <HealthReadyStatusEnum>[
    ok,
    down,
  ];

  static HealthReadyStatusEnum? fromJson(dynamic value) =>
      HealthReadyStatusEnumTypeTransformer().decode(value);

  static List<HealthReadyStatusEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <HealthReadyStatusEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = HealthReadyStatusEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [HealthReadyStatusEnum] to String,
/// and [decode] dynamic data back to [HealthReadyStatusEnum].
class HealthReadyStatusEnumTypeTransformer {
  factory HealthReadyStatusEnumTypeTransformer() =>
      _instance ??= const HealthReadyStatusEnumTypeTransformer._();

  const HealthReadyStatusEnumTypeTransformer._();

  String encode(HealthReadyStatusEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a HealthReadyStatusEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  HealthReadyStatusEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'ok':
          return HealthReadyStatusEnum.ok;
        case r'down':
          return HealthReadyStatusEnum.down;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [HealthReadyStatusEnumTypeTransformer] instance.
  static HealthReadyStatusEnumTypeTransformer? _instance;
}
