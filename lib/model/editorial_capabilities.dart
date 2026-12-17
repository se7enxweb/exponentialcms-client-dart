//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialCapabilities {
  /// Returns a new [EditorialCapabilities] instance.
  EditorialCapabilities({
    required this.mutationsEnabled,
    required this.draftEditing,
    required this.editLocks,
    required this.maxUploadSize,
    this.languages = const [],
  });

  /// graphql.ini MutationsEnabled.
  bool mutationsEnabled;

  /// graphql.ini DraftEditing.
  bool draftEditing;

  /// content.ini [EditLockSettings] Enabled.
  bool editLocks;

  /// Bytes (graphql.ini MaxUploadSize).
  int maxUploadSize;

  /// SiteLanguageList, by priority.
  List<String> languages;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialCapabilities &&
          other.mutationsEnabled == mutationsEnabled &&
          other.draftEditing == draftEditing &&
          other.editLocks == editLocks &&
          other.maxUploadSize == maxUploadSize &&
          _deepEquality.equals(other.languages, languages);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (mutationsEnabled.hashCode) +
      (draftEditing.hashCode) +
      (editLocks.hashCode) +
      (maxUploadSize.hashCode) +
      (languages.hashCode);

  @override
  String toString() =>
      'EditorialCapabilities[mutationsEnabled=$mutationsEnabled, draftEditing=$draftEditing, editLocks=$editLocks, maxUploadSize=$maxUploadSize, languages=$languages]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'mutationsEnabled'] = this.mutationsEnabled;
    json[r'draftEditing'] = this.draftEditing;
    json[r'editLocks'] = this.editLocks;
    json[r'maxUploadSize'] = this.maxUploadSize;
    json[r'languages'] = this.languages;
    return json;
  }

  /// Returns a new [EditorialCapabilities] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialCapabilities? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialCapabilities[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialCapabilities[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialCapabilities(
        mutationsEnabled: mapValueOfType<bool>(json, r'mutationsEnabled')!,
        draftEditing: mapValueOfType<bool>(json, r'draftEditing')!,
        editLocks: mapValueOfType<bool>(json, r'editLocks')!,
        maxUploadSize: mapValueOfType<int>(json, r'maxUploadSize')!,
        languages: json[r'languages'] is Iterable
            ? (json[r'languages'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<EditorialCapabilities> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialCapabilities>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialCapabilities.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialCapabilities> mapFromJson(dynamic json) {
    final map = <String, EditorialCapabilities>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialCapabilities.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialCapabilities-objects as value to a dart map
  static Map<String, List<EditorialCapabilities>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialCapabilities>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialCapabilities.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'mutationsEnabled',
    'draftEditing',
    'editLocks',
    'maxUploadSize',
    'languages',
  };
}
