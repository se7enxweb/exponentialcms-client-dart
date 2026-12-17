//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CommerceProductDetail {
  /// Returns a new [CommerceProductDetail] instance.
  CommerceProductDetail({
    required this.nodeId,
    required this.objectId,
    required this.parentNodeId,
    required this.name,
    required this.classIdentifier,
    required this.urlAlias,
    required this.published,
    required this.price,
    required this.hasOptions,
    required this.number,
    required this.fields,
    this.options = const [],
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

  /// The product number (attribute product_number).
  String? number;

  /// Text, number and rich text fields as plain text, by attribute identifier.
  Object fields;

  List<CommerceOption> options;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CommerceProductDetail &&
          other.nodeId == nodeId &&
          other.objectId == objectId &&
          other.parentNodeId == parentNodeId &&
          other.name == name &&
          other.classIdentifier == classIdentifier &&
          other.urlAlias == urlAlias &&
          other.published == published &&
          other.price == price &&
          other.hasOptions == hasOptions &&
          other.number == number &&
          other.fields == fields &&
          _deepEquality.equals(other.options, options);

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
      (hasOptions.hashCode) +
      (number == null ? 0 : number!.hashCode) +
      (fields.hashCode) +
      (options.hashCode);

  @override
  String toString() =>
      'CommerceProductDetail[nodeId=$nodeId, objectId=$objectId, parentNodeId=$parentNodeId, name=$name, classIdentifier=$classIdentifier, urlAlias=$urlAlias, published=$published, price=$price, hasOptions=$hasOptions, number=$number, fields=$fields, options=$options]';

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
    if (this.number != null) {
      json[r'number'] = this.number;
    } else {
      json[r'number'] = null;
    }
    json[r'fields'] = this.fields;
    json[r'options'] = this.options;
    return json;
  }

  /// Returns a new [CommerceProductDetail] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CommerceProductDetail? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CommerceProductDetail[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CommerceProductDetail[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CommerceProductDetail(
        nodeId: mapValueOfType<int>(json, r'nodeId')!,
        objectId: mapValueOfType<int>(json, r'objectId')!,
        parentNodeId: mapValueOfType<int>(json, r'parentNodeId')!,
        name: mapValueOfType<String>(json, r'name')!,
        classIdentifier: mapValueOfType<String>(json, r'classIdentifier')!,
        urlAlias: mapValueOfType<String>(json, r'urlAlias')!,
        published: mapValueOfType<String>(json, r'published'),
        price: CommercePrice.fromJson(json[r'price']),
        hasOptions: mapValueOfType<bool>(json, r'hasOptions')!,
        number: mapValueOfType<String>(json, r'number'),
        fields: mapValueOfType<Object>(json, r'fields')!,
        options: CommerceOption.listFromJson(json[r'options']),
      );
    }
    return null;
  }

  static List<CommerceProductDetail> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CommerceProductDetail>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CommerceProductDetail.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CommerceProductDetail> mapFromJson(dynamic json) {
    final map = <String, CommerceProductDetail>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CommerceProductDetail.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CommerceProductDetail-objects as value to a dart map
  static Map<String, List<CommerceProductDetail>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CommerceProductDetail>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CommerceProductDetail.listFromJson(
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
    'number',
    'fields',
    'options',
  };
}
