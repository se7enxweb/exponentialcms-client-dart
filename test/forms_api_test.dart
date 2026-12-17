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


/// tests for FormsApi
void main() {
  // final instance = FormsApi();

  group('tests for FormsApi', () {
    // The fields of a form, its rules (anonymous, unique) and the JSON Schema of a submission.
    //
    // Optional: part of the feature set forms; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<FormsDefinition> formsDefinition(int nodeId, { String ifNoneMatch }) async
    test('test formsDefinition', () async {
      // TODO
    });

    // The submissions of a form, newest first.
    //
    // Optional: part of the feature set forms; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<FormsSubmissions> formsSubmissions(int nodeId, { int limit, int offset, String ifNoneMatch }) async
    test('test formsSubmissions', () async {
      // TODO
    });

    // Submit a form as the form view does: its rules, the datatypes' validation, the collector's mail.
    //
    // Optional: part of the feature set forms; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<FormsSubmitted> formsSubmit(int nodeId, FormsSubmitRequest formsSubmitRequest) async
    test('test formsSubmit', () async {
      // TODO
    });

  });
}
