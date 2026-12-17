//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialScheduleResult {
  /// Returns a new [EditorialScheduleResult] instance.
  EditorialScheduleResult({
    required this.objectId,
    required this.version,
    required this.publishAt,
    required this.takeDownAt,
    required this.deferred_,
    required this.status,
  });

  int objectId;

  int version;

  /// The publish date the draft carries now (ISO 8601).
  String? publishAt;

  /// The take-down date the draft carries now.
  String? takeDownAt;

  /// Publishing waits for the publish date.
  bool deferred_;

  /// draft: not published (publish false); pending: waiting for the date or an approval.
  EditorialScheduleResultStatusEnum status;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialScheduleResult &&
          other.objectId == objectId &&
          other.version == version &&
          other.publishAt == publishAt &&
          other.takeDownAt == takeDownAt &&
          other.deferred_ == deferred_ &&
          other.status == status;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (objectId.hashCode) +
      (version.hashCode) +
      (publishAt == null ? 0 : publishAt!.hashCode) +
      (takeDownAt == null ? 0 : takeDownAt!.hashCode) +
      (deferred_.hashCode) +
      (status.hashCode);

  @override
  String toString() =>
      'EditorialScheduleResult[objectId=$objectId, version=$version, publishAt=$publishAt, takeDownAt=$takeDownAt, deferred_=$deferred_, status=$status]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'objectId'] = this.objectId;
    json[r'version'] = this.version;
    if (this.publishAt != null) {
      json[r'publishAt'] = this.publishAt;
    } else {
      json[r'publishAt'] = null;
    }
    if (this.takeDownAt != null) {
      json[r'takeDownAt'] = this.takeDownAt;
    } else {
      json[r'takeDownAt'] = null;
    }
    json[r'deferred'] = this.deferred_;
    json[r'status'] = this.status;
    return json;
  }

  /// Returns a new [EditorialScheduleResult] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialScheduleResult? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialScheduleResult[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialScheduleResult[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialScheduleResult(
        objectId: mapValueOfType<int>(json, r'objectId')!,
        version: mapValueOfType<int>(json, r'version')!,
        publishAt: mapValueOfType<String>(json, r'publishAt'),
        takeDownAt: mapValueOfType<String>(json, r'takeDownAt'),
        deferred_: mapValueOfType<bool>(json, r'deferred')!,
        status: EditorialScheduleResultStatusEnum.fromJson(json[r'status'])!,
      );
    }
    return null;
  }

  static List<EditorialScheduleResult> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialScheduleResult>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialScheduleResult.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialScheduleResult> mapFromJson(dynamic json) {
    final map = <String, EditorialScheduleResult>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialScheduleResult.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialScheduleResult-objects as value to a dart map
  static Map<String, List<EditorialScheduleResult>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialScheduleResult>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialScheduleResult.listFromJson(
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
    'publishAt',
    'takeDownAt',
    'deferred',
    'status',
  };
}

/// draft: not published (publish false); pending: waiting for the date or an approval.
class EditorialScheduleResultStatusEnum {
  /// Instantiate a new enum with the provided [value].
  const EditorialScheduleResultStatusEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const draft = EditorialScheduleResultStatusEnum._(r'draft');
  static const published = EditorialScheduleResultStatusEnum._(r'published');
  static const pending = EditorialScheduleResultStatusEnum._(r'pending');
  static const cancelled = EditorialScheduleResultStatusEnum._(r'cancelled');

  /// List of all possible values in this [enum][EditorialScheduleResultStatusEnum].
  static const values = <EditorialScheduleResultStatusEnum>[
    draft,
    published,
    pending,
    cancelled,
  ];

  static EditorialScheduleResultStatusEnum? fromJson(dynamic value) =>
      EditorialScheduleResultStatusEnumTypeTransformer().decode(value);

  static List<EditorialScheduleResultStatusEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialScheduleResultStatusEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialScheduleResultStatusEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [EditorialScheduleResultStatusEnum] to String,
/// and [decode] dynamic data back to [EditorialScheduleResultStatusEnum].
class EditorialScheduleResultStatusEnumTypeTransformer {
  factory EditorialScheduleResultStatusEnumTypeTransformer() =>
      _instance ??= const EditorialScheduleResultStatusEnumTypeTransformer._();

  const EditorialScheduleResultStatusEnumTypeTransformer._();

  String encode(EditorialScheduleResultStatusEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a EditorialScheduleResultStatusEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  EditorialScheduleResultStatusEnum? decode(dynamic data,
      {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'draft':
          return EditorialScheduleResultStatusEnum.draft;
        case r'published':
          return EditorialScheduleResultStatusEnum.published;
        case r'pending':
          return EditorialScheduleResultStatusEnum.pending;
        case r'cancelled':
          return EditorialScheduleResultStatusEnum.cancelled;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [EditorialScheduleResultStatusEnumTypeTransformer] instance.
  static EditorialScheduleResultStatusEnumTypeTransformer? _instance;
}
