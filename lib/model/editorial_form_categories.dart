//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialFormCategories {
  /// Returns a new [EditorialFormCategories] instance.
  EditorialFormCategories({
    required this.default_,
    this.names = const [],
  });

  String default_;

  List<EditorialFormCategoriesNamesInner> names;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialFormCategories &&
          other.default_ == default_ &&
          _deepEquality.equals(other.names, names);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (default_.hashCode) + (names.hashCode);

  @override
  String toString() =>
      'EditorialFormCategories[default_=$default_, names=$names]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'default'] = this.default_;
    json[r'names'] = this.names;
    return json;
  }

  /// Returns a new [EditorialFormCategories] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialFormCategories? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialFormCategories[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialFormCategories[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialFormCategories(
        default_: mapValueOfType<String>(json, r'default')!,
        names: EditorialFormCategoriesNamesInner.listFromJson(json[r'names']),
      );
    }
    return null;
  }

  static List<EditorialFormCategories> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialFormCategories>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialFormCategories.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialFormCategories> mapFromJson(dynamic json) {
    final map = <String, EditorialFormCategories>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialFormCategories.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialFormCategories-objects as value to a dart map
  static Map<String, List<EditorialFormCategories>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialFormCategories>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialFormCategories.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'default',
    'names',
  };
}
