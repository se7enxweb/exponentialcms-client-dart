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


/// tests for HealthApi
void main() {
  // final instance = HealthApi();

  group('tests for HealthApi', () {
    // Whether the site answers at all (no database).
    //
    // Optional: part of the feature set health; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<HealthLive> healthLive({ String ifNoneMatch }) async
    test('test healthLive', () async {
      // TODO
    });

    // Whether the site can serve: database, var, cache and storage.
    //
    // Answers 503 (unavailable) when a check fails. The checks are listed by name for users with setup/system_info only. Optional: part of the feature set health; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<HealthReady> healthReady({ String ifNoneMatch }) async
    test('test healthReady', () async {
      // TODO
    });

    // Versions, contract hashes, extensions, job queue, webhooks and search engine.
    //
    // Optional: part of the feature set health; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<HealthStatus> healthStatus({ String ifNoneMatch }) async
    test('test healthStatus', () async {
      // TODO
    });

  });
}
