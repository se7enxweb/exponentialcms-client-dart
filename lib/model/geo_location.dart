//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class GeoLocation {
  /// Returns a new [GeoLocation] instance.
  GeoLocation({
    required this.latitude,
    required this.longitude,
    required this.address,
  });

  num? latitude;

  num? longitude;

  String? address;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GeoLocation &&
          other.latitude == latitude &&
          other.longitude == longitude &&
          other.address == address;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (latitude == null ? 0 : latitude!.hashCode) +
      (longitude == null ? 0 : longitude!.hashCode) +
      (address == null ? 0 : address!.hashCode);

  @override
  String toString() =>
      'GeoLocation[latitude=$latitude, longitude=$longitude, address=$address]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.latitude != null) {
      json[r'latitude'] = this.latitude;
    } else {
      json[r'latitude'] = null;
    }
    if (this.longitude != null) {
      json[r'longitude'] = this.longitude;
    } else {
      json[r'longitude'] = null;
    }
    if (this.address != null) {
      json[r'address'] = this.address;
    } else {
      json[r'address'] = null;
    }
    return json;
  }

  /// Returns a new [GeoLocation] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static GeoLocation? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "GeoLocation[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "GeoLocation[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return GeoLocation(
        latitude: json[r'latitude'] == null
            ? null
            : num.parse('${json[r'latitude']}'),
        longitude: json[r'longitude'] == null
            ? null
            : num.parse('${json[r'longitude']}'),
        address: mapValueOfType<String>(json, r'address'),
      );
    }
    return null;
  }

  static List<GeoLocation> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <GeoLocation>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = GeoLocation.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, GeoLocation> mapFromJson(dynamic json) {
    final map = <String, GeoLocation>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = GeoLocation.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of GeoLocation-objects as value to a dart map
  static Map<String, List<GeoLocation>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<GeoLocation>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = GeoLocation.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'latitude',
    'longitude',
    'address',
  };
}
