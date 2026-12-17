//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CommerceChoice {
  /// Returns a new [CommerceChoice] instance.
  CommerceChoice({
    required this.id,
    required this.value,
    required this.additionalPrice,
  });

  int id;

  String value;

  num? additionalPrice;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CommerceChoice &&
          other.id == id &&
          other.value == value &&
          other.additionalPrice == additionalPrice;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (value.hashCode) +
      (additionalPrice == null ? 0 : additionalPrice!.hashCode);

  @override
  String toString() =>
      'CommerceChoice[id=$id, value=$value, additionalPrice=$additionalPrice]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'value'] = this.value;
    if (this.additionalPrice != null) {
      json[r'additionalPrice'] = this.additionalPrice;
    } else {
      json[r'additionalPrice'] = null;
    }
    return json;
  }

  /// Returns a new [CommerceChoice] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CommerceChoice? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CommerceChoice[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CommerceChoice[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CommerceChoice(
        id: mapValueOfType<int>(json, r'id')!,
        value: mapValueOfType<String>(json, r'value')!,
        additionalPrice: json[r'additionalPrice'] == null
            ? null
            : num.parse('${json[r'additionalPrice']}'),
      );
    }
    return null;
  }

  static List<CommerceChoice> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CommerceChoice>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CommerceChoice.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CommerceChoice> mapFromJson(dynamic json) {
    final map = <String, CommerceChoice>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CommerceChoice.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CommerceChoice-objects as value to a dart map
  static Map<String, List<CommerceChoice>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CommerceChoice>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CommerceChoice.listFromJson(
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
    'value',
    'additionalPrice',
  };
}
