//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class Matrix {
  /// Returns a new [Matrix] instance.
  Matrix({
    this.columns = const [],
    this.rows = const [],
  });

  List<String> columns;

  List<List<String>> rows;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Matrix &&
          _deepEquality.equals(other.columns, columns) &&
          _deepEquality.equals(other.rows, rows);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (columns.hashCode) + (rows.hashCode);

  @override
  String toString() => 'Matrix[columns=$columns, rows=$rows]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'columns'] = this.columns;
    json[r'rows'] = this.rows;
    return json;
  }

  /// Returns a new [Matrix] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Matrix? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "Matrix[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "Matrix[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return Matrix(
        columns: json[r'columns'] is Iterable
            ? (json[r'columns'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        rows: json[r'rows'] is List
            ? (json[r'rows'] as List)
                .map((e) =>
                    e == null ? const <String>[] : (e as List).cast<String>())
                .toList()
            : const [],
      );
    }
    return null;
  }

  static List<Matrix> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <Matrix>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Matrix.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Matrix> mapFromJson(dynamic json) {
    final map = <String, Matrix>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Matrix.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Matrix-objects as value to a dart map
  static Map<String, List<Matrix>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<Matrix>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Matrix.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'columns',
    'rows',
  };
}
