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


/// tests for ExportApi
void main() {
  // final instance = ExportApi();

  group('tests for ExportApi', () {
    // Plans a PDF of a node (dryRun: nothing written) or starts the job that draws it.
    //
    // Optional: part of the feature set export; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<ExportPdfStart> exportPdf(ExportPdfRequest exportPdfRequest) async
    test('test exportPdf', () async {
      // TODO
    });

    // A short-lived signed address of the finished PDF, for the user who asked for it or content/jobs.
    //
    // Optional: part of the feature set export; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<ExportPdfDownload> exportPdfDownload(String id, { String ifNoneMatch }) async
    test('test exportPdfDownload', () async {
      // TODO
    });

    // A PDF job: its state and progress.
    //
    // Optional: part of the feature set export; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<ExportPdfJob> exportPdfJob(String id, { String ifNoneMatch }) async
    test('test exportPdfJob', () async {
      // TODO
    });

  });
}
