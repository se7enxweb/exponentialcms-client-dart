//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class BookmarksFolder {
  /// Returns a new [BookmarksFolder] instance.
  BookmarksFolder({
    required this.id,
    required this.name,
    required this.parentId,
  });

  int id;

  String name;

  int parentId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BookmarksFolder &&
          other.id == id &&
          other.name == name &&
          other.parentId == parentId;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) + (name.hashCode) + (parentId.hashCode);

  @override
  String toString() =>
      'BookmarksFolder[id=$id, name=$name, parentId=$parentId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'name'] = this.name;
    json[r'parentId'] = this.parentId;
    return json;
  }

  /// Returns a new [BookmarksFolder] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static BookmarksFolder? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "BookmarksFolder[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "BookmarksFolder[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return BookmarksFolder(
        id: mapValueOfType<int>(json, r'id')!,
        name: mapValueOfType<String>(json, r'name')!,
        parentId: mapValueOfType<int>(json, r'parentId')!,
      );
    }
    return null;
  }

  static List<BookmarksFolder> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <BookmarksFolder>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = BookmarksFolder.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, BookmarksFolder> mapFromJson(dynamic json) {
    final map = <String, BookmarksFolder>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = BookmarksFolder.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of BookmarksFolder-objects as value to a dart map
  static Map<String, List<BookmarksFolder>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<BookmarksFolder>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = BookmarksFolder.listFromJson(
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
    'parentId',
  };
}
