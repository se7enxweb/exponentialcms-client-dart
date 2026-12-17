//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CommerceVatGroup {
  /// Returns a new [CommerceVatGroup] instance.
  CommerceVatGroup({
    required this.vatPercent,
    required this.totalExVat,
    required this.totalIncVat,
    required this.vat,
  });

  num? vatPercent;

  num? totalExVat;

  num? totalIncVat;

  num? vat;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CommerceVatGroup &&
          other.vatPercent == vatPercent &&
          other.totalExVat == totalExVat &&
          other.totalIncVat == totalIncVat &&
          other.vat == vat;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (vatPercent == null ? 0 : vatPercent!.hashCode) +
      (totalExVat == null ? 0 : totalExVat!.hashCode) +
      (totalIncVat == null ? 0 : totalIncVat!.hashCode) +
      (vat == null ? 0 : vat!.hashCode);

  @override
  String toString() =>
      'CommerceVatGroup[vatPercent=$vatPercent, totalExVat=$totalExVat, totalIncVat=$totalIncVat, vat=$vat]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.vatPercent != null) {
      json[r'vatPercent'] = this.vatPercent;
    } else {
      json[r'vatPercent'] = null;
    }
    if (this.totalExVat != null) {
      json[r'totalExVat'] = this.totalExVat;
    } else {
      json[r'totalExVat'] = null;
    }
    if (this.totalIncVat != null) {
      json[r'totalIncVat'] = this.totalIncVat;
    } else {
      json[r'totalIncVat'] = null;
    }
    if (this.vat != null) {
      json[r'vat'] = this.vat;
    } else {
      json[r'vat'] = null;
    }
    return json;
  }

  /// Returns a new [CommerceVatGroup] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CommerceVatGroup? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CommerceVatGroup[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CommerceVatGroup[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CommerceVatGroup(
        vatPercent: json[r'vatPercent'] == null
            ? null
            : num.parse('${json[r'vatPercent']}'),
        totalExVat: json[r'totalExVat'] == null
            ? null
            : num.parse('${json[r'totalExVat']}'),
        totalIncVat: json[r'totalIncVat'] == null
            ? null
            : num.parse('${json[r'totalIncVat']}'),
        vat: json[r'vat'] == null ? null : num.parse('${json[r'vat']}'),
      );
    }
    return null;
  }

  static List<CommerceVatGroup> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CommerceVatGroup>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CommerceVatGroup.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CommerceVatGroup> mapFromJson(dynamic json) {
    final map = <String, CommerceVatGroup>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CommerceVatGroup.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CommerceVatGroup-objects as value to a dart map
  static Map<String, List<CommerceVatGroup>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CommerceVatGroup>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CommerceVatGroup.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'vatPercent',
    'totalExVat',
    'totalIncVat',
    'vat',
  };
}
