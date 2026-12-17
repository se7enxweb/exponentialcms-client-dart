# exponentialcms_client.api.FormsApi

## Load the API package
```dart
import 'package:exponentialcms_client/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**formsDefinition**](FormsApi.md#formsdefinition) | **GET** /forms/forms/{nodeId} | The fields of a form, its rules (anonymous, unique) and the JSON Schema of a submission.
[**formsSubmissions**](FormsApi.md#formssubmissions) | **GET** /forms/forms/{nodeId}/submissions | The submissions of a form, newest first.
[**formsSubmit**](FormsApi.md#formssubmit) | **POST** /forms/forms/{nodeId}/submissions | Submit a form as the form view does: its rules, the datatypes' validation, the collector's mail.


# **formsDefinition**
> FormsDefinition formsDefinition(nodeId, ifNoneMatch)

The fields of a form, its rules (anonymous, unique) and the JSON Schema of a submission.

Optional: part of the feature set forms; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = FormsApi();
final nodeId = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.formsDefinition(nodeId, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling FormsApi->formsDefinition: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **nodeId** | **int**|  | 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**FormsDefinition**](FormsDefinition.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **formsSubmissions**
> FormsSubmissions formsSubmissions(nodeId, limit, offset, ifNoneMatch)

The submissions of a form, newest first.

Optional: part of the feature set forms; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = FormsApi();
final nodeId = 56; // int | 
final limit = 56; // int | 
final offset = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.formsSubmissions(nodeId, limit, offset, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling FormsApi->formsSubmissions: $e\n');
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

[**FormsSubmissions**](FormsSubmissions.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **formsSubmit**
> FormsSubmitted formsSubmit(nodeId, formsSubmitRequest)

Submit a form as the form view does: its rules, the datatypes' validation, the collector's mail.

Optional: part of the feature set forms; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = FormsApi();
final nodeId = 56; // int | 
final formsSubmitRequest = FormsSubmitRequest(); // FormsSubmitRequest | 

try {
    final result = api_instance.formsSubmit(nodeId, formsSubmitRequest);
    print(result);
} catch (e) {
    print('Exception when calling FormsApi->formsSubmit: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **nodeId** | **int**|  | 
 **formsSubmitRequest** | [**FormsSubmitRequest**](FormsSubmitRequest.md)|  | 

### Return type

[**FormsSubmitted**](FormsSubmitted.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

