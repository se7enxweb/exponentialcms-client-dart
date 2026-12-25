//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class AccessNode {
  /// Returns a new [AccessNode] instance.
  AccessNode({
    required this.nodeId,
    required this.read,
    required this.edit,
    required this.remove,
    required this.hide_,
    required this.move,
    required this.addLocation,
    required this.removeLocation,
    required this.create,
    this.createClasses = const [],
    this.editLanguages = const [],
    this.createLanguages = const [],
    required this.diff,
  });

  /// The node asked for.
  int nodeId;

  /// Read it (content/read with its limitations).
  bool read;

  /// Edit its content (content/edit).
  bool edit;

  /// Remove it (content/remove).
  bool remove;

  /// Hide and reveal it (content/hide).
  bool hide_;

  /// Move it away (content/move; where to is checked per target).
  bool move;

  /// Place its content at one more location.
  bool addLocation;

  /// Remove this location of its content.
  bool removeLocation;

  /// Create something below it: true exactly when createClasses is not empty.
  bool create;

  /// The identifiers of the classes the requester may create below it (content/create with its class and parent class limitations); empty when none.
  List<String> createClasses;

  /// The locales of the translations of its content the requester may edit (eng-GB ...).
  List<String> editLanguages;

  /// The locales the requester may add a translation of its content in.
  List<String> createLanguages;

  /// Compare the versions of its content (content/diff).
  bool diff;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccessNode &&
          other.nodeId == nodeId &&
          other.read == read &&
          other.edit == edit &&
          other.remove == remove &&
          other.hide_ == hide_ &&
          other.move == move &&
          other.addLocation == addLocation &&
          other.removeLocation == removeLocation &&
          other.create == create &&
          _deepEquality.equals(other.createClasses, createClasses) &&
          _deepEquality.equals(other.editLanguages, editLanguages) &&
          _deepEquality.equals(other.createLanguages, createLanguages) &&
          other.diff == diff;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (nodeId.hashCode) +
      (read.hashCode) +
      (edit.hashCode) +
      (remove.hashCode) +
      (hide_.hashCode) +
      (move.hashCode) +
      (addLocation.hashCode) +
      (removeLocation.hashCode) +
      (create.hashCode) +
      (createClasses.hashCode) +
      (editLanguages.hashCode) +
      (createLanguages.hashCode) +
      (diff.hashCode);

  @override
  String toString() =>
      'AccessNode[nodeId=$nodeId, read=$read, edit=$edit, remove=$remove, hide_=$hide_, move=$move, addLocation=$addLocation, removeLocation=$removeLocation, create=$create, createClasses=$createClasses, editLanguages=$editLanguages, createLanguages=$createLanguages, diff=$diff]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'nodeId'] = this.nodeId;
    json[r'read'] = this.read;
    json[r'edit'] = this.edit;
    json[r'remove'] = this.remove;
    json[r'hide'] = this.hide_;
    json[r'move'] = this.move;
    json[r'addLocation'] = this.addLocation;
    json[r'removeLocation'] = this.removeLocation;
    json[r'create'] = this.create;
    json[r'createClasses'] = this.createClasses;
    json[r'editLanguages'] = this.editLanguages;
    json[r'createLanguages'] = this.createLanguages;
    json[r'diff'] = this.diff;
    return json;
  }

  /// Returns a new [AccessNode] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AccessNode? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "AccessNode[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "AccessNode[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AccessNode(
        nodeId: mapValueOfType<int>(json, r'nodeId')!,
        read: mapValueOfType<bool>(json, r'read')!,
        edit: mapValueOfType<bool>(json, r'edit')!,
        remove: mapValueOfType<bool>(json, r'remove')!,
        hide_: mapValueOfType<bool>(json, r'hide')!,
        move: mapValueOfType<bool>(json, r'move')!,
        addLocation: mapValueOfType<bool>(json, r'addLocation')!,
        removeLocation: mapValueOfType<bool>(json, r'removeLocation')!,
        create: mapValueOfType<bool>(json, r'create')!,
        createClasses: json[r'createClasses'] is Iterable
            ? (json[r'createClasses'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        editLanguages: json[r'editLanguages'] is Iterable
            ? (json[r'editLanguages'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        createLanguages: json[r'createLanguages'] is Iterable
            ? (json[r'createLanguages'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        diff: mapValueOfType<bool>(json, r'diff')!,
      );
    }
    return null;
  }

  static List<AccessNode> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AccessNode>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AccessNode.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AccessNode> mapFromJson(dynamic json) {
    final map = <String, AccessNode>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AccessNode.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AccessNode-objects as value to a dart map
  static Map<String, List<AccessNode>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<AccessNode>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AccessNode.listFromJson(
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
    'read',
    'edit',
    'remove',
    'hide',
    'move',
    'addLocation',
    'removeLocation',
    'create',
    'createClasses',
    'editLanguages',
    'createLanguages',
    'diff',
  };
}
