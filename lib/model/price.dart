//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class Price {
  /// Returns a new [Price] instance.
  Price({
    required this.price,
    required this.incVat,
    required this.exVat,
    required this.vatPercent,
    required this.hasDiscount,
    required this.discountPercent,
    required this.discountIncVat,
    required this.discountExVat,
  });

  num? price;

  num? incVat;

  num? exVat;

  num? vatPercent;

  /// Whether a discount of the reader applies (eZDiscount rules).
  bool? hasDiscount;

  /// The reader's discount in percent; 0 without one.
  num? discountPercent;

  /// The price with VAT after the reader's discount.
  num? discountIncVat;

  /// The price without VAT after the reader's discount.
  num? discountExVat;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Price &&
          other.price == price &&
          other.incVat == incVat &&
          other.exVat == exVat &&
          other.vatPercent == vatPercent &&
          other.hasDiscount == hasDiscount &&
          other.discountPercent == discountPercent &&
          other.discountIncVat == discountIncVat &&
          other.discountExVat == discountExVat;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (price == null ? 0 : price!.hashCode) +
      (incVat == null ? 0 : incVat!.hashCode) +
      (exVat == null ? 0 : exVat!.hashCode) +
      (vatPercent == null ? 0 : vatPercent!.hashCode) +
      (hasDiscount == null ? 0 : hasDiscount!.hashCode) +
      (discountPercent == null ? 0 : discountPercent!.hashCode) +
      (discountIncVat == null ? 0 : discountIncVat!.hashCode) +
      (discountExVat == null ? 0 : discountExVat!.hashCode);

  @override
  String toString() =>
      'Price[price=$price, incVat=$incVat, exVat=$exVat, vatPercent=$vatPercent, hasDiscount=$hasDiscount, discountPercent=$discountPercent, discountIncVat=$discountIncVat, discountExVat=$discountExVat]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.price != null) {
      json[r'price'] = this.price;
    } else {
      json[r'price'] = null;
    }
    if (this.incVat != null) {
      json[r'incVat'] = this.incVat;
    } else {
      json[r'incVat'] = null;
    }
    if (this.exVat != null) {
      json[r'exVat'] = this.exVat;
    } else {
      json[r'exVat'] = null;
    }
    if (this.vatPercent != null) {
      json[r'vatPercent'] = this.vatPercent;
    } else {
      json[r'vatPercent'] = null;
    }
    if (this.hasDiscount != null) {
      json[r'hasDiscount'] = this.hasDiscount;
    } else {
      json[r'hasDiscount'] = null;
    }
    if (this.discountPercent != null) {
      json[r'discountPercent'] = this.discountPercent;
    } else {
      json[r'discountPercent'] = null;
    }
    if (this.discountIncVat != null) {
      json[r'discountIncVat'] = this.discountIncVat;
    } else {
      json[r'discountIncVat'] = null;
    }
    if (this.discountExVat != null) {
      json[r'discountExVat'] = this.discountExVat;
    } else {
      json[r'discountExVat'] = null;
    }
    return json;
  }

  /// Returns a new [Price] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Price? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "Price[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "Price[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return Price(
        price: json[r'price'] == null ? null : num.parse('${json[r'price']}'),
        incVat:
            json[r'incVat'] == null ? null : num.parse('${json[r'incVat']}'),
        exVat: json[r'exVat'] == null ? null : num.parse('${json[r'exVat']}'),
        vatPercent: json[r'vatPercent'] == null
            ? null
            : num.parse('${json[r'vatPercent']}'),
        hasDiscount: mapValueOfType<bool>(json, r'hasDiscount'),
        discountPercent: json[r'discountPercent'] == null
            ? null
            : num.parse('${json[r'discountPercent']}'),
        discountIncVat: json[r'discountIncVat'] == null
            ? null
            : num.parse('${json[r'discountIncVat']}'),
        discountExVat: json[r'discountExVat'] == null
            ? null
            : num.parse('${json[r'discountExVat']}'),
      );
    }
    return null;
  }

  static List<Price> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <Price>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Price.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Price> mapFromJson(dynamic json) {
    final map = <String, Price>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Price.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Price-objects as value to a dart map
  static Map<String, List<Price>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<Price>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Price.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'price',
    'incVat',
    'exVat',
    'vatPercent',
    'hasDiscount',
    'discountPercent',
    'discountIncVat',
    'discountExVat',
  };
}
