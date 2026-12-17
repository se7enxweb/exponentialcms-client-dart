//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class BulkContentJobLock {
  /// Returns a new [BulkContentJobLock] instance.
  BulkContentJobLock({
    required this.path,
    required this.mode,
  });

  String path;

  BulkContentJobLockModeEnum mode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BulkContentJobLock && other.path == path && other.mode == mode;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (path.hashCode) + (mode.hashCode);

  @override
  String toString() => 'BulkContentJobLock[path=$path, mode=$mode]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'path'] = this.path;
    json[r'mode'] = this.mode;
    return json;
  }

  /// Returns a new [BulkContentJobLock] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static BulkContentJobLock? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "BulkContentJobLock[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "BulkContentJobLock[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return BulkContentJobLock(
        path: mapValueOfType<String>(json, r'path')!,
        mode: BulkContentJobLockModeEnum.fromJson(json[r'mode'])!,
      );
    }
    return null;
  }

  static List<BulkContentJobLock> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <BulkContentJobLock>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = BulkContentJobLock.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, BulkContentJobLock> mapFromJson(dynamic json) {
    final map = <String, BulkContentJobLock>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = BulkContentJobLock.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of BulkContentJobLock-objects as value to a dart map
  static Map<String, List<BulkContentJobLock>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<BulkContentJobLock>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = BulkContentJobLock.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'path',
    'mode',
  };
}

class BulkContentJobLockModeEnum {
  /// Instantiate a new enum with the provided [value].
  const BulkContentJobLockModeEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const subtree = BulkContentJobLockModeEnum._(r'subtree');
  static const node = BulkContentJobLockModeEnum._(r'node');

  /// List of all possible values in this [enum][BulkContentJobLockModeEnum].
  static const values = <BulkContentJobLockModeEnum>[
    subtree,
    node,
  ];

  static BulkContentJobLockModeEnum? fromJson(dynamic value) =>
      BulkContentJobLockModeEnumTypeTransformer().decode(value);

  static List<BulkContentJobLockModeEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <BulkContentJobLockModeEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = BulkContentJobLockModeEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [BulkContentJobLockModeEnum] to String,
/// and [decode] dynamic data back to [BulkContentJobLockModeEnum].
class BulkContentJobLockModeEnumTypeTransformer {
  factory BulkContentJobLockModeEnumTypeTransformer() =>
      _instance ??= const BulkContentJobLockModeEnumTypeTransformer._();

  const BulkContentJobLockModeEnumTypeTransformer._();

  String encode(BulkContentJobLockModeEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a BulkContentJobLockModeEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  BulkContentJobLockModeEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'subtree':
          return BulkContentJobLockModeEnum.subtree;
        case r'node':
          return BulkContentJobLockModeEnum.node;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [BulkContentJobLockModeEnumTypeTransformer] instance.
  static BulkContentJobLockModeEnumTypeTransformer? _instance;
}
