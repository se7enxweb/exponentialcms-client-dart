//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class UrlaliasesWildcardsAddRequest {
  /// Returns a new [UrlaliasesWildcardsAddRequest] instance.
  UrlaliasesWildcardsAddRequest({
    required this.source_,
    required this.destination,
    this.redirect = false,
  });

  String source_;

  String destination;

  /// true: the visitor is redirected (301); false: the destination is shown at the address.
  bool redirect;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UrlaliasesWildcardsAddRequest &&
          other.source_ == source_ &&
          other.destination == destination &&
          other.redirect == redirect;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (source_.hashCode) + (destination.hashCode) + (redirect.hashCode);

  @override
  String toString() =>
      'UrlaliasesWildcardsAddRequest[source_=$source_, destination=$destination, redirect=$redirect]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'source'] = this.source_;
    json[r'destination'] = this.destination;
    json[r'redirect'] = this.redirect;
    return json;
  }

  /// Returns a new [UrlaliasesWildcardsAddRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static UrlaliasesWildcardsAddRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "UrlaliasesWildcardsAddRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "UrlaliasesWildcardsAddRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return UrlaliasesWildcardsAddRequest(
        source_: mapValueOfType<String>(json, r'source')!,
        destination: mapValueOfType<String>(json, r'destination')!,
        redirect: mapValueOfType<bool>(json, r'redirect') ?? false,
      );
    }
    return null;
  }

  static List<UrlaliasesWildcardsAddRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <UrlaliasesWildcardsAddRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UrlaliasesWildcardsAddRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, UrlaliasesWildcardsAddRequest> mapFromJson(dynamic json) {
    final map = <String, UrlaliasesWildcardsAddRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = UrlaliasesWildcardsAddRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of UrlaliasesWildcardsAddRequest-objects as value to a dart map
  static Map<String, List<UrlaliasesWildcardsAddRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<UrlaliasesWildcardsAddRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = UrlaliasesWildcardsAddRequest.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'source',
    'destination',
  };
}
