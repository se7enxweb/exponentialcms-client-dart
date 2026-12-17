//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class LinksUsage {
  /// Returns a new [LinksUsage] instance.
  LinksUsage({
    required this.contentId,
    required this.version,
    required this.name,
    required this.nodeId,
    required this.urlAlias,
  });

  int contentId;

  int version;

  String name;

  int? nodeId;

  String? urlAlias;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LinksUsage &&
          other.contentId == contentId &&
          other.version == version &&
          other.name == name &&
          other.nodeId == nodeId &&
          other.urlAlias == urlAlias;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (contentId.hashCode) +
      (version.hashCode) +
      (name.hashCode) +
      (nodeId == null ? 0 : nodeId!.hashCode) +
      (urlAlias == null ? 0 : urlAlias!.hashCode);

  @override
  String toString() =>
      'LinksUsage[contentId=$contentId, version=$version, name=$name, nodeId=$nodeId, urlAlias=$urlAlias]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'contentId'] = this.contentId;
    json[r'version'] = this.version;
    json[r'name'] = this.name;
    if (this.nodeId != null) {
      json[r'nodeId'] = this.nodeId;
    } else {
      json[r'nodeId'] = null;
    }
    if (this.urlAlias != null) {
      json[r'urlAlias'] = this.urlAlias;
    } else {
      json[r'urlAlias'] = null;
    }
    return json;
  }

  /// Returns a new [LinksUsage] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static LinksUsage? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "LinksUsage[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "LinksUsage[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return LinksUsage(
        contentId: mapValueOfType<int>(json, r'contentId')!,
        version: mapValueOfType<int>(json, r'version')!,
        name: mapValueOfType<String>(json, r'name')!,
        nodeId: mapValueOfType<int>(json, r'nodeId'),
        urlAlias: mapValueOfType<String>(json, r'urlAlias'),
      );
    }
    return null;
  }

  static List<LinksUsage> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <LinksUsage>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = LinksUsage.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, LinksUsage> mapFromJson(dynamic json) {
    final map = <String, LinksUsage>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = LinksUsage.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of LinksUsage-objects as value to a dart map
  static Map<String, List<LinksUsage>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<LinksUsage>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = LinksUsage.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'contentId',
    'version',
    'name',
    'nodeId',
    'urlAlias',
  };
}
