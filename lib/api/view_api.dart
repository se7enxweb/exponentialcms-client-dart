//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ViewApi {
  ViewApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// The view of an address or a location as the site renders it: the location, the view mode, the template override content/view picks, the view parameters; redirects and not found as seo.resolve.
  ///
  /// Optional: part of the feature set view; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] urlPath:
  ///   The path inside the siteaccess, with view parameters if any (/about/(offset)/10); / is the start page.
  ///
  /// * [int] nodeId:
  ///   A location instead of a path.
  ///
  /// * [String] viewMode:
  ///   The view mode (full, line, embed ...); default full, or the mode a path content/view/`<mode>`/`<id>` names.
  ///
  /// * [String] query:
  ///   The query of the address, for redirects of old addresses with one.
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> viewResolveWithHttpInfo({
    String? urlPath,
    int? nodeId,
    String? viewMode,
    String? query,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/view/resolve';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (urlPath != null) {
      queryParams.addAll(_queryParams('', 'path', urlPath));
    }
    if (nodeId != null) {
      queryParams.addAll(_queryParams('', 'nodeId', nodeId));
    }
    if (viewMode != null) {
      queryParams.addAll(_queryParams('', 'viewMode', viewMode));
    }
    if (query != null) {
      queryParams.addAll(_queryParams('', 'query', query));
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

  /// The view of an address or a location as the site renders it: the location, the view mode, the template override content/view picks, the view parameters; redirects and not found as seo.resolve.
  ///
  /// Optional: part of the feature set view; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] urlPath:
  ///   The path inside the siteaccess, with view parameters if any (/about/(offset)/10); / is the start page.
  ///
  /// * [int] nodeId:
  ///   A location instead of a path.
  ///
  /// * [String] viewMode:
  ///   The view mode (full, line, embed ...); default full, or the mode a path content/view/`<mode>`/`<id>` names.
  ///
  /// * [String] query:
  ///   The query of the address, for redirects of old addresses with one.
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<ViewResolution?> viewResolve({
    String? urlPath,
    int? nodeId,
    String? viewMode,
    String? query,
    String? ifNoneMatch,
  }) async {
    final response = await viewResolveWithHttpInfo(
      urlPath: urlPath,
      nodeId: nodeId,
      viewMode: viewMode,
      query: query,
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
        'ViewResolution',
      ) as ViewResolution;
    }
    return null;
  }
}
