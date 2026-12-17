//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class WebhooksEventKind {
  /// Returns a new [WebhooksEventKind] instance.
  WebhooksEventKind({
    required this.kind,
    required this.origin,
    required this.description,
  });

  String kind;

  WebhooksEventKindOriginEnum origin;

  String description;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WebhooksEventKind &&
          other.kind == kind &&
          other.origin == origin &&
          other.description == description;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (kind.hashCode) + (origin.hashCode) + (description.hashCode);

  @override
  String toString() =>
      'WebhooksEventKind[kind=$kind, origin=$origin, description=$description]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'kind'] = this.kind;
    json[r'origin'] = this.origin;
    json[r'description'] = this.description;
    return json;
  }

  /// Returns a new [WebhooksEventKind] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WebhooksEventKind? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "WebhooksEventKind[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "WebhooksEventKind[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return WebhooksEventKind(
        kind: mapValueOfType<String>(json, r'kind')!,
        origin: WebhooksEventKindOriginEnum.fromJson(json[r'origin'])!,
        description: mapValueOfType<String>(json, r'description')!,
      );
    }
    return null;
  }

  static List<WebhooksEventKind> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WebhooksEventKind>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhooksEventKind.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WebhooksEventKind> mapFromJson(dynamic json) {
    final map = <String, WebhooksEventKind>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WebhooksEventKind.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WebhooksEventKind-objects as value to a dart map
  static Map<String, List<WebhooksEventKind>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<WebhooksEventKind>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WebhooksEventKind.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'kind',
    'origin',
    'description',
  };
}

class WebhooksEventKindOriginEnum {
  /// Instantiate a new enum with the provided [value].
  const WebhooksEventKindOriginEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const content = WebhooksEventKindOriginEnum._(r'content');
  static const explicit = WebhooksEventKindOriginEnum._(r'explicit');
  static const test = WebhooksEventKindOriginEnum._(r'test');
  static const package = WebhooksEventKindOriginEnum._(r'package');

  /// List of all possible values in this [enum][WebhooksEventKindOriginEnum].
  static const values = <WebhooksEventKindOriginEnum>[
    content,
    explicit,
    test,
    package,
  ];

  static WebhooksEventKindOriginEnum? fromJson(dynamic value) =>
      WebhooksEventKindOriginEnumTypeTransformer().decode(value);

  static List<WebhooksEventKindOriginEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WebhooksEventKindOriginEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhooksEventKindOriginEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [WebhooksEventKindOriginEnum] to String,
/// and [decode] dynamic data back to [WebhooksEventKindOriginEnum].
class WebhooksEventKindOriginEnumTypeTransformer {
  factory WebhooksEventKindOriginEnumTypeTransformer() =>
      _instance ??= const WebhooksEventKindOriginEnumTypeTransformer._();

  const WebhooksEventKindOriginEnumTypeTransformer._();

  String encode(WebhooksEventKindOriginEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a WebhooksEventKindOriginEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  WebhooksEventKindOriginEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'content':
          return WebhooksEventKindOriginEnum.content;
        case r'explicit':
          return WebhooksEventKindOriginEnum.explicit;
        case r'test':
          return WebhooksEventKindOriginEnum.test;
        case r'package':
          return WebhooksEventKindOriginEnum.package;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [WebhooksEventKindOriginEnumTypeTransformer] instance.
  static WebhooksEventKindOriginEnumTypeTransformer? _instance;
}
