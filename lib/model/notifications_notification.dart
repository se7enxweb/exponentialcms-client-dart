//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class NotificationsNotification {
  /// Returns a new [NotificationsNotification] instance.
  NotificationsNotification({
    required this.id,
    required this.type,
    required this.label,
    required this.source_,
    required this.reference,
    required this.created,
    required this.read,
    required this.title,
    required this.text,
    required this.url,
  });

  int id;

  String type;

  /// The name of the type.
  String label;

  String source_;

  String reference;

  /// ISO 8601.
  String created;

  bool read;

  String title;

  String text;

  /// A path of this site; empty for content that is gone or hidden from the requester.
  String url;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NotificationsNotification &&
          other.id == id &&
          other.type == type &&
          other.label == label &&
          other.source_ == source_ &&
          other.reference == reference &&
          other.created == created &&
          other.read == read &&
          other.title == title &&
          other.text == text &&
          other.url == url;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (type.hashCode) +
      (label.hashCode) +
      (source_.hashCode) +
      (reference.hashCode) +
      (created.hashCode) +
      (read.hashCode) +
      (title.hashCode) +
      (text.hashCode) +
      (url.hashCode);

  @override
  String toString() =>
      'NotificationsNotification[id=$id, type=$type, label=$label, source_=$source_, reference=$reference, created=$created, read=$read, title=$title, text=$text, url=$url]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'type'] = this.type;
    json[r'label'] = this.label;
    json[r'source'] = this.source_;
    json[r'reference'] = this.reference;
    json[r'created'] = this.created;
    json[r'read'] = this.read;
    json[r'title'] = this.title;
    json[r'text'] = this.text;
    json[r'url'] = this.url;
    return json;
  }

  /// Returns a new [NotificationsNotification] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static NotificationsNotification? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "NotificationsNotification[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "NotificationsNotification[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return NotificationsNotification(
        id: mapValueOfType<int>(json, r'id')!,
        type: mapValueOfType<String>(json, r'type')!,
        label: mapValueOfType<String>(json, r'label')!,
        source_: mapValueOfType<String>(json, r'source')!,
        reference: mapValueOfType<String>(json, r'reference')!,
        created: mapValueOfType<String>(json, r'created')!,
        read: mapValueOfType<bool>(json, r'read')!,
        title: mapValueOfType<String>(json, r'title')!,
        text: mapValueOfType<String>(json, r'text')!,
        url: mapValueOfType<String>(json, r'url')!,
      );
    }
    return null;
  }

  static List<NotificationsNotification> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <NotificationsNotification>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = NotificationsNotification.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, NotificationsNotification> mapFromJson(dynamic json) {
    final map = <String, NotificationsNotification>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = NotificationsNotification.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of NotificationsNotification-objects as value to a dart map
  static Map<String, List<NotificationsNotification>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<NotificationsNotification>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = NotificationsNotification.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'type',
    'label',
    'source',
    'reference',
    'created',
    'read',
    'title',
    'text',
    'url',
  };
}
