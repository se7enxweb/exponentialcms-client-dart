//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class WebhooksReplayed {
  /// Returns a new [WebhooksReplayed] instance.
  WebhooksReplayed({
    required this.delivery,
    required this.endpoint,
    required this.queued,
    required this.reason,
  });

  String delivery;

  String? endpoint;

  bool queued;

  /// Why it was not queued, null when it was: pending (still waiting in the outbox), not_found, endpoint_gone, event_gone (no longer in the event journal, or a test ping), recipient_only, not_wanted (the end point no longer asks for it), not_written.
  String? reason;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WebhooksReplayed &&
          other.delivery == delivery &&
          other.endpoint == endpoint &&
          other.queued == queued &&
          other.reason == reason;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (delivery.hashCode) +
      (endpoint == null ? 0 : endpoint!.hashCode) +
      (queued.hashCode) +
      (reason == null ? 0 : reason!.hashCode);

  @override
  String toString() =>
      'WebhooksReplayed[delivery=$delivery, endpoint=$endpoint, queued=$queued, reason=$reason]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'delivery'] = this.delivery;
    if (this.endpoint != null) {
      json[r'endpoint'] = this.endpoint;
    } else {
      json[r'endpoint'] = null;
    }
    json[r'queued'] = this.queued;
    if (this.reason != null) {
      json[r'reason'] = this.reason;
    } else {
      json[r'reason'] = null;
    }
    return json;
  }

  /// Returns a new [WebhooksReplayed] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WebhooksReplayed? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "WebhooksReplayed[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "WebhooksReplayed[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return WebhooksReplayed(
        delivery: mapValueOfType<String>(json, r'delivery')!,
        endpoint: mapValueOfType<String>(json, r'endpoint'),
        queued: mapValueOfType<bool>(json, r'queued')!,
        reason: mapValueOfType<String>(json, r'reason'),
      );
    }
    return null;
  }

  static List<WebhooksReplayed> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WebhooksReplayed>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhooksReplayed.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WebhooksReplayed> mapFromJson(dynamic json) {
    final map = <String, WebhooksReplayed>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WebhooksReplayed.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WebhooksReplayed-objects as value to a dart map
  static Map<String, List<WebhooksReplayed>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<WebhooksReplayed>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WebhooksReplayed.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'delivery',
    'endpoint',
    'queued',
    'reason',
  };
}
