//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class AccessCapabilities {
  /// Returns a new [AccessCapabilities] instance.
  AccessCapabilities({
    required this.signedIn,
    this.nodes = const [],
  });

  /// The request runs as a signed-in user (false: the anonymous user).
  bool signedIn;

  /// One per distinct node id asked for, in the order of nodeIds.
  List<AccessNode> nodes;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccessCapabilities &&
          other.signedIn == signedIn &&
          _deepEquality.equals(other.nodes, nodes);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (signedIn.hashCode) + (nodes.hashCode);

  @override
  String toString() => 'AccessCapabilities[signedIn=$signedIn, nodes=$nodes]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'signedIn'] = this.signedIn;
    json[r'nodes'] = this.nodes;
    return json;
  }

  /// Returns a new [AccessCapabilities] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AccessCapabilities? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "AccessCapabilities[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "AccessCapabilities[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AccessCapabilities(
        signedIn: mapValueOfType<bool>(json, r'signedIn')!,
        nodes: AccessNode.listFromJson(json[r'nodes']),
      );
    }
    return null;
  }

  static List<AccessCapabilities> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AccessCapabilities>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AccessCapabilities.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AccessCapabilities> mapFromJson(dynamic json) {
    final map = <String, AccessCapabilities>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AccessCapabilities.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AccessCapabilities-objects as value to a dart map
  static Map<String, List<AccessCapabilities>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<AccessCapabilities>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AccessCapabilities.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'signedIn',
    'nodes',
  };
}
