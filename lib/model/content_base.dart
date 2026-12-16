//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ContentBase {
  /// Returns a new [ContentBase] instance.
  ContentBase({
    required this.id,
    required this.remoteId,
    required this.classIdentifier,
    required this.className,
    required this.name,
    required this.language,
    this.languages = const [],
    required this.mainLanguage,
    required this.published,
    required this.modified,
    required this.ownerId,
    required this.sectionId,
    required this.mainLocationId,
    required this.url,
    required this.location,
    required this.href,
    this.fields = const {},
  });

  /// The content object id.
  int id;

  String remoteId;

  String classIdentifier;

  String className;

  /// The name, in the translation read.
  String name;

  /// The translation the fields are read in (eng-GB).
  String language;

  List<String> languages;

  String mainLanguage;

  DateTime? published;

  DateTime? modified;

  int? ownerId;

  int? sectionId;

  int? mainLocationId;

  /// The address on the site, in this siteaccess.
  String? url;

  Location? location;

  /// This content in the API.
  String href;

  Map<String, Object> fields;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ContentBase &&
          other.id == id &&
          other.remoteId == remoteId &&
          other.classIdentifier == classIdentifier &&
          other.className == className &&
          other.name == name &&
          other.language == language &&
          _deepEquality.equals(other.languages, languages) &&
          other.mainLanguage == mainLanguage &&
          other.published == published &&
          other.modified == modified &&
          other.ownerId == ownerId &&
          other.sectionId == sectionId &&
          other.mainLocationId == mainLocationId &&
          other.url == url &&
          other.location == location &&
          other.href == href &&
          _deepEquality.equals(other.fields, fields);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (remoteId.hashCode) +
      (classIdentifier.hashCode) +
      (className.hashCode) +
      (name.hashCode) +
      (language.hashCode) +
      (languages.hashCode) +
      (mainLanguage.hashCode) +
      (published == null ? 0 : published!.hashCode) +
      (modified == null ? 0 : modified!.hashCode) +
      (ownerId == null ? 0 : ownerId!.hashCode) +
      (sectionId == null ? 0 : sectionId!.hashCode) +
      (mainLocationId == null ? 0 : mainLocationId!.hashCode) +
      (url == null ? 0 : url!.hashCode) +
      (location == null ? 0 : location!.hashCode) +
      (href.hashCode) +
      (fields.hashCode);

  @override
  String toString() =>
      'ContentBase[id=$id, remoteId=$remoteId, classIdentifier=$classIdentifier, className=$className, name=$name, language=$language, languages=$languages, mainLanguage=$mainLanguage, published=$published, modified=$modified, ownerId=$ownerId, sectionId=$sectionId, mainLocationId=$mainLocationId, url=$url, location=$location, href=$href, fields=$fields]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'remoteId'] = this.remoteId;
    json[r'classIdentifier'] = this.classIdentifier;
    json[r'className'] = this.className;
    json[r'name'] = this.name;
    json[r'language'] = this.language;
    json[r'languages'] = this.languages;
    json[r'mainLanguage'] = this.mainLanguage;
    if (this.published != null) {
      json[r'published'] = this.published!.toUtc().toIso8601String();
    } else {
      json[r'published'] = null;
    }
    if (this.modified != null) {
      json[r'modified'] = this.modified!.toUtc().toIso8601String();
    } else {
      json[r'modified'] = null;
    }
    if (this.ownerId != null) {
      json[r'ownerId'] = this.ownerId;
    } else {
      json[r'ownerId'] = null;
    }
    if (this.sectionId != null) {
      json[r'sectionId'] = this.sectionId;
    } else {
      json[r'sectionId'] = null;
    }
    if (this.mainLocationId != null) {
      json[r'mainLocationId'] = this.mainLocationId;
    } else {
      json[r'mainLocationId'] = null;
    }
    if (this.url != null) {
      json[r'url'] = this.url;
    } else {
      json[r'url'] = null;
    }
    if (this.location != null) {
      json[r'location'] = this.location;
    } else {
      json[r'location'] = null;
    }
    json[r'href'] = this.href;
    json[r'fields'] = this.fields;
    return json;
  }

  /// Returns a new [ContentBase] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ContentBase? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ContentBase[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ContentBase[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ContentBase(
        id: mapValueOfType<int>(json, r'id')!,
        remoteId: mapValueOfType<String>(json, r'remoteId')!,
        classIdentifier: mapValueOfType<String>(json, r'classIdentifier')!,
        className: mapValueOfType<String>(json, r'className')!,
        name: mapValueOfType<String>(json, r'name')!,
        language: mapValueOfType<String>(json, r'language')!,
        languages: json[r'languages'] is Iterable
            ? (json[r'languages'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        mainLanguage: mapValueOfType<String>(json, r'mainLanguage')!,
        published: mapDateTime(json, r'published', r''),
        modified: mapDateTime(json, r'modified', r''),
        ownerId: mapValueOfType<int>(json, r'ownerId'),
        sectionId: mapValueOfType<int>(json, r'sectionId'),
        mainLocationId: mapValueOfType<int>(json, r'mainLocationId'),
        url: mapValueOfType<String>(json, r'url'),
        location: Location.fromJson(json[r'location']),
        href: mapValueOfType<String>(json, r'href')!,
        fields: mapCastOfType<String, Object>(json, r'fields')!,
      );
    }
    return null;
  }

  static List<ContentBase> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ContentBase>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ContentBase.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ContentBase> mapFromJson(dynamic json) {
    final map = <String, ContentBase>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ContentBase.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ContentBase-objects as value to a dart map
  static Map<String, List<ContentBase>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ContentBase>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ContentBase.listFromJson(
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
    'remoteId',
    'classIdentifier',
    'className',
    'name',
    'language',
    'languages',
    'mainLanguage',
    'published',
    'modified',
    'ownerId',
    'sectionId',
    'mainLocationId',
    'url',
    'location',
    'href',
    'fields',
  };
}
