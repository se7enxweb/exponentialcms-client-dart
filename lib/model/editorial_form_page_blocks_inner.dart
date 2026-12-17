//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialFormPageBlocksInner {
  /// Returns a new [EditorialFormPageBlocksInner] instance.
  EditorialFormPageBlocksInner({
    required this.template,
    required this.html,
  });

  String template;

  /// The template's output for this draft, as the form includes it.
  String html;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialFormPageBlocksInner &&
          other.template == template &&
          other.html == html;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (template.hashCode) + (html.hashCode);

  @override
  String toString() =>
      'EditorialFormPageBlocksInner[template=$template, html=$html]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'template'] = this.template;
    json[r'html'] = this.html;
    return json;
  }

  /// Returns a new [EditorialFormPageBlocksInner] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialFormPageBlocksInner? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialFormPageBlocksInner[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialFormPageBlocksInner[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialFormPageBlocksInner(
        template: mapValueOfType<String>(json, r'template')!,
        html: mapValueOfType<String>(json, r'html')!,
      );
    }
    return null;
  }

  static List<EditorialFormPageBlocksInner> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialFormPageBlocksInner>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialFormPageBlocksInner.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialFormPageBlocksInner> mapFromJson(dynamic json) {
    final map = <String, EditorialFormPageBlocksInner>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialFormPageBlocksInner.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialFormPageBlocksInner-objects as value to a dart map
  static Map<String, List<EditorialFormPageBlocksInner>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialFormPageBlocksInner>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialFormPageBlocksInner.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'template',
    'html',
  };
}
