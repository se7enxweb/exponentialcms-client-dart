# exponentialcms_client.api.ContentApi

## Load the API package
```dart
import 'package:exponentialcms_client/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getContent**](ContentApi.md#getcontent) | **GET** /content/{contentId} | Content by its id.
[**getContentByRemoteId**](ContentApi.md#getcontentbyremoteid) | **GET** /content/remote/{remoteId} | Content by its remote id.
[**getLocation**](ContentApi.md#getlocation) | **GET** /locations/{locationId} | The content at a location.
[**listChildren**](ContentApi.md#listchildren) | **GET** /locations/{locationId}/children | The content below a location.
[**resolvePath**](ContentApi.md#resolvepath) | **GET** /resolve | The content at a URL alias of the site (/about/company).
[**search**](ContentApi.md#search) | **GET** /search | Search with the search engine of the site.


# **getContent**
> Content getContent(contentId, lang, imageAliases, ifNoneMatch)

Content by its id.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = ContentApi();
final contentId = 56; // int | The content object id.
final lang = lang_example; // String | The translation to read (eng-GB); default: the siteaccess languages in order.
final imageAliases = imageAliases_example; // String | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.getContent(contentId, lang, imageAliases, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling ContentApi->getContent: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contentId** | **int**| The content object id. | 
 **lang** | **String**| The translation to read (eng-GB); default: the siteaccess languages in order. | [optional] 
 **imageAliases** | **String**| Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). | [optional] 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**Content**](Content.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getContentByRemoteId**
> Content getContentByRemoteId(remoteId, lang, imageAliases, ifNoneMatch)

Content by its remote id.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = ContentApi();
final remoteId = remoteId_example; // String | The remote id of the content object.
final lang = lang_example; // String | The translation to read (eng-GB); default: the siteaccess languages in order.
final imageAliases = imageAliases_example; // String | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.getContentByRemoteId(remoteId, lang, imageAliases, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling ContentApi->getContentByRemoteId: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **remoteId** | **String**| The remote id of the content object. | 
 **lang** | **String**| The translation to read (eng-GB); default: the siteaccess languages in order. | [optional] 
 **imageAliases** | **String**| Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). | [optional] 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**Content**](Content.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getLocation**
> Content getLocation(locationId, lang, imageAliases, ifNoneMatch)

The content at a location.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = ContentApi();
final locationId = 56; // int | The location (node) id.
final lang = lang_example; // String | The translation to read (eng-GB); default: the siteaccess languages in order.
final imageAliases = imageAliases_example; // String | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.getLocation(locationId, lang, imageAliases, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling ContentApi->getLocation: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **locationId** | **int**| The location (node) id. | 
 **lang** | **String**| The translation to read (eng-GB); default: the siteaccess languages in order. | [optional] 
 **imageAliases** | **String**| Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). | [optional] 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**Content**](Content.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listChildren**
> ContentPage listChildren(locationId, lang, imageAliases, limit, offset, cursor, sort, order, class_, depth, ifNoneMatch)

The content below a location.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = ContentApi();
final locationId = 56; // int | The location (node) id.
final lang = lang_example; // String | The translation to read (eng-GB); default: the siteaccess languages in order.
final imageAliases = imageAliases_example; // String | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
final limit = 56; // int | Items per page (rest.ini DefaultLimit, at most MaxLimit).
final offset = 56; // int | Items to skip.
final cursor = cursor_example; // String | The nextCursor of the page before (instead of offset).
final sort = sort_example; // String | What the list is sorted by; default: the sorting of the parent location.
final order = order_example; // String | ASC or DESC (with sort).
final class_ = class__example; // String | Comma separated class identifiers: only these.
final depth = 56; // int | How deep (default 1: the children).
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.listChildren(locationId, lang, imageAliases, limit, offset, cursor, sort, order, class_, depth, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling ContentApi->listChildren: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **locationId** | **int**| The location (node) id. | 
 **lang** | **String**| The translation to read (eng-GB); default: the siteaccess languages in order. | [optional] 
 **imageAliases** | **String**| Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). | [optional] 
 **limit** | **int**| Items per page (rest.ini DefaultLimit, at most MaxLimit). | [optional] 
 **offset** | **int**| Items to skip. | [optional] 
 **cursor** | **String**| The nextCursor of the page before (instead of offset). | [optional] 
 **sort** | **String**| What the list is sorted by; default: the sorting of the parent location. | [optional] 
 **order** | **String**| ASC or DESC (with sort). | [optional] 
 **class_** | **String**| Comma separated class identifiers: only these. | [optional] 
 **depth** | **int**| How deep (default 1: the children). | [optional] 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**ContentPage**](ContentPage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **resolvePath**
> Content resolvePath(urlAlias, urlPath, lang, imageAliases, ifNoneMatch)

The content at a URL alias of the site (/about/company).

Send urlAlias; path is the same parameter under its old name, deprecated. One of them is required (400 without).

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = ContentApi();
final urlAlias = urlAlias_example; // String | The URL alias; / is the root of the siteaccess.
final urlPath = urlPath_example; // String | Deprecated since 6.0.15, use urlAlias: the URL alias; urlAlias wins when both are sent.
final lang = lang_example; // String | The translation to read (eng-GB); default: the siteaccess languages in order.
final imageAliases = imageAliases_example; // String | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.resolvePath(urlAlias, urlPath, lang, imageAliases, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling ContentApi->resolvePath: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **urlAlias** | **String**| The URL alias; / is the root of the siteaccess. | [optional] 
 **urlPath** | **String**| Deprecated since 6.0.15, use urlAlias: the URL alias; urlAlias wins when both are sent. | [optional] 
 **lang** | **String**| The translation to read (eng-GB); default: the siteaccess languages in order. | [optional] 
 **imageAliases** | **String**| Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). | [optional] 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**Content**](Content.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **search**
> ContentPage search(q, class_, parentLocationId, lang, imageAliases, limit, offset, cursor, ifNoneMatch)

Search with the search engine of the site.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = ContentApi();
final q = q_example; // String | The words to search for.
final class_ = class__example; // String | Comma separated class identifiers: only these.
final parentLocationId = 56; // int | Only items below this location (default: the root of the siteaccess).
final lang = lang_example; // String | The translation to read (eng-GB); default: the siteaccess languages in order.
final imageAliases = imageAliases_example; // String | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
final limit = 56; // int | Items per page (rest.ini DefaultLimit, at most MaxLimit).
final offset = 56; // int | Items to skip.
final cursor = cursor_example; // String | The nextCursor of the page before (instead of offset).
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.search(q, class_, parentLocationId, lang, imageAliases, limit, offset, cursor, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling ContentApi->search: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **q** | **String**| The words to search for. | 
 **class_** | **String**| Comma separated class identifiers: only these. | [optional] 
 **parentLocationId** | **int**| Only items below this location (default: the root of the siteaccess). | [optional] 
 **lang** | **String**| The translation to read (eng-GB); default: the siteaccess languages in order. | [optional] 
 **imageAliases** | **String**| Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). | [optional] 
 **limit** | **int**| Items per page (rest.ini DefaultLimit, at most MaxLimit). | [optional] 
 **offset** | **int**| Items to skip. | [optional] 
 **cursor** | **String**| The nextCursor of the page before (instead of offset). | [optional] 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**ContentPage**](ContentPage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

