//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ExportPdfPlan {
  /// Returns a new [ExportPdfPlan] instance.
  ExportPdfPlan({
    required this.description,
    required this.nodes,
    required this.nodeId,
    required this.tree,
    this.classes = const [],
    required this.title,
  });

  String description;

  /// The nodes the PDF draws.
  int nodes;

  int nodeId;

  bool tree;

  List<String> classes;

  String title;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ExportPdfPlan &&
          other.description == description &&
          other.nodes == nodes &&
          other.nodeId == nodeId &&
          other.tree == tree &&
          _deepEquality.equals(other.classes, classes) &&
          other.title == title;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (description.hashCode) +
      (nodes.hashCode) +
      (nodeId.hashCode) +
      (tree.hashCode) +
      (classes.hashCode) +
      (title.hashCode);

  @override
  String toString() =>
      'ExportPdfPlan[description=$description, nodes=$nodes, nodeId=$nodeId, tree=$tree, classes=$classes, title=$title]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'description'] = this.description;
    json[r'nodes'] = this.nodes;
    json[r'nodeId'] = this.nodeId;
    json[r'tree'] = this.tree;
    json[r'classes'] = this.classes;
    json[r'title'] = this.title;
    return json;
  }

  /// Returns a new [ExportPdfPlan] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ExportPdfPlan? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ExportPdfPlan[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ExportPdfPlan[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ExportPdfPlan(
        description: mapValueOfType<String>(json, r'description')!,
        nodes: mapValueOfType<int>(json, r'nodes')!,
        nodeId: mapValueOfType<int>(json, r'nodeId')!,
        tree: mapValueOfType<bool>(json, r'tree')!,
        classes: json[r'classes'] is Iterable
            ? (json[r'classes'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        title: mapValueOfType<String>(json, r'title')!,
      );
    }
    return null;
  }

  static List<ExportPdfPlan> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ExportPdfPlan>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ExportPdfPlan.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ExportPdfPlan> mapFromJson(dynamic json) {
    final map = <String, ExportPdfPlan>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ExportPdfPlan.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ExportPdfPlan-objects as value to a dart map
  static Map<String, List<ExportPdfPlan>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ExportPdfPlan>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ExportPdfPlan.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'description',
    'nodes',
    'nodeId',
    'tree',
    'classes',
    'title',
  };
}
