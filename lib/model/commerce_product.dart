//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CommerceProduct {
  /// Returns a new [CommerceProduct] instance.
  CommerceProduct({
    required this.nodeId,
    required this.objectId,
    required this.parentNodeId,
    required this.name,
    required this.classIdentifier,
    required this.urlAlias,
    required this.published,
    required this.price,
    required this.hasOptions,
  });

  int nodeId;

  int objectId;

  int parentNodeId;

  String name;

  String classIdentifier;

  String urlAlias;

  String? published;

  CommercePrice? price;

  bool hasOptions;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CommerceProduct &&
          other.nodeId == nodeId &&
          other.objectId == objectId &&
          other.parentNodeId == parentNodeId &&
          other.name == name &&
          other.classIdentifier == classIdentifier &&
          other.urlAlias == urlAlias &&
          other.published == published &&
          other.price == price &&
          other.hasOptions == hasOptions;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (nodeId.hashCode) +
      (objectId.hashCode) +
      (parentNodeId.hashCode) +
      (name.hashCode) +
      (classIdentifier.hashCode) +
      (urlAlias.hashCode) +
      (published == null ? 0 : published!.hashCode) +
      (price == null ? 0 : price!.hashCode) +
      (hasOptions.hashCode);

  @override
  String toString() =>
      'CommerceProduct[nodeId=$nodeId, objectId=$objectId, parentNodeId=$parentNodeId, name=$name, classIdentifier=$classIdentifier, urlAlias=$urlAlias, published=$published, price=$price, hasOptions=$hasOptions]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'nodeId'] = this.nodeId;
    json[r'objectId'] = this.objectId;
    json[r'parentNodeId'] = this.parentNodeId;
    json[r'name'] = this.name;
    json[r'classIdentifier'] = this.classIdentifier;
    json[r'urlAlias'] = this.urlAlias;
    if (this.published != null) {
      json[r'published'] = this.published;
    } else {
      json[r'published'] = null;
    }
    if (this.price != null) {
      json[r'price'] = this.price;
    } else {
      json[r'price'] = null;
    }
    json[r'hasOptions'] = this.hasOptions;
    return json;
  }

  /// Returns a new [CommerceProduct] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CommerceProduct? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CommerceProduct[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CommerceProduct[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CommerceProduct(
        nodeId: mapValueOfType<int>(json, r'nodeId')!,
        objectId: mapValueOfType<int>(json, r'objectId')!,
        parentNodeId: mapValueOfType<int>(json, r'parentNodeId')!,
        name: mapValueOfType<String>(json, r'name')!,
        classIdentifier: mapValueOfType<String>(json, r'classIdentifier')!,
        urlAlias: mapValueOfType<String>(json, r'urlAlias')!,
        published: mapValueOfType<String>(json, r'published'),
        price: CommercePrice.fromJson(json[r'price']),
        hasOptions: mapValueOfType<bool>(json, r'hasOptions')!,
      );
    }
    return null;
  }

  static List<CommerceProduct> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CommerceProduct>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CommerceProduct.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CommerceProduct> mapFromJson(dynamic json) {
    final map = <String, CommerceProduct>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CommerceProduct.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CommerceProduct-objects as value to a dart map
  static Map<String, List<CommerceProduct>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CommerceProduct>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CommerceProduct.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'nodeId',
    'objectId',
    'parentNodeId',
    'name',
    'classIdentifier',
    'urlAlias',
    'published',
    'price',
    'hasOptions',
  };
}
