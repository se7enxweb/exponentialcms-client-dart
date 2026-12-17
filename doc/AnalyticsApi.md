# exponentialcms_client.api.AnalyticsApi

## Load the API package
```dart
import 'package:exponentialcms_client/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**analyticsPopular**](AnalyticsApi.md#analyticspopular) | **GET** /analytics/popular | The most viewed locations of a subtree that the requester may read.
[**analyticsPublishing**](AnalyticsApi.md#analyticspublishing) | **GET** /analytics/publishing | Content published per day and class over a period (up to 366 days).
[**analyticsViews**](AnalyticsApi.md#analyticsviews) | **GET** /analytics/views/{nodeId} | The view count of a location.


# **analyticsPopular**
> AnalyticsPopular analyticsPopular(subtree, classes, limit, ifNoneMatch)

The most viewed locations of a subtree that the requester may read.

Optional: part of the feature set analytics; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = AnalyticsApi();
final subtree = 56; // int | 
final classes = []; // List<String> | 
final limit = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.analyticsPopular(subtree, classes, limit, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling AnalyticsApi->analyticsPopular: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **subtree** | **int**|  | [optional] [default to 2]
 **classes** | [**List<String>**](String.md)|  | [optional] [default to const []]
 **limit** | **int**|  | [optional] [default to 10]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**AnalyticsPopular**](AnalyticsPopular.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **analyticsPublishing**
> AnalyticsPublishing analyticsPublishing(from, to, classes, ifNoneMatch)

Content published per day and class over a period (up to 366 days).

Optional: part of the feature set analytics; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = AnalyticsApi();
final from = from_example; // String | 
final to = to_example; // String | 
final classes = []; // List<String> | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.analyticsPublishing(from, to, classes, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling AnalyticsApi->analyticsPublishing: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **from** | **String**|  | 
 **to** | **String**|  | 
 **classes** | [**List<String>**](String.md)|  | [optional] [default to const []]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**AnalyticsPublishing**](AnalyticsPublishing.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **analyticsViews**
> AnalyticsViewCount analyticsViews(nodeId, ifNoneMatch)

The view count of a location.

Optional: part of the feature set analytics; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = AnalyticsApi();
final nodeId = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.analyticsViews(nodeId, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling AnalyticsApi->analyticsViews: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **nodeId** | **int**|  | 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**AnalyticsViewCount**](AnalyticsViewCount.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

