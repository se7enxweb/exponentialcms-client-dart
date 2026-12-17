//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ContentclassesClass {
  /// Returns a new [ContentclassesClass] instance.
  ContentclassesClass({
    required this.id,
    required this.identifier,
    required this.remoteId,
    required this.name,
    this.names = const {},
    required this.description,
    this.descriptions = const {},
    this.groups = const [],
    required this.container,
    required this.alwaysAvailable,
    required this.initialLanguage,
    required this.objectNamePattern,
    required this.urlAliasPattern,
    required this.sortField,
    required this.sortOrder,
    required this.objectCount,
    required this.inApi,
    required this.creatorId,
    required this.modifierId,
    required this.created,
    required this.modified,
    required this.draft,
    this.attributes = const [],
  });

  int id;

  String identifier;

  String? remoteId;

  String name;

  /// Language code => text; only the languages that have one.
  Map<String, String> names;

  String? description;

  /// Language code => text; only the languages that have one.
  Map<String, String> descriptions;

  List<ContentclassesGroupRef> groups;

  bool container;

  bool alwaysAvailable;

  String? initialLanguage;

  /// As stored, e.g. <short_title|title>.
  String objectNamePattern;

  /// As stored; empty: the object name pattern.
  String urlAliasPattern;

  /// The default sort of the children of a new node; null: a number this installation does not know.
  ContentclassesClassSortFieldEnum? sortField;

  ContentclassesClassSortOrderEnum sortOrder;

  int objectCount;

  bool inApi;

  int? creatorId;

  int? modifierId;

  DateTime created;

  DateTime modified;

  ContentclassesDraft? draft;

  List<ContentclassesAttribute> attributes;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ContentclassesClass &&
          other.id == id &&
          other.identifier == identifier &&
          other.remoteId == remoteId &&
          other.name == name &&
          _deepEquality.equals(other.names, names) &&
          other.description == description &&
          _deepEquality.equals(other.descriptions, descriptions) &&
          _deepEquality.equals(other.groups, groups) &&
          other.container == container &&
          other.alwaysAvailable == alwaysAvailable &&
          other.initialLanguage == initialLanguage &&
          other.objectNamePattern == objectNamePattern &&
          other.urlAliasPattern == urlAliasPattern &&
          other.sortField == sortField &&
          other.sortOrder == sortOrder &&
          other.objectCount == objectCount &&
          other.inApi == inApi &&
          other.creatorId == creatorId &&
          other.modifierId == modifierId &&
          other.created == created &&
          other.modified == modified &&
          other.draft == draft &&
          _deepEquality.equals(other.attributes, attributes);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (identifier.hashCode) +
      (remoteId == null ? 0 : remoteId!.hashCode) +
      (name.hashCode) +
      (names.hashCode) +
      (description == null ? 0 : description!.hashCode) +
      (descriptions.hashCode) +
      (groups.hashCode) +
      (container.hashCode) +
      (alwaysAvailable.hashCode) +
      (initialLanguage == null ? 0 : initialLanguage!.hashCode) +
      (objectNamePattern.hashCode) +
      (urlAliasPattern.hashCode) +
      (sortField == null ? 0 : sortField!.hashCode) +
      (sortOrder.hashCode) +
      (objectCount.hashCode) +
      (inApi.hashCode) +
      (creatorId == null ? 0 : creatorId!.hashCode) +
      (modifierId == null ? 0 : modifierId!.hashCode) +
      (created.hashCode) +
      (modified.hashCode) +
      (draft == null ? 0 : draft!.hashCode) +
      (attributes.hashCode);

  @override
  String toString() =>
      'ContentclassesClass[id=$id, identifier=$identifier, remoteId=$remoteId, name=$name, names=$names, description=$description, descriptions=$descriptions, groups=$groups, container=$container, alwaysAvailable=$alwaysAvailable, initialLanguage=$initialLanguage, objectNamePattern=$objectNamePattern, urlAliasPattern=$urlAliasPattern, sortField=$sortField, sortOrder=$sortOrder, objectCount=$objectCount, inApi=$inApi, creatorId=$creatorId, modifierId=$modifierId, created=$created, modified=$modified, draft=$draft, attributes=$attributes]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'identifier'] = this.identifier;
    if (this.remoteId != null) {
      json[r'remoteId'] = this.remoteId;
    } else {
      json[r'remoteId'] = null;
    }
    json[r'name'] = this.name;
    json[r'names'] = this.names;
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
    json[r'descriptions'] = this.descriptions;
    json[r'groups'] = this.groups;
    json[r'container'] = this.container;
    json[r'alwaysAvailable'] = this.alwaysAvailable;
    if (this.initialLanguage != null) {
      json[r'initialLanguage'] = this.initialLanguage;
    } else {
      json[r'initialLanguage'] = null;
    }
    json[r'objectNamePattern'] = this.objectNamePattern;
    json[r'urlAliasPattern'] = this.urlAliasPattern;
    if (this.sortField != null) {
      json[r'sortField'] = this.sortField;
    } else {
      json[r'sortField'] = null;
    }
    json[r'sortOrder'] = this.sortOrder;
    json[r'objectCount'] = this.objectCount;
    json[r'inApi'] = this.inApi;
    if (this.creatorId != null) {
      json[r'creatorId'] = this.creatorId;
    } else {
      json[r'creatorId'] = null;
    }
    if (this.modifierId != null) {
      json[r'modifierId'] = this.modifierId;
    } else {
      json[r'modifierId'] = null;
    }
    json[r'created'] = this.created.toUtc().toIso8601String();
    json[r'modified'] = this.modified.toUtc().toIso8601String();
    if (this.draft != null) {
      json[r'draft'] = this.draft;
    } else {
      json[r'draft'] = null;
    }
    json[r'attributes'] = this.attributes;
    return json;
  }

  /// Returns a new [ContentclassesClass] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ContentclassesClass? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ContentclassesClass[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ContentclassesClass[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ContentclassesClass(
        id: mapValueOfType<int>(json, r'id')!,
        identifier: mapValueOfType<String>(json, r'identifier')!,
        remoteId: mapValueOfType<String>(json, r'remoteId'),
        name: mapValueOfType<String>(json, r'name')!,
        names: mapCastOfType<String, String>(json, r'names')!,
        description: mapValueOfType<String>(json, r'description'),
        descriptions: mapCastOfType<String, String>(json, r'descriptions')!,
        groups: ContentclassesGroupRef.listFromJson(json[r'groups']),
        container: mapValueOfType<bool>(json, r'container')!,
        alwaysAvailable: mapValueOfType<bool>(json, r'alwaysAvailable')!,
        initialLanguage: mapValueOfType<String>(json, r'initialLanguage'),
        objectNamePattern: mapValueOfType<String>(json, r'objectNamePattern')!,
        urlAliasPattern: mapValueOfType<String>(json, r'urlAliasPattern')!,
        sortField:
            ContentclassesClassSortFieldEnum.fromJson(json[r'sortField']),
        sortOrder:
            ContentclassesClassSortOrderEnum.fromJson(json[r'sortOrder'])!,
        objectCount: mapValueOfType<int>(json, r'objectCount')!,
        inApi: mapValueOfType<bool>(json, r'inApi')!,
        creatorId: mapValueOfType<int>(json, r'creatorId'),
        modifierId: mapValueOfType<int>(json, r'modifierId'),
        created: mapDateTime(json, r'created', r'')!,
        modified: mapDateTime(json, r'modified', r'')!,
        draft: ContentclassesDraft.fromJson(json[r'draft']),
        attributes: ContentclassesAttribute.listFromJson(json[r'attributes']),
      );
    }
    return null;
  }

  static List<ContentclassesClass> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ContentclassesClass>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ContentclassesClass.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ContentclassesClass> mapFromJson(dynamic json) {
    final map = <String, ContentclassesClass>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ContentclassesClass.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ContentclassesClass-objects as value to a dart map
  static Map<String, List<ContentclassesClass>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ContentclassesClass>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ContentclassesClass.listFromJson(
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
    'identifier',
    'remoteId',
    'name',
    'names',
    'description',
    'descriptions',
    'groups',
    'container',
    'alwaysAvailable',
    'initialLanguage',
    'objectNamePattern',
    'urlAliasPattern',
    'sortField',
    'sortOrder',
    'objectCount',
    'inApi',
    'creatorId',
    'modifierId',
    'created',
    'modified',
    'draft',
    'attributes',
  };
}

/// The default sort of the children of a new node; null: a number this installation does not know.
class ContentclassesClassSortFieldEnum {
  /// Instantiate a new enum with the provided [value].
  const ContentclassesClassSortFieldEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const path = ContentclassesClassSortFieldEnum._(r'path');
  static const published = ContentclassesClassSortFieldEnum._(r'published');
  static const modified = ContentclassesClassSortFieldEnum._(r'modified');
  static const section = ContentclassesClassSortFieldEnum._(r'section');
  static const depth = ContentclassesClassSortFieldEnum._(r'depth');
  static const classIdentifier =
      ContentclassesClassSortFieldEnum._(r'class_identifier');
  static const className = ContentclassesClassSortFieldEnum._(r'class_name');
  static const priority = ContentclassesClassSortFieldEnum._(r'priority');
  static const name = ContentclassesClassSortFieldEnum._(r'name');
  static const modifiedSubnode =
      ContentclassesClassSortFieldEnum._(r'modified_subnode');
  static const nodeId = ContentclassesClassSortFieldEnum._(r'node_id');
  static const contentobjectId =
      ContentclassesClassSortFieldEnum._(r'contentobject_id');
  static const isInvisible =
      ContentclassesClassSortFieldEnum._(r'is_invisible');

  /// List of all possible values in this [enum][ContentclassesClassSortFieldEnum].
  static const values = <ContentclassesClassSortFieldEnum>[
    path,
    published,
    modified,
    section,
    depth,
    classIdentifier,
    className,
    priority,
    name,
    modifiedSubnode,
    nodeId,
    contentobjectId,
    isInvisible,
  ];

  static ContentclassesClassSortFieldEnum? fromJson(dynamic value) =>
      ContentclassesClassSortFieldEnumTypeTransformer().decode(value);

  static List<ContentclassesClassSortFieldEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ContentclassesClassSortFieldEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ContentclassesClassSortFieldEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ContentclassesClassSortFieldEnum] to String,
/// and [decode] dynamic data back to [ContentclassesClassSortFieldEnum].
class ContentclassesClassSortFieldEnumTypeTransformer {
  factory ContentclassesClassSortFieldEnumTypeTransformer() =>
      _instance ??= const ContentclassesClassSortFieldEnumTypeTransformer._();

  const ContentclassesClassSortFieldEnumTypeTransformer._();

  String encode(ContentclassesClassSortFieldEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a ContentclassesClassSortFieldEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ContentclassesClassSortFieldEnum? decode(dynamic data,
      {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'path':
          return ContentclassesClassSortFieldEnum.path;
        case r'published':
          return ContentclassesClassSortFieldEnum.published;
        case r'modified':
          return ContentclassesClassSortFieldEnum.modified;
        case r'section':
          return ContentclassesClassSortFieldEnum.section;
        case r'depth':
          return ContentclassesClassSortFieldEnum.depth;
        case r'class_identifier':
          return ContentclassesClassSortFieldEnum.classIdentifier;
        case r'class_name':
          return ContentclassesClassSortFieldEnum.className;
        case r'priority':
          return ContentclassesClassSortFieldEnum.priority;
        case r'name':
          return ContentclassesClassSortFieldEnum.name;
        case r'modified_subnode':
          return ContentclassesClassSortFieldEnum.modifiedSubnode;
        case r'node_id':
          return ContentclassesClassSortFieldEnum.nodeId;
        case r'contentobject_id':
          return ContentclassesClassSortFieldEnum.contentobjectId;
        case r'is_invisible':
          return ContentclassesClassSortFieldEnum.isInvisible;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ContentclassesClassSortFieldEnumTypeTransformer] instance.
  static ContentclassesClassSortFieldEnumTypeTransformer? _instance;
}

class ContentclassesClassSortOrderEnum {
  /// Instantiate a new enum with the provided [value].
  const ContentclassesClassSortOrderEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const asc = ContentclassesClassSortOrderEnum._(r'asc');
  static const desc = ContentclassesClassSortOrderEnum._(r'desc');

  /// List of all possible values in this [enum][ContentclassesClassSortOrderEnum].
  static const values = <ContentclassesClassSortOrderEnum>[
    asc,
    desc,
  ];

  static ContentclassesClassSortOrderEnum? fromJson(dynamic value) =>
      ContentclassesClassSortOrderEnumTypeTransformer().decode(value);

  static List<ContentclassesClassSortOrderEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ContentclassesClassSortOrderEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ContentclassesClassSortOrderEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ContentclassesClassSortOrderEnum] to String,
/// and [decode] dynamic data back to [ContentclassesClassSortOrderEnum].
class ContentclassesClassSortOrderEnumTypeTransformer {
  factory ContentclassesClassSortOrderEnumTypeTransformer() =>
      _instance ??= const ContentclassesClassSortOrderEnumTypeTransformer._();

  const ContentclassesClassSortOrderEnumTypeTransformer._();

  String encode(ContentclassesClassSortOrderEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a ContentclassesClassSortOrderEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ContentclassesClassSortOrderEnum? decode(dynamic data,
      {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'asc':
          return ContentclassesClassSortOrderEnum.asc;
        case r'desc':
          return ContentclassesClassSortOrderEnum.desc;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ContentclassesClassSortOrderEnumTypeTransformer] instance.
  static ContentclassesClassSortOrderEnumTypeTransformer? _instance;
}
