//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class WebhooksEndpoint {
  /// Returns a new [WebhooksEndpoint] instance.
  WebhooksEndpoint({
    required this.name,
    required this.url,
    this.events = const [],
    this.siteAccesses = const [],
    this.classes = const [],
    this.subtrees = const [],
    required this.payload,
    required this.delivery,
    required this.enabled,
    required this.secretSet,
    required this.problem,
    this.warnings = const [],
    required this.waiting,
    required this.failed,
    required this.lastResult,
    required this.lastTime,
    required this.source_,
    required this.readOnly,
  });

  String name;

  /// Scheme, host and path; the query and user part are not shown.
  String url;

  List<String> events;

  List<String> siteAccesses;

  List<String> classes;

  List<int> subtrees;

  WebhooksEndpointPayloadEnum payload;

  WebhooksEndpointDeliveryEnum delivery;

  bool enabled;

  /// The signing secret is stored (Setup > Secrets); never the secret.
  bool secretSet;

  /// Why the end point gets nothing; null when it works.
  String? problem;

  List<String> warnings;

  int waiting;

  int failed;

  String? lastResult;

  String? lastTime;

  /// ini: set in graphql.ini; table: kept in the database (exp_webhook_endpoint).
  WebhooksEndpointSource_Enum source_;

  /// An end point of graphql.ini: webhooks.update and webhooks.delete refuse it (ini_endpoint); exp:graphql:webhooks --import moves it into the table.
  bool readOnly;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WebhooksEndpoint &&
          other.name == name &&
          other.url == url &&
          _deepEquality.equals(other.events, events) &&
          _deepEquality.equals(other.siteAccesses, siteAccesses) &&
          _deepEquality.equals(other.classes, classes) &&
          _deepEquality.equals(other.subtrees, subtrees) &&
          other.payload == payload &&
          other.delivery == delivery &&
          other.enabled == enabled &&
          other.secretSet == secretSet &&
          other.problem == problem &&
          _deepEquality.equals(other.warnings, warnings) &&
          other.waiting == waiting &&
          other.failed == failed &&
          other.lastResult == lastResult &&
          other.lastTime == lastTime &&
          other.source_ == source_ &&
          other.readOnly == readOnly;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (name.hashCode) +
      (url.hashCode) +
      (events.hashCode) +
      (siteAccesses.hashCode) +
      (classes.hashCode) +
      (subtrees.hashCode) +
      (payload.hashCode) +
      (delivery.hashCode) +
      (enabled.hashCode) +
      (secretSet.hashCode) +
      (problem == null ? 0 : problem!.hashCode) +
      (warnings.hashCode) +
      (waiting.hashCode) +
      (failed.hashCode) +
      (lastResult == null ? 0 : lastResult!.hashCode) +
      (lastTime == null ? 0 : lastTime!.hashCode) +
      (source_.hashCode) +
      (readOnly.hashCode);

  @override
  String toString() =>
      'WebhooksEndpoint[name=$name, url=$url, events=$events, siteAccesses=$siteAccesses, classes=$classes, subtrees=$subtrees, payload=$payload, delivery=$delivery, enabled=$enabled, secretSet=$secretSet, problem=$problem, warnings=$warnings, waiting=$waiting, failed=$failed, lastResult=$lastResult, lastTime=$lastTime, source_=$source_, readOnly=$readOnly]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'name'] = this.name;
    json[r'url'] = this.url;
    json[r'events'] = this.events;
    json[r'siteAccesses'] = this.siteAccesses;
    json[r'classes'] = this.classes;
    json[r'subtrees'] = this.subtrees;
    json[r'payload'] = this.payload;
    json[r'delivery'] = this.delivery;
    json[r'enabled'] = this.enabled;
    json[r'secretSet'] = this.secretSet;
    if (this.problem != null) {
      json[r'problem'] = this.problem;
    } else {
      json[r'problem'] = null;
    }
    json[r'warnings'] = this.warnings;
    json[r'waiting'] = this.waiting;
    json[r'failed'] = this.failed;
    if (this.lastResult != null) {
      json[r'lastResult'] = this.lastResult;
    } else {
      json[r'lastResult'] = null;
    }
    if (this.lastTime != null) {
      json[r'lastTime'] = this.lastTime;
    } else {
      json[r'lastTime'] = null;
    }
    json[r'source'] = this.source_;
    json[r'readOnly'] = this.readOnly;
    return json;
  }

  /// Returns a new [WebhooksEndpoint] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WebhooksEndpoint? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "WebhooksEndpoint[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "WebhooksEndpoint[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return WebhooksEndpoint(
        name: mapValueOfType<String>(json, r'name')!,
        url: mapValueOfType<String>(json, r'url')!,
        events: json[r'events'] is Iterable
            ? (json[r'events'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        siteAccesses: json[r'siteAccesses'] is Iterable
            ? (json[r'siteAccesses'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        classes: json[r'classes'] is Iterable
            ? (json[r'classes'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        subtrees: json[r'subtrees'] is Iterable
            ? (json[r'subtrees'] as Iterable)
                .cast<int>()
                .toList(growable: false)
            : const [],
        payload: WebhooksEndpointPayloadEnum.fromJson(json[r'payload'])!,
        delivery: WebhooksEndpointDeliveryEnum.fromJson(json[r'delivery'])!,
        enabled: mapValueOfType<bool>(json, r'enabled')!,
        secretSet: mapValueOfType<bool>(json, r'secretSet')!,
        problem: mapValueOfType<String>(json, r'problem'),
        warnings: json[r'warnings'] is Iterable
            ? (json[r'warnings'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        waiting: mapValueOfType<int>(json, r'waiting')!,
        failed: mapValueOfType<int>(json, r'failed')!,
        lastResult: mapValueOfType<String>(json, r'lastResult'),
        lastTime: mapValueOfType<String>(json, r'lastTime'),
        source_: WebhooksEndpointSource_Enum.fromJson(json[r'source'])!,
        readOnly: mapValueOfType<bool>(json, r'readOnly')!,
      );
    }
    return null;
  }

  static List<WebhooksEndpoint> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WebhooksEndpoint>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhooksEndpoint.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WebhooksEndpoint> mapFromJson(dynamic json) {
    final map = <String, WebhooksEndpoint>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WebhooksEndpoint.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WebhooksEndpoint-objects as value to a dart map
  static Map<String, List<WebhooksEndpoint>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<WebhooksEndpoint>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WebhooksEndpoint.listFromJson(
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
    'events',
    'siteAccesses',
    'classes',
    'subtrees',
    'payload',
    'delivery',
    'enabled',
    'secretSet',
    'problem',
    'warnings',
    'waiting',
    'failed',
    'lastResult',
    'lastTime',
    'source',
    'readOnly',
  };
}

class WebhooksEndpointPayloadEnum {
  /// Instantiate a new enum with the provided [value].
  const WebhooksEndpointPayloadEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const event = WebhooksEndpointPayloadEnum._(r'event');
  static const query = WebhooksEndpointPayloadEnum._(r'query');

  /// List of all possible values in this [enum][WebhooksEndpointPayloadEnum].
  static const values = <WebhooksEndpointPayloadEnum>[
    event,
    query,
  ];

  static WebhooksEndpointPayloadEnum? fromJson(dynamic value) =>
      WebhooksEndpointPayloadEnumTypeTransformer().decode(value);

  static List<WebhooksEndpointPayloadEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WebhooksEndpointPayloadEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhooksEndpointPayloadEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [WebhooksEndpointPayloadEnum] to String,
/// and [decode] dynamic data back to [WebhooksEndpointPayloadEnum].
class WebhooksEndpointPayloadEnumTypeTransformer {
  factory WebhooksEndpointPayloadEnumTypeTransformer() =>
      _instance ??= const WebhooksEndpointPayloadEnumTypeTransformer._();

  const WebhooksEndpointPayloadEnumTypeTransformer._();

  String encode(WebhooksEndpointPayloadEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a WebhooksEndpointPayloadEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  WebhooksEndpointPayloadEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'event':
          return WebhooksEndpointPayloadEnum.event;
        case r'query':
          return WebhooksEndpointPayloadEnum.query;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [WebhooksEndpointPayloadEnumTypeTransformer] instance.
  static WebhooksEndpointPayloadEnumTypeTransformer? _instance;
}

class WebhooksEndpointDeliveryEnum {
  /// Instantiate a new enum with the provided [value].
  const WebhooksEndpointDeliveryEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const outbox = WebhooksEndpointDeliveryEnum._(r'outbox');
  static const queue = WebhooksEndpointDeliveryEnum._(r'queue');

  /// List of all possible values in this [enum][WebhooksEndpointDeliveryEnum].
  static const values = <WebhooksEndpointDeliveryEnum>[
    outbox,
    queue,
  ];

  static WebhooksEndpointDeliveryEnum? fromJson(dynamic value) =>
      WebhooksEndpointDeliveryEnumTypeTransformer().decode(value);

  static List<WebhooksEndpointDeliveryEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WebhooksEndpointDeliveryEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhooksEndpointDeliveryEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [WebhooksEndpointDeliveryEnum] to String,
/// and [decode] dynamic data back to [WebhooksEndpointDeliveryEnum].
class WebhooksEndpointDeliveryEnumTypeTransformer {
  factory WebhooksEndpointDeliveryEnumTypeTransformer() =>
      _instance ??= const WebhooksEndpointDeliveryEnumTypeTransformer._();

  const WebhooksEndpointDeliveryEnumTypeTransformer._();

  String encode(WebhooksEndpointDeliveryEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a WebhooksEndpointDeliveryEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  WebhooksEndpointDeliveryEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'outbox':
          return WebhooksEndpointDeliveryEnum.outbox;
        case r'queue':
          return WebhooksEndpointDeliveryEnum.queue;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [WebhooksEndpointDeliveryEnumTypeTransformer] instance.
  static WebhooksEndpointDeliveryEnumTypeTransformer? _instance;
}

/// ini: set in graphql.ini; table: kept in the database (exp_webhook_endpoint).
class WebhooksEndpointSource_Enum {
  /// Instantiate a new enum with the provided [value].
  const WebhooksEndpointSource_Enum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const ini = WebhooksEndpointSource_Enum._(r'ini');
  static const table = WebhooksEndpointSource_Enum._(r'table');

  /// List of all possible values in this [enum][WebhooksEndpointSource_Enum].
  static const values = <WebhooksEndpointSource_Enum>[
    ini,
    table,
  ];

  static WebhooksEndpointSource_Enum? fromJson(dynamic value) =>
      WebhooksEndpointSource_EnumTypeTransformer().decode(value);

  static List<WebhooksEndpointSource_Enum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WebhooksEndpointSource_Enum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhooksEndpointSource_Enum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [WebhooksEndpointSource_Enum] to String,
/// and [decode] dynamic data back to [WebhooksEndpointSource_Enum].
class WebhooksEndpointSource_EnumTypeTransformer {
  factory WebhooksEndpointSource_EnumTypeTransformer() =>
      _instance ??= const WebhooksEndpointSource_EnumTypeTransformer._();

  const WebhooksEndpointSource_EnumTypeTransformer._();

  String encode(WebhooksEndpointSource_Enum data) => data.value;

  /// Decodes a [dynamic value][data] to a WebhooksEndpointSource_Enum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  WebhooksEndpointSource_Enum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'ini':
          return WebhooksEndpointSource_Enum.ini;
        case r'table':
          return WebhooksEndpointSource_Enum.table;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [WebhooksEndpointSource_EnumTypeTransformer] instance.
  static WebhooksEndpointSource_EnumTypeTransformer? _instance;
}
