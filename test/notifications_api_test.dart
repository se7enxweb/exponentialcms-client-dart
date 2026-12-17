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


/// tests for NotificationsApi
void main() {
  // final instance = NotificationsApi();

  group('tests for NotificationsApi', () {
    // Removes a notification of the requester.
    //
    // Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<NotificationsChanged> notificationsDismiss(int id) async
    test('test notificationsDismiss', () async {
      // TODO
    });

    // One notification of the requester.
    //
    // Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<NotificationsNotification> notificationsGet(int id, { String ifNoneMatch }) async
    test('test notificationsGet', () async {
      // TODO
    });

    // The requester's notifications, newest first.
    //
    // Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<NotificationsPage> notificationsList({ String type, String source_, String state, String from, String to, int limit, int offset, String ifNoneMatch }) async
    test('test notificationsList', () async {
      // TODO
    });

    // Marks every unread notification of the requester read, optionally of one type or source.
    //
    // Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<NotificationsChanged> notificationsMarkAllRead({ NotificationsMarkAllReadRequest notificationsMarkAllReadRequest }) async
    test('test notificationsMarkAllRead', () async {
      // TODO
    });

    // Marks a notification read (or, with read false, unread again).
    //
    // Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<NotificationsNotification> notificationsMarkRead(int id, { NotificationsMarkReadRequest notificationsMarkReadRequest }) async
    test('test notificationsMarkRead', () async {
      // TODO
    });

    // The requester's own channels per notification type: which channels the site sends each type to and which are on.
    //
    // Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<NotificationsPreferences> notificationsPreferences({ String ifNoneMatch }) async
    test('test notificationsPreferences', () async {
      // TODO
    });

    // Switches a channel of a notification type on or off for the requester's own account; never the system channel, never a channel the site does not send the type to.
    //
    // Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<NotificationsTypePreference> notificationsPreferencesSet(NotificationsPreferencesSetRequest notificationsPreferencesSetRequest) async
    test('test notificationsPreferencesSet', () async {
      // TODO
    });

    // The notification types of the installation and the channels each goes to here.
    //
    // Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<NotificationsTypes> notificationsTypes({ String ifNoneMatch }) async
    test('test notificationsTypes', () async {
      // TODO
    });

    // How many notifications of the requester are unread.
    //
    // Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<NotificationsCount> notificationsUnreadCount({ String ifNoneMatch }) async
    test('test notificationsUnreadCount', () async {
      // TODO
    });

  });
}
