# exponentialcms_client.api.NavigationApi

## Load the API package
```dart
import 'package:exponentialcms_client/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**navigationBreadcrumb**](NavigationApi.md#navigationbreadcrumb) | **GET** /navigation/breadcrumb | The path from the site's root to a node, as the requester may read it.
[**navigationMenu**](NavigationApi.md#navigationmenu) | **GET** /navigation/menu | The menu below a node (the site's root by default), up to four levels, as the parent sorts its children.


# **navigationBreadcrumb**
> NavigationBreadcrumb navigationBreadcrumb(nodeId, ifNoneMatch)

The path from the site's root to a node, as the requester may read it.

Optional: part of the feature set navigation; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = NavigationApi();
final nodeId = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.navigationBreadcrumb(nodeId, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling NavigationApi->navigationBreadcrumb: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **nodeId** | **int**|  | 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**NavigationBreadcrumb**](NavigationBreadcrumb.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **navigationMenu**
> NavigationMenu navigationMenu(rootNodeId, kind, classes, depth, limit, ifNoneMatch)

The menu below a node (the site's root by default), up to four levels, as the parent sorts its children.

Optional: part of the feature set navigation; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = NavigationApi();
final rootNodeId = 56; // int | 
final kind = kind_example; // String | top or left: the classes of menu.ini [MenuContentSettings]; all: every class.
final classes = []; // List<String> | These classes instead of the kind's.
final depth = 56; // int | 
final limit = 56; // int | Children per level at most.
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.navigationMenu(rootNodeId, kind, classes, depth, limit, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling NavigationApi->navigationMenu: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **rootNodeId** | **int**|  | [optional] 
 **kind** | **String**| top or left: the classes of menu.ini [MenuContentSettings]; all: every class. | [optional] [default to 'top']
 **classes** | [**List<String>**](String.md)| These classes instead of the kind's. | [optional] [default to const []]
 **depth** | **int**|  | [optional] [default to 1]
 **limit** | **int**| Children per level at most. | [optional] [default to 50]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**NavigationMenu**](NavigationMenu.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

