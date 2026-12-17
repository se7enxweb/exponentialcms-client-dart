//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class SeoAlternates {
  /// Returns a new [SeoAlternates] instance.
  SeoAlternates({
    required this.nodeId,
    required this.canonical,
    this.alternates = const [],
  });

  int nodeId;

  String canonical;

  List<SeoAlternate> alternates;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SeoAlternates &&
          other.nodeId == nodeId &&
          other.canonical == canonical &&
          _deepEquality.equals(other.alternates, alternates);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (nodeId.hashCode) + (canonical.hashCode) + (alternates.hashCode);

  @override
  String toString() =>
      'SeoAlternates[nodeId=$nodeId, canonical=$canonical, alternates=$alternates]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'nodeId'] = this.nodeId;
    json[r'canonical'] = this.canonical;
    json[r'alternates'] = this.alternates;
    return json;
  }

  /// Returns a new [SeoAlternates] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SeoAlternates? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "SeoAlternates[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "SeoAlternates[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SeoAlternates(
        nodeId: mapValueOfType<int>(json, r'nodeId')!,
        canonical: mapValueOfType<String>(json, r'canonical')!,
        alternates: SeoAlternate.listFromJson(json[r'alternates']),
      );
    }
    return null;
  }

  static List<SeoAlternates> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <SeoAlternates>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SeoAlternates.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SeoAlternates> mapFromJson(dynamic json) {
    final map = <String, SeoAlternates>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SeoAlternates.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SeoAlternates-objects as value to a dart map
  static Map<String, List<SeoAlternates>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<SeoAlternates>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SeoAlternates.listFromJson(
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
    'canonical',
    'alternates',
  };
}
