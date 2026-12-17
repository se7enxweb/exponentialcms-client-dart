//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CommercePrice {
  /// Returns a new [CommercePrice] instance.
  CommercePrice({
    required this.currency,
    required this.price,
    required this.incVat,
    required this.exVat,
    required this.vatPercent,
    required this.vatIncluded,
    required this.discountPercent,
    required this.discountIncVat,
    required this.discountExVat,
    required this.hasDiscount,
    required this.inCurrency,
  });

  String currency;

  /// The price as entered.
  num? price;

  num? incVat;

  num? exVat;

  num? vatPercent;

  /// The entered price includes VAT.
  bool vatIncluded;

  num? discountPercent;

  num? discountIncVat;

  num? discountExVat;

  bool hasDiscount;

  CommerceMoney? inCurrency;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CommercePrice &&
          other.currency == currency &&
          other.price == price &&
          other.incVat == incVat &&
          other.exVat == exVat &&
          other.vatPercent == vatPercent &&
          other.vatIncluded == vatIncluded &&
          other.discountPercent == discountPercent &&
          other.discountIncVat == discountIncVat &&
          other.discountExVat == discountExVat &&
          other.hasDiscount == hasDiscount &&
          other.inCurrency == inCurrency;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (currency.hashCode) +
      (price == null ? 0 : price!.hashCode) +
      (incVat == null ? 0 : incVat!.hashCode) +
      (exVat == null ? 0 : exVat!.hashCode) +
      (vatPercent == null ? 0 : vatPercent!.hashCode) +
      (vatIncluded.hashCode) +
      (discountPercent == null ? 0 : discountPercent!.hashCode) +
      (discountIncVat == null ? 0 : discountIncVat!.hashCode) +
      (discountExVat == null ? 0 : discountExVat!.hashCode) +
      (hasDiscount.hashCode) +
      (inCurrency == null ? 0 : inCurrency!.hashCode);

  @override
  String toString() =>
      'CommercePrice[currency=$currency, price=$price, incVat=$incVat, exVat=$exVat, vatPercent=$vatPercent, vatIncluded=$vatIncluded, discountPercent=$discountPercent, discountIncVat=$discountIncVat, discountExVat=$discountExVat, hasDiscount=$hasDiscount, inCurrency=$inCurrency]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'currency'] = this.currency;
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
    json[r'vatIncluded'] = this.vatIncluded;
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
    json[r'hasDiscount'] = this.hasDiscount;
    if (this.inCurrency != null) {
      json[r'inCurrency'] = this.inCurrency;
    } else {
      json[r'inCurrency'] = null;
    }
    return json;
  }

  /// Returns a new [CommercePrice] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CommercePrice? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CommercePrice[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CommercePrice[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CommercePrice(
        currency: mapValueOfType<String>(json, r'currency')!,
        price: json[r'price'] == null ? null : num.parse('${json[r'price']}'),
        incVat:
            json[r'incVat'] == null ? null : num.parse('${json[r'incVat']}'),
        exVat: json[r'exVat'] == null ? null : num.parse('${json[r'exVat']}'),
        vatPercent: json[r'vatPercent'] == null
            ? null
            : num.parse('${json[r'vatPercent']}'),
        vatIncluded: mapValueOfType<bool>(json, r'vatIncluded')!,
        discountPercent: json[r'discountPercent'] == null
            ? null
            : num.parse('${json[r'discountPercent']}'),
        discountIncVat: json[r'discountIncVat'] == null
            ? null
            : num.parse('${json[r'discountIncVat']}'),
        discountExVat: json[r'discountExVat'] == null
            ? null
            : num.parse('${json[r'discountExVat']}'),
        hasDiscount: mapValueOfType<bool>(json, r'hasDiscount')!,
        inCurrency: CommerceMoney.fromJson(json[r'inCurrency']),
      );
    }
    return null;
  }

  static List<CommercePrice> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CommercePrice>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CommercePrice.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CommercePrice> mapFromJson(dynamic json) {
    final map = <String, CommercePrice>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CommercePrice.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CommercePrice-objects as value to a dart map
  static Map<String, List<CommercePrice>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CommercePrice>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CommercePrice.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'currency',
    'price',
    'incVat',
    'exVat',
    'vatPercent',
    'vatIncluded',
    'discountPercent',
    'discountIncVat',
    'discountExVat',
    'hasDiscount',
    'inCurrency',
  };
}
