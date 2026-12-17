//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class UsersList {
  /// Returns a new [UsersList] instance.
  UsersList({
    required this.total,
    required this.offset,
    required this.limit,
    required this.emailShown,
    this.items = const [],
  });

  int total;

  int offset;

  int limit;

  /// The requester sees e-mail addresses (role/assign).
  bool emailShown;

  List<UsersSummary> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UsersList &&
          other.total == total &&
          other.offset == offset &&
          other.limit == limit &&
          other.emailShown == emailShown &&
          _deepEquality.equals(other.items, items);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (total.hashCode) +
      (offset.hashCode) +
      (limit.hashCode) +
      (emailShown.hashCode) +
      (items.hashCode);

  @override
  String toString() =>
      'UsersList[total=$total, offset=$offset, limit=$limit, emailShown=$emailShown, items=$items]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'total'] = this.total;
    json[r'offset'] = this.offset;
    json[r'limit'] = this.limit;
    json[r'emailShown'] = this.emailShown;
    json[r'items'] = this.items;
    return json;
  }

  /// Returns a new [UsersList] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static UsersList? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "UsersList[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "UsersList[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return UsersList(
        total: mapValueOfType<int>(json, r'total')!,
        offset: mapValueOfType<int>(json, r'offset')!,
        limit: mapValueOfType<int>(json, r'limit')!,
        emailShown: mapValueOfType<bool>(json, r'emailShown')!,
        items: UsersSummary.listFromJson(json[r'items']),
      );
    }
    return null;
  }

  static List<UsersList> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <UsersList>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UsersList.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, UsersList> mapFromJson(dynamic json) {
    final map = <String, UsersList>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = UsersList.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of UsersList-objects as value to a dart map
  static Map<String, List<UsersList>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<UsersList>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = UsersList.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'total',
    'offset',
    'limit',
    'emailShown',
    'items',
  };
}
