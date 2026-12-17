//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ClassesApi {
  ClassesApi([ApiClient? apiClient])
      : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// One content class.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] identifier (required):
  ///   The class identifier.
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> getClassWithHttpInfo(
    String identifier, {
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path =
        r'/classes/{identifier}'.replaceAll('{identifier}', identifier);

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

  /// One content class.
  ///
  /// Parameters:
  ///
  /// * [String] identifier (required):
  ///   The class identifier.
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<ContentClass?> getClass(
    String identifier, {
    String? ifNoneMatch,
  }) async {
    final response = await getClassWithHttpInfo(
      identifier,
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
        'ContentClass',
      ) as ContentClass;
    }
    return null;
  }

  /// The content classes of the API and their fields.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> listClassesWithHttpInfo({
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/classes';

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

  /// The content classes of the API and their fields.
  ///
  /// Parameters:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<ContentClassList?> listClasses({
    String? ifNoneMatch,
  }) async {
    final response = await listClassesWithHttpInfo(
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
        'ContentClassList',
      ) as ContentClassList;
    }
    return null;
  }
}
