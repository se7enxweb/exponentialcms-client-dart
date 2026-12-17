# exponentialcms_client.api.MailpreferencesApi

## Load the API package
```dart
import 'package:exponentialcms_client/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**mailpreferencesGet**](MailpreferencesApi.md#mailpreferencesget) | **GET** /mailpreferences/preferences | The person's mail categories with their state and frequency.
[**mailpreferencesRequestLink**](MailpreferencesApi.md#mailpreferencesrequestlink) | **POST** /mailpreferences/link | Sends a link to the preferences to an address; the answer is the same for every address.
[**mailpreferencesSet**](MailpreferencesApi.md#mailpreferencesset) | **POST** /mailpreferences/preferences | Switches categories on or off (double opt-in: pending until confirmed), sets frequencies, or switches all optional mail.
[**mailpreferencesUnsubscribeAll**](MailpreferencesApi.md#mailpreferencesunsubscribeall) | **POST** /mailpreferences/unsubscribe | No optional mail any more: the master switch off and the address on the suppression list.


# **mailpreferencesGet**
> MailpreferencesPreferences mailpreferencesGet(token, ifNoneMatch)

The person's mail categories with their state and frequency.

Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = MailpreferencesApi();
final token = token_example; // String | The token of a link from a mail, for a person who is not signed in.
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.mailpreferencesGet(token, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling MailpreferencesApi->mailpreferencesGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **token** | **String**| The token of a link from a mail, for a person who is not signed in. | [optional] 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**MailpreferencesPreferences**](MailpreferencesPreferences.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mailpreferencesRequestLink**
> MailpreferencesLink mailpreferencesRequestLink(mailpreferencesRequestLinkRequest)

Sends a link to the preferences to an address; the answer is the same for every address.

Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = MailpreferencesApi();
final mailpreferencesRequestLinkRequest = MailpreferencesRequestLinkRequest(); // MailpreferencesRequestLinkRequest | 

try {
    final result = api_instance.mailpreferencesRequestLink(mailpreferencesRequestLinkRequest);
    print(result);
} catch (e) {
    print('Exception when calling MailpreferencesApi->mailpreferencesRequestLink: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **mailpreferencesRequestLinkRequest** | [**MailpreferencesRequestLinkRequest**](MailpreferencesRequestLinkRequest.md)|  | 

### Return type

[**MailpreferencesLink**](MailpreferencesLink.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mailpreferencesSet**
> MailpreferencesPreferences mailpreferencesSet(mailpreferencesSetRequest)

Switches categories on or off (double opt-in: pending until confirmed), sets frequencies, or switches all optional mail.

Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = MailpreferencesApi();
final mailpreferencesSetRequest = MailpreferencesSetRequest(); // MailpreferencesSetRequest | 

try {
    final result = api_instance.mailpreferencesSet(mailpreferencesSetRequest);
    print(result);
} catch (e) {
    print('Exception when calling MailpreferencesApi->mailpreferencesSet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **mailpreferencesSetRequest** | [**MailpreferencesSetRequest**](MailpreferencesSetRequest.md)|  | [optional] 

### Return type

[**MailpreferencesPreferences**](MailpreferencesPreferences.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mailpreferencesUnsubscribeAll**
> MailpreferencesPreferences mailpreferencesUnsubscribeAll(mailpreferencesUnsubscribeAllRequest)

No optional mail any more: the master switch off and the address on the suppression list.

Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = MailpreferencesApi();
final mailpreferencesUnsubscribeAllRequest = MailpreferencesUnsubscribeAllRequest(); // MailpreferencesUnsubscribeAllRequest | 

try {
    final result = api_instance.mailpreferencesUnsubscribeAll(mailpreferencesUnsubscribeAllRequest);
    print(result);
} catch (e) {
    print('Exception when calling MailpreferencesApi->mailpreferencesUnsubscribeAll: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **mailpreferencesUnsubscribeAllRequest** | [**MailpreferencesUnsubscribeAllRequest**](MailpreferencesUnsubscribeAllRequest.md)|  | [optional] 

### Return type

[**MailpreferencesPreferences**](MailpreferencesPreferences.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

