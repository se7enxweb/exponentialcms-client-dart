//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CommerceWishlistItem {
  /// Returns a new [CommerceWishlistItem] instance.
  CommerceWishlistItem({
    required this.id,
    required this.objectId,
    required this.nodeId,
    required this.name,
    required this.count,
    this.options = const [],
    required this.price,
  });

  int id;

  int objectId;

  int? nodeId;

  String name;

  /// How many the list keeps of it (the wish list page's count field).
  int count;

  List<CommerceLineOption> options;

  CommercePrice? price;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CommerceWishlistItem &&
          other.id == id &&
          other.objectId == objectId &&
          other.nodeId == nodeId &&
          other.name == name &&
          other.count == count &&
          _deepEquality.equals(other.options, options) &&
          other.price == price;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (objectId.hashCode) +
      (nodeId == null ? 0 : nodeId!.hashCode) +
      (name.hashCode) +
      (count.hashCode) +
      (options.hashCode) +
      (price == null ? 0 : price!.hashCode);

  @override
  String toString() =>
      'CommerceWishlistItem[id=$id, objectId=$objectId, nodeId=$nodeId, name=$name, count=$count, options=$options, price=$price]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'objectId'] = this.objectId;
    if (this.nodeId != null) {
      json[r'nodeId'] = this.nodeId;
    } else {
      json[r'nodeId'] = null;
    }
    json[r'name'] = this.name;
    json[r'count'] = this.count;
    json[r'options'] = this.options;
    if (this.price != null) {
      json[r'price'] = this.price;
    } else {
      json[r'price'] = null;
    }
    return json;
  }

  /// Returns a new [CommerceWishlistItem] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CommerceWishlistItem? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CommerceWishlistItem[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CommerceWishlistItem[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CommerceWishlistItem(
        id: mapValueOfType<int>(json, r'id')!,
        objectId: mapValueOfType<int>(json, r'objectId')!,
        nodeId: mapValueOfType<int>(json, r'nodeId'),
        name: mapValueOfType<String>(json, r'name')!,
        count: mapValueOfType<int>(json, r'count')!,
        options: CommerceLineOption.listFromJson(json[r'options']),
        price: CommercePrice.fromJson(json[r'price']),
      );
    }
    return null;
  }

  static List<CommerceWishlistItem> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CommerceWishlistItem>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CommerceWishlistItem.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CommerceWishlistItem> mapFromJson(dynamic json) {
    final map = <String, CommerceWishlistItem>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CommerceWishlistItem.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CommerceWishlistItem-objects as value to a dart map
  static Map<String, List<CommerceWishlistItem>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CommerceWishlistItem>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CommerceWishlistItem.listFromJson(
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
    'objectId',
    'nodeId',
    'name',
    'count',
    'options',
    'price',
  };
}
