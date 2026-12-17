# exponentialcms_client.api.CommerceApi

## Load the API package
```dart
import 'package:exponentialcms_client/api.dart';
```

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**commerceBasketAdd**](CommerceApi.md#commercebasketadd) | **POST** /commerce/basket/lines | Puts a product into the basket, with its options, as the shop's add-to-basket does (workflows included).
[**commerceBasketCreate**](CommerceApi.md#commercebasketcreate) | **POST** /commerce/basket | A basket: for an anonymous client a new one with its token (send it back in X-Exponential-Basket); for a signed-in user theirs.
[**commerceBasketGet**](CommerceApi.md#commercebasketget) | **GET** /commerce/basket | The basket with its lines, VAT per rate, shipping and totals.
[**commerceBasketRemove**](CommerceApi.md#commercebasketremove) | **DELETE** /commerce/basket/lines/{lineId} | Removes a line.
[**commerceBasketUpdate**](CommerceApi.md#commercebasketupdate) | **PATCH** /commerce/basket/lines/{lineId} | Sets the quantity of a line (0 removes it), or its options (the line is put in again with them).
[**commerceCheckoutCancel**](CommerceApi.md#commercecheckoutcancel) | **POST** /commerce/checkout/cancel | Drops the temporary order: the basket is the buyer's again.
[**commerceCheckoutConfirm**](CommerceApi.md#commercecheckoutconfirm) | **POST** /commerce/checkout/confirm | Runs the shop's checkout of the temporary order: the order completes, or the payment gateway takes over and completes it on its callback.
[**commerceCheckoutStart**](CommerceApi.md#commercecheckoutstart) | **POST** /commerce/checkout | Makes the temporary order of the basket with the buyer's account and address, and the shop's confirm step (shipping, discounts): nothing is charged.
[**commerceOrder**](CommerceApi.md#commerceorder) | **GET** /commerce/orders/{orderId} | One of the requester's orders with its lines, extra items and status history.
[**commerceOrders**](CommerceApi.md#commerceorders) | **GET** /commerce/orders | The requester's orders, newest first (archived ones too).
[**commerceProduct**](CommerceApi.md#commerceproduct) | **GET** /commerce/products/{nodeId} | One product with its price, fields and the options a buyer chooses.
[**commerceProducts**](CommerceApi.md#commerceproducts) | **GET** /commerce/products | Products below a node (all products by default), by name or newest first, or by words in name, number and description.
[**commerceWishlistAdd**](CommerceApi.md#commercewishlistadd) | **POST** /commerce/wishlist/items | Puts a product on the wish list (once).
[**commerceWishlistGet**](CommerceApi.md#commercewishlistget) | **GET** /commerce/wishlist | The requester's wish list with the products' prices now.
[**commerceWishlistRemove**](CommerceApi.md#commercewishlistremove) | **DELETE** /commerce/wishlist/items/{itemId} | Takes an item off the wish list.


# **commerceBasketAdd**
> CommerceBasket commerceBasketAdd(commerceBasketAddRequest)

Puts a product into the basket, with its options, as the shop's add-to-basket does (workflows included).

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CommerceApi();
final commerceBasketAddRequest = CommerceBasketAddRequest(); // CommerceBasketAddRequest | 

try {
    final result = api_instance.commerceBasketAdd(commerceBasketAddRequest);
    print(result);
} catch (e) {
    print('Exception when calling CommerceApi->commerceBasketAdd: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **commerceBasketAddRequest** | [**CommerceBasketAddRequest**](CommerceBasketAddRequest.md)|  | 

### Return type

[**CommerceBasket**](CommerceBasket.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceBasketCreate**
> CommerceBasket commerceBasketCreate()

A basket: for an anonymous client a new one with its token (send it back in X-Exponential-Basket); for a signed-in user theirs.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CommerceApi();

try {
    final result = api_instance.commerceBasketCreate();
    print(result);
} catch (e) {
    print('Exception when calling CommerceApi->commerceBasketCreate: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**CommerceBasket**](CommerceBasket.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceBasketGet**
> CommerceBasket commerceBasketGet(ifNoneMatch)

The basket with its lines, VAT per rate, shipping and totals.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CommerceApi();
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.commerceBasketGet(ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling CommerceApi->commerceBasketGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**CommerceBasket**](CommerceBasket.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceBasketRemove**
> CommerceBasket commerceBasketRemove(lineId)

Removes a line.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CommerceApi();
final lineId = 56; // int | 

try {
    final result = api_instance.commerceBasketRemove(lineId);
    print(result);
} catch (e) {
    print('Exception when calling CommerceApi->commerceBasketRemove: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **lineId** | **int**|  | 

### Return type

[**CommerceBasket**](CommerceBasket.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceBasketUpdate**
> CommerceBasket commerceBasketUpdate(lineId, commerceBasketUpdateRequest)

Sets the quantity of a line (0 removes it), or its options (the line is put in again with them).

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CommerceApi();
final lineId = 56; // int | 
final commerceBasketUpdateRequest = CommerceBasketUpdateRequest(); // CommerceBasketUpdateRequest | 

try {
    final result = api_instance.commerceBasketUpdate(lineId, commerceBasketUpdateRequest);
    print(result);
} catch (e) {
    print('Exception when calling CommerceApi->commerceBasketUpdate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **lineId** | **int**|  | 
 **commerceBasketUpdateRequest** | [**CommerceBasketUpdateRequest**](CommerceBasketUpdateRequest.md)|  | [optional] 

### Return type

[**CommerceBasket**](CommerceBasket.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceCheckoutCancel**
> CommerceBasket commerceCheckoutCancel()

Drops the temporary order: the basket is the buyer's again.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CommerceApi();

try {
    final result = api_instance.commerceCheckoutCancel();
    print(result);
} catch (e) {
    print('Exception when calling CommerceApi->commerceCheckoutCancel: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**CommerceBasket**](CommerceBasket.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceCheckoutConfirm**
> CommerceCheckout commerceCheckoutConfirm()

Runs the shop's checkout of the temporary order: the order completes, or the payment gateway takes over and completes it on its callback.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CommerceApi();

try {
    final result = api_instance.commerceCheckoutConfirm();
    print(result);
} catch (e) {
    print('Exception when calling CommerceApi->commerceCheckoutConfirm: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**CommerceCheckout**](CommerceCheckout.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceCheckoutStart**
> CommerceCheckout commerceCheckoutStart(commerceCheckoutStartRequest)

Makes the temporary order of the basket with the buyer's account and address, and the shop's confirm step (shipping, discounts): nothing is charged.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CommerceApi();
final commerceCheckoutStartRequest = CommerceCheckoutStartRequest(); // CommerceCheckoutStartRequest | 

try {
    final result = api_instance.commerceCheckoutStart(commerceCheckoutStartRequest);
    print(result);
} catch (e) {
    print('Exception when calling CommerceApi->commerceCheckoutStart: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **commerceCheckoutStartRequest** | [**CommerceCheckoutStartRequest**](CommerceCheckoutStartRequest.md)|  | 

### Return type

[**CommerceCheckout**](CommerceCheckout.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceOrder**
> CommerceOrderDetail commerceOrder(orderId, ifNoneMatch)

One of the requester's orders with its lines, extra items and status history.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CommerceApi();
final orderId = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.commerceOrder(orderId, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling CommerceApi->commerceOrder: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **orderId** | **int**|  | 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**CommerceOrderDetail**](CommerceOrderDetail.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceOrders**
> CommerceOrders commerceOrders(limit, offset, ifNoneMatch)

The requester's orders, newest first (archived ones too).

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CommerceApi();
final limit = 56; // int | 
final offset = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.commerceOrders(limit, offset, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling CommerceApi->commerceOrders: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **int**|  | [optional] [default to 25]
 **offset** | **int**|  | [optional] [default to 0]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**CommerceOrders**](CommerceOrders.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceProduct**
> CommerceProductDetail commerceProduct(nodeId, currency, ifNoneMatch)

One product with its price, fields and the options a buyer chooses.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CommerceApi();
final nodeId = 56; // int | 
final currency = currency_example; // String | Also the price in this currency (ISO 4217), by the currency table.
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.commerceProduct(nodeId, currency, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling CommerceApi->commerceProduct: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **nodeId** | **int**|  | 
 **currency** | **String**| Also the price in this currency (ISO 4217), by the currency table. | [optional] 
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**CommerceProductDetail**](CommerceProductDetail.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceProducts**
> CommerceProducts commerceProducts(parentNodeId, q, sort, currency, limit, offset, ifNoneMatch)

Products below a node (all products by default), by name or newest first, or by words in name, number and description.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CommerceApi();
final parentNodeId = 56; // int | 
final q = q_example; // String | 
final sort = sort_example; // String | 
final currency = currency_example; // String | Also the price in this currency (ISO 4217), by the currency table.
final limit = 56; // int | 
final offset = 56; // int | 
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.commerceProducts(parentNodeId, q, sort, currency, limit, offset, ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling CommerceApi->commerceProducts: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **parentNodeId** | **int**|  | [optional] [default to 1]
 **q** | **String**|  | [optional] 
 **sort** | **String**|  | [optional] [default to 'name']
 **currency** | **String**| Also the price in this currency (ISO 4217), by the currency table. | [optional] 
 **limit** | **int**|  | [optional] [default to 25]
 **offset** | **int**|  | [optional] [default to 0]
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**CommerceProducts**](CommerceProducts.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceWishlistAdd**
> CommerceWishlist commerceWishlistAdd(commerceWishlistAddRequest)

Puts a product on the wish list (once).

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CommerceApi();
final commerceWishlistAddRequest = CommerceWishlistAddRequest(); // CommerceWishlistAddRequest | 

try {
    final result = api_instance.commerceWishlistAdd(commerceWishlistAddRequest);
    print(result);
} catch (e) {
    print('Exception when calling CommerceApi->commerceWishlistAdd: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **commerceWishlistAddRequest** | [**CommerceWishlistAddRequest**](CommerceWishlistAddRequest.md)|  | 

### Return type

[**CommerceWishlist**](CommerceWishlist.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceWishlistGet**
> CommerceWishlist commerceWishlistGet(ifNoneMatch)

The requester's wish list with the products' prices now.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CommerceApi();
final ifNoneMatch = ifNoneMatch_example; // String | The ETag of an answer the client has: 304 when it is still current.

try {
    final result = api_instance.commerceWishlistGet(ifNoneMatch);
    print(result);
} catch (e) {
    print('Exception when calling CommerceApi->commerceWishlistGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ifNoneMatch** | **String**| The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**CommerceWishlist**](CommerceWishlist.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceWishlistRemove**
> CommerceWishlist commerceWishlistRemove(itemId)

Takes an item off the wish list.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```dart
import 'package:exponentialcms_client/api.dart';
// TODO Configure HTTP Bearer authorization: bearer
// Case 1. Use String Token
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken('YOUR_ACCESS_TOKEN');
// Case 2. Use Function which generate token.
// String yourTokenGeneratorFunction() { ... }
//defaultApiClient.getAuthentication<HttpBearerAuth>('bearer').setAccessToken(yourTokenGeneratorFunction);

final api_instance = CommerceApi();
final itemId = 56; // int | 

try {
    final result = api_instance.commerceWishlistRemove(itemId);
    print(result);
} catch (e) {
    print('Exception when calling CommerceApi->commerceWishlistRemove: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **itemId** | **int**|  | 

### Return type

[**CommerceWishlist**](CommerceWishlist.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

