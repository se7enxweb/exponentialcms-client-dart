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


/// tests for AuditApi
void main() {
  // final instance = AuditApi();

  group('tests for AuditApi', () {
    // The state of the hash chain of each channel the requester may read.
    //
    // Optional: part of the feature set audit; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<AuditChains> auditChains({ String ifNoneMatch }) async
    test('test auditChains', () async {
      // TODO
    });

    // One audit event.
    //
    // Optional: part of the feature set audit; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<AuditEvent> auditEvent(String id, { String ifNoneMatch }) async
    test('test auditEvent', () async {
      // TODO
    });

    // Audit events, newest first, with the filters of the audit console.
    //
    // Optional: part of the feature set audit; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<AuditEvents> auditEvents({ String channel, String name, String user, String login, String object, String target, String result, String severity, String request, String from, String to, String q, int limit, int offset, String ifNoneMatch }) async
    test('test auditEvents', () async {
      // TODO
    });

  });
}
