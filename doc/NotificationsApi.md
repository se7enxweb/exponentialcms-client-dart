# exponentialcms_client.api.NotificationsApi

## Load the API package
```dart
import 'package:exponentialcms_client/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**notificationsDismiss**](NotificationsApi.md#notificationsdismiss) | **DELETE** /notifications/notifications/{id} | Removes a notification of the requester.
[**notificationsGet**](NotificationsApi.md#notificationsget) | **GET** /notifications/notifications/{id} | One notification of the requester.
[**notificationsList**](NotificationsApi.md#notificationslist) | **GET** /notifications/notifications | The requester's notifications, newest first.
[**notificationsMarkAllRead**](NotificationsApi.md#notificationsmarkallread) | **POST** /notifications/read-all | Marks every unread notification of the requester read, optionally of one type or source.
[**notificationsMarkRead**](NotificationsApi.md#notificationsmarkread) | **POST** /notifications/notifications/{id}/read | Marks a notification read (or, with read false, unread again).
[**notificationsPreferences**](NotificationsApi.md#notificationspreferences) | **GET** /notifications/preferences | The requester's own channels per notification type: which channels the site sends each type to and which are on.
[**notificationsPreferencesSet**](NotificationsApi.md#notificationspreferencesset) | **PUT** /notifications/preferences | Switches a channel of a notification type on or off for the requester's own account; never the system channel, never a channel the site does not send the type to.
[**notificationsTypes**](NotificationsApi.md#notificationstypes) | **GET** /notifications/types | The notification types of the installation and the channels each goes to here.
[**notificationsUnreadCount**](NotificationsApi.md#notificationsunreadcount) | **GET** /notifications/unread-count | How many notifications of the requester are unread.


# **notificationsDismiss**
> NotificationsChanged notificationsDismiss(id)

Removes a notification of the requester.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = NotificationsApi();
final id = 56; // int | 

try {
    final result = api_instance.notificationsDismiss(id);
    print(result);
} catch (e) {
    print('Exception when calling NotificationsApi->notificationsDismiss: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**NotificationsChanged**](NotificationsChanged.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **notificationsGet**
> NotificationsNotification notificationsGet(id, ifNoneMatch)

One notification of the requester.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = NotificationsApi();
final id = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.notificationsGet(id, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling NotificationsApi->notificationsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**NotificationsNotification**](NotificationsNotification.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **notificationsList**
> NotificationsPage notificationsList(type, source_, state, from, to, limit, offset, ifNoneMatch)

The requester's notifications, newest first.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = NotificationsApi();
final type = type_example; // String | A notification type, <source>.<event> (search.saved_matched ...).
final source_ = source__example; // String | 
final state = state_example; // String | 
final from = from_example; // String | A day (YYYY-MM-DD), inclusive.
final to = to_example; // String | A day (YYYY-MM-DD), inclusive.
final limit = 56; // int | 
final offset = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.notificationsList(type, source_, state, from, to, limit, offset, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling NotificationsApi->notificationsList: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **type** | **String**| A notification type, <source>.<event> (search.saved_matched ...). | [optional] 
 **source_** | **String**|  | [optional] 
 **state** | **String**|  | [optional] [default to 'all']
 **from** | **String**| A day (YYYY-MM-DD), inclusive. | [optional] 
 **to** | **String**| A day (YYYY-MM-DD), inclusive. | [optional] 
 **limit** | **int**|  | [optional] [default to 20]
 **offset** | **int**|  | [optional] [default to 0]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**NotificationsPage**](NotificationsPage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **notificationsMarkAllRead**
> NotificationsChanged notificationsMarkAllRead(notificationsMarkAllReadRequest)

Marks every unread notification of the requester read, optionally of one type or source.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = NotificationsApi();
final notificationsMarkAllReadRequest = NotificationsMarkAllReadRequest(); // NotificationsMarkAllReadRequest | 

try {
    final result = api_instance.notificationsMarkAllRead(notificationsMarkAllReadRequest);
    print(result);
} catch (e) {
    print('Exception when calling NotificationsApi->notificationsMarkAllRead: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **notificationsMarkAllReadRequest** | [**NotificationsMarkAllReadRequest**](NotificationsMarkAllReadRequest.md)|  | [optional] 

### Return type

[**NotificationsChanged**](NotificationsChanged.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **notificationsMarkRead**
> NotificationsNotification notificationsMarkRead(id, notificationsMarkReadRequest)

Marks a notification read (or, with read false, unread again).

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = NotificationsApi();
final id = 56; // int | 
final notificationsMarkReadRequest = NotificationsMarkReadRequest(); // NotificationsMarkReadRequest | 

try {
    final result = api_instance.notificationsMarkRead(id, notificationsMarkReadRequest);
    print(result);
} catch (e) {
    print('Exception when calling NotificationsApi->notificationsMarkRead: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **notificationsMarkReadRequest** | [**NotificationsMarkReadRequest**](NotificationsMarkReadRequest.md)|  | [optional] 

### Return type

[**NotificationsNotification**](NotificationsNotification.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **notificationsPreferences**
> NotificationsPreferences notificationsPreferences(ifNoneMatch)

The requester's own channels per notification type: which channels the site sends each type to and which are on.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = NotificationsApi();
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.notificationsPreferences(ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling NotificationsApi->notificationsPreferences: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**NotificationsPreferences**](NotificationsPreferences.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **notificationsPreferencesSet**
> NotificationsTypePreference notificationsPreferencesSet(notificationsPreferencesSetRequest)

Switches a channel of a notification type on or off for the requester's own account; never the system channel, never a channel the site does not send the type to.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = NotificationsApi();
final notificationsPreferencesSetRequest = NotificationsPreferencesSetRequest(); // NotificationsPreferencesSetRequest | 

try {
    final result = api_instance.notificationsPreferencesSet(notificationsPreferencesSetRequest);
    print(result);
} catch (e) {
    print('Exception when calling NotificationsApi->notificationsPreferencesSet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **notificationsPreferencesSetRequest** | [**NotificationsPreferencesSetRequest**](NotificationsPreferencesSetRequest.md)|  | 

### Return type

[**NotificationsTypePreference**](NotificationsTypePreference.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **notificationsTypes**
> NotificationsTypes notificationsTypes(ifNoneMatch)

The notification types of the installation and the channels each goes to here.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = NotificationsApi();
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.notificationsTypes(ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling NotificationsApi->notificationsTypes: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**NotificationsTypes**](NotificationsTypes.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **notificationsUnreadCount**
> NotificationsCount notificationsUnreadCount(ifNoneMatch)

How many notifications of the requester are unread.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = NotificationsApi();
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.notificationsUnreadCount(ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling NotificationsApi->notificationsUnreadCount: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**NotificationsCount**](NotificationsCount.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

