# exponentialcms_client.api.SeoApi

## Load the API package
```dart
import 'package:exponentialcms_client/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**seoAlternates**](SeoApi.md#seoalternates) | **GET** /seo/alternates/{nodeId} | The address of a location in each language it is translated into (hreflang).
[**seoRedirects**](SeoApi.md#seoredirects) | **GET** /seo/redirects | The redirects of old addresses (exp_url_redirect), newest change first.
[**seoResolve**](SeoApi.md#seoresolve) | **GET** /seo/resolve | What the site does with an address: content, a redirect with its status and target, a module, or not found.
[**seoSitemap**](SeoApi.md#seositemap) | **GET** /seo/sitemap | The visible locations of a subtree the requester may read, paged, with address and last change.


# **seoAlternates**
> SeoAlternates seoAlternates(nodeId, ifNoneMatch)

The address of a location in each language it is translated into (hreflang).

Optional: part of the feature set seo; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = SeoApi();
final nodeId = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.seoAlternates(nodeId, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling SeoApi->seoAlternates: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **nodeId** | **int**|  | 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SeoAlternates**](SeoAlternates.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **seoRedirects**
> SeoRedirects seoRedirects(limit, offset, ifNoneMatch)

The redirects of old addresses (exp_url_redirect), newest change first.

Optional: part of the feature set seo; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = SeoApi();
final limit = 56; // int | 
final offset = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.seoRedirects(limit, offset, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling SeoApi->seoRedirects: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **int**|  | [optional] [default to 100]
 **offset** | **int**|  | [optional] [default to 0]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SeoRedirects**](SeoRedirects.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **seoResolve**
> SeoResolution seoResolve(urlPath, query, ifNoneMatch)

What the site does with an address: content, a redirect with its status and target, a module, or not found.

Optional: part of the feature set seo; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = SeoApi();
final urlPath = urlPath_example; // String | The path inside the siteaccess (/about/company); / is the start page.
final query = query_example; // String | The query of the address, for redirects of old addresses with one (id=12).
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.seoResolve(urlPath, query, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling SeoApi->seoResolve: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **urlPath** | **String**| The path inside the siteaccess (/about/company); / is the start page. | 
 **query** | **String**| The query of the address, for redirects of old addresses with one (id=12). | [optional] 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SeoResolution**](SeoResolution.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **seoSitemap**
> SeoSitemap seoSitemap(subtree, classes, limit, offset, ifNoneMatch)

The visible locations of a subtree the requester may read, paged, with address and last change.

Optional: part of the feature set seo; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = SeoApi();
final subtree = 56; // int | A node id (default: the root node of the siteaccess).
final classes = []; // List<String> | 
final limit = 56; // int | 
final offset = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.seoSitemap(subtree, classes, limit, offset, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling SeoApi->seoSitemap: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **subtree** | **int**| A node id (default: the root node of the siteaccess). | [optional] 
 **classes** | [**List<String>**](String.md)|  | [optional] [default to const []]
 **limit** | **int**|  | [optional] [default to 500]
 **offset** | **int**|  | [optional] [default to 0]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SeoSitemap**](SeoSitemap.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

