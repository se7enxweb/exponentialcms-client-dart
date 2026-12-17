# exponentialcms_client.api.UrlaliasesApi

## Load the API package
```dart
import 'package:exponentialcms_client/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**urlaliasesNode**](UrlaliasesApi.md#urlaliasesnode) | **GET** /urlaliases/nodes/{nodeId} | The addresses of a node: the generated one per language and its custom aliases, paged.
[**urlaliasesNodeAdd**](UrlaliasesApi.md#urlaliasesnodeadd) | **POST** /urlaliases/nodes/{nodeId}/aliases | Adds a custom alias to a node, as the URL alias page does; the text is cleaned up the same way.
[**urlaliasesNodeRemove**](UrlaliasesApi.md#urlaliasesnoderemove) | **DELETE** /urlaliases/nodes/{nodeId}/aliases/{key} | Removes one custom alias of a node.
[**urlaliasesWildcards**](UrlaliasesApi.md#urlaliaseswildcards) | **GET** /urlaliases/wildcards | The URL wildcards, by text and kind, as the wildcard page lists them.
[**urlaliasesWildcardsAdd**](UrlaliasesApi.md#urlaliaseswildcardsadd) | **POST** /urlaliases/wildcards | Creates a wildcard, as the wildcard page does: every {n} of the destination needs its n-th * in the pattern.
[**urlaliasesWildcardsRemove**](UrlaliasesApi.md#urlaliaseswildcardsremove) | **DELETE** /urlaliases/wildcards/{id} | Removes one wildcard.


# **urlaliasesNode**
> UrlaliasesNode urlaliasesNode(nodeId, limit, offset, ifNoneMatch)

The addresses of a node: the generated one per language and its custom aliases, paged.

Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = UrlaliasesApi();
final nodeId = 56; // int | 
final limit = 56; // int | 
final offset = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.urlaliasesNode(nodeId, limit, offset, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling UrlaliasesApi->urlaliasesNode: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **nodeId** | **int**|  | 
 **limit** | **int**|  | [optional] [default to 25]
 **offset** | **int**|  | [optional] [default to 0]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**UrlaliasesNode**](UrlaliasesNode.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **urlaliasesNodeAdd**
> UrlaliasesAdded urlaliasesNodeAdd(nodeId, urlaliasesNodeAddRequest)

Adds a custom alias to a node, as the URL alias page does; the text is cleaned up the same way.

Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = UrlaliasesApi();
final nodeId = 56; // int | 
final urlaliasesNodeAddRequest = UrlaliasesNodeAddRequest(); // UrlaliasesNodeAddRequest | 

try {
    final result = api_instance.urlaliasesNodeAdd(nodeId, urlaliasesNodeAddRequest);
    print(result);
} catch (e) {
    print('Exception when calling UrlaliasesApi->urlaliasesNodeAdd: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **nodeId** | **int**|  | 
 **urlaliasesNodeAddRequest** | [**UrlaliasesNodeAddRequest**](UrlaliasesNodeAddRequest.md)|  | 

### Return type

[**UrlaliasesAdded**](UrlaliasesAdded.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **urlaliasesNodeRemove**
> UrlaliasesRemoved urlaliasesNodeRemove(nodeId, key)

Removes one custom alias of a node.

Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = UrlaliasesApi();
final nodeId = 56; // int | 
final key = key_example; // String | 

try {
    final result = api_instance.urlaliasesNodeRemove(nodeId, key);
    print(result);
} catch (e) {
    print('Exception when calling UrlaliasesApi->urlaliasesNodeRemove: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **nodeId** | **int**|  | 
 **key** | **String**|  | 

### Return type

[**UrlaliasesRemoved**](UrlaliasesRemoved.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **urlaliasesWildcards**
> UrlaliasesWildcards urlaliasesWildcards(q, kind, limit, offset, ifNoneMatch)

The URL wildcards, by text and kind, as the wildcard page lists them.

Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = UrlaliasesApi();
final q = q_example; // String | Text the pattern or the destination contains.
final kind = kind_example; // String | 
final limit = 56; // int | 
final offset = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.urlaliasesWildcards(q, kind, limit, offset, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling UrlaliasesApi->urlaliasesWildcards: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **q** | **String**| Text the pattern or the destination contains. | [optional] 
 **kind** | **String**|  | [optional] [default to 'all']
 **limit** | **int**|  | [optional] [default to 25]
 **offset** | **int**|  | [optional] [default to 0]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**UrlaliasesWildcards**](UrlaliasesWildcards.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **urlaliasesWildcardsAdd**
> UrlaliasesWildcard urlaliasesWildcardsAdd(urlaliasesWildcardsAddRequest)

Creates a wildcard, as the wildcard page does: every {n} of the destination needs its n-th * in the pattern.

Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = UrlaliasesApi();
final urlaliasesWildcardsAddRequest = UrlaliasesWildcardsAddRequest(); // UrlaliasesWildcardsAddRequest | 

try {
    final result = api_instance.urlaliasesWildcardsAdd(urlaliasesWildcardsAddRequest);
    print(result);
} catch (e) {
    print('Exception when calling UrlaliasesApi->urlaliasesWildcardsAdd: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **urlaliasesWildcardsAddRequest** | [**UrlaliasesWildcardsAddRequest**](UrlaliasesWildcardsAddRequest.md)|  | 

### Return type

[**UrlaliasesWildcard**](UrlaliasesWildcard.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **urlaliasesWildcardsRemove**
> UrlaliasesRemoved urlaliasesWildcardsRemove(id)

Removes one wildcard.

Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = UrlaliasesApi();
final id = 56; // int | 

try {
    final result = api_instance.urlaliasesWildcardsRemove(id);
    print(result);
} catch (e) {
    print('Exception when calling UrlaliasesApi->urlaliasesWildcardsRemove: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**UrlaliasesRemoved**](UrlaliasesRemoved.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

