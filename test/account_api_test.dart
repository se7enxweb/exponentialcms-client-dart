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


/// tests for AccountApi
void main() {
  // final instance = AccountApi();

  group('tests for AccountApi', () {
    // Make an API key for the user; its token is answered once. Not with an API key.
    //
    // Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<AccountNewApiKey> accountApiKeysCreate(AccountApiKeysCreateRequest accountApiKeysCreateRequest) async
    test('test accountApiKeysCreate', () async {
      // TODO
    });

    // The user's own API keys, what a new one may have.
    //
    // Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<AccountApiKeys> accountApiKeysList({ String ifNoneMatch }) async
    test('test accountApiKeysList', () async {
      // TODO
    });

    // Revoke one of the user's own API keys (also the one this request uses).
    //
    // Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<AccountRevokedApiKey> accountApiKeysRevoke(int id) async
    test('test accountApiKeysRevoke', () async {
      // TODO
    });

    // Remove the picture; published as a new version.
    //
    // Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<AccountProfile> accountAvatarDelete() async
    test('test accountAvatarDelete', () async {
      // TODO
    });

    // A new picture (JPEG, PNG, GIF or WebP, base64) in the image field AvatarField; published as a new version.
    //
    // Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<AccountProfile> accountAvatarSet(AccountAvatarSetRequest accountAvatarSetRequest) async
    test('test accountAvatarSet', () async {
      // TODO
    });

    // A new e-mail address with the current password; it takes effect once confirmed from the new mailbox. Not with an API key, not for two-step accounts.
    //
    // Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<AccountEmailChange> accountEmailChange(AccountEmailChangeRequest accountEmailChangeRequest) async
    test('test accountEmailChange', () async {
      // TODO
    });

    // Cancel the deletion request before it is due.
    //
    // Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<AccountDeletion> accountGdprDeletionCancel() async
    test('test accountGdprDeletionCancel', () async {
      // TODO
    });

    // Ask to delete the account, with the current password and the login typed again; carried out after the cooling-off period. Not with an API key, not for two-step accounts.
    //
    // Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<AccountDeletion> accountGdprDeletionRequest(AccountGdprDeletionRequestRequest accountGdprDeletionRequestRequest) async
    test('test accountGdprDeletionRequest', () async {
      // TODO
    });

    // Whether the user asked to delete the account, and when it is due.
    //
    // Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<AccountDeletion> accountGdprDeletionStatus({ String ifNoneMatch }) async
    test('test accountGdprDeletionStatus', () async {
      // TODO
    });

    // The account as exp:user:export writes it (login, e-mail, names, state, groups, last visit; never a password).
    //
    // Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<AccountExport> accountGdprExport({ String ifNoneMatch }) async
    test('test accountGdprExport', () async {
      // TODO
    });

    // The user the request acts as: login, e-mail, name, groups, how it signed in.
    //
    // Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<AccountMe> accountMe({ String ifNoneMatch }) async
    test('test accountMe', () async {
      // TODO
    });

    // Change the password with the current one. Not for an account with two-step sign-in (web form only), not with an API key.
    //
    // Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<AccountPasswordChanged> accountPasswordChange(AccountPasswordChangeRequest accountPasswordChangeRequest) async
    test('test accountPasswordChange', () async {
      // TODO
    });

    // The preferences of the user that the site opens to the API.
    //
    // Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<AccountPreferences> accountPreferencesGet({ String ifNoneMatch }) async
    test('test accountPreferencesGet', () async {
      // TODO
    });

    // Set one preference the site opens to the API.
    //
    // Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<AccountPreference> accountPreferencesSet(AccountPreferencesSetRequest accountPreferencesSetRequest) async
    test('test accountPreferencesSet', () async {
      // TODO
    });

    // The fields of the user's own object that the API may answer, which of them may be changed, the picture.
    //
    // Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<AccountProfile> accountProfileGet({ String ifNoneMatch }) async
    test('test accountProfileGet', () async {
      // TODO
    });

    // Change fields of the user's own object that the site opens (ProfileFieldList[]); published as a new version.
    //
    // Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<AccountProfile> accountProfileUpdate(AccountProfileUpdateRequest accountProfileUpdateRequest) async
    test('test accountProfileUpdate', () async {
      // TODO
    });

    // The user's signed-in sessions now, the current one first.
    //
    // Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<AccountSessions> accountSessionsList({ String ifNoneMatch }) async
    test('test accountSessionsList', () async {
      // TODO
    });

    // Ends one of the user's sessions.
    //
    // Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<AccountRevokedSessions> accountSessionsRevoke(int id) async
    test('test accountSessionsRevoke', () async {
      // TODO
    });

    // Ends every session of the user but the one of this request.
    //
    // Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<AccountRevokedSessions> accountSessionsRevokeOthers() async
    test('test accountSessionsRevokeOthers', () async {
      // TODO
    });

  });
}
