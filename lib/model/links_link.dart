//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class LinksLink {
  /// Returns a new [LinksLink] instance.
  LinksLink({
    required this.id,
    required this.url,
    required this.valid,
    required this.lastChecked,
    required this.modified,
  });

  int id;

  String url;

  /// false: the link check (or an editor) found it broken.
  bool valid;

  /// ISO 8601; null: never checked.
  String? lastChecked;

  /// ISO 8601: the last change of the address or its state.
  String? modified;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LinksLink &&
          other.id == id &&
          other.url == url &&
          other.valid == valid &&
          other.lastChecked == lastChecked &&
          other.modified == modified;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (url.hashCode) +
      (valid.hashCode) +
      (lastChecked == null ? 0 : lastChecked!.hashCode) +
      (modified == null ? 0 : modified!.hashCode);

  @override
  String toString() =>
      'LinksLink[id=$id, url=$url, valid=$valid, lastChecked=$lastChecked, modified=$modified]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'url'] = this.url;
    json[r'valid'] = this.valid;
    if (this.lastChecked != null) {
      json[r'lastChecked'] = this.lastChecked;
    } else {
      json[r'lastChecked'] = null;
    }
    if (this.modified != null) {
      json[r'modified'] = this.modified;
    } else {
      json[r'modified'] = null;
    }
    return json;
  }

  /// Returns a new [LinksLink] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static LinksLink? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "LinksLink[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "LinksLink[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return LinksLink(
        id: mapValueOfType<int>(json, r'id')!,
        url: mapValueOfType<String>(json, r'url')!,
        valid: mapValueOfType<bool>(json, r'valid')!,
        lastChecked: mapValueOfType<String>(json, r'lastChecked'),
        modified: mapValueOfType<String>(json, r'modified'),
      );
    }
    return null;
  }

  static List<LinksLink> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <LinksLink>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = LinksLink.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, LinksLink> mapFromJson(dynamic json) {
    final map = <String, LinksLink>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = LinksLink.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of LinksLink-objects as value to a dart map
  static Map<String, List<LinksLink>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<LinksLink>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = LinksLink.listFromJson(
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
    'url',
    'valid',
    'lastChecked',
    'modified',
  };
}
