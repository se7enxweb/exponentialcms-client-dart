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


/// tests for ObjectsApi
void main() {
  // final instance = ObjectsApi();

  group('tests for ObjectsApi', () {
    // The objects related to an object, outgoing and reverse, with the kind of relation (common, embed, link, attribute).
    //
    // Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<ObjectsRelations> objectsRelations(int objectId, { String direction, int limit, String ifNoneMatch }) async
    test('test objectsRelations', () async {
      // TODO
    });

    // Relates objects to the requester's own draft (common relations), as Add related objects of the edit form; the object itself and relations it has already are skipped.
    //
    // Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<ObjectsDraftRelations> objectsRelationsAdd(int objectId, int version, ObjectsRelationsAddRequest objectsRelationsAddRequest) async
    test('test objectsRelationsAdd', () async {
      // TODO
    });

    // Takes common relations off the requester's own draft, as Remove of the edit form's related objects; relations from the fields (embed, link, attribute) stay.
    //
    // Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<ObjectsDraftRelations> objectsRelationsRemove(int objectId, int version, ObjectsRelationsRemoveRequest objectsRelationsRemoveRequest) async
    test('test objectsRelationsRemove', () async {
      // TODO
    });

    // The sections of the installation.
    //
    // Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<ObjectsSections> objectsSections({ String ifNoneMatch }) async
    test('test objectsSections', () async {
      // TODO
    });

    // Gives a section to the object of a node and, by scope, the objects below it, as the page section/assign does.
    //
    // Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<ObjectsSectionAssigned> objectsSectionsAssign(int sectionId, ObjectsSectionsAssignRequest objectsSectionsAssignRequest) async
    test('test objectsSectionsAssign', () async {
      // TODO
    });

    // The object's state in each state group.
    //
    // Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<ObjectsStates> objectsStates(int objectId, { String ifNoneMatch }) async
    test('test objectsStates', () async {
      // TODO
    });

    // Sets states of an object as the page state/assign does: group/state identifiers, one per group, each one the requester may assign.
    //
    // Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<ObjectsStatesSet> objectsStatesSet(int objectId, ObjectsStatesSetRequest objectsStatesSetRequest) async
    test('test objectsStatesSet', () async {
      // TODO
    });

    // The trash, newest first, by words in the name.
    //
    // Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<ObjectsTrash> objectsTrash({ String q, int limit, int offset, String ifNoneMatch }) async
    test('test objectsTrash', () async {
      // TODO
    });

    // Purges objects of the trash for good, as Remove on the trash page does; an id not in the trash is skipped, never touched.
    //
    // Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<ObjectsPurged> objectsTrashPurge(ObjectsTrashPurgeRequest objectsTrashPurgeRequest) async
    test('test objectsTrashPurge', () async {
      // TODO
    });

    // Restores an object of the trash below its original parent, or below parentNodeId, as the page content/restore does.
    //
    // Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<ObjectsRestored> objectsTrashRestore(int objectId, { ObjectsTrashRestoreRequest objectsTrashRestoreRequest }) async
    test('test objectsTrashRestore', () async {
      // TODO
    });

  });
}
