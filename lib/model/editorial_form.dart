//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialForm {
  /// Returns a new [EditorialForm] instance.
  EditorialForm({
    required this.objectId,
    required this.version,
    required this.language,
    required this.languageName,
    required this.initialLanguage,
    required this.objectName,
    required this.classIdentifier,
    required this.className,
    required this.classDescription,
    required this.categories,
    this.additionalTemplates = const [],
    required this.formToken,
    required this.redirectAfter,
    this.fields = const [],
    required this.page,
  });

  int objectId;

  int version;

  String language;

  /// The language's international name, as the form's language line shows it.
  String languageName;

  String initialLanguage;

  String objectName;

  String classIdentifier;

  String className;

  String classDescription;

  EditorialFormCategories categories;

  /// content.ini [EditSettings] AdditionalTemplates: the templates the form includes before its fields.
  List<String> additionalTemplates;

  /// The session's form token (ezxform_token), null without the form token extension.
  String? formToken;

  /// The session's LastAccessesURI: where the kernel goes after publish or discard.
  String redirectAfter;

  List<EditorialFormField> fields;

  EditorialFormPage page;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialForm &&
          other.objectId == objectId &&
          other.version == version &&
          other.language == language &&
          other.languageName == languageName &&
          other.initialLanguage == initialLanguage &&
          other.objectName == objectName &&
          other.classIdentifier == classIdentifier &&
          other.className == className &&
          other.classDescription == classDescription &&
          other.categories == categories &&
          _deepEquality.equals(
              other.additionalTemplates, additionalTemplates) &&
          other.formToken == formToken &&
          other.redirectAfter == redirectAfter &&
          _deepEquality.equals(other.fields, fields) &&
          other.page == page;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (objectId.hashCode) +
      (version.hashCode) +
      (language.hashCode) +
      (languageName.hashCode) +
      (initialLanguage.hashCode) +
      (objectName.hashCode) +
      (classIdentifier.hashCode) +
      (className.hashCode) +
      (classDescription.hashCode) +
      (categories.hashCode) +
      (additionalTemplates.hashCode) +
      (formToken == null ? 0 : formToken!.hashCode) +
      (redirectAfter.hashCode) +
      (fields.hashCode) +
      (page.hashCode);

  @override
  String toString() =>
      'EditorialForm[objectId=$objectId, version=$version, language=$language, languageName=$languageName, initialLanguage=$initialLanguage, objectName=$objectName, classIdentifier=$classIdentifier, className=$className, classDescription=$classDescription, categories=$categories, additionalTemplates=$additionalTemplates, formToken=$formToken, redirectAfter=$redirectAfter, fields=$fields, page=$page]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'objectId'] = this.objectId;
    json[r'version'] = this.version;
    json[r'language'] = this.language;
    json[r'languageName'] = this.languageName;
    json[r'initialLanguage'] = this.initialLanguage;
    json[r'objectName'] = this.objectName;
    json[r'classIdentifier'] = this.classIdentifier;
    json[r'className'] = this.className;
    json[r'classDescription'] = this.classDescription;
    json[r'categories'] = this.categories;
    json[r'additionalTemplates'] = this.additionalTemplates;
    if (this.formToken != null) {
      json[r'formToken'] = this.formToken;
    } else {
      json[r'formToken'] = null;
    }
    json[r'redirectAfter'] = this.redirectAfter;
    json[r'fields'] = this.fields;
    json[r'page'] = this.page;
    return json;
  }

  /// Returns a new [EditorialForm] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialForm? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialForm[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialForm[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialForm(
        objectId: mapValueOfType<int>(json, r'objectId')!,
        version: mapValueOfType<int>(json, r'version')!,
        language: mapValueOfType<String>(json, r'language')!,
        languageName: mapValueOfType<String>(json, r'languageName')!,
        initialLanguage: mapValueOfType<String>(json, r'initialLanguage')!,
        objectName: mapValueOfType<String>(json, r'objectName')!,
        classIdentifier: mapValueOfType<String>(json, r'classIdentifier')!,
        className: mapValueOfType<String>(json, r'className')!,
        classDescription: mapValueOfType<String>(json, r'classDescription')!,
        categories: EditorialFormCategories.fromJson(json[r'categories'])!,
        additionalTemplates: json[r'additionalTemplates'] is Iterable
            ? (json[r'additionalTemplates'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        formToken: mapValueOfType<String>(json, r'formToken'),
        redirectAfter: mapValueOfType<String>(json, r'redirectAfter')!,
        fields: EditorialFormField.listFromJson(json[r'fields']),
        page: EditorialFormPage.fromJson(json[r'page'])!,
      );
    }
    return null;
  }

  static List<EditorialForm> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialForm>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialForm.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialForm> mapFromJson(dynamic json) {
    final map = <String, EditorialForm>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialForm.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialForm-objects as value to a dart map
  static Map<String, List<EditorialForm>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialForm>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialForm.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'objectId',
    'version',
    'language',
    'languageName',
    'initialLanguage',
    'objectName',
    'classIdentifier',
    'className',
    'classDescription',
    'categories',
    'additionalTemplates',
    'formToken',
    'redirectAfter',
    'fields',
    'page',
  };
}
