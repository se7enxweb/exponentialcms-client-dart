//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class SearchSuggestion {
  /// Returns a new [SearchSuggestion] instance.
  SearchSuggestion({
    required this.text,
    required this.kind,
    required this.nodeId,
    required this.urlAlias,
    required this.classIdentifier,
  });

  String text;

  SearchSuggestionKindEnum kind;

  int? nodeId;

  String? urlAlias;

  String? classIdentifier;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SearchSuggestion &&
          other.text == text &&
          other.kind == kind &&
          other.nodeId == nodeId &&
          other.urlAlias == urlAlias &&
          other.classIdentifier == classIdentifier;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (text.hashCode) +
      (kind.hashCode) +
      (nodeId == null ? 0 : nodeId!.hashCode) +
      (urlAlias == null ? 0 : urlAlias!.hashCode) +
      (classIdentifier == null ? 0 : classIdentifier!.hashCode);

  @override
  String toString() =>
      'SearchSuggestion[text=$text, kind=$kind, nodeId=$nodeId, urlAlias=$urlAlias, classIdentifier=$classIdentifier]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'text'] = this.text;
    json[r'kind'] = this.kind;
    if (this.nodeId != null) {
      json[r'nodeId'] = this.nodeId;
    } else {
      json[r'nodeId'] = null;
    }
    if (this.urlAlias != null) {
      json[r'urlAlias'] = this.urlAlias;
    } else {
      json[r'urlAlias'] = null;
    }
    if (this.classIdentifier != null) {
      json[r'classIdentifier'] = this.classIdentifier;
    } else {
      json[r'classIdentifier'] = null;
    }
    return json;
  }

  /// Returns a new [SearchSuggestion] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SearchSuggestion? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "SearchSuggestion[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "SearchSuggestion[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SearchSuggestion(
        text: mapValueOfType<String>(json, r'text')!,
        kind: SearchSuggestionKindEnum.fromJson(json[r'kind'])!,
        nodeId: mapValueOfType<int>(json, r'nodeId'),
        urlAlias: mapValueOfType<String>(json, r'urlAlias'),
        classIdentifier: mapValueOfType<String>(json, r'classIdentifier'),
      );
    }
    return null;
  }

  static List<SearchSuggestion> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <SearchSuggestion>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SearchSuggestion.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SearchSuggestion> mapFromJson(dynamic json) {
    final map = <String, SearchSuggestion>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SearchSuggestion.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SearchSuggestion-objects as value to a dart map
  static Map<String, List<SearchSuggestion>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<SearchSuggestion>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SearchSuggestion.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'text',
    'kind',
    'nodeId',
    'urlAlias',
    'classIdentifier',
  };
}

class SearchSuggestionKindEnum {
  /// Instantiate a new enum with the provided [value].
  const SearchSuggestionKindEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const content = SearchSuggestionKindEnum._(r'content');
  static const phrase = SearchSuggestionKindEnum._(r'phrase');

  /// List of all possible values in this [enum][SearchSuggestionKindEnum].
  static const values = <SearchSuggestionKindEnum>[
    content,
    phrase,
  ];

  static SearchSuggestionKindEnum? fromJson(dynamic value) =>
      SearchSuggestionKindEnumTypeTransformer().decode(value);

  static List<SearchSuggestionKindEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <SearchSuggestionKindEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SearchSuggestionKindEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [SearchSuggestionKindEnum] to String,
/// and [decode] dynamic data back to [SearchSuggestionKindEnum].
class SearchSuggestionKindEnumTypeTransformer {
  factory SearchSuggestionKindEnumTypeTransformer() =>
      _instance ??= const SearchSuggestionKindEnumTypeTransformer._();

  const SearchSuggestionKindEnumTypeTransformer._();

  String encode(SearchSuggestionKindEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a SearchSuggestionKindEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  SearchSuggestionKindEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'content':
          return SearchSuggestionKindEnum.content;
        case r'phrase':
          return SearchSuggestionKindEnum.phrase;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [SearchSuggestionKindEnumTypeTransformer] instance.
  static SearchSuggestionKindEnumTypeTransformer? _instance;
}
