//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ExportPdfRequest {
  /// Returns a new [ExportPdfRequest] instance.
  ExportPdfRequest({
    required this.nodeId,
    this.tree = false,
    this.classes = const [],
    this.title,
    this.dryRun = false,
  });

  /// Minimum value: 2
  int nodeId;

  /// The children too (one level), as a tree export of Setup > PDF export.
  bool tree;

  /// The classes of the children a tree takes (default: every class).
  List<String> classes;

  /// A front page with this title (default: none).
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? title;

  bool dryRun;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ExportPdfRequest &&
          other.nodeId == nodeId &&
          other.tree == tree &&
          _deepEquality.equals(other.classes, classes) &&
          other.title == title &&
          other.dryRun == dryRun;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (nodeId.hashCode) +
      (tree.hashCode) +
      (classes.hashCode) +
      (title == null ? 0 : title!.hashCode) +
      (dryRun.hashCode);

  @override
  String toString() =>
      'ExportPdfRequest[nodeId=$nodeId, tree=$tree, classes=$classes, title=$title, dryRun=$dryRun]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'nodeId'] = this.nodeId;
    json[r'tree'] = this.tree;
    json[r'classes'] = this.classes;
    if (this.title != null) {
      json[r'title'] = this.title;
    } else {
      json[r'title'] = null;
    }
    json[r'dryRun'] = this.dryRun;
    return json;
  }

  /// Returns a new [ExportPdfRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ExportPdfRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ExportPdfRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ExportPdfRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ExportPdfRequest(
        nodeId: mapValueOfType<int>(json, r'nodeId')!,
        tree: mapValueOfType<bool>(json, r'tree') ?? false,
        classes: json[r'classes'] is Iterable
            ? (json[r'classes'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        title: mapValueOfType<String>(json, r'title'),
        dryRun: mapValueOfType<bool>(json, r'dryRun') ?? false,
      );
    }
    return null;
  }

  static List<ExportPdfRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ExportPdfRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ExportPdfRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ExportPdfRequest> mapFromJson(dynamic json) {
    final map = <String, ExportPdfRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ExportPdfRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ExportPdfRequest-objects as value to a dart map
  static Map<String, List<ExportPdfRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ExportPdfRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ExportPdfRequest.listFromJson(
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
