//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class UrlaliasesApi {
  UrlaliasesApi([ApiClient? apiClient])
      : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// The addresses of a node: the generated one per language and its custom aliases, paged.
  ///
  /// Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> urlaliasesNodeWithHttpInfo(
    int nodeId, {
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path =
        r'/urlaliases/nodes/{nodeId}'.replaceAll('{nodeId}', nodeId.toString());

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

  /// The addresses of a node: the generated one per language and its custom aliases, paged.
  ///
  /// Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<UrlaliasesNode?> urlaliasesNode(
    int nodeId, {
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    final response = await urlaliasesNodeWithHttpInfo(
      nodeId,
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
        'UrlaliasesNode',
      ) as UrlaliasesNode;
    }
    return null;
  }

  /// Adds a custom alias to a node, as the URL alias page does; the text is cleaned up the same way.
  ///
  /// Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  ///
  /// * [UrlaliasesNodeAddRequest] urlaliasesNodeAddRequest (required):
  Future<Response> urlaliasesNodeAddWithHttpInfo(
    int nodeId,
    UrlaliasesNodeAddRequest urlaliasesNodeAddRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/urlaliases/nodes/{nodeId}/aliases'
        .replaceAll('{nodeId}', nodeId.toString());

    // ignore: prefer_final_locals
    Object? postBody = urlaliasesNodeAddRequest;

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

  /// Adds a custom alias to a node, as the URL alias page does; the text is cleaned up the same way.
  ///
  /// Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  ///
  /// * [UrlaliasesNodeAddRequest] urlaliasesNodeAddRequest (required):
  Future<UrlaliasesAdded?> urlaliasesNodeAdd(
    int nodeId,
    UrlaliasesNodeAddRequest urlaliasesNodeAddRequest,
  ) async {
    final response = await urlaliasesNodeAddWithHttpInfo(
      nodeId,
      urlaliasesNodeAddRequest,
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
        'UrlaliasesAdded',
      ) as UrlaliasesAdded;
    }
    return null;
  }

  /// Removes one custom alias of a node.
  ///
  /// Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  ///
  /// * [String] key (required):
  Future<Response> urlaliasesNodeRemoveWithHttpInfo(
    int nodeId,
    String key,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/urlaliases/nodes/{nodeId}/aliases/{key}'
        .replaceAll('{nodeId}', nodeId.toString())
        .replaceAll('{key}', key);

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

  /// Removes one custom alias of a node.
  ///
  /// Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  ///
  /// * [String] key (required):
  Future<UrlaliasesRemoved?> urlaliasesNodeRemove(
    int nodeId,
    String key,
  ) async {
    final response = await urlaliasesNodeRemoveWithHttpInfo(
      nodeId,
      key,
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
        'UrlaliasesRemoved',
      ) as UrlaliasesRemoved;
    }
    return null;
  }

  /// The URL wildcards, by text and kind, as the wildcard page lists them.
  ///
  /// Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] q:
  ///   Text the pattern or the destination contains.
  ///
  /// * [String] kind:
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> urlaliasesWildcardsWithHttpInfo({
    String? q,
    String? kind,
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/urlaliases/wildcards';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (q != null) {
      queryParams.addAll(_queryParams('', 'q', q));
    }
    if (kind != null) {
      queryParams.addAll(_queryParams('', 'kind', kind));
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

  /// The URL wildcards, by text and kind, as the wildcard page lists them.
  ///
  /// Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] q:
  ///   Text the pattern or the destination contains.
  ///
  /// * [String] kind:
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<UrlaliasesWildcards?> urlaliasesWildcards({
    String? q,
    String? kind,
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    final response = await urlaliasesWildcardsWithHttpInfo(
      q: q,
      kind: kind,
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
        'UrlaliasesWildcards',
      ) as UrlaliasesWildcards;
    }
    return null;
  }

  /// Creates a wildcard, as the wildcard page does: every {n} of the destination needs its n-th * in the pattern.
  ///
  /// Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [UrlaliasesWildcardsAddRequest] urlaliasesWildcardsAddRequest (required):
  Future<Response> urlaliasesWildcardsAddWithHttpInfo(
    UrlaliasesWildcardsAddRequest urlaliasesWildcardsAddRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/urlaliases/wildcards';

    // ignore: prefer_final_locals
    Object? postBody = urlaliasesWildcardsAddRequest;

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

  /// Creates a wildcard, as the wildcard page does: every {n} of the destination needs its n-th * in the pattern.
  ///
  /// Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [UrlaliasesWildcardsAddRequest] urlaliasesWildcardsAddRequest (required):
  Future<UrlaliasesWildcard?> urlaliasesWildcardsAdd(
    UrlaliasesWildcardsAddRequest urlaliasesWildcardsAddRequest,
  ) async {
    final response = await urlaliasesWildcardsAddWithHttpInfo(
      urlaliasesWildcardsAddRequest,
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
        'UrlaliasesWildcard',
      ) as UrlaliasesWildcard;
    }
    return null;
  }

  /// Removes one wildcard.
  ///
  /// Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  Future<Response> urlaliasesWildcardsRemoveWithHttpInfo(
    int id,
  ) async {
    // ignore: prefer_const_declarations
    final path =
        r'/urlaliases/wildcards/{id}'.replaceAll('{id}', id.toString());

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

  /// Removes one wildcard.
  ///
  /// Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  Future<UrlaliasesRemoved?> urlaliasesWildcardsRemove(
    int id,
  ) async {
    final response = await urlaliasesWildcardsRemoveWithHttpInfo(
      id,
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
        'UrlaliasesRemoved',
      ) as UrlaliasesRemoved;
    }
    return null;
  }
}
