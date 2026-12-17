//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class MediaAlias {
  /// Returns a new [MediaAlias] instance.
  MediaAlias({
    required this.name,
    required this.maxWidth,
    required this.maxHeight,
    this.filters = const [],
  });

  String name;

  /// From the geometry filter; null when the alias has none.
  int? maxWidth;

  int? maxHeight;

  List<String> filters;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MediaAlias &&
          other.name == name &&
          other.maxWidth == maxWidth &&
          other.maxHeight == maxHeight &&
          _deepEquality.equals(other.filters, filters);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (name.hashCode) +
      (maxWidth == null ? 0 : maxWidth!.hashCode) +
      (maxHeight == null ? 0 : maxHeight!.hashCode) +
      (filters.hashCode);

  @override
  String toString() =>
      'MediaAlias[name=$name, maxWidth=$maxWidth, maxHeight=$maxHeight, filters=$filters]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'name'] = this.name;
    if (this.maxWidth != null) {
      json[r'maxWidth'] = this.maxWidth;
    } else {
      json[r'maxWidth'] = null;
    }
    if (this.maxHeight != null) {
      json[r'maxHeight'] = this.maxHeight;
    } else {
      json[r'maxHeight'] = null;
    }
    json[r'filters'] = this.filters;
    return json;
  }

  /// Returns a new [MediaAlias] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static MediaAlias? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "MediaAlias[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "MediaAlias[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return MediaAlias(
        name: mapValueOfType<String>(json, r'name')!,
        maxWidth: mapValueOfType<int>(json, r'maxWidth'),
        maxHeight: mapValueOfType<int>(json, r'maxHeight'),
        filters: json[r'filters'] is Iterable
            ? (json[r'filters'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<MediaAlias> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <MediaAlias>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MediaAlias.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, MediaAlias> mapFromJson(dynamic json) {
    final map = <String, MediaAlias>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = MediaAlias.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of MediaAlias-objects as value to a dart map
  static Map<String, List<MediaAlias>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<MediaAlias>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = MediaAlias.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'name',
    'maxWidth',
    'maxHeight',
    'filters',
  };
}
