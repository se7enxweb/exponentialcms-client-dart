# exponentialcms_client.api.BulkApi

## Load the API package
```dart
import 'package:exponentialcms_client/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**bulkContentJobTypes**](BulkApi.md#bulkcontentjobtypes) | **GET** /bulk/content-job-types | The content job types the API may start, with their parameters.
[**bulkContentJobsCancel**](BulkApi.md#bulkcontentjobscancel) | **POST** /bulk/content-jobs/{id}/cancel | Cancels a content job: a queued or failed one at once, a running one after its current batch.
[**bulkContentJobsDownload**](BulkApi.md#bulkcontentjobsdownload) | **GET** /bulk/content-jobs/{id}/download | A short-lived signed address of the file of a finished export (contentexport), for its owner or content/jobs.
[**bulkContentJobsGet**](BulkApi.md#bulkcontentjobsget) | **GET** /bulk/content-jobs/{id} | One content job with its progress and result.
[**bulkContentJobsList**](BulkApi.md#bulkcontentjobslist) | **GET** /bulk/content-jobs | Content jobs, newest first: the requester's own, or everybody's with content/jobs.
[**bulkContentJobsStart**](BulkApi.md#bulkcontentjobsstart) | **POST** /bulk/content-jobs | Plans a content job (dryRun: nodes, locks, nothing written) or creates it and starts its worker.


# **bulkContentJobTypes**
> BulkContentJobTypes bulkContentJobTypes(ifNoneMatch)

The content job types the API may start, with their parameters.

Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = BulkApi();
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.bulkContentJobTypes(ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling BulkApi->bulkContentJobTypes: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**BulkContentJobTypes**](BulkContentJobTypes.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **bulkContentJobsCancel**
> BulkContentJob bulkContentJobsCancel(id)

Cancels a content job: a queued or failed one at once, a running one after its current batch.

Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = BulkApi();
final id = id_example; // String | 

try {
    final result = api_instance.bulkContentJobsCancel(id);
    print(result);
} catch (e) {
    print('Exception when calling BulkApi->bulkContentJobsCancel: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 

### Return type

[**BulkContentJob**](BulkContentJob.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **bulkContentJobsDownload**
> BulkContentJobDownload bulkContentJobsDownload(id, ifNoneMatch)

A short-lived signed address of the file of a finished export (contentexport), for its owner or content/jobs.

Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = BulkApi();
final id = id_example; // String | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.bulkContentJobsDownload(id, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling BulkApi->bulkContentJobsDownload: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**BulkContentJobDownload**](BulkContentJobDownload.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **bulkContentJobsGet**
> BulkContentJob bulkContentJobsGet(id, ifNoneMatch)

One content job with its progress and result.

Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = BulkApi();
final id = id_example; // String | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.bulkContentJobsGet(id, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling BulkApi->bulkContentJobsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**|  | 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**BulkContentJob**](BulkContentJob.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **bulkContentJobsList**
> BulkContentJobPage bulkContentJobsList(state, all, limit, offset, ifNoneMatch)

Content jobs, newest first: the requester's own, or everybody's with content/jobs.

Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = BulkApi();
final state = state_example; // String | 
final all = true; // bool | Everybody's jobs (content/jobs).
final limit = 56; // int | 
final offset = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.bulkContentJobsList(state, all, limit, offset, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling BulkApi->bulkContentJobsList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **state** | **String**|  | [optional] [default to 'all']
 **all** | **bool**| Everybody's jobs (content/jobs). | [optional] [default to false]
 **limit** | **int**|  | [optional] [default to 20]
 **offset** | **int**|  | [optional] [default to 0]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**BulkContentJobPage**](BulkContentJobPage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **bulkContentJobsStart**
> BulkContentJobStart bulkContentJobsStart(bulkContentJobsStartRequest)

Plans a content job (dryRun: nodes, locks, nothing written) or creates it and starts its worker.

Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = BulkApi();
final bulkContentJobsStartRequest = BulkContentJobsStartRequest(); // BulkContentJobsStartRequest | 

try {
    final result = api_instance.bulkContentJobsStart(bulkContentJobsStartRequest);
    print(result);
} catch (e) {
    print('Exception when calling BulkApi->bulkContentJobsStart: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **bulkContentJobsStartRequest** | [**BulkContentJobsStartRequest**](BulkContentJobsStartRequest.md)|  | 

### Return type

[**BulkContentJobStart**](BulkContentJobStart.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

