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


/// tests for EventsApi
void main() {
  // final instance = EventsApi();

  group('tests for EventsApi', () {
    // The events after a cursor that the requester may read, oldest first; without after: none, and the position of the end.
    //
    // Optional: part of the feature set events; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EventsFeed> eventsFeed({ String after, List<String> events, List<String> classes, int subtreeId, int limit, String ifNoneMatch }) async
    test('test eventsFeed', () async {
      // TODO
    });

    // The event kinds this requester may receive: the content kinds, the explicit ones and the kinds of packages.
    //
    // Optional: part of the feature set events; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EventsKinds> eventsKinds({ String ifNoneMatch }) async
    test('test eventsKinds', () async {
      // TODO
    });

  });
}
