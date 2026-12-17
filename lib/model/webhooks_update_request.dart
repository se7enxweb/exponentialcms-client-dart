//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class WebhooksUpdateRequest {
  /// Returns a new [WebhooksUpdateRequest] instance.
  WebhooksUpdateRequest({
    this.url,
    this.events = const {},
    this.siteAccesses = const {},
    this.classes = const {},
    this.subtrees = const {},
    this.delivery,
    this.enabled,
  });

  /// http:// or https:// with a host, no user or password.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? url;

  /// The events it wants (webhooks.eventKinds); none: every content event.
  Set<String> events;

  /// Only events of these siteaccesses; none: all.
  Set<String> siteAccesses;

  /// Only events of these class identifiers; none: all but the excluded ones.
  Set<String> classes;

  /// Only events below these node ids.
  Set<int> subtrees;

  WebhooksUpdateRequestDeliveryEnum? delivery;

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
      other is WebhooksUpdateRequest &&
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
      (url == null ? 0 : url!.hashCode) +
      (events.hashCode) +
      (siteAccesses.hashCode) +
      (classes.hashCode) +
      (subtrees.hashCode) +
      (delivery == null ? 0 : delivery!.hashCode) +
      (enabled == null ? 0 : enabled!.hashCode);

  @override
  String toString() =>
      'WebhooksUpdateRequest[url=$url, events=$events, siteAccesses=$siteAccesses, classes=$classes, subtrees=$subtrees, delivery=$delivery, enabled=$enabled]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.url != null) {
      json[r'url'] = this.url;
    } else {
      json[r'url'] = null;
    }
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

  /// Returns a new [WebhooksUpdateRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WebhooksUpdateRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "WebhooksUpdateRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "WebhooksUpdateRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return WebhooksUpdateRequest(
        url: mapValueOfType<String>(json, r'url'),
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
        delivery: WebhooksUpdateRequestDeliveryEnum.fromJson(json[r'delivery']),
        enabled: mapValueOfType<bool>(json, r'enabled'),
      );
    }
    return null;
  }

  static List<WebhooksUpdateRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WebhooksUpdateRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhooksUpdateRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WebhooksUpdateRequest> mapFromJson(dynamic json) {
    final map = <String, WebhooksUpdateRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WebhooksUpdateRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WebhooksUpdateRequest-objects as value to a dart map
  static Map<String, List<WebhooksUpdateRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<WebhooksUpdateRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WebhooksUpdateRequest.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{};
}

class WebhooksUpdateRequestDeliveryEnum {
  /// Instantiate a new enum with the provided [value].
  const WebhooksUpdateRequestDeliveryEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const outbox = WebhooksUpdateRequestDeliveryEnum._(r'outbox');
  static const queue = WebhooksUpdateRequestDeliveryEnum._(r'queue');

  /// List of all possible values in this [enum][WebhooksUpdateRequestDeliveryEnum].
  static const values = <WebhooksUpdateRequestDeliveryEnum>[
    outbox,
    queue,
  ];

  static WebhooksUpdateRequestDeliveryEnum? fromJson(dynamic value) =>
      WebhooksUpdateRequestDeliveryEnumTypeTransformer().decode(value);

  static List<WebhooksUpdateRequestDeliveryEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WebhooksUpdateRequestDeliveryEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhooksUpdateRequestDeliveryEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [WebhooksUpdateRequestDeliveryEnum] to String,
/// and [decode] dynamic data back to [WebhooksUpdateRequestDeliveryEnum].
class WebhooksUpdateRequestDeliveryEnumTypeTransformer {
  factory WebhooksUpdateRequestDeliveryEnumTypeTransformer() =>
      _instance ??= const WebhooksUpdateRequestDeliveryEnumTypeTransformer._();

  const WebhooksUpdateRequestDeliveryEnumTypeTransformer._();

  String encode(WebhooksUpdateRequestDeliveryEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a WebhooksUpdateRequestDeliveryEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  WebhooksUpdateRequestDeliveryEnum? decode(dynamic data,
      {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'outbox':
          return WebhooksUpdateRequestDeliveryEnum.outbox;
        case r'queue':
          return WebhooksUpdateRequestDeliveryEnum.queue;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [WebhooksUpdateRequestDeliveryEnumTypeTransformer] instance.
  static WebhooksUpdateRequestDeliveryEnumTypeTransformer? _instance;
}
