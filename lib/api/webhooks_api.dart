//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class WebhooksApi {
  WebhooksApi([ApiClient? apiClient])
      : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Adds an end point, kept in the database, as Setup > GraphQL does; its signing secret is made, kept in the secret store and answered this once, never again.
  ///
  /// Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [WebhooksCreateRequest] webhooksCreateRequest (required):
  Future<Response> webhooksCreateWithHttpInfo(
    WebhooksCreateRequest webhooksCreateRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/webhooks/endpoints';

    // ignore: prefer_final_locals
    Object? postBody = webhooksCreateRequest;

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

  /// Adds an end point, kept in the database, as Setup > GraphQL does; its signing secret is made, kept in the secret store and answered this once, never again.
  ///
  /// Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [WebhooksCreateRequest] webhooksCreateRequest (required):
  Future<WebhooksSaved?> webhooksCreate(
    WebhooksCreateRequest webhooksCreateRequest,
  ) async {
    final response = await webhooksCreateWithHttpInfo(
      webhooksCreateRequest,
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
        'WebhooksSaved',
      ) as WebhooksSaved;
    }
    return null;
  }

  /// Removes an end point and its own signing secret; deliveries still waiting for it are given up at the next run.
  ///
  /// Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] name (required):
  Future<Response> webhooksDeleteWithHttpInfo(
    String name,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/webhooks/endpoints/{name}'.replaceAll('{name}', name);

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

  /// Removes an end point and its own signing secret; deliveries still waiting for it are given up at the next run.
  ///
  /// Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] name (required):
  Future<WebhooksDeleted?> webhooksDelete(
    String name,
  ) async {
    final response = await webhooksDeleteWithHttpInfo(
      name,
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
        'WebhooksDeleted',
      ) as WebhooksDeleted;
    }
    return null;
  }

  /// The delivery log, newest first, by end point and result.
  ///
  /// Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] endpoint:
  ///
  /// * [String] result:
  ///
  /// * [int] limit:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> webhooksDeliveriesWithHttpInfo({
    String? endpoint,
    String? result,
    int? limit,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/webhooks/deliveries';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (endpoint != null) {
      queryParams.addAll(_queryParams('', 'endpoint', endpoint));
    }
    if (result != null) {
      queryParams.addAll(_queryParams('', 'result', result));
    }
    if (limit != null) {
      queryParams.addAll(_queryParams('', 'limit', limit));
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

  /// The delivery log, newest first, by end point and result.
  ///
  /// Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] endpoint:
  ///
  /// * [String] result:
  ///
  /// * [int] limit:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<WebhooksDeliveries?> webhooksDeliveries({
    String? endpoint,
    String? result,
    int? limit,
    String? ifNoneMatch,
  }) async {
    final response = await webhooksDeliveriesWithHttpInfo(
      endpoint: endpoint,
      result: result,
      limit: limit,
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
        'WebhooksDeliveries',
      ) as WebhooksDeliveries;
    }
    return null;
  }

  /// Every event kind an end point can ask for: content, explicit, test and package kinds.
  ///
  /// Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> webhooksEventKindsWithHttpInfo({
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/webhooks/event-kinds';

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

  /// Every event kind an end point can ask for: content, explicit, test and package kinds.
  ///
  /// Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<WebhooksEventKinds?> webhooksEventKinds({
    String? ifNoneMatch,
  }) async {
    final response = await webhooksEventKindsWithHttpInfo(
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
        'WebhooksEventKinds',
      ) as WebhooksEventKinds;
    }
    return null;
  }

  /// One webhook end point.
  ///
  /// Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] name (required):
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> webhooksGetWithHttpInfo(
    String name, {
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/webhooks/endpoints/{name}'.replaceAll('{name}', name);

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

  /// One webhook end point.
  ///
  /// Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] name (required):
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<WebhooksEndpoint?> webhooksGet(
    String name, {
    String? ifNoneMatch,
  }) async {
    final response = await webhooksGetWithHttpInfo(
      name,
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
        'WebhooksEndpoint',
      ) as WebhooksEndpoint;
    }
    return null;
  }

  /// The webhook end points with their state, waiting and failed deliveries.
  ///
  /// Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> webhooksListWithHttpInfo({
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/webhooks/endpoints';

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

  /// The webhook end points with their state, waiting and failed deliveries.
  ///
  /// Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<WebhooksEndpoints?> webhooksList({
    String? ifNoneMatch,
  }) async {
    final response = await webhooksListWithHttpInfo(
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
        'WebhooksEndpoints',
      ) as WebhooksEndpoints;
    }
    return null;
  }

  /// Sends a delivery again with its own delivery id (receivers de-duplicate by it), or the deliveries of an end point in a time range; never an event for one recipient.
  ///
  /// Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [WebhooksReplayRequest] webhooksReplayRequest:
  Future<Response> webhooksReplayWithHttpInfo({
    WebhooksReplayRequest? webhooksReplayRequest,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/webhooks/deliveries/replay';

    // ignore: prefer_final_locals
    Object? postBody = webhooksReplayRequest;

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

  /// Sends a delivery again with its own delivery id (receivers de-duplicate by it), or the deliveries of an end point in a time range; never an event for one recipient.
  ///
  /// Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [WebhooksReplayRequest] webhooksReplayRequest:
  Future<WebhooksReplay?> webhooksReplay({
    WebhooksReplayRequest? webhooksReplayRequest,
  }) async {
    final response = await webhooksReplayWithHttpInfo(
      webhooksReplayRequest: webhooksReplayRequest,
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
        'WebhooksReplay',
      ) as WebhooksReplay;
    }
    return null;
  }

  /// Replaces the signing secret of an end point with a new one, answered this once; every delivery from now on is signed with it.
  ///
  /// Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] name (required):
  ///
  /// * [WebhooksSecretRotateRequest] webhooksSecretRotateRequest:
  Future<Response> webhooksSecretRotateWithHttpInfo(
    String name, {
    WebhooksSecretRotateRequest? webhooksSecretRotateRequest,
  }) async {
    // ignore: prefer_const_declarations
    final path =
        r'/webhooks/endpoints/{name}/secret'.replaceAll('{name}', name);

    // ignore: prefer_final_locals
    Object? postBody = webhooksSecretRotateRequest;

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

  /// Replaces the signing secret of an end point with a new one, answered this once; every delivery from now on is signed with it.
  ///
  /// Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] name (required):
  ///
  /// * [WebhooksSecretRotateRequest] webhooksSecretRotateRequest:
  Future<WebhooksSecret?> webhooksSecretRotate(
    String name, {
    WebhooksSecretRotateRequest? webhooksSecretRotateRequest,
  }) async {
    final response = await webhooksSecretRotateWithHttpInfo(
      name,
      webhooksSecretRotateRequest: webhooksSecretRotateRequest,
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
        'WebhooksSecret',
      ) as WebhooksSecret;
    }
    return null;
  }

  /// Send a signed ping to an end point now and answer what the receiver said.
  ///
  /// Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] name (required):
  Future<Response> webhooksTestWithHttpInfo(
    String name,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/webhooks/endpoints/{name}/test'.replaceAll('{name}', name);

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

  /// Send a signed ping to an end point now and answer what the receiver said.
  ///
  /// Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] name (required):
  Future<WebhooksTestResult?> webhooksTest(
    String name,
  ) async {
    final response = await webhooksTestWithHttpInfo(
      name,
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
        'WebhooksTestResult',
      ) as WebhooksTestResult;
    }
    return null;
  }

  /// Changes an end point: what is named is replaced, the rest stays; the signing secret stays (webhooks.secret.rotate replaces it).
  ///
  /// Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] name (required):
  ///
  /// * [WebhooksUpdateRequest] webhooksUpdateRequest:
  Future<Response> webhooksUpdateWithHttpInfo(
    String name, {
    WebhooksUpdateRequest? webhooksUpdateRequest,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/webhooks/endpoints/{name}'.replaceAll('{name}', name);

    // ignore: prefer_final_locals
    Object? postBody = webhooksUpdateRequest;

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

  /// Changes an end point: what is named is replaced, the rest stays; the signing secret stays (webhooks.secret.rotate replaces it).
  ///
  /// Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] name (required):
  ///
  /// * [WebhooksUpdateRequest] webhooksUpdateRequest:
  Future<WebhooksSaved?> webhooksUpdate(
    String name, {
    WebhooksUpdateRequest? webhooksUpdateRequest,
  }) async {
    final response = await webhooksUpdateWithHttpInfo(
      name,
      webhooksUpdateRequest: webhooksUpdateRequest,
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
        'WebhooksSaved',
      ) as WebhooksSaved;
    }
    return null;
  }
}
