//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CommerceBasketUpdateRequest {
  /// Returns a new [CommerceBasketUpdateRequest] instance.
  CommerceBasketUpdateRequest({
    this.quantity,
    this.options,
  });

  /// Minimum value: 0
  /// Maximum value: 10000
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? quantity;

  /// Option attribute id => choice id (ezoption, ezmultioption: choice ids by group).
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  Object? options;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CommerceBasketUpdateRequest &&
          other.quantity == quantity &&
          other.options == options;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (quantity == null ? 0 : quantity!.hashCode) +
      (options == null ? 0 : options!.hashCode);

  @override
  String toString() =>
      'CommerceBasketUpdateRequest[quantity=$quantity, options=$options]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.quantity != null) {
      json[r'quantity'] = this.quantity;
    } else {
      json[r'quantity'] = null;
    }
    if (this.options != null) {
      json[r'options'] = this.options;
    } else {
      json[r'options'] = null;
    }
    return json;
  }

  /// Returns a new [CommerceBasketUpdateRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CommerceBasketUpdateRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CommerceBasketUpdateRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CommerceBasketUpdateRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CommerceBasketUpdateRequest(
        quantity: mapValueOfType<int>(json, r'quantity'),
        options: mapValueOfType<Object>(json, r'options'),
      );
    }
    return null;
  }

  static List<CommerceBasketUpdateRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CommerceBasketUpdateRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CommerceBasketUpdateRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CommerceBasketUpdateRequest> mapFromJson(dynamic json) {
    final map = <String, CommerceBasketUpdateRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CommerceBasketUpdateRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CommerceBasketUpdateRequest-objects as value to a dart map
  static Map<String, List<CommerceBasketUpdateRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CommerceBasketUpdateRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CommerceBasketUpdateRequest.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{};
}
