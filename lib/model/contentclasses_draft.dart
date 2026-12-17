//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ContentclassesDraft {
  /// Returns a new [ContentclassesDraft] instance.
  ContentclassesDraft({
    required this.modifierId,
    required this.modified,
  });

  int? modifierId;

  DateTime modified;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ContentclassesDraft &&
          other.modifierId == modifierId &&
          other.modified == modified;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (modifierId == null ? 0 : modifierId!.hashCode) + (modified.hashCode);

  @override
  String toString() =>
      'ContentclassesDraft[modifierId=$modifierId, modified=$modified]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.modifierId != null) {
      json[r'modifierId'] = this.modifierId;
    } else {
      json[r'modifierId'] = null;
    }
    json[r'modified'] = this.modified.toUtc().toIso8601String();
    return json;
  }

  /// Returns a new [ContentclassesDraft] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ContentclassesDraft? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ContentclassesDraft[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ContentclassesDraft[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ContentclassesDraft(
        modifierId: mapValueOfType<int>(json, r'modifierId'),
        modified: mapDateTime(json, r'modified', r'')!,
      );
    }
    return null;
  }

  static List<ContentclassesDraft> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ContentclassesDraft>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ContentclassesDraft.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ContentclassesDraft> mapFromJson(dynamic json) {
    final map = <String, ContentclassesDraft>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ContentclassesDraft.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ContentclassesDraft-objects as value to a dart map
  static Map<String, List<ContentclassesDraft>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ContentclassesDraft>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ContentclassesDraft.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'modifierId',
    'modified',
  };
}
