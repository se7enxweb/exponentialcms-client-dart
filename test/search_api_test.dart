//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

import 'package:exponentialcms_client/api.dart';
import 'package:test/test.dart';


/// tests for SearchApi
void main() {
  // final instance = SearchApi();

  group('tests for SearchApi', () {
    // The site's search page (content/search) as its template sees it: the search of view parameters, the filter bar (content types, sort orders), the active filters, \"Did you mean\", the page of hits and the pager's numbers, from the same engine and settings.
    //
    // Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<SearchPage> searchPage({ String urlPath, String ifNoneMatch }) async
    test('test searchPage', () async {
      // TODO
    });

    // Search: hits with highlights, filters, sort and facets.
    //
    // Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<SearchResults> searchQuery({ String q, List<String> classes, List<int> subtree, List<int> sections, String publishedAfter, String publishedBefore, String language, String sort, List<String> facets, int limit, int offset, String ifNoneMatch }) async
    test('test searchQuery', () async {
      // TODO
    });

    // Whether a saved search of the requester has an alert, and when it last ran and told.
    //
    // Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<SearchSavedAlert> searchSavedAlertGet(int id, { String ifNoneMatch }) async
    test('test searchSavedAlertGet', () async {
      // TODO
    });

    // Switches the alert of a saved search on or off: a user notification when new hits are published (cronjob searchalerts.php, at most AlertNotificationsPerDay a day).
    //
    // Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<SearchSavedAlert> searchSavedAlertSet(int id, SearchSavedAlertSetRequest searchSavedAlertSetRequest) async
    test('test searchSavedAlertSet', () async {
      // TODO
    });

    // Saves a search (text, section, subtree) under a name; the same search again keeps one entry and takes the new name.
    //
    // Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<SearchSaved> searchSavedCreate(SearchSavedCreateRequest searchSavedCreateRequest) async
    test('test searchSavedCreate', () async {
      // TODO
    });

    // Removes a saved search of the requester.
    //
    // Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<SearchSavedRemoved> searchSavedDelete(int id) async
    test('test searchSavedDelete', () async {
      // TODO
    });

    // The requester's saved searches.
    //
    // Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<SearchSavedList> searchSavedList({ String ifNoneMatch }) async
    test('test searchSavedList', () async {
      // TODO
    });

    // Runs a saved search: the hits as search.query answers them.
    //
    // Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<SearchResults> searchSavedRun(int id, { int limit, int offset, String ifNoneMatch }) async
    test('test searchSavedRun', () async {
      // TODO
    });

    // Similar content: the telling words of a location the requester may read, searched again; hits by read rights, never the location itself.
    //
    // Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<SearchSimilar> searchSimilar(int nodeId, { List<String> classes, bool sameClass, int limit, String ifNoneMatch }) async
    test('test searchSimilar', () async {
      // TODO
    });

    // Spelling: the text as the engine's spell checker corrects it (ezfind); the kernel's engine has none and answers supported false.
    //
    // Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<SearchSpelling> searchSpell(String q, { String ifNoneMatch }) async
    test('test searchSpell', () async {
      // TODO
    });

    // Type-ahead: titles of content and phrases others searched for that start like the text.
    //
    // Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<SearchSuggestions> searchSuggest(String q, { int limit, String ifNoneMatch }) async
    test('test searchSuggest', () async {
      // TODO
    });

    // The phrases searched for most, with how many hits they got on average.
    //
    // Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<SearchTopPhrases> searchTop({ int limit, int offset, bool zeroHits, String ifNoneMatch }) async
    test('test searchTop', () async {
      // TODO
    });

  });
}
