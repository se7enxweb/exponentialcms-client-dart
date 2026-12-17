//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class LinksDetail {
  /// Returns a new [LinksDetail] instance.
  LinksDetail({
    required this.id,
    required this.url,
    required this.valid,
    required this.lastChecked,
    required this.modified,
    this.usages = const [],
    required this.hiddenUsages,
  });

  int id;

  String url;

  /// false: the link check (or an editor) found it broken.
  bool valid;

  /// ISO 8601; null: never checked.
  String? lastChecked;

  /// ISO 8601: the last change of the address or its state.
  String? modified;

  /// Published versions that link to it, of content the requester may read.
  List<LinksUsage> usages;

  /// Uses in content the requester may not read.
  int hiddenUsages;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LinksDetail &&
          other.id == id &&
          other.url == url &&
          other.valid == valid &&
          other.lastChecked == lastChecked &&
          other.modified == modified &&
          _deepEquality.equals(other.usages, usages) &&
          other.hiddenUsages == hiddenUsages;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (url.hashCode) +
      (valid.hashCode) +
      (lastChecked == null ? 0 : lastChecked!.hashCode) +
      (modified == null ? 0 : modified!.hashCode) +
      (usages.hashCode) +
      (hiddenUsages.hashCode);

  @override
  String toString() =>
      'LinksDetail[id=$id, url=$url, valid=$valid, lastChecked=$lastChecked, modified=$modified, usages=$usages, hiddenUsages=$hiddenUsages]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'url'] = this.url;
    json[r'valid'] = this.valid;
    if (this.lastChecked != null) {
      json[r'lastChecked'] = this.lastChecked;
    } else {
      json[r'lastChecked'] = null;
    }
    if (this.modified != null) {
      json[r'modified'] = this.modified;
    } else {
      json[r'modified'] = null;
    }
    json[r'usages'] = this.usages;
    json[r'hiddenUsages'] = this.hiddenUsages;
    return json;
  }

  /// Returns a new [LinksDetail] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static LinksDetail? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "LinksDetail[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "LinksDetail[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return LinksDetail(
        id: mapValueOfType<int>(json, r'id')!,
        url: mapValueOfType<String>(json, r'url')!,
        valid: mapValueOfType<bool>(json, r'valid')!,
        lastChecked: mapValueOfType<String>(json, r'lastChecked'),
        modified: mapValueOfType<String>(json, r'modified'),
        usages: LinksUsage.listFromJson(json[r'usages']),
        hiddenUsages: mapValueOfType<int>(json, r'hiddenUsages')!,
      );
    }
    return null;
  }

  static List<LinksDetail> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <LinksDetail>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = LinksDetail.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, LinksDetail> mapFromJson(dynamic json) {
    final map = <String, LinksDetail>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = LinksDetail.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of LinksDetail-objects as value to a dart map
  static Map<String, List<LinksDetail>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<LinksDetail>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = LinksDetail.listFromJson(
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
    'url',
    'valid',
    'lastChecked',
    'modified',
    'usages',
    'hiddenUsages',
  };
}
