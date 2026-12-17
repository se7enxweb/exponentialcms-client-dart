//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ViewNode {
  /// Returns a new [ViewNode] instance.
  ViewNode({
    required this.id,
    required this.contentId,
    required this.remoteId,
    required this.name,
    required this.classIdentifier,
    required this.parentNodeId,
    required this.depth,
    required this.urlAlias,
    required this.languageCode,
    required this.mainNodeId,
    required this.modified,
  });

  int id;

  int contentId;

  String remoteId;

  String name;

  String classIdentifier;

  int parentNodeId;

  int depth;

  /// The address of the location inside the siteaccess (leading slash).
  String urlAlias;

  String languageCode;

  int mainNodeId;

  /// ISO 8601.
  String modified;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ViewNode &&
          other.id == id &&
          other.contentId == contentId &&
          other.remoteId == remoteId &&
          other.name == name &&
          other.classIdentifier == classIdentifier &&
          other.parentNodeId == parentNodeId &&
          other.depth == depth &&
          other.urlAlias == urlAlias &&
          other.languageCode == languageCode &&
          other.mainNodeId == mainNodeId &&
          other.modified == modified;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (contentId.hashCode) +
      (remoteId.hashCode) +
      (name.hashCode) +
      (classIdentifier.hashCode) +
      (parentNodeId.hashCode) +
      (depth.hashCode) +
      (urlAlias.hashCode) +
      (languageCode.hashCode) +
      (mainNodeId.hashCode) +
      (modified.hashCode);

  @override
  String toString() =>
      'ViewNode[id=$id, contentId=$contentId, remoteId=$remoteId, name=$name, classIdentifier=$classIdentifier, parentNodeId=$parentNodeId, depth=$depth, urlAlias=$urlAlias, languageCode=$languageCode, mainNodeId=$mainNodeId, modified=$modified]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'contentId'] = this.contentId;
    json[r'remoteId'] = this.remoteId;
    json[r'name'] = this.name;
    json[r'classIdentifier'] = this.classIdentifier;
    json[r'parentNodeId'] = this.parentNodeId;
    json[r'depth'] = this.depth;
    json[r'urlAlias'] = this.urlAlias;
    json[r'languageCode'] = this.languageCode;
    json[r'mainNodeId'] = this.mainNodeId;
    json[r'modified'] = this.modified;
    return json;
  }

  /// Returns a new [ViewNode] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ViewNode? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ViewNode[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ViewNode[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ViewNode(
        id: mapValueOfType<int>(json, r'id')!,
        contentId: mapValueOfType<int>(json, r'contentId')!,
        remoteId: mapValueOfType<String>(json, r'remoteId')!,
        name: mapValueOfType<String>(json, r'name')!,
        classIdentifier: mapValueOfType<String>(json, r'classIdentifier')!,
        parentNodeId: mapValueOfType<int>(json, r'parentNodeId')!,
        depth: mapValueOfType<int>(json, r'depth')!,
        urlAlias: mapValueOfType<String>(json, r'urlAlias')!,
        languageCode: mapValueOfType<String>(json, r'languageCode')!,
        mainNodeId: mapValueOfType<int>(json, r'mainNodeId')!,
        modified: mapValueOfType<String>(json, r'modified')!,
      );
    }
    return null;
  }

  static List<ViewNode> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ViewNode>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ViewNode.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ViewNode> mapFromJson(dynamic json) {
    final map = <String, ViewNode>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ViewNode.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ViewNode-objects as value to a dart map
  static Map<String, List<ViewNode>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ViewNode>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ViewNode.listFromJson(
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
    'contentId',
    'remoteId',
    'name',
    'classIdentifier',
    'parentNodeId',
    'depth',
    'urlAlias',
    'languageCode',
    'mainNodeId',
    'modified',
  };
}
