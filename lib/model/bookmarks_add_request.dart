//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class BookmarksAddRequest {
  /// Returns a new [BookmarksAddRequest] instance.
  BookmarksAddRequest({
    required this.nodeId,
    this.folderId = 0,
  });

  /// Minimum value: 1
  int nodeId;

  /// Minimum value: 0
  int folderId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BookmarksAddRequest &&
          other.nodeId == nodeId &&
          other.folderId == folderId;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (nodeId.hashCode) + (folderId.hashCode);

  @override
  String toString() =>
      'BookmarksAddRequest[nodeId=$nodeId, folderId=$folderId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'nodeId'] = this.nodeId;
    json[r'folderId'] = this.folderId;
    return json;
  }

  /// Returns a new [BookmarksAddRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static BookmarksAddRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "BookmarksAddRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "BookmarksAddRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return BookmarksAddRequest(
        nodeId: mapValueOfType<int>(json, r'nodeId')!,
        folderId: mapValueOfType<int>(json, r'folderId') ?? 0,
      );
    }
    return null;
  }

  static List<BookmarksAddRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <BookmarksAddRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = BookmarksAddRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, BookmarksAddRequest> mapFromJson(dynamic json) {
    final map = <String, BookmarksAddRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = BookmarksAddRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of BookmarksAddRequest-objects as value to a dart map
  static Map<String, List<BookmarksAddRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<BookmarksAddRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = BookmarksAddRequest.listFromJson(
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
  };
}
