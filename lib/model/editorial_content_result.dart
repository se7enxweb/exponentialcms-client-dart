//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialContentResult {
  /// Returns a new [EditorialContentResult] instance.
  EditorialContentResult({
    required this.status,
    required this.contentId,
    required this.nodeId,
    required this.version,
  });

  /// PENDING: a workflow holds it; CANCELLED: nothing changed.
  EditorialContentResultStatusEnum status;

  int? contentId;

  /// The location changed or made.
  int? nodeId;

  int? version;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialContentResult &&
          other.status == status &&
          other.contentId == contentId &&
          other.nodeId == nodeId &&
          other.version == version;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (status.hashCode) +
      (contentId == null ? 0 : contentId!.hashCode) +
      (nodeId == null ? 0 : nodeId!.hashCode) +
      (version == null ? 0 : version!.hashCode);

  @override
  String toString() =>
      'EditorialContentResult[status=$status, contentId=$contentId, nodeId=$nodeId, version=$version]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'status'] = this.status;
    if (this.contentId != null) {
      json[r'contentId'] = this.contentId;
    } else {
      json[r'contentId'] = null;
    }
    if (this.nodeId != null) {
      json[r'nodeId'] = this.nodeId;
    } else {
      json[r'nodeId'] = null;
    }
    if (this.version != null) {
      json[r'version'] = this.version;
    } else {
      json[r'version'] = null;
    }
    return json;
  }

  /// Returns a new [EditorialContentResult] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialContentResult? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialContentResult[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialContentResult[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialContentResult(
        status: EditorialContentResultStatusEnum.fromJson(json[r'status'])!,
        contentId: mapValueOfType<int>(json, r'contentId'),
        nodeId: mapValueOfType<int>(json, r'nodeId'),
        version: mapValueOfType<int>(json, r'version'),
      );
    }
    return null;
  }

  static List<EditorialContentResult> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialContentResult>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialContentResult.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialContentResult> mapFromJson(dynamic json) {
    final map = <String, EditorialContentResult>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialContentResult.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialContentResult-objects as value to a dart map
  static Map<String, List<EditorialContentResult>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialContentResult>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialContentResult.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'status',
    'contentId',
    'nodeId',
    'version',
  };
}

/// PENDING: a workflow holds it; CANCELLED: nothing changed.
class EditorialContentResultStatusEnum {
  /// Instantiate a new enum with the provided [value].
  const EditorialContentResultStatusEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const PUBLISHED = EditorialContentResultStatusEnum._(r'PUBLISHED');
  static const DRAFT = EditorialContentResultStatusEnum._(r'DRAFT');
  static const PENDING = EditorialContentResultStatusEnum._(r'PENDING');
  static const CANCELLED = EditorialContentResultStatusEnum._(r'CANCELLED');
  static const DONE = EditorialContentResultStatusEnum._(r'DONE');
  static const TRASHED = EditorialContentResultStatusEnum._(r'TRASHED');
  static const DELETED = EditorialContentResultStatusEnum._(r'DELETED');

  /// List of all possible values in this [enum][EditorialContentResultStatusEnum].
  static const values = <EditorialContentResultStatusEnum>[
    PUBLISHED,
    DRAFT,
    PENDING,
    CANCELLED,
    DONE,
    TRASHED,
    DELETED,
  ];

  static EditorialContentResultStatusEnum? fromJson(dynamic value) =>
      EditorialContentResultStatusEnumTypeTransformer().decode(value);

  static List<EditorialContentResultStatusEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialContentResultStatusEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialContentResultStatusEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [EditorialContentResultStatusEnum] to String,
/// and [decode] dynamic data back to [EditorialContentResultStatusEnum].
class EditorialContentResultStatusEnumTypeTransformer {
  factory EditorialContentResultStatusEnumTypeTransformer() =>
      _instance ??= const EditorialContentResultStatusEnumTypeTransformer._();

  const EditorialContentResultStatusEnumTypeTransformer._();

  String encode(EditorialContentResultStatusEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a EditorialContentResultStatusEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  EditorialContentResultStatusEnum? decode(dynamic data,
      {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'PUBLISHED':
          return EditorialContentResultStatusEnum.PUBLISHED;
        case r'DRAFT':
          return EditorialContentResultStatusEnum.DRAFT;
        case r'PENDING':
          return EditorialContentResultStatusEnum.PENDING;
        case r'CANCELLED':
          return EditorialContentResultStatusEnum.CANCELLED;
        case r'DONE':
          return EditorialContentResultStatusEnum.DONE;
        case r'TRASHED':
          return EditorialContentResultStatusEnum.TRASHED;
        case r'DELETED':
          return EditorialContentResultStatusEnum.DELETED;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [EditorialContentResultStatusEnumTypeTransformer] instance.
  static EditorialContentResultStatusEnumTypeTransformer? _instance;
}
