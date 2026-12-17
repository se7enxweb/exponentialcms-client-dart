//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CommerceTotals {
  /// Returns a new [CommerceTotals] instance.
  CommerceTotals({
    required this.lines,
    required this.quantity,
    required this.totalIncVat,
    required this.totalExVat,
    required this.vat,
    required this.shippingIncVat,
    required this.shippingExVat,
  });

  int lines;

  int quantity;

  /// Lines and shipping.
  num? totalIncVat;

  num? totalExVat;

  num? vat;

  /// By the shipping handler (shop.ini); null: none.
  num? shippingIncVat;

  num? shippingExVat;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CommerceTotals &&
          other.lines == lines &&
          other.quantity == quantity &&
          other.totalIncVat == totalIncVat &&
          other.totalExVat == totalExVat &&
          other.vat == vat &&
          other.shippingIncVat == shippingIncVat &&
          other.shippingExVat == shippingExVat;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (lines.hashCode) +
      (quantity.hashCode) +
      (totalIncVat == null ? 0 : totalIncVat!.hashCode) +
      (totalExVat == null ? 0 : totalExVat!.hashCode) +
      (vat == null ? 0 : vat!.hashCode) +
      (shippingIncVat == null ? 0 : shippingIncVat!.hashCode) +
      (shippingExVat == null ? 0 : shippingExVat!.hashCode);

  @override
  String toString() =>
      'CommerceTotals[lines=$lines, quantity=$quantity, totalIncVat=$totalIncVat, totalExVat=$totalExVat, vat=$vat, shippingIncVat=$shippingIncVat, shippingExVat=$shippingExVat]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'lines'] = this.lines;
    json[r'quantity'] = this.quantity;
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
    if (this.vat != null) {
      json[r'vat'] = this.vat;
    } else {
      json[r'vat'] = null;
    }
    if (this.shippingIncVat != null) {
      json[r'shippingIncVat'] = this.shippingIncVat;
    } else {
      json[r'shippingIncVat'] = null;
    }
    if (this.shippingExVat != null) {
      json[r'shippingExVat'] = this.shippingExVat;
    } else {
      json[r'shippingExVat'] = null;
    }
    return json;
  }

  /// Returns a new [CommerceTotals] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CommerceTotals? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CommerceTotals[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CommerceTotals[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CommerceTotals(
        lines: mapValueOfType<int>(json, r'lines')!,
        quantity: mapValueOfType<int>(json, r'quantity')!,
        totalIncVat: json[r'totalIncVat'] == null
            ? null
            : num.parse('${json[r'totalIncVat']}'),
        totalExVat: json[r'totalExVat'] == null
            ? null
            : num.parse('${json[r'totalExVat']}'),
        vat: json[r'vat'] == null ? null : num.parse('${json[r'vat']}'),
        shippingIncVat: json[r'shippingIncVat'] == null
            ? null
            : num.parse('${json[r'shippingIncVat']}'),
        shippingExVat: json[r'shippingExVat'] == null
            ? null
            : num.parse('${json[r'shippingExVat']}'),
      );
    }
    return null;
  }

  static List<CommerceTotals> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CommerceTotals>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CommerceTotals.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CommerceTotals> mapFromJson(dynamic json) {
    final map = <String, CommerceTotals>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CommerceTotals.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CommerceTotals-objects as value to a dart map
  static Map<String, List<CommerceTotals>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CommerceTotals>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CommerceTotals.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'lines',
    'quantity',
    'totalIncVat',
    'totalExVat',
    'vat',
    'shippingIncVat',
    'shippingExVat',
  };
}
