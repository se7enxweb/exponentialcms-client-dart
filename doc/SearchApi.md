# exponentialcms_client.api.SearchApi

## Load the API package
```dart
import 'package:exponentialcms_client/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**searchPage**](SearchApi.md#searchpage) | **GET** /search/page | The site's search page (content/search) as its template sees it: the search of view parameters, the filter bar (content types, sort orders), the active filters, \"Did you mean\", the page of hits and the pager's numbers, from the same engine and settings.
[**searchQuery**](SearchApi.md#searchquery) | **GET** /search/query | Search: hits with highlights, filters, sort and facets.
[**searchSavedAlertGet**](SearchApi.md#searchsavedalertget) | **GET** /search/saved/{id}/alert | Whether a saved search of the requester has an alert, and when it last ran and told.
[**searchSavedAlertSet**](SearchApi.md#searchsavedalertset) | **PUT** /search/saved/{id}/alert | Switches the alert of a saved search on or off: a user notification when new hits are published (cronjob searchalerts.php, at most AlertNotificationsPerDay a day).
[**searchSavedCreate**](SearchApi.md#searchsavedcreate) | **POST** /search/saved | Saves a search (text, section, subtree) under a name; the same search again keeps one entry and takes the new name.
[**searchSavedDelete**](SearchApi.md#searchsaveddelete) | **DELETE** /search/saved/{id} | Removes a saved search of the requester.
[**searchSavedList**](SearchApi.md#searchsavedlist) | **GET** /search/saved | The requester's saved searches.
[**searchSavedRun**](SearchApi.md#searchsavedrun) | **GET** /search/saved/{id}/run | Runs a saved search: the hits as search.query answers them.
[**searchSimilar**](SearchApi.md#searchsimilar) | **GET** /search/similar | Similar content: the telling words of a location the requester may read, searched again; hits by read rights, never the location itself.
[**searchSpell**](SearchApi.md#searchspell) | **GET** /search/spell | Spelling: the text as the engine's spell checker corrects it (ezfind); the kernel's engine has none and answers supported false.
[**searchSuggest**](SearchApi.md#searchsuggest) | **GET** /search/suggest | Type-ahead: titles of content and phrases others searched for that start like the text.
[**searchTop**](SearchApi.md#searchtop) | **GET** /search/top | The phrases searched for most, with how many hits they got on average.


# **searchPage**
> SearchPage searchPage(urlPath, ifNoneMatch)

The site's search page (content/search) as its template sees it: the search of view parameters, the filter bar (content types, sort orders), the active filters, \"Did you mean\", the page of hits and the pager's numbers, from the same engine and settings.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = SearchApi();
final urlPath = urlPath_example; // String | The view parameters of the address after content/search, e.g. /(text)/easter/(class)/2,16/(offset)/10; empty: the empty search page.
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.searchPage(urlPath, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling SearchApi->searchPage: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **urlPath** | **String**| The view parameters of the address after content/search, e.g. /(text)/easter/(class)/2,16/(offset)/10; empty: the empty search page. | [optional] [default to '']
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SearchPage**](SearchPage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchQuery**
> SearchResults searchQuery(q, classes, subtree, sections, publishedAfter, publishedBefore, language, sort, facets, limit, offset, ifNoneMatch)

Search: hits with highlights, filters, sort and facets.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = SearchApi();
final q = q_example; // String | The text; empty finds everything the filters allow.
final classes = []; // List<String> | Class identifiers.
final subtree = []; // List<int> | Node ids: only below these.
final sections = []; // List<int> | Section ids.
final publishedAfter = publishedAfter_example; // String | ISO 8601 date or time.
final publishedBefore = publishedBefore_example; // String | ISO 8601 date or time.
final language = language_example; // String | 
final sort = sort_example; // String | 
final facets = []; // List<String> | 
final limit = 56; // int | 
final offset = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.searchQuery(q, classes, subtree, sections, publishedAfter, publishedBefore, language, sort, facets, limit, offset, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling SearchApi->searchQuery: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **q** | **String**| The text; empty finds everything the filters allow. | [optional] 
 **classes** | [**List<String>**](String.md)| Class identifiers. | [optional] [default to const []]
 **subtree** | [**List<int>**](int.md)| Node ids: only below these. | [optional] [default to const []]
 **sections** | [**List<int>**](int.md)| Section ids. | [optional] [default to const []]
 **publishedAfter** | **String**| ISO 8601 date or time. | [optional] 
 **publishedBefore** | **String**| ISO 8601 date or time. | [optional] 
 **language** | **String**|  | [optional] 
 **sort** | **String**|  | [optional] [default to 'relevance']
 **facets** | [**List<String>**](String.md)|  | [optional] [default to const []]
 **limit** | **int**|  | [optional] [default to 10]
 **offset** | **int**|  | [optional] [default to 0]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SearchResults**](SearchResults.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchSavedAlertGet**
> SearchSavedAlert searchSavedAlertGet(id, ifNoneMatch)

Whether a saved search of the requester has an alert, and when it last ran and told.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = SearchApi();
final id = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.searchSavedAlertGet(id, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling SearchApi->searchSavedAlertGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SearchSavedAlert**](SearchSavedAlert.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchSavedAlertSet**
> SearchSavedAlert searchSavedAlertSet(id, searchSavedAlertSetRequest)

Switches the alert of a saved search on or off: a user notification when new hits are published (cronjob searchalerts.php, at most AlertNotificationsPerDay a day).

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = SearchApi();
final id = 56; // int | 
final searchSavedAlertSetRequest = SearchSavedAlertSetRequest(); // SearchSavedAlertSetRequest | 

try {
    final result = api_instance.searchSavedAlertSet(id, searchSavedAlertSetRequest);
    print(result);
} catch (e) {
    print('Exception when calling SearchApi->searchSavedAlertSet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **searchSavedAlertSetRequest** | [**SearchSavedAlertSetRequest**](SearchSavedAlertSetRequest.md)|  | 

### Return type

[**SearchSavedAlert**](SearchSavedAlert.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchSavedCreate**
> SearchSaved searchSavedCreate(searchSavedCreateRequest)

Saves a search (text, section, subtree) under a name; the same search again keeps one entry and takes the new name.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = SearchApi();
final searchSavedCreateRequest = SearchSavedCreateRequest(); // SearchSavedCreateRequest | 

try {
    final result = api_instance.searchSavedCreate(searchSavedCreateRequest);
    print(result);
} catch (e) {
    print('Exception when calling SearchApi->searchSavedCreate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **searchSavedCreateRequest** | [**SearchSavedCreateRequest**](SearchSavedCreateRequest.md)|  | 

### Return type

[**SearchSaved**](SearchSaved.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchSavedDelete**
> SearchSavedRemoved searchSavedDelete(id)

Removes a saved search of the requester.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = SearchApi();
final id = 56; // int | 

try {
    final result = api_instance.searchSavedDelete(id);
    print(result);
} catch (e) {
    print('Exception when calling SearchApi->searchSavedDelete: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**SearchSavedRemoved**](SearchSavedRemoved.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchSavedList**
> SearchSavedList searchSavedList(ifNoneMatch)

The requester's saved searches.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = SearchApi();
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.searchSavedList(ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling SearchApi->searchSavedList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SearchSavedList**](SearchSavedList.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchSavedRun**
> SearchResults searchSavedRun(id, limit, offset, ifNoneMatch)

Runs a saved search: the hits as search.query answers them.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = SearchApi();
final id = 56; // int | 
final limit = 56; // int | 
final offset = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.searchSavedRun(id, limit, offset, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling SearchApi->searchSavedRun: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **limit** | **int**|  | [optional] [default to 10]
 **offset** | **int**|  | [optional] [default to 0]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SearchResults**](SearchResults.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchSimilar**
> SearchSimilar searchSimilar(nodeId, classes, sameClass, limit, ifNoneMatch)

Similar content: the telling words of a location the requester may read, searched again; hits by read rights, never the location itself.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = SearchApi();
final nodeId = 56; // int | 
final classes = []; // List<String> | Class identifiers; default: every class the contract shows the requester.
final sameClass = true; // bool | true: only content of the location's class.
final limit = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.searchSimilar(nodeId, classes, sameClass, limit, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling SearchApi->searchSimilar: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **nodeId** | **int**|  | 
 **classes** | [**List<String>**](String.md)| Class identifiers; default: every class the contract shows the requester. | [optional] [default to const []]
 **sameClass** | **bool**| true: only content of the location's class. | [optional] 
 **limit** | **int**|  | [optional] [default to 5]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SearchSimilar**](SearchSimilar.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchSpell**
> SearchSpelling searchSpell(q, ifNoneMatch)

Spelling: the text as the engine's spell checker corrects it (ezfind); the kernel's engine has none and answers supported false.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = SearchApi();
final q = q_example; // String | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.searchSpell(q, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling SearchApi->searchSpell: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **q** | **String**|  | 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SearchSpelling**](SearchSpelling.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchSuggest**
> SearchSuggestions searchSuggest(q, limit, ifNoneMatch)

Type-ahead: titles of content and phrases others searched for that start like the text.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = SearchApi();
final q = q_example; // String | 
final limit = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.searchSuggest(q, limit, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling SearchApi->searchSuggest: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **q** | **String**|  | 
 **limit** | **int**|  | [optional] [default to 6]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SearchSuggestions**](SearchSuggestions.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchTop**
> SearchTopPhrases searchTop(limit, offset, zeroHits, ifNoneMatch)

The phrases searched for most, with how many hits they got on average.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = SearchApi();
final limit = 56; // int | 
final offset = 56; // int | 
final zeroHits = true; // bool | true: only phrases that found nothing (content to write).
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.searchTop(limit, offset, zeroHits, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling SearchApi->searchTop: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **int**|  | [optional] [default to 20]
 **offset** | **int**|  | [optional] [default to 0]
 **zeroHits** | **bool**| true: only phrases that found nothing (content to write). | [optional] 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SearchTopPhrases**](SearchTopPhrases.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

