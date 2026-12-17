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


/// tests for EditorialApi
void main() {
  // final instance = EditorialApi();

  group('tests for EditorialApi', () {
    // Approves a waiting approval as one of its approvers; the approval workflow then publishes the version (workflow cronjob).
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialInboxItem> editorialApprovalApprove(int itemId, { EditorialApprovalApproveRequest editorialApprovalApproveRequest }) async
    test('test editorialApprovalApprove', () async {
      // TODO
    });

    // Adds a comment to a collaboration item the requester takes part in, while it is open or waiting (as the approval page).
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialInboxItem> editorialApprovalComment(int itemId, EditorialApprovalCommentRequest editorialApprovalCommentRequest) async
    test('test editorialApprovalComment', () async {
      // TODO
    });

    // Rejects a waiting approval as one of its approvers.
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialInboxItem> editorialApprovalReject(int itemId, { EditorialApprovalRejectRequest editorialApprovalRejectRequest }) async
    test('test editorialApprovalReject', () async {
      // TODO
    });

    // What a client needs to know before it edits: settings, upload limit, languages.
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialCapabilities> editorialCapabilities({ String ifNoneMatch }) async
    test('test editorialCapabilities', () async {
      // TODO
    });

    // Creates content below a location (GraphQL createContent), a draft unless publish is true.
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialContentResult> editorialContentCreate(EditorialContentCreateRequest editorialContentCreateRequest) async
    test('test editorialContentCreate', () async {
      // TODO
    });

    // The field-wise difference of two versions of an object.
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialDiff> editorialDiff(int objectId, int from, { int to, String language, String ifNoneMatch }) async
    test('test editorialDiff', () async {
      // TODO
    });

    // Creates a draft of an object, from the current or a given version, in a language.
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialVersion> editorialDraftsCreate(int objectId, { EditorialDraftsCreateRequest editorialDraftsCreateRequest }) async
    test('test editorialDraftsCreate', () async {
      // TODO
    });

    // Discards a draft the requester may remove.
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialVersion> editorialDraftsDiscard(int objectId, int version) async
    test('test editorialDraftsDiscard', () async {
      // TODO
    });

    // What the edit form of a draft of the requester shows (content/edit/edit.tpl): the object, its class, the language, the fields with their datatype and stored value, and the session's form token. The form posts to content/edit.
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialForm> editorialDraftsForm(int objectId, int version, { String language, String ifNoneMatch }) async
    test('test editorialDraftsForm', () async {
      // TODO
    });

    // Publishes a draft of the requester through content/publish (its workflows, an approval or a wait-until-date event, apply).
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialScheduleResult> editorialDraftsPublish(int objectId, int version) async
    test('test editorialDraftsPublish', () async {
      // TODO
    });

    // Who is editing an object: its drafts changed in the last hour, by version, language and author id.
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialEditing> editorialEditing(int objectId, { String ifNoneMatch }) async
    test('test editorialEditing', () async {
      // TODO
    });

    // The collaboration inbox of the requester: approvals and other items, newest first.
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialInbox> editorialInbox({ String status, String role, String type, int limit, int offset, String ifNoneMatch }) async
    test('test editorialInbox', () async {
      // TODO
    });

    // Places content at one more location (GraphQL addLocation).
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialContentResult> editorialLocationAdd(int objectId, EditorialLocationAddRequest editorialLocationAddRequest) async
    test('test editorialLocationAdd', () async {
      // TODO
    });

    // Hides a location and what is below it (GraphQL hideContent).
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialContentResult> editorialLocationHide(int nodeId) async
    test('test editorialLocationHide', () async {
      // TODO
    });

    // Moves a location below another (GraphQL moveContent).
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialContentResult> editorialLocationMove(int nodeId, EditorialLocationMoveRequest editorialLocationMoveRequest) async
    test('test editorialLocationMove', () async {
      // TODO
    });

    // Removes a location, to the trash by default (GraphQL deleteContent).
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialContentResult> editorialLocationRemove(int nodeId, { EditorialLocationRemoveRequest editorialLocationRemoveRequest }) async
    test('test editorialLocationRemove', () async {
      // TODO
    });

    // Reveals a hidden location (GraphQL revealContent).
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialContentResult> editorialLocationReveal(int nodeId) async
    test('test editorialLocationReveal', () async {
      // TODO
    });

    // Takes the edit lock of an object in a language, or extends one's own; 409 locked while another user holds it.
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialLock> editorialLockAcquire(int objectId, { EditorialLockAcquireRequest editorialLockAcquireRequest }) async
    test('test editorialLockAcquire', () async {
      // TODO
    });

    // Breaks the edit lock of another user (content/unlock); the break is audited and its holder told at the next store.
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialLock> editorialLockForceRelease(int objectId, { EditorialLockForceReleaseRequest editorialLockForceReleaseRequest }) async
    test('test editorialLockForceRelease', () async {
      // TODO
    });

    // Who holds an object in a language for editing, since when and until when.
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialLock> editorialLockGet(int objectId, { String language, String ifNoneMatch }) async
    test('test editorialLockGet', () async {
      // TODO
    });

    // Gives back one's own edit lock of an object in a language.
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialLock> editorialLockRelease(int objectId, { EditorialLockForceReleaseRequest editorialLockForceReleaseRequest }) async
    test('test editorialLockRelease', () async {
      // TODO
    });

    // The drafts of the requester, newest first (content/draft).
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialMyDraftPage> editorialMyDrafts({ int limit, int offset, String ifNoneMatch }) async
    test('test editorialMyDrafts', () async {
      // TODO
    });

    // A short-lived token to read a version with preview(token:) (GraphQL createPreviewToken).
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialPreviewToken> editorialPreviewToken(int objectId, int version, { EditorialPreviewTokenRequest editorialPreviewTokenRequest }) async
    test('test editorialPreviewToken', () async {
      // TODO
    });

    // When an object is to be published and taken down, and whether its class can be scheduled.
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialSchedule> editorialSchedule(int objectId, { String ifNoneMatch }) async
    test('test editorialSchedule', () async {
      // TODO
    });

    // Writes the publish and take-down dates into a draft of the requester, and publishes it to wait for the date when asked.
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialScheduleResult> editorialScheduleSet(int objectId, int version, { EditorialScheduleSetRequest editorialScheduleSetRequest }) async
    test('test editorialScheduleSet', () async {
      // TODO
    });

    // Adds a translation copied from the main language, with these fields (GraphQL translateContent).
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialContentResult> editorialTranslationAdd(int objectId, String language, { EditorialTranslationAddRequest editorialTranslationAddRequest }) async
    test('test editorialTranslationAdd', () async {
      // TODO
    });

    // Removes a translation (content/removetranslation); never the main or the last language.
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialContentResult> editorialTranslationRemove(int objectId, String language) async
    test('test editorialTranslationRemove', () async {
      // TODO
    });

    // One version of an object.
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialVersion> editorialVersion(int objectId, int version, { String ifNoneMatch }) async
    test('test editorialVersion', () async {
      // TODO
    });

    // The versions of an object the requester may read, newest first.
    //
    // Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<EditorialVersionPage> editorialVersions(int objectId, { String status, int limit, int offset, String ifNoneMatch }) async
    test('test editorialVersions', () async {
      // TODO
    });

  });
}
