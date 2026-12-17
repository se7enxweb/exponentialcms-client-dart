//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class AuditChain {
  /// Returns a new [AuditChain] instance.
  AuditChain({
    required this.channel,
    required this.result,
    required this.files,
    required this.firstBreak,
    required this.verifiedAt,
    required this.partial,
  });

  String channel;

  /// ok, broken or unchecked (from the last exp:audit verify).
  String result;

  int files;

  String firstBreak;

  String verifiedAt;

  bool partial;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AuditChain &&
          other.channel == channel &&
          other.result == result &&
          other.files == files &&
          other.firstBreak == firstBreak &&
          other.verifiedAt == verifiedAt &&
          other.partial == partial;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (channel.hashCode) +
      (result.hashCode) +
      (files.hashCode) +
      (firstBreak.hashCode) +
      (verifiedAt.hashCode) +
      (partial.hashCode);

  @override
  String toString() =>
      'AuditChain[channel=$channel, result=$result, files=$files, firstBreak=$firstBreak, verifiedAt=$verifiedAt, partial=$partial]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'channel'] = this.channel;
    json[r'result'] = this.result;
    json[r'files'] = this.files;
    json[r'firstBreak'] = this.firstBreak;
    json[r'verifiedAt'] = this.verifiedAt;
    json[r'partial'] = this.partial;
    return json;
  }

  /// Returns a new [AuditChain] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AuditChain? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "AuditChain[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "AuditChain[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AuditChain(
        channel: mapValueOfType<String>(json, r'channel')!,
        result: mapValueOfType<String>(json, r'result')!,
        files: mapValueOfType<int>(json, r'files')!,
        firstBreak: mapValueOfType<String>(json, r'firstBreak')!,
        verifiedAt: mapValueOfType<String>(json, r'verifiedAt')!,
        partial: mapValueOfType<bool>(json, r'partial')!,
      );
    }
    return null;
  }

  static List<AuditChain> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AuditChain>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AuditChain.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AuditChain> mapFromJson(dynamic json) {
    final map = <String, AuditChain>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AuditChain.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AuditChain-objects as value to a dart map
  static Map<String, List<AuditChain>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<AuditChain>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AuditChain.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'channel',
    'result',
    'files',
    'firstBreak',
    'verifiedAt',
    'partial',
  };
}
