//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class MediaApi {
  MediaApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// The image aliases of the site: sizes, filters and the formats it negotiates.
  ///
  /// Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> mediaAliasesWithHttpInfo({
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/media/aliases';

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

  /// The image aliases of the site: sizes, filters and the formats it negotiates.
  ///
  /// Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<MediaAliases?> mediaAliases({
    String? ifNoneMatch,
  }) async {
    final response = await mediaAliasesWithHttpInfo(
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
        'MediaAliases',
      ) as MediaAliases;
    }
    return null;
  }

  /// Sets (or removes, with null) the focal point and the crop rectangle of an image field in a draft of the requester.
  ///
  /// Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] contentId (required):
  ///
  /// * [String] attribute (required):
  ///
  /// * [MediaFocalPointSetRequest] mediaFocalPointSetRequest (required):
  Future<Response> mediaFocalPointSetWithHttpInfo(
    int contentId,
    String attribute,
    MediaFocalPointSetRequest mediaFocalPointSetRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/media/images/{contentId}/{attribute}/focal-point'
        .replaceAll('{contentId}', contentId.toString())
        .replaceAll('{attribute}', attribute);

    // ignore: prefer_final_locals
    Object? postBody = mediaFocalPointSetRequest;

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

  /// Sets (or removes, with null) the focal point and the crop rectangle of an image field in a draft of the requester.
  ///
  /// Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] contentId (required):
  ///
  /// * [String] attribute (required):
  ///
  /// * [MediaFocalPointSetRequest] mediaFocalPointSetRequest (required):
  Future<MediaFocalPointResult?> mediaFocalPointSet(
    int contentId,
    String attribute,
    MediaFocalPointSetRequest mediaFocalPointSetRequest,
  ) async {
    final response = await mediaFocalPointSetWithHttpInfo(
      contentId,
      attribute,
      mediaFocalPointSetRequest,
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
        'MediaFocalPointResult',
      ) as MediaFocalPointResult;
    }
    return null;
  }

  /// An image field: its variations, a srcset, the focal point and crop, the alternative text.
  ///
  /// Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] contentId (required):
  ///
  /// * [String] attribute (required):
  ///
  /// * [String] language:
  ///
  /// * [`List<String>`] aliases:
  ///   The aliases to answer (default: every alias of AliasList[]).
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> mediaImageWithHttpInfo(
    int contentId,
    String attribute, {
    String? language,
    List<String>? aliases,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/media/images/{contentId}/{attribute}'
        .replaceAll('{contentId}', contentId.toString())
        .replaceAll('{attribute}', attribute);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (language != null) {
      queryParams.addAll(_queryParams('', 'language', language));
    }
    if (aliases != null) {
      queryParams.addAll(_queryParams('csv', 'aliases', aliases));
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

  /// An image field: its variations, a srcset, the focal point and crop, the alternative text.
  ///
  /// Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] contentId (required):
  ///
  /// * [String] attribute (required):
  ///
  /// * [String] language:
  ///
  /// * [`List<String>`] aliases:
  ///   The aliases to answer (default: every alias of AliasList[]).
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<MediaImage?> mediaImage(
    int contentId,
    String attribute, {
    String? language,
    List<String>? aliases,
    String? ifNoneMatch,
  }) async {
    final response = await mediaImageWithHttpInfo(
      contentId,
      attribute,
      language: language,
      aliases: aliases,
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
        'MediaImage',
      ) as MediaImage;
    }
    return null;
  }

  /// An image or file field: name, type, size, dimensions, PDF pages and EXIF without position.
  ///
  /// Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] contentId (required):
  ///
  /// * [String] attribute (required):
  ///
  /// * [String] language:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> mediaMetadataWithHttpInfo(
    int contentId,
    String attribute, {
    String? language,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/media/files/{contentId}/{attribute}'
        .replaceAll('{contentId}', contentId.toString())
        .replaceAll('{attribute}', attribute);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (language != null) {
      queryParams.addAll(_queryParams('', 'language', language));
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

  /// An image or file field: name, type, size, dimensions, PDF pages and EXIF without position.
  ///
  /// Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] contentId (required):
  ///
  /// * [String] attribute (required):
  ///
  /// * [String] language:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<MediaMetadata?> mediaMetadata(
    int contentId,
    String attribute, {
    String? language,
    String? ifNoneMatch,
  }) async {
    final response = await mediaMetadataWithHttpInfo(
      contentId,
      attribute,
      language: language,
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
        'MediaMetadata',
      ) as MediaMetadata;
    }
    return null;
  }

  /// Writes a received and checked upload into its field of the draft (the draft is not published).
  ///
  /// Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] uploadId (required):
  ///
  /// * [MediaUploadCommitRequest] mediaUploadCommitRequest:
  Future<Response> mediaUploadCommitWithHttpInfo(
    String uploadId, {
    MediaUploadCommitRequest? mediaUploadCommitRequest,
  }) async {
    // ignore: prefer_const_declarations
    final path =
        r'/media/uploads/{uploadId}/commit'.replaceAll('{uploadId}', uploadId);

    // ignore: prefer_final_locals
    Object? postBody = mediaUploadCommitRequest;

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

  /// Writes a received and checked upload into its field of the draft (the draft is not published).
  ///
  /// Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] uploadId (required):
  ///
  /// * [MediaUploadCommitRequest] mediaUploadCommitRequest:
  Future<MediaUpload?> mediaUploadCommit(
    String uploadId, {
    MediaUploadCommitRequest? mediaUploadCommitRequest,
  }) async {
    final response = await mediaUploadCommitWithHttpInfo(
      uploadId,
      mediaUploadCommitRequest: mediaUploadCommitRequest,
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
        'MediaUpload',
      ) as MediaUpload;
    }
    return null;
  }

  /// A short-lived signed address to send one file to, for a file field of a draft of the requester.
  ///
  /// Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [MediaUploadSignRequest] mediaUploadSignRequest (required):
  Future<Response> mediaUploadSignWithHttpInfo(
    MediaUploadSignRequest mediaUploadSignRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/media/uploads';

    // ignore: prefer_final_locals
    Object? postBody = mediaUploadSignRequest;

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

  /// A short-lived signed address to send one file to, for a file field of a draft of the requester.
  ///
  /// Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [MediaUploadSignRequest] mediaUploadSignRequest (required):
  Future<MediaUploadSigned?> mediaUploadSign(
    MediaUploadSignRequest mediaUploadSignRequest,
  ) async {
    final response = await mediaUploadSignWithHttpInfo(
      mediaUploadSignRequest,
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
        'MediaUploadSigned',
      ) as MediaUploadSigned;
    }
    return null;
  }

  /// An upload of the requester: received, refused with the reason, committed.
  ///
  /// Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] uploadId (required):
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> mediaUploadStatusWithHttpInfo(
    String uploadId, {
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path =
        r'/media/uploads/{uploadId}'.replaceAll('{uploadId}', uploadId);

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

  /// An upload of the requester: received, refused with the reason, committed.
  ///
  /// Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] uploadId (required):
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<MediaUpload?> mediaUploadStatus(
    String uploadId, {
    String? ifNoneMatch,
  }) async {
    final response = await mediaUploadStatusWithHttpInfo(
      uploadId,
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
        'MediaUpload',
      ) as MediaUpload;
    }
    return null;
  }
}
