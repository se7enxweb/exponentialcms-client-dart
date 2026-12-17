//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class SearchFacet {
  /// Returns a new [SearchFacet] instance.
  SearchFacet({
    required this.field,
    this.values = const [],
  });

  SearchFacetFieldEnum field;

  List<SearchFacetValue> values;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SearchFacet &&
          other.field == field &&
          _deepEquality.equals(other.values, values);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (field.hashCode) + (values.hashCode);

  @override
  String toString() => 'SearchFacet[field=$field, values=$values]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'field'] = this.field;
    json[r'values'] = this.values;
    return json;
  }

  /// Returns a new [SearchFacet] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SearchFacet? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "SearchFacet[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "SearchFacet[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SearchFacet(
        field: SearchFacetFieldEnum.fromJson(json[r'field'])!,
        values: SearchFacetValue.listFromJson(json[r'values']),
      );
    }
    return null;
  }

  static List<SearchFacet> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <SearchFacet>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SearchFacet.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SearchFacet> mapFromJson(dynamic json) {
    final map = <String, SearchFacet>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SearchFacet.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SearchFacet-objects as value to a dart map
  static Map<String, List<SearchFacet>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<SearchFacet>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SearchFacet.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'field',
    'values',
  };
}

class SearchFacetFieldEnum {
  /// Instantiate a new enum with the provided [value].
  const SearchFacetFieldEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const class_ = SearchFacetFieldEnum._(r'class');
  static const section = SearchFacetFieldEnum._(r'section');

  /// List of all possible values in this [enum][SearchFacetFieldEnum].
  static const values = <SearchFacetFieldEnum>[
    class_,
    section,
  ];

  static SearchFacetFieldEnum? fromJson(dynamic value) =>
      SearchFacetFieldEnumTypeTransformer().decode(value);

  static List<SearchFacetFieldEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <SearchFacetFieldEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SearchFacetFieldEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [SearchFacetFieldEnum] to String,
/// and [decode] dynamic data back to [SearchFacetFieldEnum].
class SearchFacetFieldEnumTypeTransformer {
  factory SearchFacetFieldEnumTypeTransformer() =>
      _instance ??= const SearchFacetFieldEnumTypeTransformer._();

  const SearchFacetFieldEnumTypeTransformer._();

  String encode(SearchFacetFieldEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a SearchFacetFieldEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  SearchFacetFieldEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'class':
          return SearchFacetFieldEnum.class_;
        case r'section':
          return SearchFacetFieldEnum.section;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [SearchFacetFieldEnumTypeTransformer] instance.
  static SearchFacetFieldEnumTypeTransformer? _instance;
}
