//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class Location {
  /// Returns a new [Location] instance.
  Location({
    required this.id,
    required this.remoteId,
    required this.parentId,
    required this.contentId,
    required this.depth,
    required this.pathString,
    required this.priority,
    required this.hidden,
    required this.invisible,
    required this.urlAlias,
    required this.href,
    required this.childrenHref,
  });

  int id;

  String? remoteId;

  int? parentId;

  int contentId;

  int depth;

  String pathString;

  int priority;

  bool hidden;

  bool invisible;

  String? urlAlias;

  String href;

  String childrenHref;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Location &&
          other.id == id &&
          other.remoteId == remoteId &&
          other.parentId == parentId &&
          other.contentId == contentId &&
          other.depth == depth &&
          other.pathString == pathString &&
          other.priority == priority &&
          other.hidden == hidden &&
          other.invisible == invisible &&
          other.urlAlias == urlAlias &&
          other.href == href &&
          other.childrenHref == childrenHref;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (remoteId == null ? 0 : remoteId!.hashCode) +
      (parentId == null ? 0 : parentId!.hashCode) +
      (contentId.hashCode) +
      (depth.hashCode) +
      (pathString.hashCode) +
      (priority.hashCode) +
      (hidden.hashCode) +
      (invisible.hashCode) +
      (urlAlias == null ? 0 : urlAlias!.hashCode) +
      (href.hashCode) +
      (childrenHref.hashCode);

  @override
  String toString() =>
      'Location[id=$id, remoteId=$remoteId, parentId=$parentId, contentId=$contentId, depth=$depth, pathString=$pathString, priority=$priority, hidden=$hidden, invisible=$invisible, urlAlias=$urlAlias, href=$href, childrenHref=$childrenHref]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    if (this.remoteId != null) {
      json[r'remoteId'] = this.remoteId;
    } else {
      json[r'remoteId'] = null;
    }
    if (this.parentId != null) {
      json[r'parentId'] = this.parentId;
    } else {
      json[r'parentId'] = null;
    }
    json[r'contentId'] = this.contentId;
    json[r'depth'] = this.depth;
    json[r'pathString'] = this.pathString;
    json[r'priority'] = this.priority;
    json[r'hidden'] = this.hidden;
    json[r'invisible'] = this.invisible;
    if (this.urlAlias != null) {
      json[r'urlAlias'] = this.urlAlias;
    } else {
      json[r'urlAlias'] = null;
    }
    json[r'href'] = this.href;
    json[r'childrenHref'] = this.childrenHref;
    return json;
  }

  /// Returns a new [Location] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Location? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "Location[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "Location[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return Location(
        id: mapValueOfType<int>(json, r'id')!,
        remoteId: mapValueOfType<String>(json, r'remoteId'),
        parentId: mapValueOfType<int>(json, r'parentId'),
        contentId: mapValueOfType<int>(json, r'contentId')!,
        depth: mapValueOfType<int>(json, r'depth')!,
        pathString: mapValueOfType<String>(json, r'pathString')!,
        priority: mapValueOfType<int>(json, r'priority')!,
        hidden: mapValueOfType<bool>(json, r'hidden')!,
        invisible: mapValueOfType<bool>(json, r'invisible')!,
        urlAlias: mapValueOfType<String>(json, r'urlAlias'),
        href: mapValueOfType<String>(json, r'href')!,
        childrenHref: mapValueOfType<String>(json, r'childrenHref')!,
      );
    }
    return null;
  }

  static List<Location> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <Location>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Location.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Location> mapFromJson(dynamic json) {
    final map = <String, Location>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Location.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Location-objects as value to a dart map
  static Map<String, List<Location>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<Location>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Location.listFromJson(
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
    'parentId',
    'contentId',
    'depth',
    'pathString',
    'priority',
    'hidden',
    'invisible',
    'urlAlias',
    'href',
    'childrenHref',
  };
}
