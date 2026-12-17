# exponentialcms_client.api.CommunityApi

## Load the API package
```dart
import 'package:exponentialcms_client/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**communityCommentsAdd**](CommunityApi.md#communitycommentsadd) | **POST** /community/comments | Comments on a node, as the requester (anonymous when the anonymous role may).
[**communityCommentsList**](CommunityApi.md#communitycommentslist) | **GET** /community/comments | The comments below a node, oldest or newest first.
[**communityCommentsModerate**](CommunityApi.md#communitycommentsmoderate) | **POST** /community/comments/{nodeId}/moderate | Hides or reveals a comment or a review (moderation).
[**communityPollsResults**](CommunityApi.md#communitypollsresults) | **GET** /community/polls/{nodeId}/results | The votes of a poll per choice; vote with forms.submit.
[**communityReviewsAdd**](CommunityApi.md#communityreviewsadd) | **POST** /community/reviews | Reviews a product: the fields of the review class, rating 1 to 5.
[**communityReviewsList**](CommunityApi.md#communityreviewslist) | **GET** /community/reviews | The reviews of a product, newest first, with the average and the stars.


# **communityCommentsAdd**
> CommunityEntry communityCommentsAdd(communityCommentsAddRequest)

Comments on a node, as the requester (anonymous when the anonymous role may).

Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CommunityApi();
final communityCommentsAddRequest = CommunityCommentsAddRequest(); // CommunityCommentsAddRequest | 

try {
    final result = api_instance.communityCommentsAdd(communityCommentsAddRequest);
    print(result);
} catch (e) {
    print('Exception when calling CommunityApi->communityCommentsAdd: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **communityCommentsAddRequest** | [**CommunityCommentsAddRequest**](CommunityCommentsAddRequest.md)|  | 

### Return type

[**CommunityEntry**](CommunityEntry.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **communityCommentsList**
> CommunityEntries communityCommentsList(nodeId, order, limit, offset, ifNoneMatch)

The comments below a node, oldest or newest first.

Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CommunityApi();
final nodeId = 56; // int | 
final order = order_example; // String | 
final limit = 56; // int | 
final offset = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.communityCommentsList(nodeId, order, limit, offset, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling CommunityApi->communityCommentsList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **nodeId** | **int**|  | 
 **order** | **String**|  | [optional] [default to 'oldest']
 **limit** | **int**|  | [optional] [default to 25]
 **offset** | **int**|  | [optional] [default to 0]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**CommunityEntries**](CommunityEntries.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **communityCommentsModerate**
> CommunityEntry communityCommentsModerate(nodeId, communityCommentsModerateRequest)

Hides or reveals a comment or a review (moderation).

Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CommunityApi();
final nodeId = 56; // int | 
final communityCommentsModerateRequest = CommunityCommentsModerateRequest(); // CommunityCommentsModerateRequest | 

try {
    final result = api_instance.communityCommentsModerate(nodeId, communityCommentsModerateRequest);
    print(result);
} catch (e) {
    print('Exception when calling CommunityApi->communityCommentsModerate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **nodeId** | **int**|  | 
 **communityCommentsModerateRequest** | [**CommunityCommentsModerateRequest**](CommunityCommentsModerateRequest.md)|  | 

### Return type

[**CommunityEntry**](CommunityEntry.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **communityPollsResults**
> CommunityPollResults communityPollsResults(nodeId, ifNoneMatch)

The votes of a poll per choice; vote with forms.submit.

Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CommunityApi();
final nodeId = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.communityPollsResults(nodeId, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling CommunityApi->communityPollsResults: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **nodeId** | **int**|  | 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**CommunityPollResults**](CommunityPollResults.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **communityReviewsAdd**
> CommunityEntry communityReviewsAdd(communityReviewsAddRequest)

Reviews a product: the fields of the review class, rating 1 to 5.

Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CommunityApi();
final communityReviewsAddRequest = CommunityReviewsAddRequest(); // CommunityReviewsAddRequest | 

try {
    final result = api_instance.communityReviewsAdd(communityReviewsAddRequest);
    print(result);
} catch (e) {
    print('Exception when calling CommunityApi->communityReviewsAdd: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **communityReviewsAddRequest** | [**CommunityReviewsAddRequest**](CommunityReviewsAddRequest.md)|  | 

### Return type

[**CommunityEntry**](CommunityEntry.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **communityReviewsList**
> CommunityReviews communityReviewsList(nodeId, limit, ifNoneMatch)

The reviews of a product, newest first, with the average and the stars.

Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CommunityApi();
final nodeId = 56; // int | 
final limit = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.communityReviewsList(nodeId, limit, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling CommunityApi->communityReviewsList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **nodeId** | **int**|  | 
 **limit** | **int**|  | [optional] [default to 25]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**CommunityReviews**](CommunityReviews.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

