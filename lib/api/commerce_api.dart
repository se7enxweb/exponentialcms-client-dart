//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CommerceApi {
  CommerceApi([ApiClient? apiClient])
      : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Puts a product into the basket, with its options, as the shop's add-to-basket does (workflows included).
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [CommerceBasketAddRequest] commerceBasketAddRequest (required):
  Future<Response> commerceBasketAddWithHttpInfo(
    CommerceBasketAddRequest commerceBasketAddRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/commerce/basket/lines';

    // ignore: prefer_final_locals
    Object? postBody = commerceBasketAddRequest;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];

    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Puts a product into the basket, with its options, as the shop's add-to-basket does (workflows included).
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [CommerceBasketAddRequest] commerceBasketAddRequest (required):
  Future<CommerceBasket?> commerceBasketAdd(
    CommerceBasketAddRequest commerceBasketAddRequest,
  ) async {
    final response = await commerceBasketAddWithHttpInfo(
      commerceBasketAddRequest,
    );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty &&
        response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(
        await _decodeBodyBytes(response),
        'CommerceBasket',
      ) as CommerceBasket;
    }
    return null;
  }

  /// A basket: for an anonymous client a new one with its token (send it back in X-Exponential-Basket); for a signed-in user theirs.
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> commerceBasketCreateWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/commerce/basket';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];

    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// A basket: for an anonymous client a new one with its token (send it back in X-Exponential-Basket); for a signed-in user theirs.
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  Future<CommerceBasket?> commerceBasketCreate() async {
    final response = await commerceBasketCreateWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty &&
        response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(
        await _decodeBodyBytes(response),
        'CommerceBasket',
      ) as CommerceBasket;
    }
    return null;
  }

  /// The basket with its lines, VAT per rate, shipping and totals.
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> commerceBasketGetWithHttpInfo({
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/commerce/basket';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (ifNoneMatch != null) {
      headerParams[r'If-None-Match'] = parameterToString(ifNoneMatch);
    }

    const contentTypes = <String>[];

    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// The basket with its lines, VAT per rate, shipping and totals.
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<CommerceBasket?> commerceBasketGet({
    String? ifNoneMatch,
  }) async {
    final response = await commerceBasketGetWithHttpInfo(
      ifNoneMatch: ifNoneMatch,
    );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty &&
        response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(
        await _decodeBodyBytes(response),
        'CommerceBasket',
      ) as CommerceBasket;
    }
    return null;
  }

  /// Removes a line.
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] lineId (required):
  Future<Response> commerceBasketRemoveWithHttpInfo(
    int lineId,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/commerce/basket/lines/{lineId}'
        .replaceAll('{lineId}', lineId.toString());

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];

    return apiClient.invokeAPI(
      path,
      'DELETE',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Removes a line.
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] lineId (required):
  Future<CommerceBasket?> commerceBasketRemove(
    int lineId,
  ) async {
    final response = await commerceBasketRemoveWithHttpInfo(
      lineId,
    );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty &&
        response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(
        await _decodeBodyBytes(response),
        'CommerceBasket',
      ) as CommerceBasket;
    }
    return null;
  }

  /// Sets the quantity of a line (0 removes it), or its options (the line is put in again with them).
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] lineId (required):
  ///
  /// * [CommerceBasketUpdateRequest] commerceBasketUpdateRequest:
  Future<Response> commerceBasketUpdateWithHttpInfo(
    int lineId, {
    CommerceBasketUpdateRequest? commerceBasketUpdateRequest,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/commerce/basket/lines/{lineId}'
        .replaceAll('{lineId}', lineId.toString());

    // ignore: prefer_final_locals
    Object? postBody = commerceBasketUpdateRequest;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];

    return apiClient.invokeAPI(
      path,
      'PATCH',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Sets the quantity of a line (0 removes it), or its options (the line is put in again with them).
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] lineId (required):
  ///
  /// * [CommerceBasketUpdateRequest] commerceBasketUpdateRequest:
  Future<CommerceBasket?> commerceBasketUpdate(
    int lineId, {
    CommerceBasketUpdateRequest? commerceBasketUpdateRequest,
  }) async {
    final response = await commerceBasketUpdateWithHttpInfo(
      lineId,
      commerceBasketUpdateRequest: commerceBasketUpdateRequest,
    );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty &&
        response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(
        await _decodeBodyBytes(response),
        'CommerceBasket',
      ) as CommerceBasket;
    }
    return null;
  }

  /// Drops the temporary order: the basket is the buyer's again.
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> commerceCheckoutCancelWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/commerce/checkout/cancel';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];

    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Drops the temporary order: the basket is the buyer's again.
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  Future<CommerceBasket?> commerceCheckoutCancel() async {
    final response = await commerceCheckoutCancelWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty &&
        response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(
        await _decodeBodyBytes(response),
        'CommerceBasket',
      ) as CommerceBasket;
    }
    return null;
  }

  /// Runs the shop's checkout of the temporary order: the order completes, or the payment gateway takes over and completes it on its callback.
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> commerceCheckoutConfirmWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/commerce/checkout/confirm';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];

    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Runs the shop's checkout of the temporary order: the order completes, or the payment gateway takes over and completes it on its callback.
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  Future<CommerceCheckout?> commerceCheckoutConfirm() async {
    final response = await commerceCheckoutConfirmWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty &&
        response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(
        await _decodeBodyBytes(response),
        'CommerceCheckout',
      ) as CommerceCheckout;
    }
    return null;
  }

  /// Makes the temporary order of the basket with the buyer's account and address, and the shop's confirm step (shipping, discounts): nothing is charged.
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [CommerceCheckoutStartRequest] commerceCheckoutStartRequest (required):
  Future<Response> commerceCheckoutStartWithHttpInfo(
    CommerceCheckoutStartRequest commerceCheckoutStartRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/commerce/checkout';

    // ignore: prefer_final_locals
    Object? postBody = commerceCheckoutStartRequest;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];

    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Makes the temporary order of the basket with the buyer's account and address, and the shop's confirm step (shipping, discounts): nothing is charged.
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [CommerceCheckoutStartRequest] commerceCheckoutStartRequest (required):
  Future<CommerceCheckout?> commerceCheckoutStart(
    CommerceCheckoutStartRequest commerceCheckoutStartRequest,
  ) async {
    final response = await commerceCheckoutStartWithHttpInfo(
      commerceCheckoutStartRequest,
    );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty &&
        response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(
        await _decodeBodyBytes(response),
        'CommerceCheckout',
      ) as CommerceCheckout;
    }
    return null;
  }

  /// One of the requester's orders with its lines, extra items and status history.
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] orderId (required):
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> commerceOrderWithHttpInfo(
    int orderId, {
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/commerce/orders/{orderId}'
        .replaceAll('{orderId}', orderId.toString());

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (ifNoneMatch != null) {
      headerParams[r'If-None-Match'] = parameterToString(ifNoneMatch);
    }

    const contentTypes = <String>[];

    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// One of the requester's orders with its lines, extra items and status history.
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] orderId (required):
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<CommerceOrderDetail?> commerceOrder(
    int orderId, {
    String? ifNoneMatch,
  }) async {
    final response = await commerceOrderWithHttpInfo(
      orderId,
      ifNoneMatch: ifNoneMatch,
    );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty &&
        response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(
        await _decodeBodyBytes(response),
        'CommerceOrderDetail',
      ) as CommerceOrderDetail;
    }
    return null;
  }

  /// The requester's orders, newest first (archived ones too).
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> commerceOrdersWithHttpInfo({
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/commerce/orders';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (limit != null) {
      queryParams.addAll(_queryParams('', 'limit', limit));
    }
    if (offset != null) {
      queryParams.addAll(_queryParams('', 'offset', offset));
    }

    if (ifNoneMatch != null) {
      headerParams[r'If-None-Match'] = parameterToString(ifNoneMatch);
    }

    const contentTypes = <String>[];

    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// The requester's orders, newest first (archived ones too).
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<CommerceOrders?> commerceOrders({
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    final response = await commerceOrdersWithHttpInfo(
      limit: limit,
      offset: offset,
      ifNoneMatch: ifNoneMatch,
    );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty &&
        response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(
        await _decodeBodyBytes(response),
        'CommerceOrders',
      ) as CommerceOrders;
    }
    return null;
  }

  /// One product with its price, fields and the options a buyer chooses.
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  ///
  /// * [String] currency:
  ///   Also the price in this currency (ISO 4217), by the currency table.
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> commerceProductWithHttpInfo(
    int nodeId, {
    String? currency,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/commerce/products/{nodeId}'
        .replaceAll('{nodeId}', nodeId.toString());

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (currency != null) {
      queryParams.addAll(_queryParams('', 'currency', currency));
    }

    if (ifNoneMatch != null) {
      headerParams[r'If-None-Match'] = parameterToString(ifNoneMatch);
    }

    const contentTypes = <String>[];

    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// One product with its price, fields and the options a buyer chooses.
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  ///
  /// * [String] currency:
  ///   Also the price in this currency (ISO 4217), by the currency table.
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<CommerceProductDetail?> commerceProduct(
    int nodeId, {
    String? currency,
    String? ifNoneMatch,
  }) async {
    final response = await commerceProductWithHttpInfo(
      nodeId,
      currency: currency,
      ifNoneMatch: ifNoneMatch,
    );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty &&
        response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(
        await _decodeBodyBytes(response),
        'CommerceProductDetail',
      ) as CommerceProductDetail;
    }
    return null;
  }

  /// Products below a node (all products by default), by name or newest first, or by words in name, number and description.
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] parentNodeId:
  ///
  /// * [String] q:
  ///
  /// * [String] sort:
  ///
  /// * [String] currency:
  ///   Also the price in this currency (ISO 4217), by the currency table.
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> commerceProductsWithHttpInfo({
    int? parentNodeId,
    String? q,
    String? sort,
    String? currency,
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/commerce/products';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (parentNodeId != null) {
      queryParams.addAll(_queryParams('', 'parentNodeId', parentNodeId));
    }
    if (q != null) {
      queryParams.addAll(_queryParams('', 'q', q));
    }
    if (sort != null) {
      queryParams.addAll(_queryParams('', 'sort', sort));
    }
    if (currency != null) {
      queryParams.addAll(_queryParams('', 'currency', currency));
    }
    if (limit != null) {
      queryParams.addAll(_queryParams('', 'limit', limit));
    }
    if (offset != null) {
      queryParams.addAll(_queryParams('', 'offset', offset));
    }

    if (ifNoneMatch != null) {
      headerParams[r'If-None-Match'] = parameterToString(ifNoneMatch);
    }

    const contentTypes = <String>[];

    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Products below a node (all products by default), by name or newest first, or by words in name, number and description.
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] parentNodeId:
  ///
  /// * [String] q:
  ///
  /// * [String] sort:
  ///
  /// * [String] currency:
  ///   Also the price in this currency (ISO 4217), by the currency table.
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<CommerceProducts?> commerceProducts({
    int? parentNodeId,
    String? q,
    String? sort,
    String? currency,
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    final response = await commerceProductsWithHttpInfo(
      parentNodeId: parentNodeId,
      q: q,
      sort: sort,
      currency: currency,
      limit: limit,
      offset: offset,
      ifNoneMatch: ifNoneMatch,
    );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty &&
        response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(
        await _decodeBodyBytes(response),
        'CommerceProducts',
      ) as CommerceProducts;
    }
    return null;
  }

  /// Puts a product on the wish list (once).
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [CommerceWishlistAddRequest] commerceWishlistAddRequest (required):
  Future<Response> commerceWishlistAddWithHttpInfo(
    CommerceWishlistAddRequest commerceWishlistAddRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/commerce/wishlist/items';

    // ignore: prefer_final_locals
    Object? postBody = commerceWishlistAddRequest;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];

    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Puts a product on the wish list (once).
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [CommerceWishlistAddRequest] commerceWishlistAddRequest (required):
  Future<CommerceWishlist?> commerceWishlistAdd(
    CommerceWishlistAddRequest commerceWishlistAddRequest,
  ) async {
    final response = await commerceWishlistAddWithHttpInfo(
      commerceWishlistAddRequest,
    );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty &&
        response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(
        await _decodeBodyBytes(response),
        'CommerceWishlist',
      ) as CommerceWishlist;
    }
    return null;
  }

  /// The requester's wish list with the products' prices now.
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> commerceWishlistGetWithHttpInfo({
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/commerce/wishlist';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (ifNoneMatch != null) {
      headerParams[r'If-None-Match'] = parameterToString(ifNoneMatch);
    }

    const contentTypes = <String>[];

    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// The requester's wish list with the products' prices now.
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<CommerceWishlist?> commerceWishlistGet({
    String? ifNoneMatch,
  }) async {
    final response = await commerceWishlistGetWithHttpInfo(
      ifNoneMatch: ifNoneMatch,
    );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty &&
        response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(
        await _decodeBodyBytes(response),
        'CommerceWishlist',
      ) as CommerceWishlist;
    }
    return null;
  }

  /// Takes an item off the wish list.
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] itemId (required):
  Future<Response> commerceWishlistRemoveWithHttpInfo(
    int itemId,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/commerce/wishlist/items/{itemId}'
        .replaceAll('{itemId}', itemId.toString());

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];

    return apiClient.invokeAPI(
      path,
      'DELETE',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Takes an item off the wish list.
  ///
  /// Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] itemId (required):
  Future<CommerceWishlist?> commerceWishlistRemove(
    int itemId,
  ) async {
    final response = await commerceWishlistRemoveWithHttpInfo(
      itemId,
    );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty &&
        response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(
        await _decodeBodyBytes(response),
        'CommerceWishlist',
      ) as CommerceWishlist;
    }
    return null;
  }
}
