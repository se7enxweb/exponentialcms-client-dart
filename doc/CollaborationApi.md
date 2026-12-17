# exponentialcms_client.api.CollaborationApi

## Load the API package
```dart
import 'package:exponentialcms_client/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**collaborationGroups**](CollaborationApi.md#collaborationgroups) | **GET** /collaboration/groups | The requester's collaboration groups, with their item and unread counts.
[**collaborationGroupsCreate**](CollaborationApi.md#collaborationgroupscreate) | **POST** /collaboration/groups | Creates a group of the requester, as the collaboration page does.
[**collaborationGroupsDelete**](CollaborationApi.md#collaborationgroupsdelete) | **DELETE** /collaboration/groups/{id} | Deletes a group of the requester and its subgroups; their items go to the main group, never away.
[**collaborationGroupsRename**](CollaborationApi.md#collaborationgroupsrename) | **PATCH** /collaboration/groups/{id} | Renames a group of the requester; never the main group.
[**collaborationItem**](CollaborationApi.md#collaborationitem) | **GET** /collaboration/items/{id} | One item with its participants and messages (by user id and name only). Reading it does not mark it read.
[**collaborationItems**](CollaborationApi.md#collaborationitems) | **GET** /collaboration/items | The requester's collaboration items by group, state, role, type and read state, newest first.
[**collaborationItemsMarkRead**](CollaborationApi.md#collaborationitemsmarkread) | **POST** /collaboration/items/{id}/read | Marks an item and its messages read for the requester, as opening it on the collaboration page does.
[**collaborationItemsMove**](CollaborationApi.md#collaborationitemsmove) | **POST** /collaboration/items/{id}/group | Files an item the requester takes part in into one of the requester's groups.
[**collaborationMessagesAdd**](CollaborationApi.md#collaborationmessagesadd) | **POST** /collaboration/items/{id}/messages | Adds a message to an item, as the comment of the approval page does: only while the item is open or waiting.


# **collaborationGroups**
> CollaborationGroups collaborationGroups(ifNoneMatch)

The requester's collaboration groups, with their item and unread counts.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CollaborationApi();
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.collaborationGroups(ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling CollaborationApi->collaborationGroups: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**CollaborationGroups**](CollaborationGroups.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **collaborationGroupsCreate**
> CollaborationGroup collaborationGroupsCreate(collaborationGroupsCreateRequest)

Creates a group of the requester, as the collaboration page does.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CollaborationApi();
final collaborationGroupsCreateRequest = CollaborationGroupsCreateRequest(); // CollaborationGroupsCreateRequest | 

try {
    final result = api_instance.collaborationGroupsCreate(collaborationGroupsCreateRequest);
    print(result);
} catch (e) {
    print('Exception when calling CollaborationApi->collaborationGroupsCreate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **collaborationGroupsCreateRequest** | [**CollaborationGroupsCreateRequest**](CollaborationGroupsCreateRequest.md)|  | 

### Return type

[**CollaborationGroup**](CollaborationGroup.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **collaborationGroupsDelete**
> CollaborationGroupDeleted collaborationGroupsDelete(id)

Deletes a group of the requester and its subgroups; their items go to the main group, never away.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CollaborationApi();
final id = 56; // int | 

try {
    final result = api_instance.collaborationGroupsDelete(id);
    print(result);
} catch (e) {
    print('Exception when calling CollaborationApi->collaborationGroupsDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**CollaborationGroupDeleted**](CollaborationGroupDeleted.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **collaborationGroupsRename**
> CollaborationGroup collaborationGroupsRename(id, collaborationGroupsRenameRequest)

Renames a group of the requester; never the main group.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CollaborationApi();
final id = 56; // int | 
final collaborationGroupsRenameRequest = CollaborationGroupsRenameRequest(); // CollaborationGroupsRenameRequest | 

try {
    final result = api_instance.collaborationGroupsRename(id, collaborationGroupsRenameRequest);
    print(result);
} catch (e) {
    print('Exception when calling CollaborationApi->collaborationGroupsRename: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **collaborationGroupsRenameRequest** | [**CollaborationGroupsRenameRequest**](CollaborationGroupsRenameRequest.md)|  | 

### Return type

[**CollaborationGroup**](CollaborationGroup.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **collaborationItem**
> CollaborationItemDetail collaborationItem(id, messageLimit, messageOffset, ifNoneMatch)

One item with its participants and messages (by user id and name only). Reading it does not mark it read.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CollaborationApi();
final id = 56; // int | 
final messageLimit = 56; // int | 
final messageOffset = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.collaborationItem(id, messageLimit, messageOffset, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling CollaborationApi->collaborationItem: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **messageLimit** | **int**|  | [optional] [default to 50]
 **messageOffset** | **int**|  | [optional] [default to 0]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**CollaborationItemDetail**](CollaborationItemDetail.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **collaborationItems**
> CollaborationItems collaborationItems(groupId, status, role, type, read, limit, offset, ifNoneMatch)

The requester's collaboration items by group, state, role, type and read state, newest first.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CollaborationApi();
final groupId = 56; // int | 0: every group.
final status = status_example; // String | 
final role = role_example; // String | 
final type = type_example; // String | A collaboration type (ezapprove ...).
final read = read_example; // String | 
final limit = 56; // int | 
final offset = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.collaborationItems(groupId, status, role, type, read, limit, offset, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling CollaborationApi->collaborationItems: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **groupId** | **int**| 0: every group. | [optional] [default to 0]
 **status** | **String**|  | [optional] [default to 'all']
 **role** | **String**|  | [optional] [default to 'all']
 **type** | **String**| A collaboration type (ezapprove ...). | [optional] 
 **read** | **String**|  | [optional] [default to 'all']
 **limit** | **int**|  | [optional] [default to 20]
 **offset** | **int**|  | [optional] [default to 0]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**CollaborationItems**](CollaborationItems.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **collaborationItemsMarkRead**
> CollaborationItem collaborationItemsMarkRead(id)

Marks an item and its messages read for the requester, as opening it on the collaboration page does.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CollaborationApi();
final id = 56; // int | 

try {
    final result = api_instance.collaborationItemsMarkRead(id);
    print(result);
} catch (e) {
    print('Exception when calling CollaborationApi->collaborationItemsMarkRead: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**CollaborationItem**](CollaborationItem.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **collaborationItemsMove**
> CollaborationItem collaborationItemsMove(id, collaborationItemsMoveRequest)

Files an item the requester takes part in into one of the requester's groups.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CollaborationApi();
final id = 56; // int | 
final collaborationItemsMoveRequest = CollaborationItemsMoveRequest(); // CollaborationItemsMoveRequest | 

try {
    final result = api_instance.collaborationItemsMove(id, collaborationItemsMoveRequest);
    print(result);
} catch (e) {
    print('Exception when calling CollaborationApi->collaborationItemsMove: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **collaborationItemsMoveRequest** | [**CollaborationItemsMoveRequest**](CollaborationItemsMoveRequest.md)|  | 

### Return type

[**CollaborationItem**](CollaborationItem.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **collaborationMessagesAdd**
> CollaborationMessage collaborationMessagesAdd(id, collaborationMessagesAddRequest)

Adds a message to an item, as the comment of the approval page does: only while the item is open or waiting.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CollaborationApi();
final id = 56; // int | 
final collaborationMessagesAddRequest = CollaborationMessagesAddRequest(); // CollaborationMessagesAddRequest | 

try {
    final result = api_instance.collaborationMessagesAdd(id, collaborationMessagesAddRequest);
    print(result);
} catch (e) {
    print('Exception when calling CollaborationApi->collaborationMessagesAdd: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **collaborationMessagesAddRequest** | [**CollaborationMessagesAddRequest**](CollaborationMessagesAddRequest.md)|  | 

### Return type

[**CollaborationMessage**](CollaborationMessage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

