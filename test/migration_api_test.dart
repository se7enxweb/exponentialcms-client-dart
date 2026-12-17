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


/// tests for MigrationApi
void main() {
  // final instance = MigrationApi();

  group('tests for MigrationApi', () {
    // One run of migrations and the migrations it wrote (policy migration/read; null without it or when there is no such run).
    //
    // Optional: part of the feature set migration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<MigrationRun> migrationRun(String id, { String ifNoneMatch }) async
    test('test migrationRun', () async {
      // TODO
    });

    // The latest runs of migrations, newest first (policy migration/read).
    //
    // Optional: part of the feature set migration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<List<MigrationRun>> migrationRuns({ int limit, int offset, String ifNoneMatch }) async
    test('test migrationRuns', () async {
      // TODO
    });

    // The state of the migrations of the installation (policy migration/read; null without it).
    //
    // Optional: part of the feature set migration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<MigrationStatus> migrationStatus({ String ifNoneMatch }) async
    test('test migrationStatus', () async {
      // TODO
    });

    // The migrations found for the environment, the upgrade steps of the kernel first, with their state (policy migration/read).
    //
    // Optional: part of the feature set migration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<List<Migration>> migrations({ String state, String source_, String ifNoneMatch }) async
    test('test migrations', () async {
      // TODO
    });

  });
}
