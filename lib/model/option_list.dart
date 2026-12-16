//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class OptionList {
  /// Returns a new [OptionList] instance.
  OptionList({
    required this.name,
    this.options = const [],
  });

  String? name;

  List<Option> options;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OptionList &&
          other.name == name &&
          _deepEquality.equals(other.options, options);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (name == null ? 0 : name!.hashCode) + (options.hashCode);

  @override
  String toString() => 'OptionList[name=$name, options=$options]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    json[r'options'] = this.options;
    return json;
  }

  /// Returns a new [OptionList] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static OptionList? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "OptionList[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "OptionList[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return OptionList(
        name: mapValueOfType<String>(json, r'name'),
        options: Option.listFromJson(json[r'options']),
      );
    }
    return null;
  }

  static List<OptionList> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <OptionList>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = OptionList.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, OptionList> mapFromJson(dynamic json) {
    final map = <String, OptionList>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = OptionList.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of OptionList-objects as value to a dart map
  static Map<String, List<OptionList>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<OptionList>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = OptionList.listFromJson(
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
    'options',
  };
}
