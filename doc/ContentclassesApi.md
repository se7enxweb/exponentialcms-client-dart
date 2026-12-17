# exponentialcms_client.api.ContentclassesApi

## Load the API package
```dart
import 'package:exponentialcms_client/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**contentclassesDatatypes**](ContentclassesApi.md#contentclassesdatatypes) | **GET** /contentclasses/datatypes | The datatypes a class attribute can have here (content.ini AvailableDataTypes[]), with what each supports and how often it is used.
[**contentclassesGet**](ContentclassesApi.md#contentclassesget) | **GET** /contentclasses/{id} | One class with its patterns, default sort, translations, groups, a draft in the class editor and every attribute definition.
[**contentclassesGroups**](ContentclassesApi.md#contentclassesgroups) | **GET** /contentclasses/groups | The class groups by name, with how many classes each has.
[**contentclassesList**](ContentclassesApi.md#contentclasseslist) | **GET** /contentclasses | The defined content classes by name: ids, groups, object counts, whether the content API serves them.


# **contentclassesDatatypes**
> ContentclassesDatatypes contentclassesDatatypes(ifNoneMatch)

The datatypes a class attribute can have here (content.ini AvailableDataTypes[]), with what each supports and how often it is used.

Optional: part of the feature set contentclasses; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = ContentclassesApi();
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.contentclassesDatatypes(ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling ContentclassesApi->contentclassesDatatypes: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**ContentclassesDatatypes**](ContentclassesDatatypes.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contentclassesGet**
> ContentclassesClass contentclassesGet(id, ifNoneMatch)

One class with its patterns, default sort, translations, groups, a draft in the class editor and every attribute definition.

Optional: part of the feature set contentclasses; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = ContentclassesApi();
final id = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.contentclassesGet(id, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling ContentclassesApi->contentclassesGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**ContentclassesClass**](ContentclassesClass.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contentclassesGroups**
> ContentclassesGroups contentclassesGroups(ifNoneMatch)

The class groups by name, with how many classes each has.

Optional: part of the feature set contentclasses; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = ContentclassesApi();
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.contentclassesGroups(ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling ContentclassesApi->contentclassesGroups: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**ContentclassesGroups**](ContentclassesGroups.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contentclassesList**
> ContentclassesList contentclassesList(groupId, q, remoteId, container, ifNoneMatch)

The defined content classes by name: ids, groups, object counts, whether the content API serves them.

Optional: part of the feature set contentclasses; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = ContentclassesApi();
final groupId = 56; // int | Only the classes of this group.
final q = q_example; // String | Text the name or identifier contains.
final remoteId = remoteId_example; // String | Only the class with this remote id.
final container = true; // bool | Only containers (true) or only the others (false).
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.contentclassesList(groupId, q, remoteId, container, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling ContentclassesApi->contentclassesList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **groupId** | **int**| Only the classes of this group. | [optional] 
 **q** | **String**| Text the name or identifier contains. | [optional] 
 **remoteId** | **String**| Only the class with this remote id. | [optional] 
 **container** | **bool**| Only containers (true) or only the others (false). | [optional] 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**ContentclassesList**](ContentclassesList.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

