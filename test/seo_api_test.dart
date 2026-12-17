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


/// tests for SeoApi
void main() {
  // final instance = SeoApi();

  group('tests for SeoApi', () {
    // The address of a location in each language it is translated into (hreflang).
    //
    // Optional: part of the feature set seo; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<SeoAlternates> seoAlternates(int nodeId, { String ifNoneMatch }) async
    test('test seoAlternates', () async {
      // TODO
    });

    // The redirects of old addresses (exp_url_redirect), newest change first.
    //
    // Optional: part of the feature set seo; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<SeoRedirects> seoRedirects({ int limit, int offset, String ifNoneMatch }) async
    test('test seoRedirects', () async {
      // TODO
    });

    // What the site does with an address: content, a redirect with its status and target, a module, or not found.
    //
    // Optional: part of the feature set seo; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<SeoResolution> seoResolve(String urlPath, { String query, String ifNoneMatch }) async
    test('test seoResolve', () async {
      // TODO
    });

    // The visible locations of a subtree the requester may read, paged, with address and last change.
    //
    // Optional: part of the feature set seo; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<SeoSitemap> seoSitemap({ int subtree, List<String> classes, int limit, int offset, String ifNoneMatch }) async
    test('test seoSitemap', () async {
      // TODO
    });

  });
}
