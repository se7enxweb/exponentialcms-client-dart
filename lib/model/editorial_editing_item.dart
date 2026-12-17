//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialEditingItem {
  /// Returns a new [EditorialEditingItem] instance.
  EditorialEditingItem({
    required this.version,
    required this.language,
    required this.creatorId,
    required this.mine,
    required this.modified,
  });

  int version;

  String language;

  int creatorId;

  bool mine;

  /// ISO 8601: the last change of the draft.
  String modified;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialEditingItem &&
          other.version == version &&
          other.language == language &&
          other.creatorId == creatorId &&
          other.mine == mine &&
          other.modified == modified;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (version.hashCode) +
      (language.hashCode) +
      (creatorId.hashCode) +
      (mine.hashCode) +
      (modified.hashCode);

  @override
  String toString() =>
      'EditorialEditingItem[version=$version, language=$language, creatorId=$creatorId, mine=$mine, modified=$modified]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'version'] = this.version;
    json[r'language'] = this.language;
    json[r'creatorId'] = this.creatorId;
    json[r'mine'] = this.mine;
    json[r'modified'] = this.modified;
    return json;
  }

  /// Returns a new [EditorialEditingItem] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialEditingItem? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialEditingItem[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialEditingItem[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialEditingItem(
        version: mapValueOfType<int>(json, r'version')!,
        language: mapValueOfType<String>(json, r'language')!,
        creatorId: mapValueOfType<int>(json, r'creatorId')!,
        mine: mapValueOfType<bool>(json, r'mine')!,
        modified: mapValueOfType<String>(json, r'modified')!,
      );
    }
    return null;
  }

  static List<EditorialEditingItem> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialEditingItem>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialEditingItem.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialEditingItem> mapFromJson(dynamic json) {
    final map = <String, EditorialEditingItem>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialEditingItem.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialEditingItem-objects as value to a dart map
  static Map<String, List<EditorialEditingItem>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialEditingItem>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialEditingItem.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'version',
    'language',
    'creatorId',
    'mine',
    'modified',
  };
}
