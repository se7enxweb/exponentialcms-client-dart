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


/// tests for WebhooksApi
void main() {
  // final instance = WebhooksApi();

  group('tests for WebhooksApi', () {
    // Adds an end point, kept in the database, as Setup > GraphQL does; its signing secret is made, kept in the secret store and answered this once, never again.
    //
    // Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<WebhooksSaved> webhooksCreate(WebhooksCreateRequest webhooksCreateRequest) async
    test('test webhooksCreate', () async {
      // TODO
    });

    // Removes an end point and its own signing secret; deliveries still waiting for it are given up at the next run.
    //
    // Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<WebhooksDeleted> webhooksDelete(String name) async
    test('test webhooksDelete', () async {
      // TODO
    });

    // The delivery log, newest first, by end point and result.
    //
    // Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<WebhooksDeliveries> webhooksDeliveries({ String endpoint, String result, int limit, String ifNoneMatch }) async
    test('test webhooksDeliveries', () async {
      // TODO
    });

    // Every event kind an end point can ask for: content, explicit, test and package kinds.
    //
    // Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<WebhooksEventKinds> webhooksEventKinds({ String ifNoneMatch }) async
    test('test webhooksEventKinds', () async {
      // TODO
    });

    // One webhook end point.
    //
    // Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<WebhooksEndpoint> webhooksGet(String name, { String ifNoneMatch }) async
    test('test webhooksGet', () async {
      // TODO
    });

    // The webhook end points with their state, waiting and failed deliveries.
    //
    // Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<WebhooksEndpoints> webhooksList({ String ifNoneMatch }) async
    test('test webhooksList', () async {
      // TODO
    });

    // Sends a delivery again with its own delivery id (receivers de-duplicate by it), or the deliveries of an end point in a time range; never an event for one recipient.
    //
    // Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<WebhooksReplay> webhooksReplay({ WebhooksReplayRequest webhooksReplayRequest }) async
    test('test webhooksReplay', () async {
      // TODO
    });

    // Replaces the signing secret of an end point with a new one, answered this once; every delivery from now on is signed with it.
    //
    // Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<WebhooksSecret> webhooksSecretRotate(String name, { WebhooksSecretRotateRequest webhooksSecretRotateRequest }) async
    test('test webhooksSecretRotate', () async {
      // TODO
    });

    // Send a signed ping to an end point now and answer what the receiver said.
    //
    // Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<WebhooksTestResult> webhooksTest(String name) async
    test('test webhooksTest', () async {
      // TODO
    });

    // Changes an end point: what is named is replaced, the rest stays; the signing secret stays (webhooks.secret.rotate replaces it).
    //
    // Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<WebhooksSaved> webhooksUpdate(String name, { WebhooksUpdateRequest webhooksUpdateRequest }) async
    test('test webhooksUpdate', () async {
      // TODO
    });

  });
}
