//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class WebhooksCreateRequest {
  /// Returns a new [WebhooksCreateRequest] instance.
  WebhooksCreateRequest({
    required this.name,
    required this.url,
    this.events = const {},
    this.siteAccesses = const {},
    this.classes = const {},
    this.subtrees = const {},
    this.delivery,
    this.enabled,
  });

  String name;

  /// http:// or https:// with a host, no user or password.
  String url;

  /// The events it wants (webhooks.eventKinds); none: every content event.
  Set<String> events;

  /// Only events of these siteaccesses; none: all.
  Set<String> siteAccesses;

  /// Only events of these class identifiers; none: all but the excluded ones.
  Set<String> classes;

  /// Only events below these node ids.
  Set<int> subtrees;

  WebhooksCreateRequestDeliveryEnum? delivery;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? enabled;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WebhooksCreateRequest &&
          other.name == name &&
          other.url == url &&
          _deepEquality.equals(other.events, events) &&
          _deepEquality.equals(other.siteAccesses, siteAccesses) &&
          _deepEquality.equals(other.classes, classes) &&
          _deepEquality.equals(other.subtrees, subtrees) &&
          other.delivery == delivery &&
          other.enabled == enabled;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (name.hashCode) +
      (url.hashCode) +
      (events.hashCode) +
      (siteAccesses.hashCode) +
      (classes.hashCode) +
      (subtrees.hashCode) +
      (delivery == null ? 0 : delivery!.hashCode) +
      (enabled == null ? 0 : enabled!.hashCode);

  @override
  String toString() =>
      'WebhooksCreateRequest[name=$name, url=$url, events=$events, siteAccesses=$siteAccesses, classes=$classes, subtrees=$subtrees, delivery=$delivery, enabled=$enabled]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'name'] = this.name;
    json[r'url'] = this.url;
    json[r'events'] = this.events.toList(growable: false);
    json[r'siteAccesses'] = this.siteAccesses.toList(growable: false);
    json[r'classes'] = this.classes.toList(growable: false);
    json[r'subtrees'] = this.subtrees.toList(growable: false);
    if (this.delivery != null) {
      json[r'delivery'] = this.delivery;
    } else {
      json[r'delivery'] = null;
    }
    if (this.enabled != null) {
      json[r'enabled'] = this.enabled;
    } else {
      json[r'enabled'] = null;
    }
    return json;
  }

  /// Returns a new [WebhooksCreateRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WebhooksCreateRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "WebhooksCreateRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "WebhooksCreateRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return WebhooksCreateRequest(
        name: mapValueOfType<String>(json, r'name')!,
        url: mapValueOfType<String>(json, r'url')!,
        events: json[r'events'] is Iterable
            ? (json[r'events'] as Iterable).cast<String>().toSet()
            : const {},
        siteAccesses: json[r'siteAccesses'] is Iterable
            ? (json[r'siteAccesses'] as Iterable).cast<String>().toSet()
            : const {},
        classes: json[r'classes'] is Iterable
            ? (json[r'classes'] as Iterable).cast<String>().toSet()
            : const {},
        subtrees: json[r'subtrees'] is Iterable
            ? (json[r'subtrees'] as Iterable).cast<int>().toSet()
            : const {},
        delivery: WebhooksCreateRequestDeliveryEnum.fromJson(json[r'delivery']),
        enabled: mapValueOfType<bool>(json, r'enabled'),
      );
    }
    return null;
  }

  static List<WebhooksCreateRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WebhooksCreateRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhooksCreateRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WebhooksCreateRequest> mapFromJson(dynamic json) {
    final map = <String, WebhooksCreateRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WebhooksCreateRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WebhooksCreateRequest-objects as value to a dart map
  static Map<String, List<WebhooksCreateRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<WebhooksCreateRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WebhooksCreateRequest.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'name',
    'url',
  };
}

class WebhooksCreateRequestDeliveryEnum {
  /// Instantiate a new enum with the provided [value].
  const WebhooksCreateRequestDeliveryEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const outbox = WebhooksCreateRequestDeliveryEnum._(r'outbox');
  static const queue = WebhooksCreateRequestDeliveryEnum._(r'queue');

  /// List of all possible values in this [enum][WebhooksCreateRequestDeliveryEnum].
  static const values = <WebhooksCreateRequestDeliveryEnum>[
    outbox,
    queue,
  ];

  static WebhooksCreateRequestDeliveryEnum? fromJson(dynamic value) =>
      WebhooksCreateRequestDeliveryEnumTypeTransformer().decode(value);

  static List<WebhooksCreateRequestDeliveryEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WebhooksCreateRequestDeliveryEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhooksCreateRequestDeliveryEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [WebhooksCreateRequestDeliveryEnum] to String,
/// and [decode] dynamic data back to [WebhooksCreateRequestDeliveryEnum].
class WebhooksCreateRequestDeliveryEnumTypeTransformer {
  factory WebhooksCreateRequestDeliveryEnumTypeTransformer() =>
      _instance ??= const WebhooksCreateRequestDeliveryEnumTypeTransformer._();

  const WebhooksCreateRequestDeliveryEnumTypeTransformer._();

  String encode(WebhooksCreateRequestDeliveryEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a WebhooksCreateRequestDeliveryEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  WebhooksCreateRequestDeliveryEnum? decode(dynamic data,
      {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'outbox':
          return WebhooksCreateRequestDeliveryEnum.outbox;
        case r'queue':
          return WebhooksCreateRequestDeliveryEnum.queue;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [WebhooksCreateRequestDeliveryEnumTypeTransformer] instance.
  static WebhooksCreateRequestDeliveryEnumTypeTransformer? _instance;
}
