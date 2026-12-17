//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ContentclassesGroup {
  /// Returns a new [ContentclassesGroup] instance.
  ContentclassesGroup({
    required this.id,
    required this.name,
    required this.classCount,
    required this.created,
    required this.modified,
  });

  int id;

  String name;

  int classCount;

  DateTime created;

  DateTime modified;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ContentclassesGroup &&
          other.id == id &&
          other.name == name &&
          other.classCount == classCount &&
          other.created == created &&
          other.modified == modified;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (name.hashCode) +
      (classCount.hashCode) +
      (created.hashCode) +
      (modified.hashCode);

  @override
  String toString() =>
      'ContentclassesGroup[id=$id, name=$name, classCount=$classCount, created=$created, modified=$modified]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'name'] = this.name;
    json[r'classCount'] = this.classCount;
    json[r'created'] = this.created.toUtc().toIso8601String();
    json[r'modified'] = this.modified.toUtc().toIso8601String();
    return json;
  }

  /// Returns a new [ContentclassesGroup] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ContentclassesGroup? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ContentclassesGroup[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ContentclassesGroup[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ContentclassesGroup(
        id: mapValueOfType<int>(json, r'id')!,
        name: mapValueOfType<String>(json, r'name')!,
        classCount: mapValueOfType<int>(json, r'classCount')!,
        created: mapDateTime(json, r'created', r'')!,
        modified: mapDateTime(json, r'modified', r'')!,
      );
    }
    return null;
  }

  static List<ContentclassesGroup> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ContentclassesGroup>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ContentclassesGroup.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ContentclassesGroup> mapFromJson(dynamic json) {
    final map = <String, ContentclassesGroup>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ContentclassesGroup.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ContentclassesGroup-objects as value to a dart map
  static Map<String, List<ContentclassesGroup>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ContentclassesGroup>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ContentclassesGroup.listFromJson(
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
    'classCount',
    'created',
    'modified',
  };
}
