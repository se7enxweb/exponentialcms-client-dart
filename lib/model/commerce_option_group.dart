//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CommerceOptionGroup {
  /// Returns a new [CommerceOptionGroup] instance.
  CommerceOptionGroup({
    required this.name,
    this.choices = const [],
  });

  String name;

  List<CommerceChoice> choices;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CommerceOptionGroup &&
          other.name == name &&
          _deepEquality.equals(other.choices, choices);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (name.hashCode) + (choices.hashCode);

  @override
  String toString() => 'CommerceOptionGroup[name=$name, choices=$choices]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'name'] = this.name;
    json[r'choices'] = this.choices;
    return json;
  }

  /// Returns a new [CommerceOptionGroup] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CommerceOptionGroup? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CommerceOptionGroup[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CommerceOptionGroup[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CommerceOptionGroup(
        name: mapValueOfType<String>(json, r'name')!,
        choices: CommerceChoice.listFromJson(json[r'choices']),
      );
    }
    return null;
  }

  static List<CommerceOptionGroup> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CommerceOptionGroup>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CommerceOptionGroup.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CommerceOptionGroup> mapFromJson(dynamic json) {
    final map = <String, CommerceOptionGroup>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CommerceOptionGroup.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CommerceOptionGroup-objects as value to a dart map
  static Map<String, List<CommerceOptionGroup>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CommerceOptionGroup>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CommerceOptionGroup.listFromJson(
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
    'choices',
  };
}
