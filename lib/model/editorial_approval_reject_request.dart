//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialApprovalRejectRequest {
  /// Returns a new [EditorialApprovalRejectRequest] instance.
  EditorialApprovalRejectRequest({
    this.comment,
  });

  /// A comment kept as a message of the item.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? comment;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialApprovalRejectRequest && other.comment == comment;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (comment == null ? 0 : comment!.hashCode);

  @override
  String toString() => 'EditorialApprovalRejectRequest[comment=$comment]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.comment != null) {
      json[r'comment'] = this.comment;
    } else {
      json[r'comment'] = null;
    }
    return json;
  }

  /// Returns a new [EditorialApprovalRejectRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialApprovalRejectRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialApprovalRejectRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialApprovalRejectRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialApprovalRejectRequest(
        comment: mapValueOfType<String>(json, r'comment'),
      );
    }
    return null;
  }

  static List<EditorialApprovalRejectRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialApprovalRejectRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialApprovalRejectRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialApprovalRejectRequest> mapFromJson(dynamic json) {
    final map = <String, EditorialApprovalRejectRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialApprovalRejectRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialApprovalRejectRequest-objects as value to a dart map
  static Map<String, List<EditorialApprovalRejectRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialApprovalRejectRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialApprovalRejectRequest.listFromJson(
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
