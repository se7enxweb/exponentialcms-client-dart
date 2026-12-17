//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class HealthLive {
  /// Returns a new [HealthLive] instance.
  HealthLive({
    required this.status,
    required this.time,
  });

  HealthLiveStatusEnum status;

  /// The server time, ISO 8601.
  String time;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HealthLive && other.status == status && other.time == time;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (status.hashCode) + (time.hashCode);

  @override
  String toString() => 'HealthLive[status=$status, time=$time]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'status'] = this.status;
    json[r'time'] = this.time;
    return json;
  }

  /// Returns a new [HealthLive] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static HealthLive? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "HealthLive[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "HealthLive[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return HealthLive(
        status: HealthLiveStatusEnum.fromJson(json[r'status'])!,
        time: mapValueOfType<String>(json, r'time')!,
      );
    }
    return null;
  }

  static List<HealthLive> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <HealthLive>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = HealthLive.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, HealthLive> mapFromJson(dynamic json) {
    final map = <String, HealthLive>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = HealthLive.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of HealthLive-objects as value to a dart map
  static Map<String, List<HealthLive>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<HealthLive>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = HealthLive.listFromJson(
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
    'time',
  };
}

class HealthLiveStatusEnum {
  /// Instantiate a new enum with the provided [value].
  const HealthLiveStatusEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const ok = HealthLiveStatusEnum._(r'ok');

  /// List of all possible values in this [enum][HealthLiveStatusEnum].
  static const values = <HealthLiveStatusEnum>[
    ok,
  ];

  static HealthLiveStatusEnum? fromJson(dynamic value) =>
      HealthLiveStatusEnumTypeTransformer().decode(value);

  static List<HealthLiveStatusEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <HealthLiveStatusEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = HealthLiveStatusEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [HealthLiveStatusEnum] to String,
/// and [decode] dynamic data back to [HealthLiveStatusEnum].
class HealthLiveStatusEnumTypeTransformer {
  factory HealthLiveStatusEnumTypeTransformer() =>
      _instance ??= const HealthLiveStatusEnumTypeTransformer._();

  const HealthLiveStatusEnumTypeTransformer._();

  String encode(HealthLiveStatusEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a HealthLiveStatusEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  HealthLiveStatusEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'ok':
          return HealthLiveStatusEnum.ok;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [HealthLiveStatusEnumTypeTransformer] instance.
  static HealthLiveStatusEnumTypeTransformer? _instance;
}
