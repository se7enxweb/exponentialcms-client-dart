//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class Tag {
  /// Returns a new [Tag] instance.
  Tag({
    required this.id,
    required this.keyword,
    required this.remoteId,
    required this.parentId,
    required this.mainTagId,
    required this.depth,
    required this.pathString,
    this.languages = const [],
  });

  int id;

  String keyword;

  String? remoteId;

  /// 0 for a top tag.
  int parentId;

  /// The tag this one is a synonym of (0: none).
  int mainTagId;

  int? depth;

  String? pathString;

  List<String> languages;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Tag &&
          other.id == id &&
          other.keyword == keyword &&
          other.remoteId == remoteId &&
          other.parentId == parentId &&
          other.mainTagId == mainTagId &&
          other.depth == depth &&
          other.pathString == pathString &&
          _deepEquality.equals(other.languages, languages);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (keyword.hashCode) +
      (remoteId == null ? 0 : remoteId!.hashCode) +
      (parentId.hashCode) +
      (mainTagId.hashCode) +
      (depth == null ? 0 : depth!.hashCode) +
      (pathString == null ? 0 : pathString!.hashCode) +
      (languages.hashCode);

  @override
  String toString() =>
      'Tag[id=$id, keyword=$keyword, remoteId=$remoteId, parentId=$parentId, mainTagId=$mainTagId, depth=$depth, pathString=$pathString, languages=$languages]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'keyword'] = this.keyword;
    if (this.remoteId != null) {
      json[r'remoteId'] = this.remoteId;
    } else {
      json[r'remoteId'] = null;
    }
    json[r'parentId'] = this.parentId;
    json[r'mainTagId'] = this.mainTagId;
    if (this.depth != null) {
      json[r'depth'] = this.depth;
    } else {
      json[r'depth'] = null;
    }
    if (this.pathString != null) {
      json[r'pathString'] = this.pathString;
    } else {
      json[r'pathString'] = null;
    }
    json[r'languages'] = this.languages;
    return json;
  }

  /// Returns a new [Tag] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Tag? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "Tag[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "Tag[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return Tag(
        id: mapValueOfType<int>(json, r'id')!,
        keyword: mapValueOfType<String>(json, r'keyword')!,
        remoteId: mapValueOfType<String>(json, r'remoteId'),
        parentId: mapValueOfType<int>(json, r'parentId')!,
        mainTagId: mapValueOfType<int>(json, r'mainTagId')!,
        depth: mapValueOfType<int>(json, r'depth'),
        pathString: mapValueOfType<String>(json, r'pathString'),
        languages: json[r'languages'] is Iterable
            ? (json[r'languages'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<Tag> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <Tag>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Tag.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Tag> mapFromJson(dynamic json) {
    final map = <String, Tag>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Tag.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Tag-objects as value to a dart map
  static Map<String, List<Tag>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<Tag>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Tag.listFromJson(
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
    'keyword',
    'remoteId',
    'parentId',
    'mainTagId',
    'depth',
    'pathString',
    'languages',
  };
}
