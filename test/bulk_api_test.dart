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


/// tests for BulkApi
void main() {
  // final instance = BulkApi();

  group('tests for BulkApi', () {
    // The content job types the API may start, with their parameters.
    //
    // Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<BulkContentJobTypes> bulkContentJobTypes({ String ifNoneMatch }) async
    test('test bulkContentJobTypes', () async {
      // TODO
    });

    // Cancels a content job: a queued or failed one at once, a running one after its current batch.
    //
    // Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<BulkContentJob> bulkContentJobsCancel(String id) async
    test('test bulkContentJobsCancel', () async {
      // TODO
    });

    // A short-lived signed address of the file of a finished export (contentexport), for its owner or content/jobs.
    //
    // Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<BulkContentJobDownload> bulkContentJobsDownload(String id, { String ifNoneMatch }) async
    test('test bulkContentJobsDownload', () async {
      // TODO
    });

    // One content job with its progress and result.
    //
    // Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<BulkContentJob> bulkContentJobsGet(String id, { String ifNoneMatch }) async
    test('test bulkContentJobsGet', () async {
      // TODO
    });

    // Content jobs, newest first: the requester's own, or everybody's with content/jobs.
    //
    // Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<BulkContentJobPage> bulkContentJobsList({ String state, bool all, int limit, int offset, String ifNoneMatch }) async
    test('test bulkContentJobsList', () async {
      // TODO
    });

    // Plans a content job (dryRun: nodes, locks, nothing written) or creates it and starts its worker.
    //
    // Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<BulkContentJobStart> bulkContentJobsStart(BulkContentJobsStartRequest bulkContentJobsStartRequest) async
    test('test bulkContentJobsStart', () async {
      // TODO
    });

  });
}
