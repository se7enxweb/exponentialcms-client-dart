//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialScheduleTakeDown {
  /// Returns a new [EditorialScheduleTakeDown] instance.
  EditorialScheduleTakeDown({
    required this.available,
    required this.field,
    required this.precision,
    required this.why,
    required this.at,
  });

  bool available;

  String? field;

  /// date or datetime.
  String? precision;

  /// Why not: no_wait_event, no_hide_setting.
  String? why;

  /// The date the field carries (ISO 8601).
  String? at;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialScheduleTakeDown &&
          other.available == available &&
          other.field == field &&
          other.precision == precision &&
          other.why == why &&
          other.at == at;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (available.hashCode) +
      (field == null ? 0 : field!.hashCode) +
      (precision == null ? 0 : precision!.hashCode) +
      (why == null ? 0 : why!.hashCode) +
      (at == null ? 0 : at!.hashCode);

  @override
  String toString() =>
      'EditorialScheduleTakeDown[available=$available, field=$field, precision=$precision, why=$why, at=$at]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'available'] = this.available;
    if (this.field != null) {
      json[r'field'] = this.field;
    } else {
      json[r'field'] = null;
    }
    if (this.precision != null) {
      json[r'precision'] = this.precision;
    } else {
      json[r'precision'] = null;
    }
    if (this.why != null) {
      json[r'why'] = this.why;
    } else {
      json[r'why'] = null;
    }
    if (this.at != null) {
      json[r'at'] = this.at;
    } else {
      json[r'at'] = null;
    }
    return json;
  }

  /// Returns a new [EditorialScheduleTakeDown] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialScheduleTakeDown? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialScheduleTakeDown[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialScheduleTakeDown[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialScheduleTakeDown(
        available: mapValueOfType<bool>(json, r'available')!,
        field: mapValueOfType<String>(json, r'field'),
        precision: mapValueOfType<String>(json, r'precision'),
        why: mapValueOfType<String>(json, r'why'),
        at: mapValueOfType<String>(json, r'at'),
      );
    }
    return null;
  }

  static List<EditorialScheduleTakeDown> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialScheduleTakeDown>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialScheduleTakeDown.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialScheduleTakeDown> mapFromJson(dynamic json) {
    final map = <String, EditorialScheduleTakeDown>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialScheduleTakeDown.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialScheduleTakeDown-objects as value to a dart map
  static Map<String, List<EditorialScheduleTakeDown>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialScheduleTakeDown>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialScheduleTakeDown.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'available',
    'field',
    'precision',
    'why',
    'at',
  };
}
