//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class MigrationApi {
  MigrationApi([ApiClient? apiClient])
      : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// One run of migrations and the migrations it wrote (policy migration/read; null without it or when there is no such run).
  ///
  /// Optional: part of the feature set migration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> migrationRunWithHttpInfo(
    String id, {
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/migration/runs/{id}'.replaceAll('{id}', id);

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

  /// One run of migrations and the migrations it wrote (policy migration/read; null without it or when there is no such run).
  ///
  /// Optional: part of the feature set migration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<MigrationRun?> migrationRun(
    String id, {
    String? ifNoneMatch,
  }) async {
    final response = await migrationRunWithHttpInfo(
      id,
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
        'MigrationRun',
      ) as MigrationRun;
    }
    return null;
  }

  /// The latest runs of migrations, newest first (policy migration/read).
  ///
  /// Optional: part of the feature set migration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] limit:
  ///   At most this many (1 to 100).
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> migrationRunsWithHttpInfo({
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/migration/runs';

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

  /// The latest runs of migrations, newest first (policy migration/read).
  ///
  /// Optional: part of the feature set migration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] limit:
  ///   At most this many (1 to 100).
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<List<MigrationRun>?> migrationRuns({
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    final response = await migrationRunsWithHttpInfo(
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
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(
              responseBody, 'List<MigrationRun>') as List)
          .cast<MigrationRun>()
          .toList(growable: false);
    }
    return null;
  }

  /// The state of the migrations of the installation (policy migration/read; null without it).
  ///
  /// Optional: part of the feature set migration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> migrationStatusWithHttpInfo({
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/migration/status';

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

  /// The state of the migrations of the installation (policy migration/read; null without it).
  ///
  /// Optional: part of the feature set migration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<MigrationStatus?> migrationStatus({
    String? ifNoneMatch,
  }) async {
    final response = await migrationStatusWithHttpInfo(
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
        'MigrationStatus',
      ) as MigrationStatus;
    }
    return null;
  }

  /// The migrations found for the environment, the upgrade steps of the kernel first, with their state (policy migration/read).
  ///
  /// Optional: part of the feature set migration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] state:
  ///   Only those in this state: done, pending, not-needed, failed, unknown.
  ///
  /// * [String] source_:
  ///   Only those of this source: kernel, site, or an extension.
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> migrationsWithHttpInfo({
    String? state,
    String? source_,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/migration';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (state != null) {
      queryParams.addAll(_queryParams('', 'state', state));
    }
    if (source_ != null) {
      queryParams.addAll(_queryParams('', 'source', source_));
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

  /// The migrations found for the environment, the upgrade steps of the kernel first, with their state (policy migration/read).
  ///
  /// Optional: part of the feature set migration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] state:
  ///   Only those in this state: done, pending, not-needed, failed, unknown.
  ///
  /// * [String] source_:
  ///   Only those of this source: kernel, site, or an extension.
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<List<Migration>?> migrations({
    String? state,
    String? source_,
    String? ifNoneMatch,
  }) async {
    final response = await migrationsWithHttpInfo(
      state: state,
      source_: source_,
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
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<Migration>')
              as List)
          .cast<Migration>()
          .toList(growable: false);
    }
    return null;
  }
}
