# exponentialcms_client.api.WorkflowsApi

## Load the API package
```dart
import 'package:exponentialcms_client/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**workflowsGet**](WorkflowsApi.md#workflowsget) | **GET** /workflows/definitions/{id} | One workflow with its events in order and the triggers that start it.
[**workflowsList**](WorkflowsApi.md#workflowslist) | **GET** /workflows/definitions | The workflows, by name, with their groups and how many events each has.
[**workflowsProcess**](WorkflowsApi.md#workflowsprocess) | **GET** /workflows/processes/{id} | One workflow process and what it waits for.
[**workflowsProcesses**](WorkflowsApi.md#workflowsprocesses) | **GET** /workflows/processes | The workflow processes of a status (waiting, stopped or all), oldest first, with the overview of the process list.
[**workflowsProcessesCancel**](WorkflowsApi.md#workflowsprocessescancel) | **POST** /workflows/processes/{id}/cancel | Cancels a process as the process list does: a pending version becomes a draft again, its approval leaves the inbox, nothing is published.
[**workflowsTriggers**](WorkflowsApi.md#workflowstriggers) | **GET** /workflows/triggers | Every trigger: the operation, before or after it, in words, and the workflow it starts.


# **workflowsGet**
> WorkflowsDetail workflowsGet(id, ifNoneMatch)

One workflow with its events in order and the triggers that start it.

Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = WorkflowsApi();
final id = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.workflowsGet(id, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling WorkflowsApi->workflowsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**WorkflowsDetail**](WorkflowsDetail.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **workflowsList**
> WorkflowsList workflowsList(groupId, ifNoneMatch)

The workflows, by name, with their groups and how many events each has.

Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = WorkflowsApi();
final groupId = 56; // int | Only the workflows of this group.
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.workflowsList(groupId, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling WorkflowsApi->workflowsList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **groupId** | **int**| Only the workflows of this group. | [optional] 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**WorkflowsList**](WorkflowsList.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **workflowsProcess**
> WorkflowsProcess workflowsProcess(id, ifNoneMatch)

One workflow process and what it waits for.

Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = WorkflowsApi();
final id = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.workflowsProcess(id, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling WorkflowsApi->workflowsProcess: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**WorkflowsProcess**](WorkflowsProcess.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **workflowsProcesses**
> WorkflowsProcesses workflowsProcesses(status, limit, offset, ifNoneMatch)

The workflow processes of a status (waiting, stopped or all), oldest first, with the overview of the process list.

Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = WorkflowsApi();
final status = status_example; // String | 
final limit = 56; // int | 
final offset = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.workflowsProcesses(status, limit, offset, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling WorkflowsApi->workflowsProcesses: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | **String**|  | [optional] [default to 'waiting']
 **limit** | **int**|  | [optional] [default to 25]
 **offset** | **int**|  | [optional] [default to 0]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**WorkflowsProcesses**](WorkflowsProcesses.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **workflowsProcessesCancel**
> WorkflowsCancelled workflowsProcessesCancel(id)

Cancels a process as the process list does: a pending version becomes a draft again, its approval leaves the inbox, nothing is published.

Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = WorkflowsApi();
final id = 56; // int | 

try {
    final result = api_instance.workflowsProcessesCancel(id);
    print(result);
} catch (e) {
    print('Exception when calling WorkflowsApi->workflowsProcessesCancel: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**WorkflowsCancelled**](WorkflowsCancelled.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **workflowsTriggers**
> WorkflowsTriggers workflowsTriggers(ifNoneMatch)

Every trigger: the operation, before or after it, in words, and the workflow it starts.

Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = WorkflowsApi();
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.workflowsTriggers(ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling WorkflowsApi->workflowsTriggers: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**WorkflowsTriggers**](WorkflowsTriggers.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

