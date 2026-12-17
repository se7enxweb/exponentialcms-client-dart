//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class WebhooksReplayRequest {
  /// Returns a new [WebhooksReplayRequest] instance.
  WebhooksReplayRequest({
    this.delivery,
    this.endpoint,
    this.from,
    this.to,
    this.result,
  });

  /// One delivery (X-Exponential-Delivery).
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? delivery;

  /// With from and to: the deliveries of this end point.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? endpoint;

  /// ISO 8601, inclusive.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  DateTime? from;

  /// ISO 8601, inclusive; at most 7 days after from.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  DateTime? to;

  /// Which deliveries of the range, by their last attempt.
  WebhooksReplayRequestResultEnum? result;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WebhooksReplayRequest &&
          other.delivery == delivery &&
          other.endpoint == endpoint &&
          other.from == from &&
          other.to == to &&
          other.result == result;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (delivery == null ? 0 : delivery!.hashCode) +
      (endpoint == null ? 0 : endpoint!.hashCode) +
      (from == null ? 0 : from!.hashCode) +
      (to == null ? 0 : to!.hashCode) +
      (result == null ? 0 : result!.hashCode);

  @override
  String toString() =>
      'WebhooksReplayRequest[delivery=$delivery, endpoint=$endpoint, from=$from, to=$to, result=$result]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.delivery != null) {
      json[r'delivery'] = this.delivery;
    } else {
      json[r'delivery'] = null;
    }
    if (this.endpoint != null) {
      json[r'endpoint'] = this.endpoint;
    } else {
      json[r'endpoint'] = null;
    }
    if (this.from != null) {
      json[r'from'] = this.from!.toUtc().toIso8601String();
    } else {
      json[r'from'] = null;
    }
    if (this.to != null) {
      json[r'to'] = this.to!.toUtc().toIso8601String();
    } else {
      json[r'to'] = null;
    }
    if (this.result != null) {
      json[r'result'] = this.result;
    } else {
      json[r'result'] = null;
    }
    return json;
  }

  /// Returns a new [WebhooksReplayRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WebhooksReplayRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "WebhooksReplayRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "WebhooksReplayRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return WebhooksReplayRequest(
        delivery: mapValueOfType<String>(json, r'delivery'),
        endpoint: mapValueOfType<String>(json, r'endpoint'),
        from: mapDateTime(json, r'from', r''),
        to: mapDateTime(json, r'to', r''),
        result: WebhooksReplayRequestResultEnum.fromJson(json[r'result']),
      );
    }
    return null;
  }

  static List<WebhooksReplayRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WebhooksReplayRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhooksReplayRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WebhooksReplayRequest> mapFromJson(dynamic json) {
    final map = <String, WebhooksReplayRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WebhooksReplayRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WebhooksReplayRequest-objects as value to a dart map
  static Map<String, List<WebhooksReplayRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<WebhooksReplayRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WebhooksReplayRequest.listFromJson(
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

/// Which deliveries of the range, by their last attempt.
class WebhooksReplayRequestResultEnum {
  /// Instantiate a new enum with the provided [value].
  const WebhooksReplayRequestResultEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const gaveUp = WebhooksReplayRequestResultEnum._(r'gave-up');
  static const sent = WebhooksReplayRequestResultEnum._(r'sent');
  static const any = WebhooksReplayRequestResultEnum._(r'any');

  /// List of all possible values in this [enum][WebhooksReplayRequestResultEnum].
  static const values = <WebhooksReplayRequestResultEnum>[
    gaveUp,
    sent,
    any,
  ];

  static WebhooksReplayRequestResultEnum? fromJson(dynamic value) =>
      WebhooksReplayRequestResultEnumTypeTransformer().decode(value);

  static List<WebhooksReplayRequestResultEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WebhooksReplayRequestResultEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhooksReplayRequestResultEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [WebhooksReplayRequestResultEnum] to String,
/// and [decode] dynamic data back to [WebhooksReplayRequestResultEnum].
class WebhooksReplayRequestResultEnumTypeTransformer {
  factory WebhooksReplayRequestResultEnumTypeTransformer() =>
      _instance ??= const WebhooksReplayRequestResultEnumTypeTransformer._();

  const WebhooksReplayRequestResultEnumTypeTransformer._();

  String encode(WebhooksReplayRequestResultEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a WebhooksReplayRequestResultEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  WebhooksReplayRequestResultEnum? decode(dynamic data,
      {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'gave-up':
          return WebhooksReplayRequestResultEnum.gaveUp;
        case r'sent':
          return WebhooksReplayRequestResultEnum.sent;
        case r'any':
          return WebhooksReplayRequestResultEnum.any;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [WebhooksReplayRequestResultEnumTypeTransformer] instance.
  static WebhooksReplayRequestResultEnumTypeTransformer? _instance;
}
