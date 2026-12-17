//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CollaborationGroupsRenameRequest {
  /// Returns a new [CollaborationGroupsRenameRequest] instance.
  CollaborationGroupsRenameRequest({
    required this.title,
  });

  String title;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CollaborationGroupsRenameRequest && other.title == title;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (title.hashCode);

  @override
  String toString() => 'CollaborationGroupsRenameRequest[title=$title]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'title'] = this.title;
    return json;
  }

  /// Returns a new [CollaborationGroupsRenameRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CollaborationGroupsRenameRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CollaborationGroupsRenameRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CollaborationGroupsRenameRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CollaborationGroupsRenameRequest(
        title: mapValueOfType<String>(json, r'title')!,
      );
    }
    return null;
  }

  static List<CollaborationGroupsRenameRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CollaborationGroupsRenameRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CollaborationGroupsRenameRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CollaborationGroupsRenameRequest> mapFromJson(
      dynamic json) {
    final map = <String, CollaborationGroupsRenameRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CollaborationGroupsRenameRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CollaborationGroupsRenameRequest-objects as value to a dart map
  static Map<String, List<CollaborationGroupsRenameRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CollaborationGroupsRenameRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CollaborationGroupsRenameRequest.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'title',
  };
}
