//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class MediaFocalPoint {
  /// Returns a new [MediaFocalPoint] instance.
  MediaFocalPoint({
    required this.x,
    required this.y,
  });

  /// Minimum value: 0
  /// Maximum value: 1
  num x;

  /// Minimum value: 0
  /// Maximum value: 1
  num y;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MediaFocalPoint && other.x == x && other.y == y;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (x.hashCode) + (y.hashCode);

  @override
  String toString() => 'MediaFocalPoint[x=$x, y=$y]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'x'] = this.x;
    json[r'y'] = this.y;
    return json;
  }

  /// Returns a new [MediaFocalPoint] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static MediaFocalPoint? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "MediaFocalPoint[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "MediaFocalPoint[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return MediaFocalPoint(
        x: num.parse('${json[r'x']}'),
        y: num.parse('${json[r'y']}'),
      );
    }
    return null;
  }

  static List<MediaFocalPoint> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <MediaFocalPoint>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MediaFocalPoint.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, MediaFocalPoint> mapFromJson(dynamic json) {
    final map = <String, MediaFocalPoint>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = MediaFocalPoint.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of MediaFocalPoint-objects as value to a dart map
  static Map<String, List<MediaFocalPoint>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<MediaFocalPoint>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = MediaFocalPoint.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'x',
    'y',
  };
}
