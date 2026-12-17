//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class AnalyticsViewCount {
  /// Returns a new [AnalyticsViewCount] instance.
  AnalyticsViewCount({
    required this.nodeId,
    required this.contentId,
    required this.name,
    required this.classIdentifier,
    required this.urlAlias,
    required this.views,
  });

  int nodeId;

  int contentId;

  String name;

  String classIdentifier;

  String urlAlias;

  int views;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AnalyticsViewCount &&
          other.nodeId == nodeId &&
          other.contentId == contentId &&
          other.name == name &&
          other.classIdentifier == classIdentifier &&
          other.urlAlias == urlAlias &&
          other.views == views;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (nodeId.hashCode) +
      (contentId.hashCode) +
      (name.hashCode) +
      (classIdentifier.hashCode) +
      (urlAlias.hashCode) +
      (views.hashCode);

  @override
  String toString() =>
      'AnalyticsViewCount[nodeId=$nodeId, contentId=$contentId, name=$name, classIdentifier=$classIdentifier, urlAlias=$urlAlias, views=$views]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'nodeId'] = this.nodeId;
    json[r'contentId'] = this.contentId;
    json[r'name'] = this.name;
    json[r'classIdentifier'] = this.classIdentifier;
    json[r'urlAlias'] = this.urlAlias;
    json[r'views'] = this.views;
    return json;
  }

  /// Returns a new [AnalyticsViewCount] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AnalyticsViewCount? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "AnalyticsViewCount[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "AnalyticsViewCount[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AnalyticsViewCount(
        nodeId: mapValueOfType<int>(json, r'nodeId')!,
        contentId: mapValueOfType<int>(json, r'contentId')!,
        name: mapValueOfType<String>(json, r'name')!,
        classIdentifier: mapValueOfType<String>(json, r'classIdentifier')!,
        urlAlias: mapValueOfType<String>(json, r'urlAlias')!,
        views: mapValueOfType<int>(json, r'views')!,
      );
    }
    return null;
  }

  static List<AnalyticsViewCount> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AnalyticsViewCount>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AnalyticsViewCount.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AnalyticsViewCount> mapFromJson(dynamic json) {
    final map = <String, AnalyticsViewCount>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AnalyticsViewCount.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AnalyticsViewCount-objects as value to a dart map
  static Map<String, List<AnalyticsViewCount>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<AnalyticsViewCount>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AnalyticsViewCount.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'nodeId',
    'contentId',
    'name',
    'classIdentifier',
    'urlAlias',
    'views',
  };
}
