# exponentialcms_client.api.MediaApi

## Load the API package
```dart
import 'package:exponentialcms_client/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**mediaAliases**](MediaApi.md#mediaaliases) | **GET** /media/aliases | The image aliases of the site: sizes, filters and the formats it negotiates.
[**mediaFocalPointSet**](MediaApi.md#mediafocalpointset) | **POST** /media/images/{contentId}/{attribute}/focal-point | Sets (or removes, with null) the focal point and the crop rectangle of an image field in a draft of the requester.
[**mediaImage**](MediaApi.md#mediaimage) | **GET** /media/images/{contentId}/{attribute} | An image field: its variations, a srcset, the focal point and crop, the alternative text.
[**mediaMetadata**](MediaApi.md#mediametadata) | **GET** /media/files/{contentId}/{attribute} | An image or file field: name, type, size, dimensions, PDF pages and EXIF without position.
[**mediaUploadCommit**](MediaApi.md#mediauploadcommit) | **POST** /media/uploads/{uploadId}/commit | Writes a received and checked upload into its field of the draft (the draft is not published).
[**mediaUploadSign**](MediaApi.md#mediauploadsign) | **POST** /media/uploads | A short-lived signed address to send one file to, for a file field of a draft of the requester.
[**mediaUploadStatus**](MediaApi.md#mediauploadstatus) | **GET** /media/uploads/{uploadId} | An upload of the requester: received, refused with the reason, committed.


# **mediaAliases**
> MediaAliases mediaAliases(ifNoneMatch)

The image aliases of the site: sizes, filters and the formats it negotiates.

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = MediaApi();
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.mediaAliases(ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling MediaApi->mediaAliases: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**MediaAliases**](MediaAliases.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mediaFocalPointSet**
> MediaFocalPointResult mediaFocalPointSet(contentId, attribute, mediaFocalPointSetRequest)

Sets (or removes, with null) the focal point and the crop rectangle of an image field in a draft of the requester.

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = MediaApi();
final contentId = 56; // int | 
final attribute = attribute_example; // String | 
final mediaFocalPointSetRequest = MediaFocalPointSetRequest(); // MediaFocalPointSetRequest | 

try {
    final result = api_instance.mediaFocalPointSet(contentId, attribute, mediaFocalPointSetRequest);
    print(result);
} catch (e) {
    print('Exception when calling MediaApi->mediaFocalPointSet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contentId** | **int**|  | 
 **attribute** | **String**|  | 
 **mediaFocalPointSetRequest** | [**MediaFocalPointSetRequest**](MediaFocalPointSetRequest.md)|  | 

### Return type

[**MediaFocalPointResult**](MediaFocalPointResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mediaImage**
> MediaImage mediaImage(contentId, attribute, language, aliases, ifNoneMatch)

An image field: its variations, a srcset, the focal point and crop, the alternative text.

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = MediaApi();
final contentId = 56; // int | 
final attribute = attribute_example; // String | 
final language = language_example; // String | 
final aliases = []; // List<String> | The aliases to answer (default: every alias of AliasList[]).
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.mediaImage(contentId, attribute, language, aliases, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling MediaApi->mediaImage: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contentId** | **int**|  | 
 **attribute** | **String**|  | 
 **language** | **String**|  | [optional] 
 **aliases** | [**List<String>**](String.md)| The aliases to answer (default: every alias of AliasList[]). | [optional] [default to const []]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**MediaImage**](MediaImage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mediaMetadata**
> MediaMetadata mediaMetadata(contentId, attribute, language, ifNoneMatch)

An image or file field: name, type, size, dimensions, PDF pages and EXIF without position.

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = MediaApi();
final contentId = 56; // int | 
final attribute = attribute_example; // String | 
final language = language_example; // String | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.mediaMetadata(contentId, attribute, language, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling MediaApi->mediaMetadata: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **contentId** | **int**|  | 
 **attribute** | **String**|  | 
 **language** | **String**|  | [optional] 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**MediaMetadata**](MediaMetadata.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mediaUploadCommit**
> MediaUpload mediaUploadCommit(uploadId, mediaUploadCommitRequest)

Writes a received and checked upload into its field of the draft (the draft is not published).

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = MediaApi();
final uploadId = uploadId_example; // String | 
final mediaUploadCommitRequest = MediaUploadCommitRequest(); // MediaUploadCommitRequest | 

try {
    final result = api_instance.mediaUploadCommit(uploadId, mediaUploadCommitRequest);
    print(result);
} catch (e) {
    print('Exception when calling MediaApi->mediaUploadCommit: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **uploadId** | **String**|  | 
 **mediaUploadCommitRequest** | [**MediaUploadCommitRequest**](MediaUploadCommitRequest.md)|  | [optional] 

### Return type

[**MediaUpload**](MediaUpload.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mediaUploadSign**
> MediaUploadSigned mediaUploadSign(mediaUploadSignRequest)

A short-lived signed address to send one file to, for a file field of a draft of the requester.

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = MediaApi();
final mediaUploadSignRequest = MediaUploadSignRequest(); // MediaUploadSignRequest | 

try {
    final result = api_instance.mediaUploadSign(mediaUploadSignRequest);
    print(result);
} catch (e) {
    print('Exception when calling MediaApi->mediaUploadSign: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **mediaUploadSignRequest** | [**MediaUploadSignRequest**](MediaUploadSignRequest.md)|  | 

### Return type

[**MediaUploadSigned**](MediaUploadSigned.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mediaUploadStatus**
> MediaUpload mediaUploadStatus(uploadId, ifNoneMatch)

An upload of the requester: received, refused with the reason, committed.

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = MediaApi();
final uploadId = uploadId_example; // String | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.mediaUploadStatus(uploadId, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling MediaApi->mediaUploadStatus: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **uploadId** | **String**|  | 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**MediaUpload**](MediaUpload.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

