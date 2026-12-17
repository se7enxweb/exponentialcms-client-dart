# exponentialcms_client.api.AccountApi

## Load the API package
```dart
import 'package:exponentialcms_client/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**accountApiKeysCreate**](AccountApi.md#accountapikeyscreate) | **POST** /account/api-keys | Make an API key for the user; its token is answered once. Not with an API key.
[**accountApiKeysList**](AccountApi.md#accountapikeyslist) | **GET** /account/api-keys | The user's own API keys, what a new one may have.
[**accountApiKeysRevoke**](AccountApi.md#accountapikeysrevoke) | **DELETE** /account/api-keys/{id} | Revoke one of the user's own API keys (also the one this request uses).
[**accountAvatarDelete**](AccountApi.md#accountavatardelete) | **DELETE** /account/avatar | Remove the picture; published as a new version.
[**accountAvatarSet**](AccountApi.md#accountavatarset) | **PUT** /account/avatar | A new picture (JPEG, PNG, GIF or WebP, base64) in the image field AvatarField; published as a new version.
[**accountEmailChange**](AccountApi.md#accountemailchange) | **POST** /account/email | A new e-mail address with the current password; it takes effect once confirmed from the new mailbox. Not with an API key, not for two-step accounts.
[**accountGdprDeletionCancel**](AccountApi.md#accountgdprdeletioncancel) | **DELETE** /account/gdpr/deletion | Cancel the deletion request before it is due.
[**accountGdprDeletionRequest**](AccountApi.md#accountgdprdeletionrequest) | **POST** /account/gdpr/deletion | Ask to delete the account, with the current password and the login typed again; carried out after the cooling-off period. Not with an API key, not for two-step accounts.
[**accountGdprDeletionStatus**](AccountApi.md#accountgdprdeletionstatus) | **GET** /account/gdpr/deletion | Whether the user asked to delete the account, and when it is due.
[**accountGdprExport**](AccountApi.md#accountgdprexport) | **GET** /account/gdpr/export | The account as exp:user:export writes it (login, e-mail, names, state, groups, last visit; never a password).
[**accountMe**](AccountApi.md#accountme) | **GET** /account/me | The user the request acts as: login, e-mail, name, groups, how it signed in.
[**accountPasswordChange**](AccountApi.md#accountpasswordchange) | **POST** /account/password | Change the password with the current one. Not for an account with two-step sign-in (web form only), not with an API key.
[**accountPreferencesGet**](AccountApi.md#accountpreferencesget) | **GET** /account/preferences | The preferences of the user that the site opens to the API.
[**accountPreferencesSet**](AccountApi.md#accountpreferencesset) | **PATCH** /account/preferences | Set one preference the site opens to the API.
[**accountProfileGet**](AccountApi.md#accountprofileget) | **GET** /account/profile | The fields of the user's own object that the API may answer, which of them may be changed, the picture.
[**accountProfileUpdate**](AccountApi.md#accountprofileupdate) | **PATCH** /account/profile | Change fields of the user's own object that the site opens (ProfileFieldList[]); published as a new version.
[**accountSessionsList**](AccountApi.md#accountsessionslist) | **GET** /account/sessions | The user's signed-in sessions now, the current one first.
[**accountSessionsRevoke**](AccountApi.md#accountsessionsrevoke) | **DELETE** /account/sessions/{id} | Ends one of the user's sessions.
[**accountSessionsRevokeOthers**](AccountApi.md#accountsessionsrevokeothers) | **POST** /account/sessions/revoke-others | Ends every session of the user but the one of this request.


# **accountApiKeysCreate**
> AccountNewApiKey accountApiKeysCreate(accountApiKeysCreateRequest)

Make an API key for the user; its token is answered once. Not with an API key.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = AccountApi();
final accountApiKeysCreateRequest = AccountApiKeysCreateRequest(); // AccountApiKeysCreateRequest | 

try {
    final result = api_instance.accountApiKeysCreate(accountApiKeysCreateRequest);
    print(result);
} catch (e) {
    print('Exception when calling AccountApi->accountApiKeysCreate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **accountApiKeysCreateRequest** | [**AccountApiKeysCreateRequest**](AccountApiKeysCreateRequest.md)|  | 

### Return type

[**AccountNewApiKey**](AccountNewApiKey.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountApiKeysList**
> AccountApiKeys accountApiKeysList(ifNoneMatch)

The user's own API keys, what a new one may have.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = AccountApi();
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.accountApiKeysList(ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling AccountApi->accountApiKeysList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**AccountApiKeys**](AccountApiKeys.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountApiKeysRevoke**
> AccountRevokedApiKey accountApiKeysRevoke(id)

Revoke one of the user's own API keys (also the one this request uses).

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = AccountApi();
final id = 56; // int | 

try {
    final result = api_instance.accountApiKeysRevoke(id);
    print(result);
} catch (e) {
    print('Exception when calling AccountApi->accountApiKeysRevoke: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**AccountRevokedApiKey**](AccountRevokedApiKey.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountAvatarDelete**
> AccountProfile accountAvatarDelete()

Remove the picture; published as a new version.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = AccountApi();

try {
    final result = api_instance.accountAvatarDelete();
    print(result);
} catch (e) {
    print('Exception when calling AccountApi->accountAvatarDelete: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**AccountProfile**](AccountProfile.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountAvatarSet**
> AccountProfile accountAvatarSet(accountAvatarSetRequest)

A new picture (JPEG, PNG, GIF or WebP, base64) in the image field AvatarField; published as a new version.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = AccountApi();
final accountAvatarSetRequest = AccountAvatarSetRequest(); // AccountAvatarSetRequest | 

try {
    final result = api_instance.accountAvatarSet(accountAvatarSetRequest);
    print(result);
} catch (e) {
    print('Exception when calling AccountApi->accountAvatarSet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **accountAvatarSetRequest** | [**AccountAvatarSetRequest**](AccountAvatarSetRequest.md)|  | 

### Return type

[**AccountProfile**](AccountProfile.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountEmailChange**
> AccountEmailChange accountEmailChange(accountEmailChangeRequest)

A new e-mail address with the current password; it takes effect once confirmed from the new mailbox. Not with an API key, not for two-step accounts.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = AccountApi();
final accountEmailChangeRequest = AccountEmailChangeRequest(); // AccountEmailChangeRequest | 

try {
    final result = api_instance.accountEmailChange(accountEmailChangeRequest);
    print(result);
} catch (e) {
    print('Exception when calling AccountApi->accountEmailChange: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **accountEmailChangeRequest** | [**AccountEmailChangeRequest**](AccountEmailChangeRequest.md)|  | 

### Return type

[**AccountEmailChange**](AccountEmailChange.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountGdprDeletionCancel**
> AccountDeletion accountGdprDeletionCancel()

Cancel the deletion request before it is due.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = AccountApi();

try {
    final result = api_instance.accountGdprDeletionCancel();
    print(result);
} catch (e) {
    print('Exception when calling AccountApi->accountGdprDeletionCancel: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**AccountDeletion**](AccountDeletion.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountGdprDeletionRequest**
> AccountDeletion accountGdprDeletionRequest(accountGdprDeletionRequestRequest)

Ask to delete the account, with the current password and the login typed again; carried out after the cooling-off period. Not with an API key, not for two-step accounts.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = AccountApi();
final accountGdprDeletionRequestRequest = AccountGdprDeletionRequestRequest(); // AccountGdprDeletionRequestRequest | 

try {
    final result = api_instance.accountGdprDeletionRequest(accountGdprDeletionRequestRequest);
    print(result);
} catch (e) {
    print('Exception when calling AccountApi->accountGdprDeletionRequest: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **accountGdprDeletionRequestRequest** | [**AccountGdprDeletionRequestRequest**](AccountGdprDeletionRequestRequest.md)|  | 

### Return type

[**AccountDeletion**](AccountDeletion.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountGdprDeletionStatus**
> AccountDeletion accountGdprDeletionStatus(ifNoneMatch)

Whether the user asked to delete the account, and when it is due.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = AccountApi();
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.accountGdprDeletionStatus(ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling AccountApi->accountGdprDeletionStatus: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**AccountDeletion**](AccountDeletion.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountGdprExport**
> AccountExport accountGdprExport(ifNoneMatch)

The account as exp:user:export writes it (login, e-mail, names, state, groups, last visit; never a password).

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = AccountApi();
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.accountGdprExport(ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling AccountApi->accountGdprExport: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**AccountExport**](AccountExport.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountMe**
> AccountMe accountMe(ifNoneMatch)

The user the request acts as: login, e-mail, name, groups, how it signed in.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = AccountApi();
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.accountMe(ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling AccountApi->accountMe: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**AccountMe**](AccountMe.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountPasswordChange**
> AccountPasswordChanged accountPasswordChange(accountPasswordChangeRequest)

Change the password with the current one. Not for an account with two-step sign-in (web form only), not with an API key.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = AccountApi();
final accountPasswordChangeRequest = AccountPasswordChangeRequest(); // AccountPasswordChangeRequest | 

try {
    final result = api_instance.accountPasswordChange(accountPasswordChangeRequest);
    print(result);
} catch (e) {
    print('Exception when calling AccountApi->accountPasswordChange: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **accountPasswordChangeRequest** | [**AccountPasswordChangeRequest**](AccountPasswordChangeRequest.md)|  | 

### Return type

[**AccountPasswordChanged**](AccountPasswordChanged.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountPreferencesGet**
> AccountPreferences accountPreferencesGet(ifNoneMatch)

The preferences of the user that the site opens to the API.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = AccountApi();
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.accountPreferencesGet(ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling AccountApi->accountPreferencesGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**AccountPreferences**](AccountPreferences.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountPreferencesSet**
> AccountPreference accountPreferencesSet(accountPreferencesSetRequest)

Set one preference the site opens to the API.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = AccountApi();
final accountPreferencesSetRequest = AccountPreferencesSetRequest(); // AccountPreferencesSetRequest | 

try {
    final result = api_instance.accountPreferencesSet(accountPreferencesSetRequest);
    print(result);
} catch (e) {
    print('Exception when calling AccountApi->accountPreferencesSet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **accountPreferencesSetRequest** | [**AccountPreferencesSetRequest**](AccountPreferencesSetRequest.md)|  | 

### Return type

[**AccountPreference**](AccountPreference.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountProfileGet**
> AccountProfile accountProfileGet(ifNoneMatch)

The fields of the user's own object that the API may answer, which of them may be changed, the picture.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = AccountApi();
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.accountProfileGet(ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling AccountApi->accountProfileGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**AccountProfile**](AccountProfile.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountProfileUpdate**
> AccountProfile accountProfileUpdate(accountProfileUpdateRequest)

Change fields of the user's own object that the site opens (ProfileFieldList[]); published as a new version.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = AccountApi();
final accountProfileUpdateRequest = AccountProfileUpdateRequest(); // AccountProfileUpdateRequest | 

try {
    final result = api_instance.accountProfileUpdate(accountProfileUpdateRequest);
    print(result);
} catch (e) {
    print('Exception when calling AccountApi->accountProfileUpdate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **accountProfileUpdateRequest** | [**AccountProfileUpdateRequest**](AccountProfileUpdateRequest.md)|  | 

### Return type

[**AccountProfile**](AccountProfile.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountSessionsList**
> AccountSessions accountSessionsList(ifNoneMatch)

The user's signed-in sessions now, the current one first.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = AccountApi();
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.accountSessionsList(ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling AccountApi->accountSessionsList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**AccountSessions**](AccountSessions.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountSessionsRevoke**
> AccountRevokedSessions accountSessionsRevoke(id)

Ends one of the user's sessions.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = AccountApi();
final id = 56; // int | 

try {
    final result = api_instance.accountSessionsRevoke(id);
    print(result);
} catch (e) {
    print('Exception when calling AccountApi->accountSessionsRevoke: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**AccountRevokedSessions**](AccountRevokedSessions.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountSessionsRevokeOthers**
> AccountRevokedSessions accountSessionsRevokeOthers()

Ends every session of the user but the one of this request.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = AccountApi();

try {
    final result = api_instance.accountSessionsRevokeOthers();
    print(result);
} catch (e) {
    print('Exception when calling AccountApi->accountSessionsRevokeOthers: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**AccountRevokedSessions**](AccountRevokedSessions.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

