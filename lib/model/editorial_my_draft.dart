//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialMyDraft {
  /// Returns a new [EditorialMyDraft] instance.
  EditorialMyDraft({
    required this.objectId,
    required this.version,
    required this.status,
    required this.creatorId,
    required this.mine,
    required this.created,
    required this.modified,
    required this.initialLanguage,
    this.languages = const [],
    required this.language,
    required this.name,
    required this.classIdentifier,
  });

  int objectId;

  int version;

  EditorialMyDraftStatusEnum status;

  int creatorId;

  bool mine;

  /// ISO 8601.
  String created;

  /// ISO 8601.
  String modified;

  String initialLanguage;

  List<String> languages;

  String language;

  String name;

  String classIdentifier;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialMyDraft &&
          other.objectId == objectId &&
          other.version == version &&
          other.status == status &&
          other.creatorId == creatorId &&
          other.mine == mine &&
          other.created == created &&
          other.modified == modified &&
          other.initialLanguage == initialLanguage &&
          _deepEquality.equals(other.languages, languages) &&
          other.language == language &&
          other.name == name &&
          other.classIdentifier == classIdentifier;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (objectId.hashCode) +
      (version.hashCode) +
      (status.hashCode) +
      (creatorId.hashCode) +
      (mine.hashCode) +
      (created.hashCode) +
      (modified.hashCode) +
      (initialLanguage.hashCode) +
      (languages.hashCode) +
      (language.hashCode) +
      (name.hashCode) +
      (classIdentifier.hashCode);

  @override
  String toString() =>
      'EditorialMyDraft[objectId=$objectId, version=$version, status=$status, creatorId=$creatorId, mine=$mine, created=$created, modified=$modified, initialLanguage=$initialLanguage, languages=$languages, language=$language, name=$name, classIdentifier=$classIdentifier]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'objectId'] = this.objectId;
    json[r'version'] = this.version;
    json[r'status'] = this.status;
    json[r'creatorId'] = this.creatorId;
    json[r'mine'] = this.mine;
    json[r'created'] = this.created;
    json[r'modified'] = this.modified;
    json[r'initialLanguage'] = this.initialLanguage;
    json[r'languages'] = this.languages;
    json[r'language'] = this.language;
    json[r'name'] = this.name;
    json[r'classIdentifier'] = this.classIdentifier;
    return json;
  }

  /// Returns a new [EditorialMyDraft] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialMyDraft? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialMyDraft[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialMyDraft[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialMyDraft(
        objectId: mapValueOfType<int>(json, r'objectId')!,
        version: mapValueOfType<int>(json, r'version')!,
        status: EditorialMyDraftStatusEnum.fromJson(json[r'status'])!,
        creatorId: mapValueOfType<int>(json, r'creatorId')!,
        mine: mapValueOfType<bool>(json, r'mine')!,
        created: mapValueOfType<String>(json, r'created')!,
        modified: mapValueOfType<String>(json, r'modified')!,
        initialLanguage: mapValueOfType<String>(json, r'initialLanguage')!,
        languages: json[r'languages'] is Iterable
            ? (json[r'languages'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        language: mapValueOfType<String>(json, r'language')!,
        name: mapValueOfType<String>(json, r'name')!,
        classIdentifier: mapValueOfType<String>(json, r'classIdentifier')!,
      );
    }
    return null;
  }

  static List<EditorialMyDraft> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialMyDraft>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialMyDraft.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialMyDraft> mapFromJson(dynamic json) {
    final map = <String, EditorialMyDraft>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialMyDraft.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialMyDraft-objects as value to a dart map
  static Map<String, List<EditorialMyDraft>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialMyDraft>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialMyDraft.listFromJson(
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
    'status',
    'creatorId',
    'mine',
    'created',
    'modified',
    'initialLanguage',
    'languages',
    'language',
    'name',
    'classIdentifier',
  };
}

class EditorialMyDraftStatusEnum {
  /// Instantiate a new enum with the provided [value].
  const EditorialMyDraftStatusEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const draft = EditorialMyDraftStatusEnum._(r'draft');
  static const published = EditorialMyDraftStatusEnum._(r'published');
  static const pending = EditorialMyDraftStatusEnum._(r'pending');
  static const archived = EditorialMyDraftStatusEnum._(r'archived');
  static const rejected = EditorialMyDraftStatusEnum._(r'rejected');
  static const internalDraft = EditorialMyDraftStatusEnum._(r'internal_draft');

  /// List of all possible values in this [enum][EditorialMyDraftStatusEnum].
  static const values = <EditorialMyDraftStatusEnum>[
    draft,
    published,
    pending,
    archived,
    rejected,
    internalDraft,
  ];

  static EditorialMyDraftStatusEnum? fromJson(dynamic value) =>
      EditorialMyDraftStatusEnumTypeTransformer().decode(value);

  static List<EditorialMyDraftStatusEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialMyDraftStatusEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialMyDraftStatusEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [EditorialMyDraftStatusEnum] to String,
/// and [decode] dynamic data back to [EditorialMyDraftStatusEnum].
class EditorialMyDraftStatusEnumTypeTransformer {
  factory EditorialMyDraftStatusEnumTypeTransformer() =>
      _instance ??= const EditorialMyDraftStatusEnumTypeTransformer._();

  const EditorialMyDraftStatusEnumTypeTransformer._();

  String encode(EditorialMyDraftStatusEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a EditorialMyDraftStatusEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  EditorialMyDraftStatusEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'draft':
          return EditorialMyDraftStatusEnum.draft;
        case r'published':
          return EditorialMyDraftStatusEnum.published;
        case r'pending':
          return EditorialMyDraftStatusEnum.pending;
        case r'archived':
          return EditorialMyDraftStatusEnum.archived;
        case r'rejected':
          return EditorialMyDraftStatusEnum.rejected;
        case r'internal_draft':
          return EditorialMyDraftStatusEnum.internalDraft;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [EditorialMyDraftStatusEnumTypeTransformer] instance.
  static EditorialMyDraftStatusEnumTypeTransformer? _instance;
}
