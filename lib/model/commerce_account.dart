//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CommerceAccount {
  /// Returns a new [CommerceAccount] instance.
  CommerceAccount({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.street1,
    required this.street2,
    required this.zip,
    required this.city,
    required this.state,
    required this.country,
    required this.phone,
    required this.comment,
  });

  String firstName;

  String lastName;

  String email;

  String street1;

  String street2;

  String zip;

  String city;

  String state;

  String country;

  String phone;

  String comment;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CommerceAccount &&
          other.firstName == firstName &&
          other.lastName == lastName &&
          other.email == email &&
          other.street1 == street1 &&
          other.street2 == street2 &&
          other.zip == zip &&
          other.city == city &&
          other.state == state &&
          other.country == country &&
          other.phone == phone &&
          other.comment == comment;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (firstName.hashCode) +
      (lastName.hashCode) +
      (email.hashCode) +
      (street1.hashCode) +
      (street2.hashCode) +
      (zip.hashCode) +
      (city.hashCode) +
      (state.hashCode) +
      (country.hashCode) +
      (phone.hashCode) +
      (comment.hashCode);

  @override
  String toString() =>
      'CommerceAccount[firstName=$firstName, lastName=$lastName, email=$email, street1=$street1, street2=$street2, zip=$zip, city=$city, state=$state, country=$country, phone=$phone, comment=$comment]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'firstName'] = this.firstName;
    json[r'lastName'] = this.lastName;
    json[r'email'] = this.email;
    json[r'street1'] = this.street1;
    json[r'street2'] = this.street2;
    json[r'zip'] = this.zip;
    json[r'city'] = this.city;
    json[r'state'] = this.state;
    json[r'country'] = this.country;
    json[r'phone'] = this.phone;
    json[r'comment'] = this.comment;
    return json;
  }

  /// Returns a new [CommerceAccount] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CommerceAccount? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CommerceAccount[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CommerceAccount[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CommerceAccount(
        firstName: mapValueOfType<String>(json, r'firstName')!,
        lastName: mapValueOfType<String>(json, r'lastName')!,
        email: mapValueOfType<String>(json, r'email')!,
        street1: mapValueOfType<String>(json, r'street1')!,
        street2: mapValueOfType<String>(json, r'street2')!,
        zip: mapValueOfType<String>(json, r'zip')!,
        city: mapValueOfType<String>(json, r'city')!,
        state: mapValueOfType<String>(json, r'state')!,
        country: mapValueOfType<String>(json, r'country')!,
        phone: mapValueOfType<String>(json, r'phone')!,
        comment: mapValueOfType<String>(json, r'comment')!,
      );
    }
    return null;
  }

  static List<CommerceAccount> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CommerceAccount>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CommerceAccount.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CommerceAccount> mapFromJson(dynamic json) {
    final map = <String, CommerceAccount>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CommerceAccount.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CommerceAccount-objects as value to a dart map
  static Map<String, List<CommerceAccount>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CommerceAccount>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CommerceAccount.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'firstName',
    'lastName',
    'email',
    'street1',
    'street2',
    'zip',
    'city',
    'state',
    'country',
    'phone',
    'comment',
  };
}
