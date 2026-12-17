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


/// tests for AnalyticsApi
void main() {
  // final instance = AnalyticsApi();

  group('tests for AnalyticsApi', () {
    // The most viewed locations of a subtree that the requester may read.
    //
    // Optional: part of the feature set analytics; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<AnalyticsPopular> analyticsPopular({ int subtree, List<String> classes, int limit, String ifNoneMatch }) async
    test('test analyticsPopular', () async {
      // TODO
    });

    // Content published per day and class over a period (up to 366 days).
    //
    // Optional: part of the feature set analytics; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<AnalyticsPublishing> analyticsPublishing(String from, String to, { List<String> classes, String ifNoneMatch }) async
    test('test analyticsPublishing', () async {
      // TODO
    });

    // The view count of a location.
    //
    // Optional: part of the feature set analytics; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<AnalyticsViewCount> analyticsViews(int nodeId, { String ifNoneMatch }) async
    test('test analyticsViews', () async {
      // TODO
    });

  });
}
