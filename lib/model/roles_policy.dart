//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class RolesPolicy {
  /// Returns a new [RolesPolicy] instance.
  RolesPolicy({
    required this.id,
    required this.module,
    required this.function_,
    this.limitations = const [],
  });

  int id;

  /// * for every module.
  String module;

  /// * for every function.
  String function_;

  /// Empty: no limitation.
  List<RolesLimitation> limitations;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RolesPolicy &&
          other.id == id &&
          other.module == module &&
          other.function_ == function_ &&
          _deepEquality.equals(other.limitations, limitations);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (module.hashCode) +
      (function_.hashCode) +
      (limitations.hashCode);

  @override
  String toString() =>
      'RolesPolicy[id=$id, module=$module, function_=$function_, limitations=$limitations]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'module'] = this.module;
    json[r'function'] = this.function_;
    json[r'limitations'] = this.limitations;
    return json;
  }

  /// Returns a new [RolesPolicy] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RolesPolicy? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "RolesPolicy[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "RolesPolicy[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RolesPolicy(
        id: mapValueOfType<int>(json, r'id')!,
        module: mapValueOfType<String>(json, r'module')!,
        function_: mapValueOfType<String>(json, r'function')!,
        limitations: RolesLimitation.listFromJson(json[r'limitations']),
      );
    }
    return null;
  }

  static List<RolesPolicy> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <RolesPolicy>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RolesPolicy.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RolesPolicy> mapFromJson(dynamic json) {
    final map = <String, RolesPolicy>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RolesPolicy.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RolesPolicy-objects as value to a dart map
  static Map<String, List<RolesPolicy>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<RolesPolicy>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RolesPolicy.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'module',
    'function',
    'limitations',
  };
}
