//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CommerceOrderItem {
  /// Returns a new [CommerceOrderItem] instance.
  CommerceOrderItem({
    required this.type,
    required this.description,
    required this.priceIncVat,
    required this.priceExVat,
    required this.vatPercent,
  });

  /// shipping, discount ...
  String type;

  String description;

  num? priceIncVat;

  num? priceExVat;

  num? vatPercent;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CommerceOrderItem &&
          other.type == type &&
          other.description == description &&
          other.priceIncVat == priceIncVat &&
          other.priceExVat == priceExVat &&
          other.vatPercent == vatPercent;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (type.hashCode) +
      (description.hashCode) +
      (priceIncVat == null ? 0 : priceIncVat!.hashCode) +
      (priceExVat == null ? 0 : priceExVat!.hashCode) +
      (vatPercent == null ? 0 : vatPercent!.hashCode);

  @override
  String toString() =>
      'CommerceOrderItem[type=$type, description=$description, priceIncVat=$priceIncVat, priceExVat=$priceExVat, vatPercent=$vatPercent]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'type'] = this.type;
    json[r'description'] = this.description;
    if (this.priceIncVat != null) {
      json[r'priceIncVat'] = this.priceIncVat;
    } else {
      json[r'priceIncVat'] = null;
    }
    if (this.priceExVat != null) {
      json[r'priceExVat'] = this.priceExVat;
    } else {
      json[r'priceExVat'] = null;
    }
    if (this.vatPercent != null) {
      json[r'vatPercent'] = this.vatPercent;
    } else {
      json[r'vatPercent'] = null;
    }
    return json;
  }

  /// Returns a new [CommerceOrderItem] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CommerceOrderItem? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CommerceOrderItem[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CommerceOrderItem[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CommerceOrderItem(
        type: mapValueOfType<String>(json, r'type')!,
        description: mapValueOfType<String>(json, r'description')!,
        priceIncVat: json[r'priceIncVat'] == null
            ? null
            : num.parse('${json[r'priceIncVat']}'),
        priceExVat: json[r'priceExVat'] == null
            ? null
            : num.parse('${json[r'priceExVat']}'),
        vatPercent: json[r'vatPercent'] == null
            ? null
            : num.parse('${json[r'vatPercent']}'),
      );
    }
    return null;
  }

  static List<CommerceOrderItem> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CommerceOrderItem>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CommerceOrderItem.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CommerceOrderItem> mapFromJson(dynamic json) {
    final map = <String, CommerceOrderItem>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CommerceOrderItem.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CommerceOrderItem-objects as value to a dart map
  static Map<String, List<CommerceOrderItem>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CommerceOrderItem>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CommerceOrderItem.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'type',
    'description',
    'priceIncVat',
    'priceExVat',
    'vatPercent',
  };
}
