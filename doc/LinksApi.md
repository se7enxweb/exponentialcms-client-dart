# exponentialcms_client.api.LinksApi

## Load the API package
```dart
import 'package:exponentialcms_client/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**linksGet**](LinksApi.md#linksget) | **GET** /links/{id} | One link and the content that uses it.
[**linksList**](LinksApi.md#linkslist) | **GET** /links | The external links of published content, by state and text.
[**linksSetValid**](LinksApi.md#linkssetvalid) | **PATCH** /links/{id} | Marks a link valid or invalid, as \"Set valid\" and \"Set invalid\" of the URL management do.


# **linksGet**
> LinksDetail linksGet(id, ifNoneMatch)

One link and the content that uses it.

Optional: part of the feature set links; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = LinksApi();
final id = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.linksGet(id, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling LinksApi->linksGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**LinksDetail**](LinksDetail.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **linksList**
> LinksList linksList(valid, checked, q, sort, limit, offset, ifNoneMatch)

The external links of published content, by state and text.

Optional: part of the feature set links; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = LinksApi();
final valid = true; // bool | true: only valid links; false: only broken ones.
final checked = checked_example; // String | never: links the link check has not seen yet.
final q = q_example; // String | Text the address contains (any case).
final sort = sort_example; // String | 
final limit = 56; // int | 
final offset = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.linksList(valid, checked, q, sort, limit, offset, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling LinksApi->linksList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **valid** | **bool**| true: only valid links; false: only broken ones. | [optional] 
 **checked** | **String**| never: links the link check has not seen yet. | [optional] 
 **q** | **String**| Text the address contains (any case). | [optional] 
 **sort** | **String**|  | [optional] [default to 'address']
 **limit** | **int**|  | [optional] [default to 50]
 **offset** | **int**|  | [optional] [default to 0]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**LinksList**](LinksList.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **linksSetValid**
> LinksLink linksSetValid(id, linksSetValidRequest)

Marks a link valid or invalid, as \"Set valid\" and \"Set invalid\" of the URL management do.

Optional: part of the feature set links; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = LinksApi();
final id = 56; // int | 
final linksSetValidRequest = LinksSetValidRequest(); // LinksSetValidRequest | 

try {
    final result = api_instance.linksSetValid(id, linksSetValidRequest);
    print(result);
} catch (e) {
    print('Exception when calling LinksApi->linksSetValid: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **linksSetValidRequest** | [**LinksSetValidRequest**](LinksSetValidRequest.md)|  | 

### Return type

[**LinksLink**](LinksLink.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

