//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class RolesAssignment {
  /// Returns a new [RolesAssignment] instance.
  RolesAssignment({
    required this.id,
    required this.contentId,
    required this.name,
    required this.limitation,
    required this.limitationValue,
  });

  int id;

  /// The user or user group; null when it is gone.
  int? contentId;

  String? name;

  /// Subtree or Section; null: the whole site.
  String? limitation;

  String? limitationValue;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RolesAssignment &&
          other.id == id &&
          other.contentId == contentId &&
          other.name == name &&
          other.limitation == limitation &&
          other.limitationValue == limitationValue;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (contentId == null ? 0 : contentId!.hashCode) +
      (name == null ? 0 : name!.hashCode) +
      (limitation == null ? 0 : limitation!.hashCode) +
      (limitationValue == null ? 0 : limitationValue!.hashCode);

  @override
  String toString() =>
      'RolesAssignment[id=$id, contentId=$contentId, name=$name, limitation=$limitation, limitationValue=$limitationValue]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    if (this.contentId != null) {
      json[r'contentId'] = this.contentId;
    } else {
      json[r'contentId'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.limitation != null) {
      json[r'limitation'] = this.limitation;
    } else {
      json[r'limitation'] = null;
    }
    if (this.limitationValue != null) {
      json[r'limitationValue'] = this.limitationValue;
    } else {
      json[r'limitationValue'] = null;
    }
    return json;
  }

  /// Returns a new [RolesAssignment] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RolesAssignment? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "RolesAssignment[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "RolesAssignment[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RolesAssignment(
        id: mapValueOfType<int>(json, r'id')!,
        contentId: mapValueOfType<int>(json, r'contentId'),
        name: mapValueOfType<String>(json, r'name'),
        limitation: mapValueOfType<String>(json, r'limitation'),
        limitationValue: mapValueOfType<String>(json, r'limitationValue'),
      );
    }
    return null;
  }

  static List<RolesAssignment> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <RolesAssignment>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RolesAssignment.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RolesAssignment> mapFromJson(dynamic json) {
    final map = <String, RolesAssignment>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RolesAssignment.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RolesAssignment-objects as value to a dart map
  static Map<String, List<RolesAssignment>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<RolesAssignment>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RolesAssignment.listFromJson(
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
    'contentId',
    'name',
    'limitation',
    'limitationValue',
  };
}
