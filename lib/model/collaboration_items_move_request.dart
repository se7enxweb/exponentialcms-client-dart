//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CollaborationItemsMoveRequest {
  /// Returns a new [CollaborationItemsMoveRequest] instance.
  CollaborationItemsMoveRequest({
    required this.groupId,
  });

  /// Minimum value: 1
  int groupId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CollaborationItemsMoveRequest && other.groupId == groupId;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (groupId.hashCode);

  @override
  String toString() => 'CollaborationItemsMoveRequest[groupId=$groupId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'groupId'] = this.groupId;
    return json;
  }

  /// Returns a new [CollaborationItemsMoveRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CollaborationItemsMoveRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CollaborationItemsMoveRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CollaborationItemsMoveRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CollaborationItemsMoveRequest(
        groupId: mapValueOfType<int>(json, r'groupId')!,
      );
    }
    return null;
  }

  static List<CollaborationItemsMoveRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CollaborationItemsMoveRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CollaborationItemsMoveRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CollaborationItemsMoveRequest> mapFromJson(dynamic json) {
    final map = <String, CollaborationItemsMoveRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CollaborationItemsMoveRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CollaborationItemsMoveRequest-objects as value to a dart map
  static Map<String, List<CollaborationItemsMoveRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CollaborationItemsMoveRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CollaborationItemsMoveRequest.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'groupId',
  };
}
