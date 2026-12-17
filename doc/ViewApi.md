# exponentialcms_client.api.ViewApi

## Load the API package
```dart
import 'package:exponentialcms_client/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**viewResolve**](ViewApi.md#viewresolve) | **GET** /view/resolve | The view of an address or a location as the site renders it: the location, the view mode, the template override content/view picks, the view parameters; redirects and not found as seo.resolve.


# **viewResolve**
> ViewResolution viewResolve(urlPath, nodeId, viewMode, query, ifNoneMatch)

The view of an address or a location as the site renders it: the location, the view mode, the template override content/view picks, the view parameters; redirects and not found as seo.resolve.

Optional: part of the feature set view; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = ViewApi();
final urlPath = urlPath_example; // String | The path inside the siteaccess, with view parameters if any (/about/(offset)/10); / is the start page.
final nodeId = 56; // int | A location instead of a path.
final viewMode = viewMode_example; // String | The view mode (full, line, embed ...); default full, or the mode a path content/view/<mode>/<id> names.
final query = query_example; // String | The query of the address, for redirects of old addresses with one.
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.viewResolve(urlPath, nodeId, viewMode, query, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling ViewApi->viewResolve: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **urlPath** | **String**| The path inside the siteaccess, with view parameters if any (/about/(offset)/10); / is the start page. | [optional] 
 **nodeId** | **int**| A location instead of a path. | [optional] 
 **viewMode** | **String**| The view mode (full, line, embed ...); default full, or the mode a path content/view/<mode>/<id> names. | [optional] 
 **query** | **String**| The query of the address, for redirects of old addresses with one. | [optional] 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**ViewResolution**](ViewResolution.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

