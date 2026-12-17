//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialVersion {
  /// Returns a new [EditorialVersion] instance.
  EditorialVersion({
    required this.objectId,
    required this.version,
    required this.status,
    required this.creatorId,
    required this.mine,
    required this.created,
    required this.modified,
    required this.initialLanguage,
    this.languages = const [],
  });

  int objectId;

  int version;

  EditorialVersionStatusEnum status;

  int creatorId;

  bool mine;

  /// ISO 8601.
  String created;

  /// ISO 8601.
  String modified;

  String initialLanguage;

  List<String> languages;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialVersion &&
          other.objectId == objectId &&
          other.version == version &&
          other.status == status &&
          other.creatorId == creatorId &&
          other.mine == mine &&
          other.created == created &&
          other.modified == modified &&
          other.initialLanguage == initialLanguage &&
          _deepEquality.equals(other.languages, languages);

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
      (languages.hashCode);

  @override
  String toString() =>
      'EditorialVersion[objectId=$objectId, version=$version, status=$status, creatorId=$creatorId, mine=$mine, created=$created, modified=$modified, initialLanguage=$initialLanguage, languages=$languages]';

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
    return json;
  }

  /// Returns a new [EditorialVersion] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialVersion? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialVersion[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialVersion[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialVersion(
        objectId: mapValueOfType<int>(json, r'objectId')!,
        version: mapValueOfType<int>(json, r'version')!,
        status: EditorialVersionStatusEnum.fromJson(json[r'status'])!,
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
      );
    }
    return null;
  }

  static List<EditorialVersion> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialVersion>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialVersion.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialVersion> mapFromJson(dynamic json) {
    final map = <String, EditorialVersion>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialVersion.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialVersion-objects as value to a dart map
  static Map<String, List<EditorialVersion>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialVersion>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialVersion.listFromJson(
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
  };
}

class EditorialVersionStatusEnum {
  /// Instantiate a new enum with the provided [value].
  const EditorialVersionStatusEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const draft = EditorialVersionStatusEnum._(r'draft');
  static const published = EditorialVersionStatusEnum._(r'published');
  static const pending = EditorialVersionStatusEnum._(r'pending');
  static const archived = EditorialVersionStatusEnum._(r'archived');
  static const rejected = EditorialVersionStatusEnum._(r'rejected');
  static const internalDraft = EditorialVersionStatusEnum._(r'internal_draft');

  /// List of all possible values in this [enum][EditorialVersionStatusEnum].
  static const values = <EditorialVersionStatusEnum>[
    draft,
    published,
    pending,
    archived,
    rejected,
    internalDraft,
  ];

  static EditorialVersionStatusEnum? fromJson(dynamic value) =>
      EditorialVersionStatusEnumTypeTransformer().decode(value);

  static List<EditorialVersionStatusEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialVersionStatusEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialVersionStatusEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [EditorialVersionStatusEnum] to String,
/// and [decode] dynamic data back to [EditorialVersionStatusEnum].
class EditorialVersionStatusEnumTypeTransformer {
  factory EditorialVersionStatusEnumTypeTransformer() =>
      _instance ??= const EditorialVersionStatusEnumTypeTransformer._();

  const EditorialVersionStatusEnumTypeTransformer._();

  String encode(EditorialVersionStatusEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a EditorialVersionStatusEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  EditorialVersionStatusEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'draft':
          return EditorialVersionStatusEnum.draft;
        case r'published':
          return EditorialVersionStatusEnum.published;
        case r'pending':
          return EditorialVersionStatusEnum.pending;
        case r'archived':
          return EditorialVersionStatusEnum.archived;
        case r'rejected':
          return EditorialVersionStatusEnum.rejected;
        case r'internal_draft':
          return EditorialVersionStatusEnum.internalDraft;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [EditorialVersionStatusEnumTypeTransformer] instance.
  static EditorialVersionStatusEnumTypeTransformer? _instance;
}
