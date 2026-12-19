//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class AccessResult {
  /// Returns a new [AccessResult] instance.
  AccessResult({
    required this.module,
    required this.function_,
    required this.access,
  });

  /// The module asked for (content).
  String module;

  /// The function asked for (create).
  String function_;

  /// yes: without limitations; limited: by sections, subtrees, classes or the like, which are not answered; no: not at all, also for a module or function that does not exist.
  AccessResultAccessEnum access;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccessResult &&
          other.module == module &&
          other.function_ == function_ &&
          other.access == access;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (module.hashCode) + (function_.hashCode) + (access.hashCode);

  @override
  String toString() =>
      'AccessResult[module=$module, function_=$function_, access=$access]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'module'] = this.module;
    json[r'function'] = this.function_;
    json[r'access'] = this.access;
    return json;
  }

  /// Returns a new [AccessResult] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AccessResult? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "AccessResult[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "AccessResult[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AccessResult(
        module: mapValueOfType<String>(json, r'module')!,
        function_: mapValueOfType<String>(json, r'function')!,
        access: AccessResultAccessEnum.fromJson(json[r'access'])!,
      );
    }
    return null;
  }

  static List<AccessResult> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AccessResult>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AccessResult.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AccessResult> mapFromJson(dynamic json) {
    final map = <String, AccessResult>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AccessResult.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AccessResult-objects as value to a dart map
  static Map<String, List<AccessResult>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<AccessResult>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AccessResult.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'module',
    'function',
    'access',
  };
}

/// yes: without limitations; limited: by sections, subtrees, classes or the like, which are not answered; no: not at all, also for a module or function that does not exist.
class AccessResultAccessEnum {
  /// Instantiate a new enum with the provided [value].
  const AccessResultAccessEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const yes = AccessResultAccessEnum._(r'yes');
  static const limited = AccessResultAccessEnum._(r'limited');
  static const no = AccessResultAccessEnum._(r'no');

  /// List of all possible values in this [enum][AccessResultAccessEnum].
  static const values = <AccessResultAccessEnum>[
    yes,
    limited,
    no,
  ];

  static AccessResultAccessEnum? fromJson(dynamic value) =>
      AccessResultAccessEnumTypeTransformer().decode(value);

  static List<AccessResultAccessEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AccessResultAccessEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AccessResultAccessEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [AccessResultAccessEnum] to String,
/// and [decode] dynamic data back to [AccessResultAccessEnum].
class AccessResultAccessEnumTypeTransformer {
  factory AccessResultAccessEnumTypeTransformer() =>
      _instance ??= const AccessResultAccessEnumTypeTransformer._();

  const AccessResultAccessEnumTypeTransformer._();

  String encode(AccessResultAccessEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a AccessResultAccessEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  AccessResultAccessEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'yes':
          return AccessResultAccessEnum.yes;
        case r'limited':
          return AccessResultAccessEnum.limited;
        case r'no':
          return AccessResultAccessEnum.no;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [AccessResultAccessEnumTypeTransformer] instance.
  static AccessResultAccessEnumTypeTransformer? _instance;
}
