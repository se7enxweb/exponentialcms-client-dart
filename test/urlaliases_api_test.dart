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


/// tests for UrlaliasesApi
void main() {
  // final instance = UrlaliasesApi();

  group('tests for UrlaliasesApi', () {
    // The addresses of a node: the generated one per language and its custom aliases, paged.
    //
    // Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<UrlaliasesNode> urlaliasesNode(int nodeId, { int limit, int offset, String ifNoneMatch }) async
    test('test urlaliasesNode', () async {
      // TODO
    });

    // Adds a custom alias to a node, as the URL alias page does; the text is cleaned up the same way.
    //
    // Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<UrlaliasesAdded> urlaliasesNodeAdd(int nodeId, UrlaliasesNodeAddRequest urlaliasesNodeAddRequest) async
    test('test urlaliasesNodeAdd', () async {
      // TODO
    });

    // Removes one custom alias of a node.
    //
    // Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<UrlaliasesRemoved> urlaliasesNodeRemove(int nodeId, String key) async
    test('test urlaliasesNodeRemove', () async {
      // TODO
    });

    // The URL wildcards, by text and kind, as the wildcard page lists them.
    //
    // Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<UrlaliasesWildcards> urlaliasesWildcards({ String q, String kind, int limit, int offset, String ifNoneMatch }) async
    test('test urlaliasesWildcards', () async {
      // TODO
    });

    // Creates a wildcard, as the wildcard page does: every {n} of the destination needs its n-th * in the pattern.
    //
    // Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<UrlaliasesWildcard> urlaliasesWildcardsAdd(UrlaliasesWildcardsAddRequest urlaliasesWildcardsAddRequest) async
    test('test urlaliasesWildcardsAdd', () async {
      // TODO
    });

    // Removes one wildcard.
    //
    // Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<UrlaliasesRemoved> urlaliasesWildcardsRemove(int id) async
    test('test urlaliasesWildcardsRemove', () async {
      // TODO
    });

  });
}
