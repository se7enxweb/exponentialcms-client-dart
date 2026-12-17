//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class RolesDetail {
  /// Returns a new [RolesDetail] instance.
  RolesDetail({
    required this.id,
    required this.name,
    required this.assignmentCount,
    this.policies = const [],
  });

  int id;

  String name;

  int assignmentCount;

  List<RolesPolicy> policies;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RolesDetail &&
          other.id == id &&
          other.name == name &&
          other.assignmentCount == assignmentCount &&
          _deepEquality.equals(other.policies, policies);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (name.hashCode) +
      (assignmentCount.hashCode) +
      (policies.hashCode);

  @override
  String toString() =>
      'RolesDetail[id=$id, name=$name, assignmentCount=$assignmentCount, policies=$policies]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'name'] = this.name;
    json[r'assignmentCount'] = this.assignmentCount;
    json[r'policies'] = this.policies;
    return json;
  }

  /// Returns a new [RolesDetail] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RolesDetail? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "RolesDetail[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "RolesDetail[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RolesDetail(
        id: mapValueOfType<int>(json, r'id')!,
        name: mapValueOfType<String>(json, r'name')!,
        assignmentCount: mapValueOfType<int>(json, r'assignmentCount')!,
        policies: RolesPolicy.listFromJson(json[r'policies']),
      );
    }
    return null;
  }

  static List<RolesDetail> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <RolesDetail>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RolesDetail.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RolesDetail> mapFromJson(dynamic json) {
    final map = <String, RolesDetail>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RolesDetail.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RolesDetail-objects as value to a dart map
  static Map<String, List<RolesDetail>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<RolesDetail>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RolesDetail.listFromJson(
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
    'name',
    'assignmentCount',
    'policies',
  };
}
