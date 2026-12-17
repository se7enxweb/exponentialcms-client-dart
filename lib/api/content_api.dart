//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ContentApi {
  ContentApi([ApiClient? apiClient])
      : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Content by its id.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] contentId (required):
  ///   The content object id.
  ///
  /// * [String] lang:
  ///   The translation to read (eng-GB); default: the siteaccess languages in order.
  ///
  /// * [String] imageAliases:
  ///   Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> getContentWithHttpInfo(
    int contentId, {
    String? lang,
    String? imageAliases,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path =
        r'/content/{contentId}'.replaceAll('{contentId}', contentId.toString());

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (lang != null) {
      queryParams.addAll(_queryParams('', 'lang', lang));
    }
    if (imageAliases != null) {
      queryParams.addAll(_queryParams('', 'imageAliases', imageAliases));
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

  /// Content by its id.
  ///
  /// Parameters:
  ///
  /// * [int] contentId (required):
  ///   The content object id.
  ///
  /// * [String] lang:
  ///   The translation to read (eng-GB); default: the siteaccess languages in order.
  ///
  /// * [String] imageAliases:
  ///   Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Content?> getContent(
    int contentId, {
    String? lang,
    String? imageAliases,
    String? ifNoneMatch,
  }) async {
    final response = await getContentWithHttpInfo(
      contentId,
      lang: lang,
      imageAliases: imageAliases,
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
        'Content',
      ) as Content;
    }
    return null;
  }

  /// Content by its remote id.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] remoteId (required):
  ///   The remote id of the content object.
  ///
  /// * [String] lang:
  ///   The translation to read (eng-GB); default: the siteaccess languages in order.
  ///
  /// * [String] imageAliases:
  ///   Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> getContentByRemoteIdWithHttpInfo(
    String remoteId, {
    String? lang,
    String? imageAliases,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path =
        r'/content/remote/{remoteId}'.replaceAll('{remoteId}', remoteId);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (lang != null) {
      queryParams.addAll(_queryParams('', 'lang', lang));
    }
    if (imageAliases != null) {
      queryParams.addAll(_queryParams('', 'imageAliases', imageAliases));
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

  /// Content by its remote id.
  ///
  /// Parameters:
  ///
  /// * [String] remoteId (required):
  ///   The remote id of the content object.
  ///
  /// * [String] lang:
  ///   The translation to read (eng-GB); default: the siteaccess languages in order.
  ///
  /// * [String] imageAliases:
  ///   Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Content?> getContentByRemoteId(
    String remoteId, {
    String? lang,
    String? imageAliases,
    String? ifNoneMatch,
  }) async {
    final response = await getContentByRemoteIdWithHttpInfo(
      remoteId,
      lang: lang,
      imageAliases: imageAliases,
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
        'Content',
      ) as Content;
    }
    return null;
  }

  /// The content at a location.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] locationId (required):
  ///   The location (node) id.
  ///
  /// * [String] lang:
  ///   The translation to read (eng-GB); default: the siteaccess languages in order.
  ///
  /// * [String] imageAliases:
  ///   Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> getLocationWithHttpInfo(
    int locationId, {
    String? lang,
    String? imageAliases,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/locations/{locationId}'
        .replaceAll('{locationId}', locationId.toString());

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (lang != null) {
      queryParams.addAll(_queryParams('', 'lang', lang));
    }
    if (imageAliases != null) {
      queryParams.addAll(_queryParams('', 'imageAliases', imageAliases));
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

  /// The content at a location.
  ///
  /// Parameters:
  ///
  /// * [int] locationId (required):
  ///   The location (node) id.
  ///
  /// * [String] lang:
  ///   The translation to read (eng-GB); default: the siteaccess languages in order.
  ///
  /// * [String] imageAliases:
  ///   Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Content?> getLocation(
    int locationId, {
    String? lang,
    String? imageAliases,
    String? ifNoneMatch,
  }) async {
    final response = await getLocationWithHttpInfo(
      locationId,
      lang: lang,
      imageAliases: imageAliases,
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
        'Content',
      ) as Content;
    }
    return null;
  }

  /// The content below a location.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] locationId (required):
  ///   The location (node) id.
  ///
  /// * [String] lang:
  ///   The translation to read (eng-GB); default: the siteaccess languages in order.
  ///
  /// * [String] imageAliases:
  ///   Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
  ///
  /// * [int] limit:
  ///   Items per page (rest.ini DefaultLimit, at most MaxLimit).
  ///
  /// * [int] offset:
  ///   Items to skip.
  ///
  /// * [String] cursor:
  ///   The nextCursor of the page before (instead of offset).
  ///
  /// * [String] sort:
  ///   What the list is sorted by; default: the sorting of the parent location.
  ///
  /// * [String] order:
  ///   ASC or DESC (with sort).
  ///
  /// * [String] class_:
  ///   Comma separated class identifiers: only these.
  ///
  /// * [int] depth:
  ///   How deep (default 1: the children).
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> listChildrenWithHttpInfo(
    int locationId, {
    String? lang,
    String? imageAliases,
    int? limit,
    int? offset,
    String? cursor,
    String? sort,
    String? order,
    String? class_,
    int? depth,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/locations/{locationId}/children'
        .replaceAll('{locationId}', locationId.toString());

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (lang != null) {
      queryParams.addAll(_queryParams('', 'lang', lang));
    }
    if (imageAliases != null) {
      queryParams.addAll(_queryParams('', 'imageAliases', imageAliases));
    }
    if (limit != null) {
      queryParams.addAll(_queryParams('', 'limit', limit));
    }
    if (offset != null) {
      queryParams.addAll(_queryParams('', 'offset', offset));
    }
    if (cursor != null) {
      queryParams.addAll(_queryParams('', 'cursor', cursor));
    }
    if (sort != null) {
      queryParams.addAll(_queryParams('', 'sort', sort));
    }
    if (order != null) {
      queryParams.addAll(_queryParams('', 'order', order));
    }
    if (class_ != null) {
      queryParams.addAll(_queryParams('', 'class', class_));
    }
    if (depth != null) {
      queryParams.addAll(_queryParams('', 'depth', depth));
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

  /// The content below a location.
  ///
  /// Parameters:
  ///
  /// * [int] locationId (required):
  ///   The location (node) id.
  ///
  /// * [String] lang:
  ///   The translation to read (eng-GB); default: the siteaccess languages in order.
  ///
  /// * [String] imageAliases:
  ///   Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
  ///
  /// * [int] limit:
  ///   Items per page (rest.ini DefaultLimit, at most MaxLimit).
  ///
  /// * [int] offset:
  ///   Items to skip.
  ///
  /// * [String] cursor:
  ///   The nextCursor of the page before (instead of offset).
  ///
  /// * [String] sort:
  ///   What the list is sorted by; default: the sorting of the parent location.
  ///
  /// * [String] order:
  ///   ASC or DESC (with sort).
  ///
  /// * [String] class_:
  ///   Comma separated class identifiers: only these.
  ///
  /// * [int] depth:
  ///   How deep (default 1: the children).
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<ContentPage?> listChildren(
    int locationId, {
    String? lang,
    String? imageAliases,
    int? limit,
    int? offset,
    String? cursor,
    String? sort,
    String? order,
    String? class_,
    int? depth,
    String? ifNoneMatch,
  }) async {
    final response = await listChildrenWithHttpInfo(
      locationId,
      lang: lang,
      imageAliases: imageAliases,
      limit: limit,
      offset: offset,
      cursor: cursor,
      sort: sort,
      order: order,
      class_: class_,
      depth: depth,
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
        'ContentPage',
      ) as ContentPage;
    }
    return null;
  }

  /// The content at a URL alias of the site (/about/company).
  ///
  /// Send urlAlias; path is the same parameter under its old name, deprecated. One of them is required (400 without).
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] urlAlias:
  ///   The URL alias; / is the root of the siteaccess.
  ///
  /// * [String] urlPath:
  ///   Deprecated since 6.0.15, use urlAlias: the URL alias; urlAlias wins when both are sent.
  ///
  /// * [String] lang:
  ///   The translation to read (eng-GB); default: the siteaccess languages in order.
  ///
  /// * [String] imageAliases:
  ///   Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> resolvePathWithHttpInfo({
    String? urlAlias,
    String? urlPath,
    String? lang,
    String? imageAliases,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/resolve';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (urlAlias != null) {
      queryParams.addAll(_queryParams('', 'urlAlias', urlAlias));
    }
    if (urlPath != null) {
      queryParams.addAll(_queryParams('', 'path', urlPath));
    }
    if (lang != null) {
      queryParams.addAll(_queryParams('', 'lang', lang));
    }
    if (imageAliases != null) {
      queryParams.addAll(_queryParams('', 'imageAliases', imageAliases));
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

  /// The content at a URL alias of the site (/about/company).
  ///
  /// Send urlAlias; path is the same parameter under its old name, deprecated. One of them is required (400 without).
  ///
  /// Parameters:
  ///
  /// * [String] urlAlias:
  ///   The URL alias; / is the root of the siteaccess.
  ///
  /// * [String] urlPath:
  ///   Deprecated since 6.0.15, use urlAlias: the URL alias; urlAlias wins when both are sent.
  ///
  /// * [String] lang:
  ///   The translation to read (eng-GB); default: the siteaccess languages in order.
  ///
  /// * [String] imageAliases:
  ///   Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Content?> resolvePath({
    String? urlAlias,
    String? urlPath,
    String? lang,
    String? imageAliases,
    String? ifNoneMatch,
  }) async {
    final response = await resolvePathWithHttpInfo(
      urlAlias: urlAlias,
      urlPath: urlPath,
      lang: lang,
      imageAliases: imageAliases,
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
        'Content',
      ) as Content;
    }
    return null;
  }

  /// Search with the search engine of the site.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] q (required):
  ///   The words to search for.
  ///
  /// * [String] class_:
  ///   Comma separated class identifiers: only these.
  ///
  /// * [int] parentLocationId:
  ///   Only items below this location (default: the root of the siteaccess).
  ///
  /// * [String] lang:
  ///   The translation to read (eng-GB); default: the siteaccess languages in order.
  ///
  /// * [String] imageAliases:
  ///   Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
  ///
  /// * [int] limit:
  ///   Items per page (rest.ini DefaultLimit, at most MaxLimit).
  ///
  /// * [int] offset:
  ///   Items to skip.
  ///
  /// * [String] cursor:
  ///   The nextCursor of the page before (instead of offset).
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> searchWithHttpInfo(
    String q, {
    String? class_,
    int? parentLocationId,
    String? lang,
    String? imageAliases,
    int? limit,
    int? offset,
    String? cursor,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/search';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    queryParams.addAll(_queryParams('', 'q', q));
    if (class_ != null) {
      queryParams.addAll(_queryParams('', 'class', class_));
    }
    if (parentLocationId != null) {
      queryParams
          .addAll(_queryParams('', 'parentLocationId', parentLocationId));
    }
    if (lang != null) {
      queryParams.addAll(_queryParams('', 'lang', lang));
    }
    if (imageAliases != null) {
      queryParams.addAll(_queryParams('', 'imageAliases', imageAliases));
    }
    if (limit != null) {
      queryParams.addAll(_queryParams('', 'limit', limit));
    }
    if (offset != null) {
      queryParams.addAll(_queryParams('', 'offset', offset));
    }
    if (cursor != null) {
      queryParams.addAll(_queryParams('', 'cursor', cursor));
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

  /// Search with the search engine of the site.
  ///
  /// Parameters:
  ///
  /// * [String] q (required):
  ///   The words to search for.
  ///
  /// * [String] class_:
  ///   Comma separated class identifiers: only these.
  ///
  /// * [int] parentLocationId:
  ///   Only items below this location (default: the root of the siteaccess).
  ///
  /// * [String] lang:
  ///   The translation to read (eng-GB); default: the siteaccess languages in order.
  ///
  /// * [String] imageAliases:
  ///   Comma separated image aliases each image field lists (default rest.ini ImageAliases[]).
  ///
  /// * [int] limit:
  ///   Items per page (rest.ini DefaultLimit, at most MaxLimit).
  ///
  /// * [int] offset:
  ///   Items to skip.
  ///
  /// * [String] cursor:
  ///   The nextCursor of the page before (instead of offset).
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<ContentPage?> search(
    String q, {
    String? class_,
    int? parentLocationId,
    String? lang,
    String? imageAliases,
    int? limit,
    int? offset,
    String? cursor,
    String? ifNoneMatch,
  }) async {
    final response = await searchWithHttpInfo(
      q,
      class_: class_,
      parentLocationId: parentLocationId,
      lang: lang,
      imageAliases: imageAliases,
      limit: limit,
      offset: offset,
      cursor: cursor,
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
        'ContentPage',
      ) as ContentPage;
    }
    return null;
  }
}
