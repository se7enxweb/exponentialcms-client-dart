# exponentialcms_client.api.EditorialApi

## Load the API package
```dart
import 'package:exponentialcms_client/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**editorialApprovalApprove**](EditorialApi.md#editorialapprovalapprove) | **POST** /editorial/approvals/{itemId}/approve | Approves a waiting approval as one of its approvers; the approval workflow then publishes the version (workflow cronjob).
[**editorialApprovalComment**](EditorialApi.md#editorialapprovalcomment) | **POST** /editorial/approvals/{itemId}/comments | Adds a comment to a collaboration item the requester takes part in, while it is open or waiting (as the approval page).
[**editorialApprovalReject**](EditorialApi.md#editorialapprovalreject) | **POST** /editorial/approvals/{itemId}/reject | Rejects a waiting approval as one of its approvers.
[**editorialCapabilities**](EditorialApi.md#editorialcapabilities) | **GET** /editorial/capabilities | What a client needs to know before it edits: settings, upload limit, languages.
[**editorialContentCreate**](EditorialApi.md#editorialcontentcreate) | **POST** /editorial/content | Creates content below a location (GraphQL createContent), a draft unless publish is true.
[**editorialDiff**](EditorialApi.md#editorialdiff) | **GET** /editorial/objects/{objectId}/diff | The field-wise difference of two versions of an object.
[**editorialDraftsCreate**](EditorialApi.md#editorialdraftscreate) | **POST** /editorial/objects/{objectId}/drafts | Creates a draft of an object, from the current or a given version, in a language.
[**editorialDraftsDiscard**](EditorialApi.md#editorialdraftsdiscard) | **POST** /editorial/objects/{objectId}/versions/{version}/discard | Discards a draft the requester may remove.
[**editorialDraftsForm**](EditorialApi.md#editorialdraftsform) | **GET** /editorial/objects/{objectId}/versions/{version}/form | What the edit form of a draft of the requester shows (content/edit/edit.tpl): the object, its class, the language, the fields with their datatype and stored value, and the session's form token. The form posts to content/edit.
[**editorialDraftsPublish**](EditorialApi.md#editorialdraftspublish) | **POST** /editorial/objects/{objectId}/versions/{version}/publish | Publishes a draft of the requester through content/publish (its workflows, an approval or a wait-until-date event, apply).
[**editorialDraftsUpdate**](EditorialApi.md#editorialdraftsupdate) | **PATCH** /editorial/objects/{objectId}/versions/{version} | Writes field values into a draft of the requester, the same version (no new one); the fields not given keep their value (GraphQL updateDraft).
[**editorialEditing**](EditorialApi.md#editorialediting) | **GET** /editorial/objects/{objectId}/editing | Who is editing an object: its drafts changed in the last hour, by version, language and author id.
[**editorialInbox**](EditorialApi.md#editorialinbox) | **GET** /editorial/inbox | The collaboration inbox of the requester: approvals and other items, newest first.
[**editorialLocationAdd**](EditorialApi.md#editoriallocationadd) | **POST** /editorial/objects/{objectId}/locations | Places content at one more location (GraphQL addLocation).
[**editorialLocationHide**](EditorialApi.md#editoriallocationhide) | **POST** /editorial/locations/{nodeId}/hide | Hides a location and what is below it (GraphQL hideContent).
[**editorialLocationMove**](EditorialApi.md#editoriallocationmove) | **POST** /editorial/locations/{nodeId}/move | Moves a location below another (GraphQL moveContent).
[**editorialLocationRemove**](EditorialApi.md#editoriallocationremove) | **DELETE** /editorial/locations/{nodeId} | Removes a location, to the trash by default (GraphQL deleteContent).
[**editorialLocationReveal**](EditorialApi.md#editoriallocationreveal) | **POST** /editorial/locations/{nodeId}/reveal | Reveals a hidden location (GraphQL revealContent).
[**editorialLockAcquire**](EditorialApi.md#editoriallockacquire) | **POST** /editorial/objects/{objectId}/lock | Takes the edit lock of an object in a language, or extends one's own; 409 locked while another user holds it.
[**editorialLockForceRelease**](EditorialApi.md#editoriallockforcerelease) | **POST** /editorial/objects/{objectId}/lock/force-release | Breaks the edit lock of another user (content/unlock); the break is audited and its holder told at the next store.
[**editorialLockGet**](EditorialApi.md#editoriallockget) | **GET** /editorial/objects/{objectId}/lock | Who holds an object in a language for editing, since when and until when.
[**editorialLockRelease**](EditorialApi.md#editoriallockrelease) | **POST** /editorial/objects/{objectId}/lock/release | Gives back one's own edit lock of an object in a language.
[**editorialMyDrafts**](EditorialApi.md#editorialmydrafts) | **GET** /editorial/my-drafts | The drafts of the requester, newest first (content/draft).
[**editorialPreviewToken**](EditorialApi.md#editorialpreviewtoken) | **POST** /editorial/objects/{objectId}/versions/{version}/preview-token | A short-lived token to read a version with preview(token:) (GraphQL createPreviewToken).
[**editorialSchedule**](EditorialApi.md#editorialschedule) | **GET** /editorial/objects/{objectId}/schedule | When an object is to be published and taken down, and whether its class can be scheduled.
[**editorialScheduleSet**](EditorialApi.md#editorialscheduleset) | **POST** /editorial/objects/{objectId}/versions/{version}/schedule | Writes the publish and take-down dates into a draft of the requester, and publishes it to wait for the date when asked.
[**editorialTranslationAdd**](EditorialApi.md#editorialtranslationadd) | **POST** /editorial/objects/{objectId}/translations/{language} | Adds a translation copied from the main language, with these fields (GraphQL translateContent).
[**editorialTranslationRemove**](EditorialApi.md#editorialtranslationremove) | **DELETE** /editorial/objects/{objectId}/translations/{language} | Removes a translation (content/removetranslation); never the main or the last language.
[**editorialVersion**](EditorialApi.md#editorialversion) | **GET** /editorial/objects/{objectId}/versions/{version} | One version of an object.
[**editorialVersions**](EditorialApi.md#editorialversions) | **GET** /editorial/objects/{objectId}/versions | The versions of an object the requester may read, newest first.


# **editorialApprovalApprove**
> EditorialInboxItem editorialApprovalApprove(itemId, editorialApprovalApproveRequest)

Approves a waiting approval as one of its approvers; the approval workflow then publishes the version (workflow cronjob).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final itemId = 56; // int | 
final editorialApprovalApproveRequest = EditorialApprovalApproveRequest(); // EditorialApprovalApproveRequest | 

try {
    final result = api_instance.editorialApprovalApprove(itemId, editorialApprovalApproveRequest);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialApprovalApprove: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **itemId** | **int**|  | 
 **editorialApprovalApproveRequest** | [**EditorialApprovalApproveRequest**](EditorialApprovalApproveRequest.md)|  | [optional] 

### Return type

[**EditorialInboxItem**](EditorialInboxItem.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialApprovalComment**
> EditorialInboxItem editorialApprovalComment(itemId, editorialApprovalCommentRequest)

Adds a comment to a collaboration item the requester takes part in, while it is open or waiting (as the approval page).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final itemId = 56; // int | 
final editorialApprovalCommentRequest = EditorialApprovalCommentRequest(); // EditorialApprovalCommentRequest | 

try {
    final result = api_instance.editorialApprovalComment(itemId, editorialApprovalCommentRequest);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialApprovalComment: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **itemId** | **int**|  | 
 **editorialApprovalCommentRequest** | [**EditorialApprovalCommentRequest**](EditorialApprovalCommentRequest.md)|  | 

### Return type

[**EditorialInboxItem**](EditorialInboxItem.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialApprovalReject**
> EditorialInboxItem editorialApprovalReject(itemId, editorialApprovalRejectRequest)

Rejects a waiting approval as one of its approvers.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final itemId = 56; // int | 
final editorialApprovalRejectRequest = EditorialApprovalRejectRequest(); // EditorialApprovalRejectRequest | 

try {
    final result = api_instance.editorialApprovalReject(itemId, editorialApprovalRejectRequest);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialApprovalReject: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **itemId** | **int**|  | 
 **editorialApprovalRejectRequest** | [**EditorialApprovalRejectRequest**](EditorialApprovalRejectRequest.md)|  | [optional] 

### Return type

[**EditorialInboxItem**](EditorialInboxItem.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialCapabilities**
> EditorialCapabilities editorialCapabilities(ifNoneMatch)

What a client needs to know before it edits: settings, upload limit, languages.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.editorialCapabilities(ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialCapabilities: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**EditorialCapabilities**](EditorialCapabilities.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialContentCreate**
> EditorialContentResult editorialContentCreate(editorialContentCreateRequest)

Creates content below a location (GraphQL createContent), a draft unless publish is true.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final editorialContentCreateRequest = EditorialContentCreateRequest(); // EditorialContentCreateRequest | 

try {
    final result = api_instance.editorialContentCreate(editorialContentCreateRequest);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialContentCreate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **editorialContentCreateRequest** | [**EditorialContentCreateRequest**](EditorialContentCreateRequest.md)|  | 

### Return type

[**EditorialContentResult**](EditorialContentResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialDiff**
> EditorialDiff editorialDiff(objectId, from, to, language, ifNoneMatch)

The field-wise difference of two versions of an object.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final objectId = 56; // int | 
final from = 56; // int | 
final to = 56; // int | Default: the current version.
final language = language_example; // String | Default: the object's main language.
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.editorialDiff(objectId, from, to, language, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialDiff: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **int**|  | 
 **from** | **int**|  | 
 **to** | **int**| Default: the current version. | [optional] 
 **language** | **String**| Default: the object's main language. | [optional] 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**EditorialDiff**](EditorialDiff.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialDraftsCreate**
> EditorialVersion editorialDraftsCreate(objectId, ifMatch, editorialDraftsCreateRequest)

Creates a draft of an object, from the current or a given version, in a language.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final objectId = 56; // int | 
final ifMatch = ifMatch_example; // String | The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked.
final editorialDraftsCreateRequest = EditorialDraftsCreateRequest(); // EditorialDraftsCreateRequest | 

try {
    final result = api_instance.editorialDraftsCreate(objectId, ifMatch, editorialDraftsCreateRequest);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialDraftsCreate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **int**|  | 
 **ifMatch** | **String**| The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked. | [optional] 
 **editorialDraftsCreateRequest** | [**EditorialDraftsCreateRequest**](EditorialDraftsCreateRequest.md)|  | [optional] 

### Return type

[**EditorialVersion**](EditorialVersion.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialDraftsDiscard**
> EditorialVersion editorialDraftsDiscard(objectId, version)

Discards a draft the requester may remove.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final objectId = 56; // int | 
final version = 56; // int | 

try {
    final result = api_instance.editorialDraftsDiscard(objectId, version);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialDraftsDiscard: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **int**|  | 
 **version** | **int**|  | 

### Return type

[**EditorialVersion**](EditorialVersion.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialDraftsForm**
> EditorialForm editorialDraftsForm(objectId, version, language, ifNoneMatch)

What the edit form of a draft of the requester shows (content/edit/edit.tpl): the object, its class, the language, the fields with their datatype and stored value, and the session's form token. The form posts to content/edit.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final objectId = 56; // int | 
final version = 56; // int | 
final language = language_example; // String | Default: the draft's initial language.
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.editorialDraftsForm(objectId, version, language, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialDraftsForm: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **int**|  | 
 **version** | **int**|  | 
 **language** | **String**| Default: the draft's initial language. | [optional] 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**EditorialForm**](EditorialForm.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialDraftsPublish**
> EditorialScheduleResult editorialDraftsPublish(objectId, version, ifMatch, editorialDraftsPublishRequest)

Publishes a draft of the requester through content/publish (its workflows, an approval or a wait-until-date event, apply).

Optimistic concurrency: with expectedVersion, 409 conflict when another version than that one is published now; with If-Match (the ETag of the draft), 412 conflict when the draft changed since it was read. Nothing is published then. Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final objectId = 56; // int | 
final version = 56; // int | 
final ifMatch = ifMatch_example; // String | The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked.
final editorialDraftsPublishRequest = EditorialDraftsPublishRequest(); // EditorialDraftsPublishRequest | 

try {
    final result = api_instance.editorialDraftsPublish(objectId, version, ifMatch, editorialDraftsPublishRequest);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialDraftsPublish: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **int**|  | 
 **version** | **int**|  | 
 **ifMatch** | **String**| The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked. | [optional] 
 **editorialDraftsPublishRequest** | [**EditorialDraftsPublishRequest**](EditorialDraftsPublishRequest.md)|  | [optional] 

### Return type

[**EditorialScheduleResult**](EditorialScheduleResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialDraftsUpdate**
> EditorialVersion editorialDraftsUpdate(objectId, version, editorialDraftsUpdateRequest, ifMatch)

Writes field values into a draft of the requester, the same version (no new one); the fields not given keep their value (GraphQL updateDraft).

The fields take the encoding of editorial.content.create (EditorialField). The rules are content/edit: the author of the draft who may edit the object in the language. With If-Match (the ETag of editorial.version, editorial.drafts.create or an earlier update): 412 conflict when the draft changed since; nothing is written. The answer carries the new ETag. Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final objectId = 56; // int | 
final version = 56; // int | 
final editorialDraftsUpdateRequest = EditorialDraftsUpdateRequest(); // EditorialDraftsUpdateRequest | 
final ifMatch = ifMatch_example; // String | The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked.

try {
    final result = api_instance.editorialDraftsUpdate(objectId, version, editorialDraftsUpdateRequest, ifMatch);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialDraftsUpdate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **int**|  | 
 **version** | **int**|  | 
 **editorialDraftsUpdateRequest** | [**EditorialDraftsUpdateRequest**](EditorialDraftsUpdateRequest.md)|  | 
 **ifMatch** | **String**| The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked. | [optional] 

### Return type

[**EditorialVersion**](EditorialVersion.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialEditing**
> EditorialEditing editorialEditing(objectId, ifNoneMatch)

Who is editing an object: its drafts changed in the last hour, by version, language and author id.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final objectId = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.editorialEditing(objectId, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialEditing: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **int**|  | 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**EditorialEditing**](EditorialEditing.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialInbox**
> EditorialInbox editorialInbox(status, role, type, limit, offset, ifNoneMatch)

The collaboration inbox of the requester: approvals and other items, newest first.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final status = status_example; // String | 
final role = role_example; // String | 
final type = type_example; // String | A collaboration type (ezapprove ...).
final limit = 56; // int | 
final offset = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.editorialInbox(status, role, type, limit, offset, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialInbox: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | **String**|  | [optional] [default to 'all']
 **role** | **String**|  | [optional] [default to 'all']
 **type** | **String**| A collaboration type (ezapprove ...). | [optional] 
 **limit** | **int**|  | [optional] [default to 20]
 **offset** | **int**|  | [optional] [default to 0]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**EditorialInbox**](EditorialInbox.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialLocationAdd**
> EditorialContentResult editorialLocationAdd(objectId, editorialLocationAddRequest)

Places content at one more location (GraphQL addLocation).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final objectId = 56; // int | 
final editorialLocationAddRequest = EditorialLocationAddRequest(); // EditorialLocationAddRequest | 

try {
    final result = api_instance.editorialLocationAdd(objectId, editorialLocationAddRequest);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialLocationAdd: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **int**|  | 
 **editorialLocationAddRequest** | [**EditorialLocationAddRequest**](EditorialLocationAddRequest.md)|  | 

### Return type

[**EditorialContentResult**](EditorialContentResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialLocationHide**
> EditorialContentResult editorialLocationHide(nodeId)

Hides a location and what is below it (GraphQL hideContent).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final nodeId = 56; // int | 

try {
    final result = api_instance.editorialLocationHide(nodeId);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialLocationHide: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **nodeId** | **int**|  | 

### Return type

[**EditorialContentResult**](EditorialContentResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialLocationMove**
> EditorialContentResult editorialLocationMove(nodeId, editorialLocationMoveRequest)

Moves a location below another (GraphQL moveContent).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final nodeId = 56; // int | 
final editorialLocationMoveRequest = EditorialLocationMoveRequest(); // EditorialLocationMoveRequest | 

try {
    final result = api_instance.editorialLocationMove(nodeId, editorialLocationMoveRequest);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialLocationMove: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **nodeId** | **int**|  | 
 **editorialLocationMoveRequest** | [**EditorialLocationMoveRequest**](EditorialLocationMoveRequest.md)|  | 

### Return type

[**EditorialContentResult**](EditorialContentResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialLocationRemove**
> EditorialContentResult editorialLocationRemove(nodeId, editorialLocationRemoveRequest)

Removes a location, to the trash by default (GraphQL deleteContent).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final nodeId = 56; // int | 
final editorialLocationRemoveRequest = EditorialLocationRemoveRequest(); // EditorialLocationRemoveRequest | 

try {
    final result = api_instance.editorialLocationRemove(nodeId, editorialLocationRemoveRequest);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialLocationRemove: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **nodeId** | **int**|  | 
 **editorialLocationRemoveRequest** | [**EditorialLocationRemoveRequest**](EditorialLocationRemoveRequest.md)|  | [optional] 

### Return type

[**EditorialContentResult**](EditorialContentResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialLocationReveal**
> EditorialContentResult editorialLocationReveal(nodeId)

Reveals a hidden location (GraphQL revealContent).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final nodeId = 56; // int | 

try {
    final result = api_instance.editorialLocationReveal(nodeId);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialLocationReveal: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **nodeId** | **int**|  | 

### Return type

[**EditorialContentResult**](EditorialContentResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialLockAcquire**
> EditorialLock editorialLockAcquire(objectId, editorialLockAcquireRequest)

Takes the edit lock of an object in a language, or extends one's own; 409 locked while another user holds it.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final objectId = 56; // int | 
final editorialLockAcquireRequest = EditorialLockAcquireRequest(); // EditorialLockAcquireRequest | 

try {
    final result = api_instance.editorialLockAcquire(objectId, editorialLockAcquireRequest);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialLockAcquire: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **int**|  | 
 **editorialLockAcquireRequest** | [**EditorialLockAcquireRequest**](EditorialLockAcquireRequest.md)|  | [optional] 

### Return type

[**EditorialLock**](EditorialLock.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialLockForceRelease**
> EditorialLock editorialLockForceRelease(objectId, editorialLockForceReleaseRequest)

Breaks the edit lock of another user (content/unlock); the break is audited and its holder told at the next store.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final objectId = 56; // int | 
final editorialLockForceReleaseRequest = EditorialLockForceReleaseRequest(); // EditorialLockForceReleaseRequest | 

try {
    final result = api_instance.editorialLockForceRelease(objectId, editorialLockForceReleaseRequest);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialLockForceRelease: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **int**|  | 
 **editorialLockForceReleaseRequest** | [**EditorialLockForceReleaseRequest**](EditorialLockForceReleaseRequest.md)|  | [optional] 

### Return type

[**EditorialLock**](EditorialLock.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialLockGet**
> EditorialLock editorialLockGet(objectId, language, ifNoneMatch)

Who holds an object in a language for editing, since when and until when.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final objectId = 56; // int | 
final language = language_example; // String | Default: the object's main language.
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.editorialLockGet(objectId, language, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialLockGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **int**|  | 
 **language** | **String**| Default: the object's main language. | [optional] 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**EditorialLock**](EditorialLock.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialLockRelease**
> EditorialLock editorialLockRelease(objectId, editorialLockForceReleaseRequest)

Gives back one's own edit lock of an object in a language.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final objectId = 56; // int | 
final editorialLockForceReleaseRequest = EditorialLockForceReleaseRequest(); // EditorialLockForceReleaseRequest | 

try {
    final result = api_instance.editorialLockRelease(objectId, editorialLockForceReleaseRequest);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialLockRelease: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **int**|  | 
 **editorialLockForceReleaseRequest** | [**EditorialLockForceReleaseRequest**](EditorialLockForceReleaseRequest.md)|  | [optional] 

### Return type

[**EditorialLock**](EditorialLock.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialMyDrafts**
> EditorialMyDraftPage editorialMyDrafts(limit, offset, ifNoneMatch)

The drafts of the requester, newest first (content/draft).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final limit = 56; // int | 
final offset = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.editorialMyDrafts(limit, offset, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialMyDrafts: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **int**|  | [optional] [default to 20]
 **offset** | **int**|  | [optional] [default to 0]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**EditorialMyDraftPage**](EditorialMyDraftPage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialPreviewToken**
> EditorialPreviewToken editorialPreviewToken(objectId, version, editorialPreviewTokenRequest)

A short-lived token to read a version with preview(token:) (GraphQL createPreviewToken).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final objectId = 56; // int | 
final version = 56; // int | 
final editorialPreviewTokenRequest = EditorialPreviewTokenRequest(); // EditorialPreviewTokenRequest | 

try {
    final result = api_instance.editorialPreviewToken(objectId, version, editorialPreviewTokenRequest);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialPreviewToken: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **int**|  | 
 **version** | **int**|  | 
 **editorialPreviewTokenRequest** | [**EditorialPreviewTokenRequest**](EditorialPreviewTokenRequest.md)|  | [optional] 

### Return type

[**EditorialPreviewToken**](EditorialPreviewToken.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialSchedule**
> EditorialSchedule editorialSchedule(objectId, ifNoneMatch)

When an object is to be published and taken down, and whether its class can be scheduled.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final objectId = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.editorialSchedule(objectId, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialSchedule: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **int**|  | 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**EditorialSchedule**](EditorialSchedule.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialScheduleSet**
> EditorialScheduleResult editorialScheduleSet(objectId, version, editorialScheduleSetRequest)

Writes the publish and take-down dates into a draft of the requester, and publishes it to wait for the date when asked.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final objectId = 56; // int | 
final version = 56; // int | 
final editorialScheduleSetRequest = EditorialScheduleSetRequest(); // EditorialScheduleSetRequest | 

try {
    final result = api_instance.editorialScheduleSet(objectId, version, editorialScheduleSetRequest);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialScheduleSet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **int**|  | 
 **version** | **int**|  | 
 **editorialScheduleSetRequest** | [**EditorialScheduleSetRequest**](EditorialScheduleSetRequest.md)|  | [optional] 

### Return type

[**EditorialScheduleResult**](EditorialScheduleResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialTranslationAdd**
> EditorialContentResult editorialTranslationAdd(objectId, language, editorialTranslationAddRequest)

Adds a translation copied from the main language, with these fields (GraphQL translateContent).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final objectId = 56; // int | 
final language = language_example; // String | 
final editorialTranslationAddRequest = EditorialTranslationAddRequest(); // EditorialTranslationAddRequest | 

try {
    final result = api_instance.editorialTranslationAdd(objectId, language, editorialTranslationAddRequest);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialTranslationAdd: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **int**|  | 
 **language** | **String**|  | 
 **editorialTranslationAddRequest** | [**EditorialTranslationAddRequest**](EditorialTranslationAddRequest.md)|  | [optional] 

### Return type

[**EditorialContentResult**](EditorialContentResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialTranslationRemove**
> EditorialContentResult editorialTranslationRemove(objectId, language)

Removes a translation (content/removetranslation); never the main or the last language.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final objectId = 56; // int | 
final language = language_example; // String | 

try {
    final result = api_instance.editorialTranslationRemove(objectId, language);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialTranslationRemove: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **int**|  | 
 **language** | **String**|  | 

### Return type

[**EditorialContentResult**](EditorialContentResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialVersion**
> EditorialVersion editorialVersion(objectId, version, ifNoneMatch)

One version of an object.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final objectId = 56; // int | 
final version = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.editorialVersion(objectId, version, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialVersion: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **int**|  | 
 **version** | **int**|  | 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**EditorialVersion**](EditorialVersion.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialVersions**
> EditorialVersionPage editorialVersions(objectId, status, limit, offset, ifNoneMatch)

The versions of an object the requester may read, newest first.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = EditorialApi();
final objectId = 56; // int | 
final status = status_example; // String | 
final limit = 56; // int | 
final offset = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.editorialVersions(objectId, status, limit, offset, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling EditorialApi->editorialVersions: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **int**|  | 
 **status** | **String**|  | [optional] [default to 'all']
 **limit** | **int**|  | [optional] [default to 20]
 **offset** | **int**|  | [optional] [default to 0]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**EditorialVersionPage**](EditorialVersionPage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

