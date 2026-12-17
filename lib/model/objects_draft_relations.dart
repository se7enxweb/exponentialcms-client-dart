//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ObjectsDraftRelations {
  /// Returns a new [ObjectsDraftRelations] instance.
  ObjectsDraftRelations({
    required this.objectId,
    required this.version,
    this.changed = const [],
    this.skipped = const [],
    this.items = const [],
  });

  int objectId;

  int version;

  /// The ids added or removed.
  List<int> changed;

  /// Ids left as they were: the object itself, a relation the draft has already (add), or one it does not have (remove).
  List<int> skipped;

  /// The draft's relations after the change (out), those the requester may read.
  List<ObjectsRelation> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ObjectsDraftRelations &&
          other.objectId == objectId &&
          other.version == version &&
          _deepEquality.equals(other.changed, changed) &&
          _deepEquality.equals(other.skipped, skipped) &&
          _deepEquality.equals(other.items, items);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (objectId.hashCode) +
      (version.hashCode) +
      (changed.hashCode) +
      (skipped.hashCode) +
      (items.hashCode);

  @override
  String toString() =>
      'ObjectsDraftRelations[objectId=$objectId, version=$version, changed=$changed, skipped=$skipped, items=$items]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'objectId'] = this.objectId;
    json[r'version'] = this.version;
    json[r'changed'] = this.changed;
    json[r'skipped'] = this.skipped;
    json[r'items'] = this.items;
    return json;
  }

  /// Returns a new [ObjectsDraftRelations] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ObjectsDraftRelations? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ObjectsDraftRelations[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ObjectsDraftRelations[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ObjectsDraftRelations(
        objectId: mapValueOfType<int>(json, r'objectId')!,
        version: mapValueOfType<int>(json, r'version')!,
        changed: json[r'changed'] is Iterable
            ? (json[r'changed'] as Iterable).cast<int>().toList(growable: false)
            : const [],
        skipped: json[r'skipped'] is Iterable
            ? (json[r'skipped'] as Iterable).cast<int>().toList(growable: false)
            : const [],
        items: ObjectsRelation.listFromJson(json[r'items']),
      );
    }
    return null;
  }

  static List<ObjectsDraftRelations> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ObjectsDraftRelations>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ObjectsDraftRelations.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ObjectsDraftRelations> mapFromJson(dynamic json) {
    final map = <String, ObjectsDraftRelations>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ObjectsDraftRelations.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ObjectsDraftRelations-objects as value to a dart map
  static Map<String, List<ObjectsDraftRelations>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ObjectsDraftRelations>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ObjectsDraftRelations.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'objectId',
    'version',
    'changed',
    'skipped',
    'items',
  };
}
