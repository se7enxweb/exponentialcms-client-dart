//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class BookmarksBookmark {
  /// Returns a new [BookmarksBookmark] instance.
  BookmarksBookmark({
    required this.id,
    required this.kind,
    required this.nodeId,
    required this.name,
    required this.folderId,
    required this.readable,
    required this.url,
  });

  int id;

  /// view: a system page of the administration.
  BookmarksBookmarkKindEnum kind;

  int? nodeId;

  String name;

  /// 0: the top level.
  int folderId;

  /// The user may read the node now.
  bool readable;

  /// The node's address from the root of the siteaccess.
  String? url;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BookmarksBookmark &&
          other.id == id &&
          other.kind == kind &&
          other.nodeId == nodeId &&
          other.name == name &&
          other.folderId == folderId &&
          other.readable == readable &&
          other.url == url;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (kind.hashCode) +
      (nodeId == null ? 0 : nodeId!.hashCode) +
      (name.hashCode) +
      (folderId.hashCode) +
      (readable.hashCode) +
      (url == null ? 0 : url!.hashCode);

  @override
  String toString() =>
      'BookmarksBookmark[id=$id, kind=$kind, nodeId=$nodeId, name=$name, folderId=$folderId, readable=$readable, url=$url]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'kind'] = this.kind;
    if (this.nodeId != null) {
      json[r'nodeId'] = this.nodeId;
    } else {
      json[r'nodeId'] = null;
    }
    json[r'name'] = this.name;
    json[r'folderId'] = this.folderId;
    json[r'readable'] = this.readable;
    if (this.url != null) {
      json[r'url'] = this.url;
    } else {
      json[r'url'] = null;
    }
    return json;
  }

  /// Returns a new [BookmarksBookmark] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static BookmarksBookmark? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "BookmarksBookmark[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "BookmarksBookmark[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return BookmarksBookmark(
        id: mapValueOfType<int>(json, r'id')!,
        kind: BookmarksBookmarkKindEnum.fromJson(json[r'kind'])!,
        nodeId: mapValueOfType<int>(json, r'nodeId'),
        name: mapValueOfType<String>(json, r'name')!,
        folderId: mapValueOfType<int>(json, r'folderId')!,
        readable: mapValueOfType<bool>(json, r'readable')!,
        url: mapValueOfType<String>(json, r'url'),
      );
    }
    return null;
  }

  static List<BookmarksBookmark> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <BookmarksBookmark>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = BookmarksBookmark.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, BookmarksBookmark> mapFromJson(dynamic json) {
    final map = <String, BookmarksBookmark>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = BookmarksBookmark.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of BookmarksBookmark-objects as value to a dart map
  static Map<String, List<BookmarksBookmark>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<BookmarksBookmark>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = BookmarksBookmark.listFromJson(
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
    'kind',
    'nodeId',
    'name',
    'folderId',
    'readable',
    'url',
  };
}

/// view: a system page of the administration.
class BookmarksBookmarkKindEnum {
  /// Instantiate a new enum with the provided [value].
  const BookmarksBookmarkKindEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const node = BookmarksBookmarkKindEnum._(r'node');
  static const view = BookmarksBookmarkKindEnum._(r'view');

  /// List of all possible values in this [enum][BookmarksBookmarkKindEnum].
  static const values = <BookmarksBookmarkKindEnum>[
    node,
    view,
  ];

  static BookmarksBookmarkKindEnum? fromJson(dynamic value) =>
      BookmarksBookmarkKindEnumTypeTransformer().decode(value);

  static List<BookmarksBookmarkKindEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <BookmarksBookmarkKindEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = BookmarksBookmarkKindEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [BookmarksBookmarkKindEnum] to String,
/// and [decode] dynamic data back to [BookmarksBookmarkKindEnum].
class BookmarksBookmarkKindEnumTypeTransformer {
  factory BookmarksBookmarkKindEnumTypeTransformer() =>
      _instance ??= const BookmarksBookmarkKindEnumTypeTransformer._();

  const BookmarksBookmarkKindEnumTypeTransformer._();

  String encode(BookmarksBookmarkKindEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a BookmarksBookmarkKindEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  BookmarksBookmarkKindEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'node':
          return BookmarksBookmarkKindEnum.node;
        case r'view':
          return BookmarksBookmarkKindEnum.view;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [BookmarksBookmarkKindEnumTypeTransformer] instance.
  static BookmarksBookmarkKindEnumTypeTransformer? _instance;
}
