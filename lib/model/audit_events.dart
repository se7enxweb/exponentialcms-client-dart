//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class AuditEvents {
  /// Returns a new [AuditEvents] instance.
  AuditEvents({
    required this.total,
    required this.offset,
    required this.limit,
    required this.source_,
    this.items = const [],
  });

  int? total;

  int offset;

  int limit;

  AuditEventsSource_Enum source_;

  List<AuditEvent> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AuditEvents &&
          other.total == total &&
          other.offset == offset &&
          other.limit == limit &&
          other.source_ == source_ &&
          _deepEquality.equals(other.items, items);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (total == null ? 0 : total!.hashCode) +
      (offset.hashCode) +
      (limit.hashCode) +
      (source_.hashCode) +
      (items.hashCode);

  @override
  String toString() =>
      'AuditEvents[total=$total, offset=$offset, limit=$limit, source_=$source_, items=$items]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.total != null) {
      json[r'total'] = this.total;
    } else {
      json[r'total'] = null;
    }
    json[r'offset'] = this.offset;
    json[r'limit'] = this.limit;
    json[r'source'] = this.source_;
    json[r'items'] = this.items;
    return json;
  }

  /// Returns a new [AuditEvents] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AuditEvents? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "AuditEvents[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "AuditEvents[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AuditEvents(
        total: mapValueOfType<int>(json, r'total'),
        offset: mapValueOfType<int>(json, r'offset')!,
        limit: mapValueOfType<int>(json, r'limit')!,
        source_: AuditEventsSource_Enum.fromJson(json[r'source'])!,
        items: AuditEvent.listFromJson(json[r'items']),
      );
    }
    return null;
  }

  static List<AuditEvents> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AuditEvents>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AuditEvents.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AuditEvents> mapFromJson(dynamic json) {
    final map = <String, AuditEvents>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AuditEvents.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AuditEvents-objects as value to a dart map
  static Map<String, List<AuditEvents>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<AuditEvents>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AuditEvents.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'total',
    'offset',
    'limit',
    'source',
    'items',
  };
}

class AuditEventsSource_Enum {
  /// Instantiate a new enum with the provided [value].
  const AuditEventsSource_Enum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const index = AuditEventsSource_Enum._(r'index');
  static const files = AuditEventsSource_Enum._(r'files');

  /// List of all possible values in this [enum][AuditEventsSource_Enum].
  static const values = <AuditEventsSource_Enum>[
    index,
    files,
  ];

  static AuditEventsSource_Enum? fromJson(dynamic value) =>
      AuditEventsSource_EnumTypeTransformer().decode(value);

  static List<AuditEventsSource_Enum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AuditEventsSource_Enum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AuditEventsSource_Enum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [AuditEventsSource_Enum] to String,
/// and [decode] dynamic data back to [AuditEventsSource_Enum].
class AuditEventsSource_EnumTypeTransformer {
  factory AuditEventsSource_EnumTypeTransformer() =>
      _instance ??= const AuditEventsSource_EnumTypeTransformer._();

  const AuditEventsSource_EnumTypeTransformer._();

  String encode(AuditEventsSource_Enum data) => data.value;

  /// Decodes a [dynamic value][data] to a AuditEventsSource_Enum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  AuditEventsSource_Enum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'index':
          return AuditEventsSource_Enum.index;
        case r'files':
          return AuditEventsSource_Enum.files;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [AuditEventsSource_EnumTypeTransformer] instance.
  static AuditEventsSource_EnumTypeTransformer? _instance;
}
