//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialMyDraftPage {
  /// Returns a new [EditorialMyDraftPage] instance.
  EditorialMyDraftPage({
    this.items = const [],
    required this.total,
    required this.offset,
    required this.limit,
  });

  List<EditorialMyDraft> items;

  int total;

  int offset;

  int limit;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialMyDraftPage &&
          _deepEquality.equals(other.items, items) &&
          other.total == total &&
          other.offset == offset &&
          other.limit == limit;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (items.hashCode) +
      (total.hashCode) +
      (offset.hashCode) +
      (limit.hashCode);

  @override
  String toString() =>
      'EditorialMyDraftPage[items=$items, total=$total, offset=$offset, limit=$limit]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'items'] = this.items;
    json[r'total'] = this.total;
    json[r'offset'] = this.offset;
    json[r'limit'] = this.limit;
    return json;
  }

  /// Returns a new [EditorialMyDraftPage] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialMyDraftPage? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialMyDraftPage[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialMyDraftPage[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialMyDraftPage(
        items: EditorialMyDraft.listFromJson(json[r'items']),
        total: mapValueOfType<int>(json, r'total')!,
        offset: mapValueOfType<int>(json, r'offset')!,
        limit: mapValueOfType<int>(json, r'limit')!,
      );
    }
    return null;
  }

  static List<EditorialMyDraftPage> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialMyDraftPage>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialMyDraftPage.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialMyDraftPage> mapFromJson(dynamic json) {
    final map = <String, EditorialMyDraftPage>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialMyDraftPage.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialMyDraftPage-objects as value to a dart map
  static Map<String, List<EditorialMyDraftPage>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialMyDraftPage>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialMyDraftPage.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'items',
    'total',
    'offset',
    'limit',
  };
}
