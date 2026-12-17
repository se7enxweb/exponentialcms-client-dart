//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialScheduleSetRequest {
  /// Returns a new [EditorialScheduleSetRequest] instance.
  EditorialScheduleSetRequest({
    this.publishAt,
    this.takeDownAt,
    this.publish = false,
  });

  /// ISO 8601; null or missing: now (a future date the draft carries is set to now).
  DateTime? publishAt;

  /// ISO 8601; missing: left as it is; null: cleared.
  DateTime? takeDownAt;

  /// Publish the draft through content/publish: it waits for a future publish date.
  bool publish;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialScheduleSetRequest &&
          other.publishAt == publishAt &&
          other.takeDownAt == takeDownAt &&
          other.publish == publish;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (publishAt == null ? 0 : publishAt!.hashCode) +
      (takeDownAt == null ? 0 : takeDownAt!.hashCode) +
      (publish.hashCode);

  @override
  String toString() =>
      'EditorialScheduleSetRequest[publishAt=$publishAt, takeDownAt=$takeDownAt, publish=$publish]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.publishAt != null) {
      json[r'publishAt'] = this.publishAt!.toUtc().toIso8601String();
    } else {
      json[r'publishAt'] = null;
    }
    if (this.takeDownAt != null) {
      json[r'takeDownAt'] = this.takeDownAt!.toUtc().toIso8601String();
    } else {
      json[r'takeDownAt'] = null;
    }
    json[r'publish'] = this.publish;
    return json;
  }

  /// Returns a new [EditorialScheduleSetRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialScheduleSetRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialScheduleSetRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialScheduleSetRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialScheduleSetRequest(
        publishAt: mapDateTime(json, r'publishAt', r''),
        takeDownAt: mapDateTime(json, r'takeDownAt', r''),
        publish: mapValueOfType<bool>(json, r'publish') ?? false,
      );
    }
    return null;
  }

  static List<EditorialScheduleSetRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialScheduleSetRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialScheduleSetRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialScheduleSetRequest> mapFromJson(dynamic json) {
    final map = <String, EditorialScheduleSetRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialScheduleSetRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialScheduleSetRequest-objects as value to a dart map
  static Map<String, List<EditorialScheduleSetRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialScheduleSetRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialScheduleSetRequest.listFromJson(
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
