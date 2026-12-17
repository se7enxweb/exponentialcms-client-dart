//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CommerceBasket {
  /// Returns a new [CommerceBasket] instance.
  CommerceBasket({
    required this.token,
    required this.currency,
    this.lines = const [],
    this.vat = const [],
    required this.totals,
    required this.vatKnown,
    required this.checkoutOrderId,
  });

  /// Only from commerce.basket.create for an anonymous client: send it back in the header X-Exponential-Basket.
  String? token;

  String currency;

  List<CommerceLine> lines;

  List<CommerceVatGroup> vat;

  CommerceTotals totals;

  /// The VAT is known (a dynamic VAT needs the buyer's country).
  bool vatKnown;

  /// The temporary order of a running checkout.
  int? checkoutOrderId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CommerceBasket &&
          other.token == token &&
          other.currency == currency &&
          _deepEquality.equals(other.lines, lines) &&
          _deepEquality.equals(other.vat, vat) &&
          other.totals == totals &&
          other.vatKnown == vatKnown &&
          other.checkoutOrderId == checkoutOrderId;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (token == null ? 0 : token!.hashCode) +
      (currency.hashCode) +
      (lines.hashCode) +
      (vat.hashCode) +
      (totals.hashCode) +
      (vatKnown.hashCode) +
      (checkoutOrderId == null ? 0 : checkoutOrderId!.hashCode);

  @override
  String toString() =>
      'CommerceBasket[token=$token, currency=$currency, lines=$lines, vat=$vat, totals=$totals, vatKnown=$vatKnown, checkoutOrderId=$checkoutOrderId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.token != null) {
      json[r'token'] = this.token;
    } else {
      json[r'token'] = null;
    }
    json[r'currency'] = this.currency;
    json[r'lines'] = this.lines;
    json[r'vat'] = this.vat;
    json[r'totals'] = this.totals;
    json[r'vatKnown'] = this.vatKnown;
    if (this.checkoutOrderId != null) {
      json[r'checkoutOrderId'] = this.checkoutOrderId;
    } else {
      json[r'checkoutOrderId'] = null;
    }
    return json;
  }

  /// Returns a new [CommerceBasket] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CommerceBasket? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CommerceBasket[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CommerceBasket[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CommerceBasket(
        token: mapValueOfType<String>(json, r'token'),
        currency: mapValueOfType<String>(json, r'currency')!,
        lines: CommerceLine.listFromJson(json[r'lines']),
        vat: CommerceVatGroup.listFromJson(json[r'vat']),
        totals: CommerceTotals.fromJson(json[r'totals'])!,
        vatKnown: mapValueOfType<bool>(json, r'vatKnown')!,
        checkoutOrderId: mapValueOfType<int>(json, r'checkoutOrderId'),
      );
    }
    return null;
  }

  static List<CommerceBasket> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CommerceBasket>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CommerceBasket.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CommerceBasket> mapFromJson(dynamic json) {
    final map = <String, CommerceBasket>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CommerceBasket.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CommerceBasket-objects as value to a dart map
  static Map<String, List<CommerceBasket>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CommerceBasket>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CommerceBasket.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'token',
    'currency',
    'lines',
    'vat',
    'totals',
    'vatKnown',
    'checkoutOrderId',
  };
}
