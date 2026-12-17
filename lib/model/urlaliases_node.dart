//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class UrlaliasesNode {
  /// Returns a new [UrlaliasesNode] instance.
  UrlaliasesNode({
    required this.nodeId,
    this.names = const [],
    required this.total,
    required this.offset,
    required this.limit,
    this.aliases = const [],
  });

  int nodeId;

  List<UrlaliasesName> names;

  /// The number of custom aliases.
  int total;

  int offset;

  int limit;

  List<UrlaliasesAlias> aliases;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UrlaliasesNode &&
          other.nodeId == nodeId &&
          _deepEquality.equals(other.names, names) &&
          other.total == total &&
          other.offset == offset &&
          other.limit == limit &&
          _deepEquality.equals(other.aliases, aliases);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (nodeId.hashCode) +
      (names.hashCode) +
      (total.hashCode) +
      (offset.hashCode) +
      (limit.hashCode) +
      (aliases.hashCode);

  @override
  String toString() =>
      'UrlaliasesNode[nodeId=$nodeId, names=$names, total=$total, offset=$offset, limit=$limit, aliases=$aliases]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'nodeId'] = this.nodeId;
    json[r'names'] = this.names;
    json[r'total'] = this.total;
    json[r'offset'] = this.offset;
    json[r'limit'] = this.limit;
    json[r'aliases'] = this.aliases;
    return json;
  }

  /// Returns a new [UrlaliasesNode] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static UrlaliasesNode? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "UrlaliasesNode[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "UrlaliasesNode[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return UrlaliasesNode(
        nodeId: mapValueOfType<int>(json, r'nodeId')!,
        names: UrlaliasesName.listFromJson(json[r'names']),
        total: mapValueOfType<int>(json, r'total')!,
        offset: mapValueOfType<int>(json, r'offset')!,
        limit: mapValueOfType<int>(json, r'limit')!,
        aliases: UrlaliasesAlias.listFromJson(json[r'aliases']),
      );
    }
    return null;
  }

  static List<UrlaliasesNode> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <UrlaliasesNode>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UrlaliasesNode.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, UrlaliasesNode> mapFromJson(dynamic json) {
    final map = <String, UrlaliasesNode>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = UrlaliasesNode.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of UrlaliasesNode-objects as value to a dart map
  static Map<String, List<UrlaliasesNode>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<UrlaliasesNode>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = UrlaliasesNode.listFromJson(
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
    'names',
    'total',
    'offset',
    'limit',
    'aliases',
  };
}
