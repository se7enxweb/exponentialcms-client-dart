//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class RichTextCustomTagAttribute {
  /// Returns a new [RichTextCustomTagAttribute] instance.
  RichTextCustomTagAttribute({
    required this.name,
    required this.type,
    required this.value,
  });

  String name;

  String type;

  /// The value (true/false, an ISO date, a number as text); the default for an invalid stored value.
  String? value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RichTextCustomTagAttribute &&
          other.name == name &&
          other.type == type &&
          other.value == value;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (name.hashCode) + (type.hashCode) + (value == null ? 0 : value!.hashCode);

  @override
  String toString() =>
      'RichTextCustomTagAttribute[name=$name, type=$type, value=$value]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'name'] = this.name;
    json[r'type'] = this.type;
    if (this.value != null) {
      json[r'value'] = this.value;
    } else {
      json[r'value'] = null;
    }
    return json;
  }

  /// Returns a new [RichTextCustomTagAttribute] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RichTextCustomTagAttribute? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "RichTextCustomTagAttribute[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "RichTextCustomTagAttribute[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RichTextCustomTagAttribute(
        name: mapValueOfType<String>(json, r'name')!,
        type: mapValueOfType<String>(json, r'type')!,
        value: mapValueOfType<String>(json, r'value'),
      );
    }
    return null;
  }

  static List<RichTextCustomTagAttribute> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <RichTextCustomTagAttribute>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RichTextCustomTagAttribute.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RichTextCustomTagAttribute> mapFromJson(dynamic json) {
    final map = <String, RichTextCustomTagAttribute>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RichTextCustomTagAttribute.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RichTextCustomTagAttribute-objects as value to a dart map
  static Map<String, List<RichTextCustomTagAttribute>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<RichTextCustomTagAttribute>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RichTextCustomTagAttribute.listFromJson(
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
    'type',
    'value',
  };
}
