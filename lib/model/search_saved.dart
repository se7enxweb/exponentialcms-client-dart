//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class SearchSaved {
  /// Returns a new [SearchSaved] instance.
  SearchSaved({
    required this.id,
    required this.name,
    required this.q,
    required this.sectionId,
    required this.subtreeId,
    required this.folderId,
  });

  int id;

  String name;

  String q;

  int? sectionId;

  int? subtreeId;

  /// The bookmark folder (0: the top level).
  int folderId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SearchSaved &&
          other.id == id &&
          other.name == name &&
          other.q == q &&
          other.sectionId == sectionId &&
          other.subtreeId == subtreeId &&
          other.folderId == folderId;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (name.hashCode) +
      (q.hashCode) +
      (sectionId == null ? 0 : sectionId!.hashCode) +
      (subtreeId == null ? 0 : subtreeId!.hashCode) +
      (folderId.hashCode);

  @override
  String toString() =>
      'SearchSaved[id=$id, name=$name, q=$q, sectionId=$sectionId, subtreeId=$subtreeId, folderId=$folderId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'name'] = this.name;
    json[r'q'] = this.q;
    if (this.sectionId != null) {
      json[r'sectionId'] = this.sectionId;
    } else {
      json[r'sectionId'] = null;
    }
    if (this.subtreeId != null) {
      json[r'subtreeId'] = this.subtreeId;
    } else {
      json[r'subtreeId'] = null;
    }
    json[r'folderId'] = this.folderId;
    return json;
  }

  /// Returns a new [SearchSaved] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SearchSaved? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "SearchSaved[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "SearchSaved[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SearchSaved(
        id: mapValueOfType<int>(json, r'id')!,
        name: mapValueOfType<String>(json, r'name')!,
        q: mapValueOfType<String>(json, r'q')!,
        sectionId: mapValueOfType<int>(json, r'sectionId'),
        subtreeId: mapValueOfType<int>(json, r'subtreeId'),
        folderId: mapValueOfType<int>(json, r'folderId')!,
      );
    }
    return null;
  }

  static List<SearchSaved> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <SearchSaved>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SearchSaved.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SearchSaved> mapFromJson(dynamic json) {
    final map = <String, SearchSaved>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SearchSaved.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SearchSaved-objects as value to a dart map
  static Map<String, List<SearchSaved>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<SearchSaved>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SearchSaved.listFromJson(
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
    'q',
    'sectionId',
    'subtreeId',
    'folderId',
  };
}
