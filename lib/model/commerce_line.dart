//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CommerceLine {
  /// Returns a new [CommerceLine] instance.
  CommerceLine({
    required this.id,
    required this.objectId,
    required this.nodeId,
    required this.name,
    required this.count,
    required this.unitIncVat,
    required this.unitExVat,
    required this.vatPercent,
    required this.discountPercent,
    required this.totalIncVat,
    required this.totalExVat,
    this.options = const [],
  });

  int id;

  int objectId;

  int? nodeId;

  String name;

  int count;

  num? unitIncVat;

  num? unitExVat;

  num? vatPercent;

  num? discountPercent;

  num? totalIncVat;

  num? totalExVat;

  List<CommerceLineOption> options;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CommerceLine &&
          other.id == id &&
          other.objectId == objectId &&
          other.nodeId == nodeId &&
          other.name == name &&
          other.count == count &&
          other.unitIncVat == unitIncVat &&
          other.unitExVat == unitExVat &&
          other.vatPercent == vatPercent &&
          other.discountPercent == discountPercent &&
          other.totalIncVat == totalIncVat &&
          other.totalExVat == totalExVat &&
          _deepEquality.equals(other.options, options);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (objectId.hashCode) +
      (nodeId == null ? 0 : nodeId!.hashCode) +
      (name.hashCode) +
      (count.hashCode) +
      (unitIncVat == null ? 0 : unitIncVat!.hashCode) +
      (unitExVat == null ? 0 : unitExVat!.hashCode) +
      (vatPercent == null ? 0 : vatPercent!.hashCode) +
      (discountPercent == null ? 0 : discountPercent!.hashCode) +
      (totalIncVat == null ? 0 : totalIncVat!.hashCode) +
      (totalExVat == null ? 0 : totalExVat!.hashCode) +
      (options.hashCode);

  @override
  String toString() =>
      'CommerceLine[id=$id, objectId=$objectId, nodeId=$nodeId, name=$name, count=$count, unitIncVat=$unitIncVat, unitExVat=$unitExVat, vatPercent=$vatPercent, discountPercent=$discountPercent, totalIncVat=$totalIncVat, totalExVat=$totalExVat, options=$options]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'objectId'] = this.objectId;
    if (this.nodeId != null) {
      json[r'nodeId'] = this.nodeId;
    } else {
      json[r'nodeId'] = null;
    }
    json[r'name'] = this.name;
    json[r'count'] = this.count;
    if (this.unitIncVat != null) {
      json[r'unitIncVat'] = this.unitIncVat;
    } else {
      json[r'unitIncVat'] = null;
    }
    if (this.unitExVat != null) {
      json[r'unitExVat'] = this.unitExVat;
    } else {
      json[r'unitExVat'] = null;
    }
    if (this.vatPercent != null) {
      json[r'vatPercent'] = this.vatPercent;
    } else {
      json[r'vatPercent'] = null;
    }
    if (this.discountPercent != null) {
      json[r'discountPercent'] = this.discountPercent;
    } else {
      json[r'discountPercent'] = null;
    }
    if (this.totalIncVat != null) {
      json[r'totalIncVat'] = this.totalIncVat;
    } else {
      json[r'totalIncVat'] = null;
    }
    if (this.totalExVat != null) {
      json[r'totalExVat'] = this.totalExVat;
    } else {
      json[r'totalExVat'] = null;
    }
    json[r'options'] = this.options;
    return json;
  }

  /// Returns a new [CommerceLine] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CommerceLine? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CommerceLine[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CommerceLine[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CommerceLine(
        id: mapValueOfType<int>(json, r'id')!,
        objectId: mapValueOfType<int>(json, r'objectId')!,
        nodeId: mapValueOfType<int>(json, r'nodeId'),
        name: mapValueOfType<String>(json, r'name')!,
        count: mapValueOfType<int>(json, r'count')!,
        unitIncVat: json[r'unitIncVat'] == null
            ? null
            : num.parse('${json[r'unitIncVat']}'),
        unitExVat: json[r'unitExVat'] == null
            ? null
            : num.parse('${json[r'unitExVat']}'),
        vatPercent: json[r'vatPercent'] == null
            ? null
            : num.parse('${json[r'vatPercent']}'),
        discountPercent: json[r'discountPercent'] == null
            ? null
            : num.parse('${json[r'discountPercent']}'),
        totalIncVat: json[r'totalIncVat'] == null
            ? null
            : num.parse('${json[r'totalIncVat']}'),
        totalExVat: json[r'totalExVat'] == null
            ? null
            : num.parse('${json[r'totalExVat']}'),
        options: CommerceLineOption.listFromJson(json[r'options']),
      );
    }
    return null;
  }

  static List<CommerceLine> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CommerceLine>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CommerceLine.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CommerceLine> mapFromJson(dynamic json) {
    final map = <String, CommerceLine>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CommerceLine.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CommerceLine-objects as value to a dart map
  static Map<String, List<CommerceLine>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CommerceLine>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CommerceLine.listFromJson(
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
    'objectId',
    'nodeId',
    'name',
    'count',
    'unitIncVat',
    'unitExVat',
    'vatPercent',
    'discountPercent',
    'totalIncVat',
    'totalExVat',
    'options',
  };
}
