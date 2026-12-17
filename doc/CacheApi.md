# exponentialcms_client.api.CacheApi

## Load the API package
```dart
import 'package:exponentialcms_client/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**cachePurge**](CacheApi.md#cachepurge) | **POST** /cache/purge | Purges Exponential's HTTP caches by cache tags (or all); dryRun only reports what would be purged.
[**cacheStatus**](CacheApi.md#cachestatus) | **GET** /cache/status | The role-aware HTTP cache (hits, misses, stores) and the API's response cache.


# **cachePurge**
> CachePurge cachePurge(cachePurgeRequest)

Purges Exponential's HTTP caches by cache tags (or all); dryRun only reports what would be purged.

Optional: part of the feature set cache; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CacheApi();
final cachePurgeRequest = CachePurgeRequest(); // CachePurgeRequest | 

try {
    final result = api_instance.cachePurge(cachePurgeRequest);
    print(result);
} catch (e) {
    print('Exception when calling CacheApi->cachePurge: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **cachePurgeRequest** | [**CachePurgeRequest**](CachePurgeRequest.md)|  | [optional] 

### Return type

[**CachePurge**](CachePurge.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **cacheStatus**
> CacheStatus cacheStatus(ifNoneMatch)

The role-aware HTTP cache (hits, misses, stores) and the API's response cache.

Optional: part of the feature set cache; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CacheApi();
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.cacheStatus(ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling CacheApi->cacheStatus: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**CacheStatus**](CacheStatus.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

