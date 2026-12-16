//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CurrencyPrice {
  /// Returns a new [CurrencyPrice] instance.
  CurrencyPrice({
    required this.currency,
    required this.value,
    required this.type,
  });

  String currency;

  num? value;

  int? type;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CurrencyPrice &&
          other.currency == currency &&
          other.value == value &&
          other.type == type;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (currency.hashCode) +
      (value == null ? 0 : value!.hashCode) +
      (type == null ? 0 : type!.hashCode);

  @override
  String toString() =>
      'CurrencyPrice[currency=$currency, value=$value, type=$type]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'currency'] = this.currency;
    if (this.value != null) {
      json[r'value'] = this.value;
    } else {
      json[r'value'] = null;
    }
    if (this.type != null) {
      json[r'type'] = this.type;
    } else {
      json[r'type'] = null;
    }
    return json;
  }

  /// Returns a new [CurrencyPrice] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CurrencyPrice? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CurrencyPrice[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CurrencyPrice[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CurrencyPrice(
        currency: mapValueOfType<String>(json, r'currency')!,
        value: json[r'value'] == null ? null : num.parse('${json[r'value']}'),
        type: mapValueOfType<int>(json, r'type'),
      );
    }
    return null;
  }

  static List<CurrencyPrice> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CurrencyPrice>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CurrencyPrice.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CurrencyPrice> mapFromJson(dynamic json) {
    final map = <String, CurrencyPrice>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CurrencyPrice.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CurrencyPrice-objects as value to a dart map
  static Map<String, List<CurrencyPrice>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CurrencyPrice>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CurrencyPrice.listFromJson(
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
    'value',
    'type',
  };
}
