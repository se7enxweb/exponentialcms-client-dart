//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ContentclassesSummary {
  /// Returns a new [ContentclassesSummary] instance.
  ContentclassesSummary({
    required this.id,
    required this.identifier,
    required this.remoteId,
    required this.name,
    this.groups = const [],
    required this.container,
    required this.alwaysAvailable,
    required this.attributeCount,
    required this.objectCount,
    required this.inApi,
    required this.modified,
  });

  int id;

  String identifier;

  String? remoteId;

  String name;

  List<ContentclassesGroupRef> groups;

  bool container;

  bool alwaysAvailable;

  int attributeCount;

  /// Published objects of the class.
  int objectCount;

  /// The content API (/api/content/v1/classes, GraphQL) serves the class.
  bool inApi;

  DateTime modified;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ContentclassesSummary &&
          other.id == id &&
          other.identifier == identifier &&
          other.remoteId == remoteId &&
          other.name == name &&
          _deepEquality.equals(other.groups, groups) &&
          other.container == container &&
          other.alwaysAvailable == alwaysAvailable &&
          other.attributeCount == attributeCount &&
          other.objectCount == objectCount &&
          other.inApi == inApi &&
          other.modified == modified;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (identifier.hashCode) +
      (remoteId == null ? 0 : remoteId!.hashCode) +
      (name.hashCode) +
      (groups.hashCode) +
      (container.hashCode) +
      (alwaysAvailable.hashCode) +
      (attributeCount.hashCode) +
      (objectCount.hashCode) +
      (inApi.hashCode) +
      (modified.hashCode);

  @override
  String toString() =>
      'ContentclassesSummary[id=$id, identifier=$identifier, remoteId=$remoteId, name=$name, groups=$groups, container=$container, alwaysAvailable=$alwaysAvailable, attributeCount=$attributeCount, objectCount=$objectCount, inApi=$inApi, modified=$modified]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'identifier'] = this.identifier;
    if (this.remoteId != null) {
      json[r'remoteId'] = this.remoteId;
    } else {
      json[r'remoteId'] = null;
    }
    json[r'name'] = this.name;
    json[r'groups'] = this.groups;
    json[r'container'] = this.container;
    json[r'alwaysAvailable'] = this.alwaysAvailable;
    json[r'attributeCount'] = this.attributeCount;
    json[r'objectCount'] = this.objectCount;
    json[r'inApi'] = this.inApi;
    json[r'modified'] = this.modified.toUtc().toIso8601String();
    return json;
  }

  /// Returns a new [ContentclassesSummary] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ContentclassesSummary? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ContentclassesSummary[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ContentclassesSummary[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ContentclassesSummary(
        id: mapValueOfType<int>(json, r'id')!,
        identifier: mapValueOfType<String>(json, r'identifier')!,
        remoteId: mapValueOfType<String>(json, r'remoteId'),
        name: mapValueOfType<String>(json, r'name')!,
        groups: ContentclassesGroupRef.listFromJson(json[r'groups']),
        container: mapValueOfType<bool>(json, r'container')!,
        alwaysAvailable: mapValueOfType<bool>(json, r'alwaysAvailable')!,
        attributeCount: mapValueOfType<int>(json, r'attributeCount')!,
        objectCount: mapValueOfType<int>(json, r'objectCount')!,
        inApi: mapValueOfType<bool>(json, r'inApi')!,
        modified: mapDateTime(json, r'modified', r'')!,
      );
    }
    return null;
  }

  static List<ContentclassesSummary> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ContentclassesSummary>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ContentclassesSummary.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ContentclassesSummary> mapFromJson(dynamic json) {
    final map = <String, ContentclassesSummary>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ContentclassesSummary.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ContentclassesSummary-objects as value to a dart map
  static Map<String, List<ContentclassesSummary>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ContentclassesSummary>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ContentclassesSummary.listFromJson(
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
    'identifier',
    'remoteId',
    'name',
    'groups',
    'container',
    'alwaysAvailable',
    'attributeCount',
    'objectCount',
    'inApi',
    'modified',
  };
}
