# exponentialcms_client.api.ObjectsApi

## Load the API package
```dart
import 'package:exponentialcms_client/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**objectsRelations**](ObjectsApi.md#objectsrelations) | **GET** /objects/relations/{objectId} | The objects related to an object, outgoing and reverse, with the kind of relation (common, embed, link, attribute).
[**objectsRelationsAdd**](ObjectsApi.md#objectsrelationsadd) | **POST** /objects/relations/{objectId}/drafts/{version}/add | Relates objects to the requester's own draft (common relations), as Add related objects of the edit form; the object itself and relations it has already are skipped.
[**objectsRelationsRemove**](ObjectsApi.md#objectsrelationsremove) | **POST** /objects/relations/{objectId}/drafts/{version}/remove | Takes common relations off the requester's own draft, as Remove of the edit form's related objects; relations from the fields (embed, link, attribute) stay.
[**objectsSections**](ObjectsApi.md#objectssections) | **GET** /objects/sections | The sections of the installation.
[**objectsSectionsAssign**](ObjectsApi.md#objectssectionsassign) | **POST** /objects/sections/{sectionId}/assign | Gives a section to the object of a node and, by scope, the objects below it, as the page section/assign does.
[**objectsStates**](ObjectsApi.md#objectsstates) | **GET** /objects/states/{objectId} | The object's state in each state group.
[**objectsStatesSet**](ObjectsApi.md#objectsstatesset) | **PUT** /objects/states/{objectId} | Sets states of an object as the page state/assign does: group/state identifiers, one per group, each one the requester may assign.
[**objectsTrash**](ObjectsApi.md#objectstrash) | **GET** /objects/trash | The trash, newest first, by words in the name.
[**objectsTrashPurge**](ObjectsApi.md#objectstrashpurge) | **POST** /objects/trash/purge | Purges objects of the trash for good, as Remove on the trash page does; an id not in the trash is skipped, never touched.
[**objectsTrashRestore**](ObjectsApi.md#objectstrashrestore) | **POST** /objects/trash/{objectId}/restore | Restores an object of the trash below its original parent, or below parentNodeId, as the page content/restore does.


# **objectsRelations**
> ObjectsRelations objectsRelations(objectId, direction, limit, ifNoneMatch)

The objects related to an object, outgoing and reverse, with the kind of relation (common, embed, link, attribute).

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = ObjectsApi();
final objectId = 56; // int | 
final direction = direction_example; // String | 
final limit = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.objectsRelations(objectId, direction, limit, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling ObjectsApi->objectsRelations: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **int**|  | 
 **direction** | **String**|  | [optional] [default to 'both']
 **limit** | **int**|  | [optional] [default to 50]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**ObjectsRelations**](ObjectsRelations.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **objectsRelationsAdd**
> ObjectsDraftRelations objectsRelationsAdd(objectId, version, objectsRelationsAddRequest)

Relates objects to the requester's own draft (common relations), as Add related objects of the edit form; the object itself and relations it has already are skipped.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = ObjectsApi();
final objectId = 56; // int | 
final version = 56; // int | 
final objectsRelationsAddRequest = ObjectsRelationsAddRequest(); // ObjectsRelationsAddRequest | 

try {
    final result = api_instance.objectsRelationsAdd(objectId, version, objectsRelationsAddRequest);
    print(result);
} catch (e) {
    print('Exception when calling ObjectsApi->objectsRelationsAdd: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **int**|  | 
 **version** | **int**|  | 
 **objectsRelationsAddRequest** | [**ObjectsRelationsAddRequest**](ObjectsRelationsAddRequest.md)|  | 

### Return type

[**ObjectsDraftRelations**](ObjectsDraftRelations.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **objectsRelationsRemove**
> ObjectsDraftRelations objectsRelationsRemove(objectId, version, objectsRelationsRemoveRequest)

Takes common relations off the requester's own draft, as Remove of the edit form's related objects; relations from the fields (embed, link, attribute) stay.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = ObjectsApi();
final objectId = 56; // int | 
final version = 56; // int | 
final objectsRelationsRemoveRequest = ObjectsRelationsRemoveRequest(); // ObjectsRelationsRemoveRequest | 

try {
    final result = api_instance.objectsRelationsRemove(objectId, version, objectsRelationsRemoveRequest);
    print(result);
} catch (e) {
    print('Exception when calling ObjectsApi->objectsRelationsRemove: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **int**|  | 
 **version** | **int**|  | 
 **objectsRelationsRemoveRequest** | [**ObjectsRelationsRemoveRequest**](ObjectsRelationsRemoveRequest.md)|  | 

### Return type

[**ObjectsDraftRelations**](ObjectsDraftRelations.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **objectsSections**
> ObjectsSections objectsSections(ifNoneMatch)

The sections of the installation.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = ObjectsApi();
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.objectsSections(ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling ObjectsApi->objectsSections: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**ObjectsSections**](ObjectsSections.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **objectsSectionsAssign**
> ObjectsSectionAssigned objectsSectionsAssign(sectionId, objectsSectionsAssignRequest)

Gives a section to the object of a node and, by scope, the objects below it, as the page section/assign does.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = ObjectsApi();
final sectionId = 56; // int | 
final objectsSectionsAssignRequest = ObjectsSectionsAssignRequest(); // ObjectsSectionsAssignRequest | 

try {
    final result = api_instance.objectsSectionsAssign(sectionId, objectsSectionsAssignRequest);
    print(result);
} catch (e) {
    print('Exception when calling ObjectsApi->objectsSectionsAssign: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **sectionId** | **int**|  | 
 **objectsSectionsAssignRequest** | [**ObjectsSectionsAssignRequest**](ObjectsSectionsAssignRequest.md)|  | 

### Return type

[**ObjectsSectionAssigned**](ObjectsSectionAssigned.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **objectsStates**
> ObjectsStates objectsStates(objectId, ifNoneMatch)

The object's state in each state group.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = ObjectsApi();
final objectId = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.objectsStates(objectId, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling ObjectsApi->objectsStates: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **int**|  | 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**ObjectsStates**](ObjectsStates.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **objectsStatesSet**
> ObjectsStatesSet objectsStatesSet(objectId, objectsStatesSetRequest)

Sets states of an object as the page state/assign does: group/state identifiers, one per group, each one the requester may assign.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = ObjectsApi();
final objectId = 56; // int | 
final objectsStatesSetRequest = ObjectsStatesSetRequest(); // ObjectsStatesSetRequest | 

try {
    final result = api_instance.objectsStatesSet(objectId, objectsStatesSetRequest);
    print(result);
} catch (e) {
    print('Exception when calling ObjectsApi->objectsStatesSet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **int**|  | 
 **objectsStatesSetRequest** | [**ObjectsStatesSetRequest**](ObjectsStatesSetRequest.md)|  | 

### Return type

[**ObjectsStatesSet**](ObjectsStatesSet.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **objectsTrash**
> ObjectsTrash objectsTrash(q, limit, offset, ifNoneMatch)

The trash, newest first, by words in the name.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = ObjectsApi();
final q = q_example; // String | 
final limit = 56; // int | 
final offset = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.objectsTrash(q, limit, offset, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling ObjectsApi->objectsTrash: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **q** | **String**|  | [optional] 
 **limit** | **int**|  | [optional] [default to 25]
 **offset** | **int**|  | [optional] [default to 0]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**ObjectsTrash**](ObjectsTrash.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **objectsTrashPurge**
> ObjectsPurged objectsTrashPurge(objectsTrashPurgeRequest)

Purges objects of the trash for good, as Remove on the trash page does; an id not in the trash is skipped, never touched.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = ObjectsApi();
final objectsTrashPurgeRequest = ObjectsTrashPurgeRequest(); // ObjectsTrashPurgeRequest | 

try {
    final result = api_instance.objectsTrashPurge(objectsTrashPurgeRequest);
    print(result);
} catch (e) {
    print('Exception when calling ObjectsApi->objectsTrashPurge: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectsTrashPurgeRequest** | [**ObjectsTrashPurgeRequest**](ObjectsTrashPurgeRequest.md)|  | 

### Return type

[**ObjectsPurged**](ObjectsPurged.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **objectsTrashRestore**
> ObjectsRestored objectsTrashRestore(objectId, objectsTrashRestoreRequest)

Restores an object of the trash below its original parent, or below parentNodeId, as the page content/restore does.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = ObjectsApi();
final objectId = 56; // int | 
final objectsTrashRestoreRequest = ObjectsTrashRestoreRequest(); // ObjectsTrashRestoreRequest | 

try {
    final result = api_instance.objectsTrashRestore(objectId, objectsTrashRestoreRequest);
    print(result);
} catch (e) {
    print('Exception when calling ObjectsApi->objectsTrashRestore: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **objectId** | **int**|  | 
 **objectsTrashRestoreRequest** | [**ObjectsTrashRestoreRequest**](ObjectsTrashRestoreRequest.md)|  | [optional] 

### Return type

[**ObjectsRestored**](ObjectsRestored.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

