//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CollaborationGroupsCreateRequest {
  /// Returns a new [CollaborationGroupsCreateRequest] instance.
  CollaborationGroupsCreateRequest({
    required this.title,
    this.parentId = 0,
  });

  String title;

  /// 0: at the top.
  ///
  /// Minimum value: 0
  int parentId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CollaborationGroupsCreateRequest &&
          other.title == title &&
          other.parentId == parentId;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (title.hashCode) + (parentId.hashCode);

  @override
  String toString() =>
      'CollaborationGroupsCreateRequest[title=$title, parentId=$parentId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'title'] = this.title;
    json[r'parentId'] = this.parentId;
    return json;
  }

  /// Returns a new [CollaborationGroupsCreateRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CollaborationGroupsCreateRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CollaborationGroupsCreateRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CollaborationGroupsCreateRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CollaborationGroupsCreateRequest(
        title: mapValueOfType<String>(json, r'title')!,
        parentId: mapValueOfType<int>(json, r'parentId') ?? 0,
      );
    }
    return null;
  }

  static List<CollaborationGroupsCreateRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CollaborationGroupsCreateRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CollaborationGroupsCreateRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CollaborationGroupsCreateRequest> mapFromJson(
      dynamic json) {
    final map = <String, CollaborationGroupsCreateRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CollaborationGroupsCreateRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CollaborationGroupsCreateRequest-objects as value to a dart map
  static Map<String, List<CollaborationGroupsCreateRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CollaborationGroupsCreateRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CollaborationGroupsCreateRequest.listFromJson(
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
