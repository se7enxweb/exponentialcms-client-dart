//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ContentReference {
  /// Returns a new [ContentReference] instance.
  ContentReference({
    required this.id,
    required this.remoteId,
    required this.classIdentifier,
    required this.name,
    required this.mainLocationId,
    required this.url,
    required this.href,
  });

  int id;

  String remoteId;

  String classIdentifier;

  String name;

  int? mainLocationId;

  String? url;

  String href;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ContentReference &&
          other.id == id &&
          other.remoteId == remoteId &&
          other.classIdentifier == classIdentifier &&
          other.name == name &&
          other.mainLocationId == mainLocationId &&
          other.url == url &&
          other.href == href;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (remoteId.hashCode) +
      (classIdentifier.hashCode) +
      (name.hashCode) +
      (mainLocationId == null ? 0 : mainLocationId!.hashCode) +
      (url == null ? 0 : url!.hashCode) +
      (href.hashCode);

  @override
  String toString() =>
      'ContentReference[id=$id, remoteId=$remoteId, classIdentifier=$classIdentifier, name=$name, mainLocationId=$mainLocationId, url=$url, href=$href]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'remoteId'] = this.remoteId;
    json[r'classIdentifier'] = this.classIdentifier;
    json[r'name'] = this.name;
    if (this.mainLocationId != null) {
      json[r'mainLocationId'] = this.mainLocationId;
    } else {
      json[r'mainLocationId'] = null;
    }
    if (this.url != null) {
      json[r'url'] = this.url;
    } else {
      json[r'url'] = null;
    }
    json[r'href'] = this.href;
    return json;
  }

  /// Returns a new [ContentReference] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ContentReference? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ContentReference[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ContentReference[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ContentReference(
        id: mapValueOfType<int>(json, r'id')!,
        remoteId: mapValueOfType<String>(json, r'remoteId')!,
        classIdentifier: mapValueOfType<String>(json, r'classIdentifier')!,
        name: mapValueOfType<String>(json, r'name')!,
        mainLocationId: mapValueOfType<int>(json, r'mainLocationId'),
        url: mapValueOfType<String>(json, r'url'),
        href: mapValueOfType<String>(json, r'href')!,
      );
    }
    return null;
  }

  static List<ContentReference> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ContentReference>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ContentReference.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ContentReference> mapFromJson(dynamic json) {
    final map = <String, ContentReference>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ContentReference.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ContentReference-objects as value to a dart map
  static Map<String, List<ContentReference>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ContentReference>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ContentReference.listFromJson(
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
    'remoteId',
    'classIdentifier',
    'name',
    'mainLocationId',
    'url',
    'href',
  };
}
