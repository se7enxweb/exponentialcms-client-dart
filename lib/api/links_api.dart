//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class LinksApi {
  LinksApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// One link and the content that uses it.
  ///
  /// Optional: part of the feature set links; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> linksGetWithHttpInfo(
    int id, {
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/links/{id}'.replaceAll('{id}', id.toString());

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

  /// One link and the content that uses it.
  ///
  /// Optional: part of the feature set links; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<LinksDetail?> linksGet(
    int id, {
    String? ifNoneMatch,
  }) async {
    final response = await linksGetWithHttpInfo(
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
        'LinksDetail',
      ) as LinksDetail;
    }
    return null;
  }

  /// The external links of published content, by state and text.
  ///
  /// Optional: part of the feature set links; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [bool] valid:
  ///   true: only valid links; false: only broken ones.
  ///
  /// * [String] checked:
  ///   never: links the link check has not seen yet.
  ///
  /// * [String] q:
  ///   Text the address contains (any case).
  ///
  /// * [String] sort:
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> linksListWithHttpInfo({
    bool? valid,
    String? checked,
    String? q,
    String? sort,
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/links';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (valid != null) {
      queryParams.addAll(_queryParams('', 'valid', valid));
    }
    if (checked != null) {
      queryParams.addAll(_queryParams('', 'checked', checked));
    }
    if (q != null) {
      queryParams.addAll(_queryParams('', 'q', q));
    }
    if (sort != null) {
      queryParams.addAll(_queryParams('', 'sort', sort));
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

  /// The external links of published content, by state and text.
  ///
  /// Optional: part of the feature set links; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [bool] valid:
  ///   true: only valid links; false: only broken ones.
  ///
  /// * [String] checked:
  ///   never: links the link check has not seen yet.
  ///
  /// * [String] q:
  ///   Text the address contains (any case).
  ///
  /// * [String] sort:
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<LinksList?> linksList({
    bool? valid,
    String? checked,
    String? q,
    String? sort,
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    final response = await linksListWithHttpInfo(
      valid: valid,
      checked: checked,
      q: q,
      sort: sort,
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
        'LinksList',
      ) as LinksList;
    }
    return null;
  }

  /// Marks a link valid or invalid, as \"Set valid\" and \"Set invalid\" of the URL management do.
  ///
  /// Optional: part of the feature set links; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  ///
  /// * [LinksSetValidRequest] linksSetValidRequest (required):
  Future<Response> linksSetValidWithHttpInfo(
    int id,
    LinksSetValidRequest linksSetValidRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/links/{id}'.replaceAll('{id}', id.toString());

    // ignore: prefer_final_locals
    Object? postBody = linksSetValidRequest;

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

  /// Marks a link valid or invalid, as \"Set valid\" and \"Set invalid\" of the URL management do.
  ///
  /// Optional: part of the feature set links; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  ///
  /// * [LinksSetValidRequest] linksSetValidRequest (required):
  Future<LinksLink?> linksSetValid(
    int id,
    LinksSetValidRequest linksSetValidRequest,
  ) async {
    final response = await linksSetValidWithHttpInfo(
      id,
      linksSetValidRequest,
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
        'LinksLink',
      ) as LinksLink;
    }
    return null;
  }
}
