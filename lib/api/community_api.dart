//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CommunityApi {
  CommunityApi([ApiClient? apiClient])
      : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Comments on a node, as the requester (anonymous when the anonymous role may).
  ///
  /// Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [CommunityCommentsAddRequest] communityCommentsAddRequest (required):
  Future<Response> communityCommentsAddWithHttpInfo(
    CommunityCommentsAddRequest communityCommentsAddRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/community/comments';

    // ignore: prefer_final_locals
    Object? postBody = communityCommentsAddRequest;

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

  /// Comments on a node, as the requester (anonymous when the anonymous role may).
  ///
  /// Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [CommunityCommentsAddRequest] communityCommentsAddRequest (required):
  Future<CommunityEntry?> communityCommentsAdd(
    CommunityCommentsAddRequest communityCommentsAddRequest,
  ) async {
    final response = await communityCommentsAddWithHttpInfo(
      communityCommentsAddRequest,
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
        'CommunityEntry',
      ) as CommunityEntry;
    }
    return null;
  }

  /// The comments below a node, oldest or newest first.
  ///
  /// Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  ///
  /// * [String] order:
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> communityCommentsListWithHttpInfo(
    int nodeId, {
    String? order,
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/community/comments';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    queryParams.addAll(_queryParams('', 'nodeId', nodeId));
    if (order != null) {
      queryParams.addAll(_queryParams('', 'order', order));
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

  /// The comments below a node, oldest or newest first.
  ///
  /// Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  ///
  /// * [String] order:
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<CommunityEntries?> communityCommentsList(
    int nodeId, {
    String? order,
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    final response = await communityCommentsListWithHttpInfo(
      nodeId,
      order: order,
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
        'CommunityEntries',
      ) as CommunityEntries;
    }
    return null;
  }

  /// Hides or reveals a comment or a review (moderation).
  ///
  /// Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  ///
  /// * [CommunityCommentsModerateRequest] communityCommentsModerateRequest (required):
  Future<Response> communityCommentsModerateWithHttpInfo(
    int nodeId,
    CommunityCommentsModerateRequest communityCommentsModerateRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/community/comments/{nodeId}/moderate'
        .replaceAll('{nodeId}', nodeId.toString());

    // ignore: prefer_final_locals
    Object? postBody = communityCommentsModerateRequest;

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

  /// Hides or reveals a comment or a review (moderation).
  ///
  /// Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  ///
  /// * [CommunityCommentsModerateRequest] communityCommentsModerateRequest (required):
  Future<CommunityEntry?> communityCommentsModerate(
    int nodeId,
    CommunityCommentsModerateRequest communityCommentsModerateRequest,
  ) async {
    final response = await communityCommentsModerateWithHttpInfo(
      nodeId,
      communityCommentsModerateRequest,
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
        'CommunityEntry',
      ) as CommunityEntry;
    }
    return null;
  }

  /// The votes of a poll per choice; vote with forms.submit.
  ///
  /// Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> communityPollsResultsWithHttpInfo(
    int nodeId, {
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/community/polls/{nodeId}/results'
        .replaceAll('{nodeId}', nodeId.toString());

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

  /// The votes of a poll per choice; vote with forms.submit.
  ///
  /// Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<CommunityPollResults?> communityPollsResults(
    int nodeId, {
    String? ifNoneMatch,
  }) async {
    final response = await communityPollsResultsWithHttpInfo(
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
        'CommunityPollResults',
      ) as CommunityPollResults;
    }
    return null;
  }

  /// Reviews a product: the fields of the review class, rating 1 to 5.
  ///
  /// Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [CommunityReviewsAddRequest] communityReviewsAddRequest (required):
  Future<Response> communityReviewsAddWithHttpInfo(
    CommunityReviewsAddRequest communityReviewsAddRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/community/reviews';

    // ignore: prefer_final_locals
    Object? postBody = communityReviewsAddRequest;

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

  /// Reviews a product: the fields of the review class, rating 1 to 5.
  ///
  /// Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [CommunityReviewsAddRequest] communityReviewsAddRequest (required):
  Future<CommunityEntry?> communityReviewsAdd(
    CommunityReviewsAddRequest communityReviewsAddRequest,
  ) async {
    final response = await communityReviewsAddWithHttpInfo(
      communityReviewsAddRequest,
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
        'CommunityEntry',
      ) as CommunityEntry;
    }
    return null;
  }

  /// The reviews of a product, newest first, with the average and the stars.
  ///
  /// Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  ///
  /// * [int] limit:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> communityReviewsListWithHttpInfo(
    int nodeId, {
    int? limit,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/community/reviews';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    queryParams.addAll(_queryParams('', 'nodeId', nodeId));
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

  /// The reviews of a product, newest first, with the average and the stars.
  ///
  /// Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  ///
  /// * [int] limit:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<CommunityReviews?> communityReviewsList(
    int nodeId, {
    int? limit,
    String? ifNoneMatch,
  }) async {
    final response = await communityReviewsListWithHttpInfo(
      nodeId,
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
        'CommunityReviews',
      ) as CommunityReviews;
    }
    return null;
  }
}
