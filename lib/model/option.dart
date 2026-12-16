//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class Option {
  /// Returns a new [Option] instance.
  Option({
    required this.id,
    required this.value,
    required this.additionalPrice,
  });

  int? id;

  String? value;

  num? additionalPrice;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Option &&
          other.id == id &&
          other.value == value &&
          other.additionalPrice == additionalPrice;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id == null ? 0 : id!.hashCode) +
      (value == null ? 0 : value!.hashCode) +
      (additionalPrice == null ? 0 : additionalPrice!.hashCode);

  @override
  String toString() =>
      'Option[id=$id, value=$value, additionalPrice=$additionalPrice]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.value != null) {
      json[r'value'] = this.value;
    } else {
      json[r'value'] = null;
    }
    if (this.additionalPrice != null) {
      json[r'additionalPrice'] = this.additionalPrice;
    } else {
      json[r'additionalPrice'] = null;
    }
    return json;
  }

  /// Returns a new [Option] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Option? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "Option[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "Option[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return Option(
        id: mapValueOfType<int>(json, r'id'),
        value: mapValueOfType<String>(json, r'value'),
        additionalPrice: json[r'additionalPrice'] == null
            ? null
            : num.parse('${json[r'additionalPrice']}'),
      );
    }
    return null;
  }

  static List<Option> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <Option>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Option.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Option> mapFromJson(dynamic json) {
    final map = <String, Option>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Option.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Option-objects as value to a dart map
  static Map<String, List<Option>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<Option>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Option.listFromJson(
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
    'value',
    'additionalPrice',
  };
}
