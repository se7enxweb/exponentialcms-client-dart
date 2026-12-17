//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CacheApi {
  CacheApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Purges Exponential's HTTP caches by cache tags (or all); dryRun only reports what would be purged.
  ///
  /// Optional: part of the feature set cache; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [CachePurgeRequest] cachePurgeRequest:
  Future<Response> cachePurgeWithHttpInfo({
    CachePurgeRequest? cachePurgeRequest,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/cache/purge';

    // ignore: prefer_final_locals
    Object? postBody = cachePurgeRequest;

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

  /// Purges Exponential's HTTP caches by cache tags (or all); dryRun only reports what would be purged.
  ///
  /// Optional: part of the feature set cache; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [CachePurgeRequest] cachePurgeRequest:
  Future<CachePurge?> cachePurge({
    CachePurgeRequest? cachePurgeRequest,
  }) async {
    final response = await cachePurgeWithHttpInfo(
      cachePurgeRequest: cachePurgeRequest,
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
        'CachePurge',
      ) as CachePurge;
    }
    return null;
  }

  /// The role-aware HTTP cache (hits, misses, stores) and the API's response cache.
  ///
  /// Optional: part of the feature set cache; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> cacheStatusWithHttpInfo({
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/cache/status';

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

  /// The role-aware HTTP cache (hits, misses, stores) and the API's response cache.
  ///
  /// Optional: part of the feature set cache; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<CacheStatus?> cacheStatus({
    String? ifNoneMatch,
  }) async {
    final response = await cacheStatusWithHttpInfo(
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
        'CacheStatus',
      ) as CacheStatus;
    }
    return null;
  }
}
