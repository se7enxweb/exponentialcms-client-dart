//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class SearchPage {
  /// Returns a new [SearchPage] instance.
  SearchPage({
    required this.requested,
    required this.engine,
    required this.text,
    required this.textShortened,
    required this.failed,
    required this.total,
    required this.offset,
    required this.limit,
    required this.sort,
    this.sorts = const [],
    required this.hasFilters,
    required this.query,
    this.chips = const [],
    required this.spellcheck,
    this.subtrees = const [],
    this.classGroups = const [],
    this.hits = const [],
  });

  /// A search was asked for (false: the empty page).
  bool requested;

  /// kernel (the built-in engine) or ezfind.
  String engine;

  String text;

  bool textShortened;

  /// The engine could not run the search.
  bool failed;

  int total;

  int offset;

  /// Hits per page.
  int limit;

  /// The sort order in effect (name_asc, modified_desc, ...).
  String sort;

  /// The sort orders the engine offers, in the order of the filter bar.
  List<String> sorts;

  bool hasFilters;

  /// This search as view parameters without the page: the suffix of the pager's addresses.
  String query;

  /// The active filters, each linking to the search without it.
  List<SearchPageLink> chips;

  SearchPageLink? spellcheck;

  /// The node ids the search is limited to by the request.
  List<int> subtrees;

  /// The content type filter as the site's search page offers it ([SiteSearchSuggestSettings] ExcludeClasses, IncludeClasses; classes without hits left out where the engine counts them).
  List<SearchPageClassGroup> classGroups;

  List<SearchPageHit> hits;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SearchPage &&
          other.requested == requested &&
          other.engine == engine &&
          other.text == text &&
          other.textShortened == textShortened &&
          other.failed == failed &&
          other.total == total &&
          other.offset == offset &&
          other.limit == limit &&
          other.sort == sort &&
          _deepEquality.equals(other.sorts, sorts) &&
          other.hasFilters == hasFilters &&
          other.query == query &&
          _deepEquality.equals(other.chips, chips) &&
          other.spellcheck == spellcheck &&
          _deepEquality.equals(other.subtrees, subtrees) &&
          _deepEquality.equals(other.classGroups, classGroups) &&
          _deepEquality.equals(other.hits, hits);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (requested.hashCode) +
      (engine.hashCode) +
      (text.hashCode) +
      (textShortened.hashCode) +
      (failed.hashCode) +
      (total.hashCode) +
      (offset.hashCode) +
      (limit.hashCode) +
      (sort.hashCode) +
      (sorts.hashCode) +
      (hasFilters.hashCode) +
      (query.hashCode) +
      (chips.hashCode) +
      (spellcheck == null ? 0 : spellcheck!.hashCode) +
      (subtrees.hashCode) +
      (classGroups.hashCode) +
      (hits.hashCode);

  @override
  String toString() =>
      'SearchPage[requested=$requested, engine=$engine, text=$text, textShortened=$textShortened, failed=$failed, total=$total, offset=$offset, limit=$limit, sort=$sort, sorts=$sorts, hasFilters=$hasFilters, query=$query, chips=$chips, spellcheck=$spellcheck, subtrees=$subtrees, classGroups=$classGroups, hits=$hits]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'requested'] = this.requested;
    json[r'engine'] = this.engine;
    json[r'text'] = this.text;
    json[r'textShortened'] = this.textShortened;
    json[r'failed'] = this.failed;
    json[r'total'] = this.total;
    json[r'offset'] = this.offset;
    json[r'limit'] = this.limit;
    json[r'sort'] = this.sort;
    json[r'sorts'] = this.sorts;
    json[r'hasFilters'] = this.hasFilters;
    json[r'query'] = this.query;
    json[r'chips'] = this.chips;
    if (this.spellcheck != null) {
      json[r'spellcheck'] = this.spellcheck;
    } else {
      json[r'spellcheck'] = null;
    }
    json[r'subtrees'] = this.subtrees;
    json[r'classGroups'] = this.classGroups;
    json[r'hits'] = this.hits;
    return json;
  }

  /// Returns a new [SearchPage] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SearchPage? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "SearchPage[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "SearchPage[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SearchPage(
        requested: mapValueOfType<bool>(json, r'requested')!,
        engine: mapValueOfType<String>(json, r'engine')!,
        text: mapValueOfType<String>(json, r'text')!,
        textShortened: mapValueOfType<bool>(json, r'textShortened')!,
        failed: mapValueOfType<bool>(json, r'failed')!,
        total: mapValueOfType<int>(json, r'total')!,
        offset: mapValueOfType<int>(json, r'offset')!,
        limit: mapValueOfType<int>(json, r'limit')!,
        sort: mapValueOfType<String>(json, r'sort')!,
        sorts: json[r'sorts'] is Iterable
            ? (json[r'sorts'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        hasFilters: mapValueOfType<bool>(json, r'hasFilters')!,
        query: mapValueOfType<String>(json, r'query')!,
        chips: SearchPageLink.listFromJson(json[r'chips']),
        spellcheck: SearchPageLink.fromJson(json[r'spellcheck']),
        subtrees: json[r'subtrees'] is Iterable
            ? (json[r'subtrees'] as Iterable)
                .cast<int>()
                .toList(growable: false)
            : const [],
        classGroups: SearchPageClassGroup.listFromJson(json[r'classGroups']),
        hits: SearchPageHit.listFromJson(json[r'hits']),
      );
    }
    return null;
  }

  static List<SearchPage> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <SearchPage>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SearchPage.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SearchPage> mapFromJson(dynamic json) {
    final map = <String, SearchPage>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SearchPage.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SearchPage-objects as value to a dart map
  static Map<String, List<SearchPage>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<SearchPage>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SearchPage.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'requested',
    'engine',
    'text',
    'textShortened',
    'failed',
    'total',
    'offset',
    'limit',
    'sort',
    'sorts',
    'hasFilters',
    'query',
    'chips',
    'spellcheck',
    'subtrees',
    'classGroups',
    'hits',
  };
}
