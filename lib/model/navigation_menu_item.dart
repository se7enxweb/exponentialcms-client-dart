//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class NavigationMenuItem {
  /// Returns a new [NavigationMenuItem] instance.
  NavigationMenuItem({
    required this.nodeId,
    required this.name,
    required this.url,
    required this.classIdentifier,
    required this.hasChildren,
    this.children = const [],
  });

  int nodeId;

  String name;

  /// The address of the node in this siteaccess, from the root (\"/\" for the root).
  String url;

  String classIdentifier;

  /// It has menu children, also below the depth asked for.
  bool hasChildren;

  List<NavigationMenuItem> children;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NavigationMenuItem &&
          other.nodeId == nodeId &&
          other.name == name &&
          other.url == url &&
          other.classIdentifier == classIdentifier &&
          other.hasChildren == hasChildren &&
          _deepEquality.equals(other.children, children);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (nodeId.hashCode) +
      (name.hashCode) +
      (url.hashCode) +
      (classIdentifier.hashCode) +
      (hasChildren.hashCode) +
      (children.hashCode);

  @override
  String toString() =>
      'NavigationMenuItem[nodeId=$nodeId, name=$name, url=$url, classIdentifier=$classIdentifier, hasChildren=$hasChildren, children=$children]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'nodeId'] = this.nodeId;
    json[r'name'] = this.name;
    json[r'url'] = this.url;
    json[r'classIdentifier'] = this.classIdentifier;
    json[r'hasChildren'] = this.hasChildren;
    json[r'children'] = this.children;
    return json;
  }

  /// Returns a new [NavigationMenuItem] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static NavigationMenuItem? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "NavigationMenuItem[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "NavigationMenuItem[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return NavigationMenuItem(
        nodeId: mapValueOfType<int>(json, r'nodeId')!,
        name: mapValueOfType<String>(json, r'name')!,
        url: mapValueOfType<String>(json, r'url')!,
        classIdentifier: mapValueOfType<String>(json, r'classIdentifier')!,
        hasChildren: mapValueOfType<bool>(json, r'hasChildren')!,
        children: NavigationMenuItem.listFromJson(json[r'children']),
      );
    }
    return null;
  }

  static List<NavigationMenuItem> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <NavigationMenuItem>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = NavigationMenuItem.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, NavigationMenuItem> mapFromJson(dynamic json) {
    final map = <String, NavigationMenuItem>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = NavigationMenuItem.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of NavigationMenuItem-objects as value to a dart map
  static Map<String, List<NavigationMenuItem>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<NavigationMenuItem>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = NavigationMenuItem.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'nodeId',
    'name',
    'url',
    'classIdentifier',
    'hasChildren',
    'children',
  };
}
