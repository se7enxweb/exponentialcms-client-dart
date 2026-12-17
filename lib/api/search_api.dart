//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class SearchApi {
  SearchApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// The site's search page (content/search) as its template sees it: the search of view parameters, the filter bar (content types, sort orders), the active filters, \"Did you mean\", the page of hits and the pager's numbers, from the same engine and settings.
  ///
  /// Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] urlPath:
  ///   The view parameters of the address after content/search, e.g. /(text)/easter/(class)/2,16/(offset)/10; empty: the empty search page.
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> searchPageWithHttpInfo({
    String? urlPath,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/search/page';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (urlPath != null) {
      queryParams.addAll(_queryParams('', 'path', urlPath));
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

  /// The site's search page (content/search) as its template sees it: the search of view parameters, the filter bar (content types, sort orders), the active filters, \"Did you mean\", the page of hits and the pager's numbers, from the same engine and settings.
  ///
  /// Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] urlPath:
  ///   The view parameters of the address after content/search, e.g. /(text)/easter/(class)/2,16/(offset)/10; empty: the empty search page.
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<SearchPage?> searchPage({
    String? urlPath,
    String? ifNoneMatch,
  }) async {
    final response = await searchPageWithHttpInfo(
      urlPath: urlPath,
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
        'SearchPage',
      ) as SearchPage;
    }
    return null;
  }

  /// Search: hits with highlights, filters, sort and facets.
  ///
  /// Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] q:
  ///   The text; empty finds everything the filters allow.
  ///
  /// * [`List<String>`] classes:
  ///   Class identifiers.
  ///
  /// * [`List<int>`] subtree:
  ///   Node ids: only below these.
  ///
  /// * [`List<int>`] sections:
  ///   Section ids.
  ///
  /// * [String] publishedAfter:
  ///   ISO 8601 date or time.
  ///
  /// * [String] publishedBefore:
  ///   ISO 8601 date or time.
  ///
  /// * [String] language:
  ///
  /// * [String] sort:
  ///
  /// * [`List<String>`] facets:
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> searchQueryWithHttpInfo({
    String? q,
    List<String>? classes,
    List<int>? subtree,
    List<int>? sections,
    String? publishedAfter,
    String? publishedBefore,
    String? language,
    String? sort,
    List<String>? facets,
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/search/query';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (q != null) {
      queryParams.addAll(_queryParams('', 'q', q));
    }
    if (classes != null) {
      queryParams.addAll(_queryParams('csv', 'classes', classes));
    }
    if (subtree != null) {
      queryParams.addAll(_queryParams('csv', 'subtree', subtree));
    }
    if (sections != null) {
      queryParams.addAll(_queryParams('csv', 'sections', sections));
    }
    if (publishedAfter != null) {
      queryParams.addAll(_queryParams('', 'publishedAfter', publishedAfter));
    }
    if (publishedBefore != null) {
      queryParams.addAll(_queryParams('', 'publishedBefore', publishedBefore));
    }
    if (language != null) {
      queryParams.addAll(_queryParams('', 'language', language));
    }
    if (sort != null) {
      queryParams.addAll(_queryParams('', 'sort', sort));
    }
    if (facets != null) {
      queryParams.addAll(_queryParams('csv', 'facets', facets));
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

  /// Search: hits with highlights, filters, sort and facets.
  ///
  /// Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] q:
  ///   The text; empty finds everything the filters allow.
  ///
  /// * [`List<String>`] classes:
  ///   Class identifiers.
  ///
  /// * [`List<int>`] subtree:
  ///   Node ids: only below these.
  ///
  /// * [`List<int>`] sections:
  ///   Section ids.
  ///
  /// * [String] publishedAfter:
  ///   ISO 8601 date or time.
  ///
  /// * [String] publishedBefore:
  ///   ISO 8601 date or time.
  ///
  /// * [String] language:
  ///
  /// * [String] sort:
  ///
  /// * [`List<String>`] facets:
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<SearchResults?> searchQuery({
    String? q,
    List<String>? classes,
    List<int>? subtree,
    List<int>? sections,
    String? publishedAfter,
    String? publishedBefore,
    String? language,
    String? sort,
    List<String>? facets,
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    final response = await searchQueryWithHttpInfo(
      q: q,
      classes: classes,
      subtree: subtree,
      sections: sections,
      publishedAfter: publishedAfter,
      publishedBefore: publishedBefore,
      language: language,
      sort: sort,
      facets: facets,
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
        'SearchResults',
      ) as SearchResults;
    }
    return null;
  }

  /// Whether a saved search of the requester has an alert, and when it last ran and told.
  ///
  /// Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> searchSavedAlertGetWithHttpInfo(
    int id, {
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/search/saved/{id}/alert'.replaceAll('{id}', id.toString());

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

  /// Whether a saved search of the requester has an alert, and when it last ran and told.
  ///
  /// Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<SearchSavedAlert?> searchSavedAlertGet(
    int id, {
    String? ifNoneMatch,
  }) async {
    final response = await searchSavedAlertGetWithHttpInfo(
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
        'SearchSavedAlert',
      ) as SearchSavedAlert;
    }
    return null;
  }

  /// Switches the alert of a saved search on or off: a user notification when new hits are published (cronjob searchalerts.php, at most AlertNotificationsPerDay a day).
  ///
  /// Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  ///
  /// * [SearchSavedAlertSetRequest] searchSavedAlertSetRequest (required):
  Future<Response> searchSavedAlertSetWithHttpInfo(
    int id,
    SearchSavedAlertSetRequest searchSavedAlertSetRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/search/saved/{id}/alert'.replaceAll('{id}', id.toString());

    // ignore: prefer_final_locals
    Object? postBody = searchSavedAlertSetRequest;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];

    return apiClient.invokeAPI(
      path,
      'PUT',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Switches the alert of a saved search on or off: a user notification when new hits are published (cronjob searchalerts.php, at most AlertNotificationsPerDay a day).
  ///
  /// Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  ///
  /// * [SearchSavedAlertSetRequest] searchSavedAlertSetRequest (required):
  Future<SearchSavedAlert?> searchSavedAlertSet(
    int id,
    SearchSavedAlertSetRequest searchSavedAlertSetRequest,
  ) async {
    final response = await searchSavedAlertSetWithHttpInfo(
      id,
      searchSavedAlertSetRequest,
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
        'SearchSavedAlert',
      ) as SearchSavedAlert;
    }
    return null;
  }

  /// Saves a search (text, section, subtree) under a name; the same search again keeps one entry and takes the new name.
  ///
  /// Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [SearchSavedCreateRequest] searchSavedCreateRequest (required):
  Future<Response> searchSavedCreateWithHttpInfo(
    SearchSavedCreateRequest searchSavedCreateRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/search/saved';

    // ignore: prefer_final_locals
    Object? postBody = searchSavedCreateRequest;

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

  /// Saves a search (text, section, subtree) under a name; the same search again keeps one entry and takes the new name.
  ///
  /// Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [SearchSavedCreateRequest] searchSavedCreateRequest (required):
  Future<SearchSaved?> searchSavedCreate(
    SearchSavedCreateRequest searchSavedCreateRequest,
  ) async {
    final response = await searchSavedCreateWithHttpInfo(
      searchSavedCreateRequest,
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
        'SearchSaved',
      ) as SearchSaved;
    }
    return null;
  }

  /// Removes a saved search of the requester.
  ///
  /// Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  Future<Response> searchSavedDeleteWithHttpInfo(
    int id,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/search/saved/{id}'.replaceAll('{id}', id.toString());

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

  /// Removes a saved search of the requester.
  ///
  /// Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  Future<SearchSavedRemoved?> searchSavedDelete(
    int id,
  ) async {
    final response = await searchSavedDeleteWithHttpInfo(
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
        'SearchSavedRemoved',
      ) as SearchSavedRemoved;
    }
    return null;
  }

  /// The requester's saved searches.
  ///
  /// Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> searchSavedListWithHttpInfo({
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/search/saved';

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

  /// The requester's saved searches.
  ///
  /// Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<SearchSavedList?> searchSavedList({
    String? ifNoneMatch,
  }) async {
    final response = await searchSavedListWithHttpInfo(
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
        'SearchSavedList',
      ) as SearchSavedList;
    }
    return null;
  }

  /// Runs a saved search: the hits as search.query answers them.
  ///
  /// Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> searchSavedRunWithHttpInfo(
    int id, {
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/search/saved/{id}/run'.replaceAll('{id}', id.toString());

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

  /// Runs a saved search: the hits as search.query answers them.
  ///
  /// Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<SearchResults?> searchSavedRun(
    int id, {
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    final response = await searchSavedRunWithHttpInfo(
      id,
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
        'SearchResults',
      ) as SearchResults;
    }
    return null;
  }

  /// Similar content: the telling words of a location the requester may read, searched again; hits by read rights, never the location itself.
  ///
  /// Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  ///
  /// * [`List<String>`] classes:
  ///   Class identifiers; default: every class the contract shows the requester.
  ///
  /// * [bool] sameClass:
  ///   true: only content of the location's class.
  ///
  /// * [int] limit:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> searchSimilarWithHttpInfo(
    int nodeId, {
    List<String>? classes,
    bool? sameClass,
    int? limit,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/search/similar';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    queryParams.addAll(_queryParams('', 'nodeId', nodeId));
    if (classes != null) {
      queryParams.addAll(_queryParams('csv', 'classes', classes));
    }
    if (sameClass != null) {
      queryParams.addAll(_queryParams('', 'sameClass', sameClass));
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

  /// Similar content: the telling words of a location the requester may read, searched again; hits by read rights, never the location itself.
  ///
  /// Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  ///
  /// * [`List<String>`] classes:
  ///   Class identifiers; default: every class the contract shows the requester.
  ///
  /// * [bool] sameClass:
  ///   true: only content of the location's class.
  ///
  /// * [int] limit:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<SearchSimilar?> searchSimilar(
    int nodeId, {
    List<String>? classes,
    bool? sameClass,
    int? limit,
    String? ifNoneMatch,
  }) async {
    final response = await searchSimilarWithHttpInfo(
      nodeId,
      classes: classes,
      sameClass: sameClass,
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
        'SearchSimilar',
      ) as SearchSimilar;
    }
    return null;
  }

  /// Spelling: the text as the engine's spell checker corrects it (ezfind); the kernel's engine has none and answers supported false.
  ///
  /// Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] q (required):
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> searchSpellWithHttpInfo(
    String q, {
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/search/spell';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    queryParams.addAll(_queryParams('', 'q', q));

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

  /// Spelling: the text as the engine's spell checker corrects it (ezfind); the kernel's engine has none and answers supported false.
  ///
  /// Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] q (required):
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<SearchSpelling?> searchSpell(
    String q, {
    String? ifNoneMatch,
  }) async {
    final response = await searchSpellWithHttpInfo(
      q,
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
        'SearchSpelling',
      ) as SearchSpelling;
    }
    return null;
  }

  /// Type-ahead: titles of content and phrases others searched for that start like the text.
  ///
  /// Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] q (required):
  ///
  /// * [int] limit:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> searchSuggestWithHttpInfo(
    String q, {
    int? limit,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/search/suggest';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    queryParams.addAll(_queryParams('', 'q', q));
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

  /// Type-ahead: titles of content and phrases others searched for that start like the text.
  ///
  /// Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] q (required):
  ///
  /// * [int] limit:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<SearchSuggestions?> searchSuggest(
    String q, {
    int? limit,
    String? ifNoneMatch,
  }) async {
    final response = await searchSuggestWithHttpInfo(
      q,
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
        'SearchSuggestions',
      ) as SearchSuggestions;
    }
    return null;
  }

  /// The phrases searched for most, with how many hits they got on average.
  ///
  /// Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [bool] zeroHits:
  ///   true: only phrases that found nothing (content to write).
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> searchTopWithHttpInfo({
    int? limit,
    int? offset,
    bool? zeroHits,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/search/top';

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
    if (zeroHits != null) {
      queryParams.addAll(_queryParams('', 'zeroHits', zeroHits));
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

  /// The phrases searched for most, with how many hits they got on average.
  ///
  /// Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [bool] zeroHits:
  ///   true: only phrases that found nothing (content to write).
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<SearchTopPhrases?> searchTop({
    int? limit,
    int? offset,
    bool? zeroHits,
    String? ifNoneMatch,
  }) async {
    final response = await searchTopWithHttpInfo(
      limit: limit,
      offset: offset,
      zeroHits: zeroHits,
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
        'SearchTopPhrases',
      ) as SearchTopPhrases;
    }
    return null;
  }
}
