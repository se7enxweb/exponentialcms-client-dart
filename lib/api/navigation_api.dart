//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class NavigationApi {
  NavigationApi([ApiClient? apiClient])
      : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// The path from the site's root to a node, as the requester may read it.
  ///
  /// Optional: part of the feature set navigation; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> navigationBreadcrumbWithHttpInfo(
    int nodeId, {
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/navigation/breadcrumb';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    queryParams.addAll(_queryParams('', 'nodeId', nodeId));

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

  /// The path from the site's root to a node, as the requester may read it.
  ///
  /// Optional: part of the feature set navigation; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<NavigationBreadcrumb?> navigationBreadcrumb(
    int nodeId, {
    String? ifNoneMatch,
  }) async {
    final response = await navigationBreadcrumbWithHttpInfo(
      nodeId,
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
        'NavigationBreadcrumb',
      ) as NavigationBreadcrumb;
    }
    return null;
  }

  /// The menu below a node (the site's root by default), up to four levels, as the parent sorts its children.
  ///
  /// Optional: part of the feature set navigation; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] rootNodeId:
  ///
  /// * [String] kind:
  ///   top or left: the classes of menu.ini [MenuContentSettings]; all: every class.
  ///
  /// * [`List<String>`] classes:
  ///   These classes instead of the kind's.
  ///
  /// * [int] depth:
  ///
  /// * [int] limit:
  ///   Children per level at most.
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> navigationMenuWithHttpInfo({
    int? rootNodeId,
    String? kind,
    List<String>? classes,
    int? depth,
    int? limit,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/navigation/menu';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (rootNodeId != null) {
      queryParams.addAll(_queryParams('', 'rootNodeId', rootNodeId));
    }
    if (kind != null) {
      queryParams.addAll(_queryParams('', 'kind', kind));
    }
    if (classes != null) {
      queryParams.addAll(_queryParams('csv', 'classes', classes));
    }
    if (depth != null) {
      queryParams.addAll(_queryParams('', 'depth', depth));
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

  /// The menu below a node (the site's root by default), up to four levels, as the parent sorts its children.
  ///
  /// Optional: part of the feature set navigation; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] rootNodeId:
  ///
  /// * [String] kind:
  ///   top or left: the classes of menu.ini [MenuContentSettings]; all: every class.
  ///
  /// * [`List<String>`] classes:
  ///   These classes instead of the kind's.
  ///
  /// * [int] depth:
  ///
  /// * [int] limit:
  ///   Children per level at most.
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<NavigationMenu?> navigationMenu({
    int? rootNodeId,
    String? kind,
    List<String>? classes,
    int? depth,
    int? limit,
    String? ifNoneMatch,
  }) async {
    final response = await navigationMenuWithHttpInfo(
      rootNodeId: rootNodeId,
      kind: kind,
      classes: classes,
      depth: depth,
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
        'NavigationMenu',
      ) as NavigationMenu;
    }
    return null;
  }
}
