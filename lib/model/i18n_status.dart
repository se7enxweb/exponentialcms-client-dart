//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class I18nStatus {
  /// Returns a new [I18nStatus] instance.
  I18nStatus({
    required this.contentId,
    required this.mainLanguage,
    required this.alwaysAvailable,
    this.translations = const [],
    this.missing = const [],
  });

  int contentId;

  String mainLanguage;

  /// Shown in its main language where a translation is missing.
  bool alwaysAvailable;

  List<I18nTranslation> translations;

  /// Languages of the siteaccess without a translation.
  List<String> missing;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is I18nStatus &&
          other.contentId == contentId &&
          other.mainLanguage == mainLanguage &&
          other.alwaysAvailable == alwaysAvailable &&
          _deepEquality.equals(other.translations, translations) &&
          _deepEquality.equals(other.missing, missing);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (contentId.hashCode) +
      (mainLanguage.hashCode) +
      (alwaysAvailable.hashCode) +
      (translations.hashCode) +
      (missing.hashCode);

  @override
  String toString() =>
      'I18nStatus[contentId=$contentId, mainLanguage=$mainLanguage, alwaysAvailable=$alwaysAvailable, translations=$translations, missing=$missing]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'contentId'] = this.contentId;
    json[r'mainLanguage'] = this.mainLanguage;
    json[r'alwaysAvailable'] = this.alwaysAvailable;
    json[r'translations'] = this.translations;
    json[r'missing'] = this.missing;
    return json;
  }

  /// Returns a new [I18nStatus] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static I18nStatus? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "I18nStatus[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "I18nStatus[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return I18nStatus(
        contentId: mapValueOfType<int>(json, r'contentId')!,
        mainLanguage: mapValueOfType<String>(json, r'mainLanguage')!,
        alwaysAvailable: mapValueOfType<bool>(json, r'alwaysAvailable')!,
        translations: I18nTranslation.listFromJson(json[r'translations']),
        missing: json[r'missing'] is Iterable
            ? (json[r'missing'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<I18nStatus> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <I18nStatus>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = I18nStatus.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, I18nStatus> mapFromJson(dynamic json) {
    final map = <String, I18nStatus>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = I18nStatus.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of I18nStatus-objects as value to a dart map
  static Map<String, List<I18nStatus>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<I18nStatus>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = I18nStatus.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'contentId',
    'mainLanguage',
    'alwaysAvailable',
    'translations',
    'missing',
  };
}
