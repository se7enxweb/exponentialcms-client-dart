//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class SearchSavedAlert {
  /// Returns a new [SearchSavedAlert] instance.
  SearchSavedAlert({
    required this.id,
    required this.enabled,
    required this.since,
    required this.lastChecked,
    required this.lastNotified,
  });

  int id;

  bool enabled;

  /// ISO 8601: hits published after this are new.
  String? since;

  /// ISO 8601: the last run.
  String? lastChecked;

  /// ISO 8601: the last notice.
  String? lastNotified;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SearchSavedAlert &&
          other.id == id &&
          other.enabled == enabled &&
          other.since == since &&
          other.lastChecked == lastChecked &&
          other.lastNotified == lastNotified;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (enabled.hashCode) +
      (since == null ? 0 : since!.hashCode) +
      (lastChecked == null ? 0 : lastChecked!.hashCode) +
      (lastNotified == null ? 0 : lastNotified!.hashCode);

  @override
  String toString() =>
      'SearchSavedAlert[id=$id, enabled=$enabled, since=$since, lastChecked=$lastChecked, lastNotified=$lastNotified]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'enabled'] = this.enabled;
    if (this.since != null) {
      json[r'since'] = this.since;
    } else {
      json[r'since'] = null;
    }
    if (this.lastChecked != null) {
      json[r'lastChecked'] = this.lastChecked;
    } else {
      json[r'lastChecked'] = null;
    }
    if (this.lastNotified != null) {
      json[r'lastNotified'] = this.lastNotified;
    } else {
      json[r'lastNotified'] = null;
    }
    return json;
  }

  /// Returns a new [SearchSavedAlert] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SearchSavedAlert? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "SearchSavedAlert[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "SearchSavedAlert[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SearchSavedAlert(
        id: mapValueOfType<int>(json, r'id')!,
        enabled: mapValueOfType<bool>(json, r'enabled')!,
        since: mapValueOfType<String>(json, r'since'),
        lastChecked: mapValueOfType<String>(json, r'lastChecked'),
        lastNotified: mapValueOfType<String>(json, r'lastNotified'),
      );
    }
    return null;
  }

  static List<SearchSavedAlert> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <SearchSavedAlert>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SearchSavedAlert.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SearchSavedAlert> mapFromJson(dynamic json) {
    final map = <String, SearchSavedAlert>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SearchSavedAlert.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SearchSavedAlert-objects as value to a dart map
  static Map<String, List<SearchSavedAlert>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<SearchSavedAlert>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SearchSavedAlert.listFromJson(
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
    'enabled',
    'since',
    'lastChecked',
    'lastNotified',
  };
}
