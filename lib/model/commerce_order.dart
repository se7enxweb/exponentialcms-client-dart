//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CommerceOrder {
  /// Returns a new [CommerceOrder] instance.
  CommerceOrder({
    required this.id,
    required this.orderNr,
    required this.created,
    required this.status,
    required this.statusModified,
    required this.archived,
    required this.currency,
    required this.totalIncVat,
    required this.totalExVat,
  });

  int id;

  int orderNr;

  String? created;

  String status;

  String? statusModified;

  bool archived;

  String currency;

  num? totalIncVat;

  num? totalExVat;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CommerceOrder &&
          other.id == id &&
          other.orderNr == orderNr &&
          other.created == created &&
          other.status == status &&
          other.statusModified == statusModified &&
          other.archived == archived &&
          other.currency == currency &&
          other.totalIncVat == totalIncVat &&
          other.totalExVat == totalExVat;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (orderNr.hashCode) +
      (created == null ? 0 : created!.hashCode) +
      (status.hashCode) +
      (statusModified == null ? 0 : statusModified!.hashCode) +
      (archived.hashCode) +
      (currency.hashCode) +
      (totalIncVat == null ? 0 : totalIncVat!.hashCode) +
      (totalExVat == null ? 0 : totalExVat!.hashCode);

  @override
  String toString() =>
      'CommerceOrder[id=$id, orderNr=$orderNr, created=$created, status=$status, statusModified=$statusModified, archived=$archived, currency=$currency, totalIncVat=$totalIncVat, totalExVat=$totalExVat]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'orderNr'] = this.orderNr;
    if (this.created != null) {
      json[r'created'] = this.created;
    } else {
      json[r'created'] = null;
    }
    json[r'status'] = this.status;
    if (this.statusModified != null) {
      json[r'statusModified'] = this.statusModified;
    } else {
      json[r'statusModified'] = null;
    }
    json[r'archived'] = this.archived;
    json[r'currency'] = this.currency;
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
    return json;
  }

  /// Returns a new [CommerceOrder] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CommerceOrder? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CommerceOrder[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CommerceOrder[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CommerceOrder(
        id: mapValueOfType<int>(json, r'id')!,
        orderNr: mapValueOfType<int>(json, r'orderNr')!,
        created: mapValueOfType<String>(json, r'created'),
        status: mapValueOfType<String>(json, r'status')!,
        statusModified: mapValueOfType<String>(json, r'statusModified'),
        archived: mapValueOfType<bool>(json, r'archived')!,
        currency: mapValueOfType<String>(json, r'currency')!,
        totalIncVat: json[r'totalIncVat'] == null
            ? null
            : num.parse('${json[r'totalIncVat']}'),
        totalExVat: json[r'totalExVat'] == null
            ? null
            : num.parse('${json[r'totalExVat']}'),
      );
    }
    return null;
  }

  static List<CommerceOrder> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CommerceOrder>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CommerceOrder.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CommerceOrder> mapFromJson(dynamic json) {
    final map = <String, CommerceOrder>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CommerceOrder.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CommerceOrder-objects as value to a dart map
  static Map<String, List<CommerceOrder>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CommerceOrder>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CommerceOrder.listFromJson(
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
    'orderNr',
    'created',
    'status',
    'statusModified',
    'archived',
    'currency',
    'totalIncVat',
    'totalExVat',
  };
}
