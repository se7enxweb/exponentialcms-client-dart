//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class LinksSetValidRequest {
  /// Returns a new [LinksSetValidRequest] instance.
  LinksSetValidRequest({
    required this.valid,
  });

  bool valid;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LinksSetValidRequest && other.valid == valid;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (valid.hashCode);

  @override
  String toString() => 'LinksSetValidRequest[valid=$valid]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'valid'] = this.valid;
    return json;
  }

  /// Returns a new [LinksSetValidRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static LinksSetValidRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "LinksSetValidRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "LinksSetValidRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return LinksSetValidRequest(
        valid: mapValueOfType<bool>(json, r'valid')!,
      );
    }
    return null;
  }

  static List<LinksSetValidRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <LinksSetValidRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = LinksSetValidRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, LinksSetValidRequest> mapFromJson(dynamic json) {
    final map = <String, LinksSetValidRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = LinksSetValidRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of LinksSetValidRequest-objects as value to a dart map
  static Map<String, List<LinksSetValidRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<LinksSetValidRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = LinksSetValidRequest.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'valid',
  };
}
