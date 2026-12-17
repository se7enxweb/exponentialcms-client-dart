//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialFormPage {
  /// Returns a new [EditorialFormPage] instance.
  EditorialFormPage({
    required this.locked,
    this.blocks = const [],
    this.stylesheetFiles = const [],
    this.scriptFiles = const [],
    this.stylesheets = const [],
    this.scripts = const [],
  });

  /// Another user holds the edit lock (content.ini [EditLockSettings]): the page shows the lock instead of the form, so a client leaves it to the PHP design.
  bool locked;

  List<EditorialFormPageBlocksInner> blocks;

  /// The design stylesheets the blocks require, in order.
  List<String> stylesheetFiles;

  /// The design scripts the blocks require, in order.
  List<String> scriptFiles;

  /// stylesheetFiles packed: the addresses to link.
  List<String> stylesheets;

  /// scriptFiles packed: the addresses to load.
  List<String> scripts;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialFormPage &&
          other.locked == locked &&
          _deepEquality.equals(other.blocks, blocks) &&
          _deepEquality.equals(other.stylesheetFiles, stylesheetFiles) &&
          _deepEquality.equals(other.scriptFiles, scriptFiles) &&
          _deepEquality.equals(other.stylesheets, stylesheets) &&
          _deepEquality.equals(other.scripts, scripts);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (locked.hashCode) +
      (blocks.hashCode) +
      (stylesheetFiles.hashCode) +
      (scriptFiles.hashCode) +
      (stylesheets.hashCode) +
      (scripts.hashCode);

  @override
  String toString() =>
      'EditorialFormPage[locked=$locked, blocks=$blocks, stylesheetFiles=$stylesheetFiles, scriptFiles=$scriptFiles, stylesheets=$stylesheets, scripts=$scripts]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'locked'] = this.locked;
    json[r'blocks'] = this.blocks;
    json[r'stylesheetFiles'] = this.stylesheetFiles;
    json[r'scriptFiles'] = this.scriptFiles;
    json[r'stylesheets'] = this.stylesheets;
    json[r'scripts'] = this.scripts;
    return json;
  }

  /// Returns a new [EditorialFormPage] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialFormPage? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialFormPage[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialFormPage[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialFormPage(
        locked: mapValueOfType<bool>(json, r'locked')!,
        blocks: EditorialFormPageBlocksInner.listFromJson(json[r'blocks']),
        stylesheetFiles: json[r'stylesheetFiles'] is Iterable
            ? (json[r'stylesheetFiles'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        scriptFiles: json[r'scriptFiles'] is Iterable
            ? (json[r'scriptFiles'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        stylesheets: json[r'stylesheets'] is Iterable
            ? (json[r'stylesheets'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        scripts: json[r'scripts'] is Iterable
            ? (json[r'scripts'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<EditorialFormPage> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialFormPage>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialFormPage.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialFormPage> mapFromJson(dynamic json) {
    final map = <String, EditorialFormPage>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialFormPage.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialFormPage-objects as value to a dart map
  static Map<String, List<EditorialFormPage>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialFormPage>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialFormPage.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'locked',
    'blocks',
    'stylesheetFiles',
    'scriptFiles',
    'stylesheets',
    'scripts',
  };
}
