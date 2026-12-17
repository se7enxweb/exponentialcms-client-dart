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


/// tests for MailpreferencesApi
void main() {
  // final instance = MailpreferencesApi();

  group('tests for MailpreferencesApi', () {
    // The person's mail categories with their state and frequency.
    //
    // Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<MailpreferencesPreferences> mailpreferencesGet({ String token, String ifNoneMatch }) async
    test('test mailpreferencesGet', () async {
      // TODO
    });

    // Sends a link to the preferences to an address; the answer is the same for every address.
    //
    // Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<MailpreferencesLink> mailpreferencesRequestLink(MailpreferencesRequestLinkRequest mailpreferencesRequestLinkRequest) async
    test('test mailpreferencesRequestLink', () async {
      // TODO
    });

    // Switches categories on or off (double opt-in: pending until confirmed), sets frequencies, or switches all optional mail.
    //
    // Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<MailpreferencesPreferences> mailpreferencesSet({ MailpreferencesSetRequest mailpreferencesSetRequest }) async
    test('test mailpreferencesSet', () async {
      // TODO
    });

    // No optional mail any more: the master switch off and the address on the suppression list.
    //
    // Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<MailpreferencesPreferences> mailpreferencesUnsubscribeAll({ MailpreferencesUnsubscribeAllRequest mailpreferencesUnsubscribeAllRequest }) async
    test('test mailpreferencesUnsubscribeAll', () async {
      // TODO
    });

  });
}
