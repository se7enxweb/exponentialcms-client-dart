//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class WebhooksDelivery {
  /// Returns a new [WebhooksDelivery] instance.
  WebhooksDelivery({
    required this.time,
    required this.delivery,
    required this.endpoint,
    required this.event,
    required this.eventId,
    required this.objectId,
    required this.attempt,
    required this.status,
    required this.ms,
    required this.result,
    required this.error,
  });

  /// ISO 8601.
  String time;

  /// The delivery id (X-Exponential-Delivery), the same on every attempt.
  String delivery;

  String endpoint;

  String event;

  String eventId;

  int? objectId;

  int attempt;

  /// The HTTP status of the receiver; 0 when none answered.
  int status;

  int ms;

  WebhooksDeliveryResultEnum result;

  String? error;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WebhooksDelivery &&
          other.time == time &&
          other.delivery == delivery &&
          other.endpoint == endpoint &&
          other.event == event &&
          other.eventId == eventId &&
          other.objectId == objectId &&
          other.attempt == attempt &&
          other.status == status &&
          other.ms == ms &&
          other.result == result &&
          other.error == error;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (time.hashCode) +
      (delivery.hashCode) +
      (endpoint.hashCode) +
      (event.hashCode) +
      (eventId.hashCode) +
      (objectId == null ? 0 : objectId!.hashCode) +
      (attempt.hashCode) +
      (status.hashCode) +
      (ms.hashCode) +
      (result.hashCode) +
      (error == null ? 0 : error!.hashCode);

  @override
  String toString() =>
      'WebhooksDelivery[time=$time, delivery=$delivery, endpoint=$endpoint, event=$event, eventId=$eventId, objectId=$objectId, attempt=$attempt, status=$status, ms=$ms, result=$result, error=$error]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'time'] = this.time;
    json[r'delivery'] = this.delivery;
    json[r'endpoint'] = this.endpoint;
    json[r'event'] = this.event;
    json[r'eventId'] = this.eventId;
    if (this.objectId != null) {
      json[r'objectId'] = this.objectId;
    } else {
      json[r'objectId'] = null;
    }
    json[r'attempt'] = this.attempt;
    json[r'status'] = this.status;
    json[r'ms'] = this.ms;
    json[r'result'] = this.result;
    if (this.error != null) {
      json[r'error'] = this.error;
    } else {
      json[r'error'] = null;
    }
    return json;
  }

  /// Returns a new [WebhooksDelivery] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WebhooksDelivery? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "WebhooksDelivery[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "WebhooksDelivery[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return WebhooksDelivery(
        time: mapValueOfType<String>(json, r'time')!,
        delivery: mapValueOfType<String>(json, r'delivery')!,
        endpoint: mapValueOfType<String>(json, r'endpoint')!,
        event: mapValueOfType<String>(json, r'event')!,
        eventId: mapValueOfType<String>(json, r'eventId')!,
        objectId: mapValueOfType<int>(json, r'objectId'),
        attempt: mapValueOfType<int>(json, r'attempt')!,
        status: mapValueOfType<int>(json, r'status')!,
        ms: mapValueOfType<int>(json, r'ms')!,
        result: WebhooksDeliveryResultEnum.fromJson(json[r'result'])!,
        error: mapValueOfType<String>(json, r'error'),
      );
    }
    return null;
  }

  static List<WebhooksDelivery> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WebhooksDelivery>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhooksDelivery.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WebhooksDelivery> mapFromJson(dynamic json) {
    final map = <String, WebhooksDelivery>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WebhooksDelivery.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WebhooksDelivery-objects as value to a dart map
  static Map<String, List<WebhooksDelivery>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<WebhooksDelivery>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WebhooksDelivery.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'time',
    'delivery',
    'endpoint',
    'event',
    'eventId',
    'objectId',
    'attempt',
    'status',
    'ms',
    'result',
    'error',
  };
}

class WebhooksDeliveryResultEnum {
  /// Instantiate a new enum with the provided [value].
  const WebhooksDeliveryResultEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const sent = WebhooksDeliveryResultEnum._(r'sent');
  static const retry = WebhooksDeliveryResultEnum._(r'retry');
  static const gaveUp = WebhooksDeliveryResultEnum._(r'gave-up');

  /// List of all possible values in this [enum][WebhooksDeliveryResultEnum].
  static const values = <WebhooksDeliveryResultEnum>[
    sent,
    retry,
    gaveUp,
  ];

  static WebhooksDeliveryResultEnum? fromJson(dynamic value) =>
      WebhooksDeliveryResultEnumTypeTransformer().decode(value);

  static List<WebhooksDeliveryResultEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WebhooksDeliveryResultEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhooksDeliveryResultEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [WebhooksDeliveryResultEnum] to String,
/// and [decode] dynamic data back to [WebhooksDeliveryResultEnum].
class WebhooksDeliveryResultEnumTypeTransformer {
  factory WebhooksDeliveryResultEnumTypeTransformer() =>
      _instance ??= const WebhooksDeliveryResultEnumTypeTransformer._();

  const WebhooksDeliveryResultEnumTypeTransformer._();

  String encode(WebhooksDeliveryResultEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a WebhooksDeliveryResultEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  WebhooksDeliveryResultEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'sent':
          return WebhooksDeliveryResultEnum.sent;
        case r'retry':
          return WebhooksDeliveryResultEnum.retry;
        case r'gave-up':
          return WebhooksDeliveryResultEnum.gaveUp;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [WebhooksDeliveryResultEnumTypeTransformer] instance.
  static WebhooksDeliveryResultEnumTypeTransformer? _instance;
}
