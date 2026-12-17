//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialContentCreateRequest {
  /// Returns a new [EditorialContentCreateRequest] instance.
  EditorialContentCreateRequest({
    required this.parentNodeId,
    required this.classIdentifier,
    this.fields = const [],
    this.language,
    this.remoteId,
    this.publish = false,
  });

  /// Minimum value: 1
  int parentNodeId;

  String classIdentifier;

  List<EditorialField> fields;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? language;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? remoteId;

  /// true: publish through content/publish.
  bool publish;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialContentCreateRequest &&
          other.parentNodeId == parentNodeId &&
          other.classIdentifier == classIdentifier &&
          _deepEquality.equals(other.fields, fields) &&
          other.language == language &&
          other.remoteId == remoteId &&
          other.publish == publish;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (parentNodeId.hashCode) +
      (classIdentifier.hashCode) +
      (fields.hashCode) +
      (language == null ? 0 : language!.hashCode) +
      (remoteId == null ? 0 : remoteId!.hashCode) +
      (publish.hashCode);

  @override
  String toString() =>
      'EditorialContentCreateRequest[parentNodeId=$parentNodeId, classIdentifier=$classIdentifier, fields=$fields, language=$language, remoteId=$remoteId, publish=$publish]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'parentNodeId'] = this.parentNodeId;
    json[r'classIdentifier'] = this.classIdentifier;
    json[r'fields'] = this.fields;
    if (this.language != null) {
      json[r'language'] = this.language;
    } else {
      json[r'language'] = null;
    }
    if (this.remoteId != null) {
      json[r'remoteId'] = this.remoteId;
    } else {
      json[r'remoteId'] = null;
    }
    json[r'publish'] = this.publish;
    return json;
  }

  /// Returns a new [EditorialContentCreateRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialContentCreateRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialContentCreateRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialContentCreateRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialContentCreateRequest(
        parentNodeId: mapValueOfType<int>(json, r'parentNodeId')!,
        classIdentifier: mapValueOfType<String>(json, r'classIdentifier')!,
        fields: EditorialField.listFromJson(json[r'fields']),
        language: mapValueOfType<String>(json, r'language'),
        remoteId: mapValueOfType<String>(json, r'remoteId'),
        publish: mapValueOfType<bool>(json, r'publish') ?? false,
      );
    }
    return null;
  }

  static List<EditorialContentCreateRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialContentCreateRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialContentCreateRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialContentCreateRequest> mapFromJson(dynamic json) {
    final map = <String, EditorialContentCreateRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialContentCreateRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialContentCreateRequest-objects as value to a dart map
  static Map<String, List<EditorialContentCreateRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialContentCreateRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialContentCreateRequest.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'parentNodeId',
    'classIdentifier',
    'fields',
  };
}
