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


/// tests for CollaborationApi
void main() {
  // final instance = CollaborationApi();

  group('tests for CollaborationApi', () {
    // The requester's collaboration groups, with their item and unread counts.
    //
    // Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CollaborationGroups> collaborationGroups({ String ifNoneMatch }) async
    test('test collaborationGroups', () async {
      // TODO
    });

    // Creates a group of the requester, as the collaboration page does.
    //
    // Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CollaborationGroup> collaborationGroupsCreate(CollaborationGroupsCreateRequest collaborationGroupsCreateRequest) async
    test('test collaborationGroupsCreate', () async {
      // TODO
    });

    // Deletes a group of the requester and its subgroups; their items go to the main group, never away.
    //
    // Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CollaborationGroupDeleted> collaborationGroupsDelete(int id) async
    test('test collaborationGroupsDelete', () async {
      // TODO
    });

    // Renames a group of the requester; never the main group.
    //
    // Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CollaborationGroup> collaborationGroupsRename(int id, CollaborationGroupsRenameRequest collaborationGroupsRenameRequest) async
    test('test collaborationGroupsRename', () async {
      // TODO
    });

    // One item with its participants and messages (by user id and name only). Reading it does not mark it read.
    //
    // Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CollaborationItemDetail> collaborationItem(int id, { int messageLimit, int messageOffset, String ifNoneMatch }) async
    test('test collaborationItem', () async {
      // TODO
    });

    // The requester's collaboration items by group, state, role, type and read state, newest first.
    //
    // Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CollaborationItems> collaborationItems({ int groupId, String status, String role, String type, String read, int limit, int offset, String ifNoneMatch }) async
    test('test collaborationItems', () async {
      // TODO
    });

    // Marks an item and its messages read for the requester, as opening it on the collaboration page does.
    //
    // Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CollaborationItem> collaborationItemsMarkRead(int id) async
    test('test collaborationItemsMarkRead', () async {
      // TODO
    });

    // Files an item the requester takes part in into one of the requester's groups.
    //
    // Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CollaborationItem> collaborationItemsMove(int id, CollaborationItemsMoveRequest collaborationItemsMoveRequest) async
    test('test collaborationItemsMove', () async {
      // TODO
    });

    // Adds a message to an item, as the comment of the approval page does: only while the item is open or waiting.
    //
    // Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CollaborationMessage> collaborationMessagesAdd(int id, CollaborationMessagesAddRequest collaborationMessagesAddRequest) async
    test('test collaborationMessagesAdd', () async {
      // TODO
    });

  });
}
