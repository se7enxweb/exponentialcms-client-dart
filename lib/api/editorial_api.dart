//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialApi {
  EditorialApi([ApiClient? apiClient])
      : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Approves a waiting approval as one of its approvers; the approval workflow then publishes the version (workflow cronjob).
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] itemId (required):
  ///
  /// * [EditorialApprovalApproveRequest] editorialApprovalApproveRequest:
  Future<Response> editorialApprovalApproveWithHttpInfo(
    int itemId, {
    EditorialApprovalApproveRequest? editorialApprovalApproveRequest,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/approvals/{itemId}/approve'
        .replaceAll('{itemId}', itemId.toString());

    // ignore: prefer_final_locals
    Object? postBody = editorialApprovalApproveRequest;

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

  /// Approves a waiting approval as one of its approvers; the approval workflow then publishes the version (workflow cronjob).
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] itemId (required):
  ///
  /// * [EditorialApprovalApproveRequest] editorialApprovalApproveRequest:
  Future<EditorialInboxItem?> editorialApprovalApprove(
    int itemId, {
    EditorialApprovalApproveRequest? editorialApprovalApproveRequest,
  }) async {
    final response = await editorialApprovalApproveWithHttpInfo(
      itemId,
      editorialApprovalApproveRequest: editorialApprovalApproveRequest,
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
        'EditorialInboxItem',
      ) as EditorialInboxItem;
    }
    return null;
  }

  /// Adds a comment to a collaboration item the requester takes part in, while it is open or waiting (as the approval page).
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] itemId (required):
  ///
  /// * [EditorialApprovalCommentRequest] editorialApprovalCommentRequest (required):
  Future<Response> editorialApprovalCommentWithHttpInfo(
    int itemId,
    EditorialApprovalCommentRequest editorialApprovalCommentRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/approvals/{itemId}/comments'
        .replaceAll('{itemId}', itemId.toString());

    // ignore: prefer_final_locals
    Object? postBody = editorialApprovalCommentRequest;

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

  /// Adds a comment to a collaboration item the requester takes part in, while it is open or waiting (as the approval page).
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] itemId (required):
  ///
  /// * [EditorialApprovalCommentRequest] editorialApprovalCommentRequest (required):
  Future<EditorialInboxItem?> editorialApprovalComment(
    int itemId,
    EditorialApprovalCommentRequest editorialApprovalCommentRequest,
  ) async {
    final response = await editorialApprovalCommentWithHttpInfo(
      itemId,
      editorialApprovalCommentRequest,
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
        'EditorialInboxItem',
      ) as EditorialInboxItem;
    }
    return null;
  }

  /// Rejects a waiting approval as one of its approvers.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] itemId (required):
  ///
  /// * [EditorialApprovalRejectRequest] editorialApprovalRejectRequest:
  Future<Response> editorialApprovalRejectWithHttpInfo(
    int itemId, {
    EditorialApprovalRejectRequest? editorialApprovalRejectRequest,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/approvals/{itemId}/reject'
        .replaceAll('{itemId}', itemId.toString());

    // ignore: prefer_final_locals
    Object? postBody = editorialApprovalRejectRequest;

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

  /// Rejects a waiting approval as one of its approvers.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] itemId (required):
  ///
  /// * [EditorialApprovalRejectRequest] editorialApprovalRejectRequest:
  Future<EditorialInboxItem?> editorialApprovalReject(
    int itemId, {
    EditorialApprovalRejectRequest? editorialApprovalRejectRequest,
  }) async {
    final response = await editorialApprovalRejectWithHttpInfo(
      itemId,
      editorialApprovalRejectRequest: editorialApprovalRejectRequest,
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
        'EditorialInboxItem',
      ) as EditorialInboxItem;
    }
    return null;
  }

  /// What a client needs to know before it edits: settings, upload limit, languages.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> editorialCapabilitiesWithHttpInfo({
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/capabilities';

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

  /// What a client needs to know before it edits: settings, upload limit, languages.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<EditorialCapabilities?> editorialCapabilities({
    String? ifNoneMatch,
  }) async {
    final response = await editorialCapabilitiesWithHttpInfo(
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
        'EditorialCapabilities',
      ) as EditorialCapabilities;
    }
    return null;
  }

  /// Creates content below a location (GraphQL createContent), a draft unless publish is true.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [EditorialContentCreateRequest] editorialContentCreateRequest (required):
  Future<Response> editorialContentCreateWithHttpInfo(
    EditorialContentCreateRequest editorialContentCreateRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/content';

    // ignore: prefer_final_locals
    Object? postBody = editorialContentCreateRequest;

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

  /// Creates content below a location (GraphQL createContent), a draft unless publish is true.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [EditorialContentCreateRequest] editorialContentCreateRequest (required):
  Future<EditorialContentResult?> editorialContentCreate(
    EditorialContentCreateRequest editorialContentCreateRequest,
  ) async {
    final response = await editorialContentCreateWithHttpInfo(
      editorialContentCreateRequest,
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
        'EditorialContentResult',
      ) as EditorialContentResult;
    }
    return null;
  }

  /// The field-wise difference of two versions of an object.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [int] from (required):
  ///
  /// * [int] to:
  ///   Default: the current version.
  ///
  /// * [String] language:
  ///   Default: the object's main language.
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> editorialDiffWithHttpInfo(
    int objectId,
    int from, {
    int? to,
    String? language,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/objects/{objectId}/diff'
        .replaceAll('{objectId}', objectId.toString());

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    queryParams.addAll(_queryParams('', 'from', from));
    if (to != null) {
      queryParams.addAll(_queryParams('', 'to', to));
    }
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

  /// The field-wise difference of two versions of an object.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [int] from (required):
  ///
  /// * [int] to:
  ///   Default: the current version.
  ///
  /// * [String] language:
  ///   Default: the object's main language.
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<EditorialDiff?> editorialDiff(
    int objectId,
    int from, {
    int? to,
    String? language,
    String? ifNoneMatch,
  }) async {
    final response = await editorialDiffWithHttpInfo(
      objectId,
      from,
      to: to,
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
        'EditorialDiff',
      ) as EditorialDiff;
    }
    return null;
  }

  /// Creates a draft of an object, from the current or a given version, in a language.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [String] ifMatch:
  ///   The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked.
  ///
  /// * [EditorialDraftsCreateRequest] editorialDraftsCreateRequest:
  Future<Response> editorialDraftsCreateWithHttpInfo(
    int objectId, {
    String? ifMatch,
    EditorialDraftsCreateRequest? editorialDraftsCreateRequest,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/objects/{objectId}/drafts'
        .replaceAll('{objectId}', objectId.toString());

    // ignore: prefer_final_locals
    Object? postBody = editorialDraftsCreateRequest;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (ifMatch != null) {
      headerParams[r'If-Match'] = parameterToString(ifMatch);
    }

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

  /// Creates a draft of an object, from the current or a given version, in a language.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [String] ifMatch:
  ///   The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked.
  ///
  /// * [EditorialDraftsCreateRequest] editorialDraftsCreateRequest:
  Future<EditorialVersion?> editorialDraftsCreate(
    int objectId, {
    String? ifMatch,
    EditorialDraftsCreateRequest? editorialDraftsCreateRequest,
  }) async {
    final response = await editorialDraftsCreateWithHttpInfo(
      objectId,
      ifMatch: ifMatch,
      editorialDraftsCreateRequest: editorialDraftsCreateRequest,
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
        'EditorialVersion',
      ) as EditorialVersion;
    }
    return null;
  }

  /// Discards a draft the requester may remove.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [int] version (required):
  Future<Response> editorialDraftsDiscardWithHttpInfo(
    int objectId,
    int version,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/objects/{objectId}/versions/{version}/discard'
        .replaceAll('{objectId}', objectId.toString())
        .replaceAll('{version}', version.toString());

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];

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

  /// Discards a draft the requester may remove.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [int] version (required):
  Future<EditorialVersion?> editorialDraftsDiscard(
    int objectId,
    int version,
  ) async {
    final response = await editorialDraftsDiscardWithHttpInfo(
      objectId,
      version,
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
        'EditorialVersion',
      ) as EditorialVersion;
    }
    return null;
  }

  /// What the edit form of a draft of the requester shows (content/edit/edit.tpl): the object, its class, the language, the fields with their datatype and stored value, and the session's form token. The form posts to content/edit.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [int] version (required):
  ///
  /// * [String] language:
  ///   Default: the draft's initial language.
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> editorialDraftsFormWithHttpInfo(
    int objectId,
    int version, {
    String? language,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/objects/{objectId}/versions/{version}/form'
        .replaceAll('{objectId}', objectId.toString())
        .replaceAll('{version}', version.toString());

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

  /// What the edit form of a draft of the requester shows (content/edit/edit.tpl): the object, its class, the language, the fields with their datatype and stored value, and the session's form token. The form posts to content/edit.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [int] version (required):
  ///
  /// * [String] language:
  ///   Default: the draft's initial language.
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<EditorialForm?> editorialDraftsForm(
    int objectId,
    int version, {
    String? language,
    String? ifNoneMatch,
  }) async {
    final response = await editorialDraftsFormWithHttpInfo(
      objectId,
      version,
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
        'EditorialForm',
      ) as EditorialForm;
    }
    return null;
  }

  /// Publishes a draft of the requester through content/publish (its workflows, an approval or a wait-until-date event, apply).
  ///
  /// Optimistic concurrency: with expectedVersion, 409 conflict when another version than that one is published now; with If-Match (the ETag of the draft), 412 conflict when the draft changed since it was read. Nothing is published then. Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [int] version (required):
  ///
  /// * [String] ifMatch:
  ///   The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked.
  ///
  /// * [EditorialDraftsPublishRequest] editorialDraftsPublishRequest:
  Future<Response> editorialDraftsPublishWithHttpInfo(
    int objectId,
    int version, {
    String? ifMatch,
    EditorialDraftsPublishRequest? editorialDraftsPublishRequest,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/objects/{objectId}/versions/{version}/publish'
        .replaceAll('{objectId}', objectId.toString())
        .replaceAll('{version}', version.toString());

    // ignore: prefer_final_locals
    Object? postBody = editorialDraftsPublishRequest;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (ifMatch != null) {
      headerParams[r'If-Match'] = parameterToString(ifMatch);
    }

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

  /// Publishes a draft of the requester through content/publish (its workflows, an approval or a wait-until-date event, apply).
  ///
  /// Optimistic concurrency: with expectedVersion, 409 conflict when another version than that one is published now; with If-Match (the ETag of the draft), 412 conflict when the draft changed since it was read. Nothing is published then. Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [int] version (required):
  ///
  /// * [String] ifMatch:
  ///   The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked.
  ///
  /// * [EditorialDraftsPublishRequest] editorialDraftsPublishRequest:
  Future<EditorialScheduleResult?> editorialDraftsPublish(
    int objectId,
    int version, {
    String? ifMatch,
    EditorialDraftsPublishRequest? editorialDraftsPublishRequest,
  }) async {
    final response = await editorialDraftsPublishWithHttpInfo(
      objectId,
      version,
      ifMatch: ifMatch,
      editorialDraftsPublishRequest: editorialDraftsPublishRequest,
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
        'EditorialScheduleResult',
      ) as EditorialScheduleResult;
    }
    return null;
  }

  /// Writes field values into a draft of the requester, the same version (no new one); the fields not given keep their value (GraphQL updateDraft).
  ///
  /// The fields take the encoding of editorial.content.create (EditorialField). The rules are content/edit: the author of the draft who may edit the object in the language. With If-Match (the ETag of editorial.version, editorial.drafts.create or an earlier update): 412 conflict when the draft changed since; nothing is written. The answer carries the new ETag. Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [int] version (required):
  ///
  /// * [EditorialDraftsUpdateRequest] editorialDraftsUpdateRequest (required):
  ///
  /// * [String] ifMatch:
  ///   The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked.
  Future<Response> editorialDraftsUpdateWithHttpInfo(
    int objectId,
    int version,
    EditorialDraftsUpdateRequest editorialDraftsUpdateRequest, {
    String? ifMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/objects/{objectId}/versions/{version}'
        .replaceAll('{objectId}', objectId.toString())
        .replaceAll('{version}', version.toString());

    // ignore: prefer_final_locals
    Object? postBody = editorialDraftsUpdateRequest;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (ifMatch != null) {
      headerParams[r'If-Match'] = parameterToString(ifMatch);
    }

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

  /// Writes field values into a draft of the requester, the same version (no new one); the fields not given keep their value (GraphQL updateDraft).
  ///
  /// The fields take the encoding of editorial.content.create (EditorialField). The rules are content/edit: the author of the draft who may edit the object in the language. With If-Match (the ETag of editorial.version, editorial.drafts.create or an earlier update): 412 conflict when the draft changed since; nothing is written. The answer carries the new ETag. Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [int] version (required):
  ///
  /// * [EditorialDraftsUpdateRequest] editorialDraftsUpdateRequest (required):
  ///
  /// * [String] ifMatch:
  ///   The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked.
  Future<EditorialVersion?> editorialDraftsUpdate(
    int objectId,
    int version,
    EditorialDraftsUpdateRequest editorialDraftsUpdateRequest, {
    String? ifMatch,
  }) async {
    final response = await editorialDraftsUpdateWithHttpInfo(
      objectId,
      version,
      editorialDraftsUpdateRequest,
      ifMatch: ifMatch,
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
        'EditorialVersion',
      ) as EditorialVersion;
    }
    return null;
  }

  /// Who is editing an object: its drafts changed in the last hour, by version, language and author id.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> editorialEditingWithHttpInfo(
    int objectId, {
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/objects/{objectId}/editing'
        .replaceAll('{objectId}', objectId.toString());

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

  /// Who is editing an object: its drafts changed in the last hour, by version, language and author id.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<EditorialEditing?> editorialEditing(
    int objectId, {
    String? ifNoneMatch,
  }) async {
    final response = await editorialEditingWithHttpInfo(
      objectId,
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
        'EditorialEditing',
      ) as EditorialEditing;
    }
    return null;
  }

  /// The collaboration inbox of the requester: approvals and other items, newest first.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] status:
  ///
  /// * [String] role:
  ///
  /// * [String] type:
  ///   A collaboration type (ezapprove ...).
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> editorialInboxWithHttpInfo({
    String? status,
    String? role,
    String? type,
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/inbox';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (status != null) {
      queryParams.addAll(_queryParams('', 'status', status));
    }
    if (role != null) {
      queryParams.addAll(_queryParams('', 'role', role));
    }
    if (type != null) {
      queryParams.addAll(_queryParams('', 'type', type));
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

  /// The collaboration inbox of the requester: approvals and other items, newest first.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] status:
  ///
  /// * [String] role:
  ///
  /// * [String] type:
  ///   A collaboration type (ezapprove ...).
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<EditorialInbox?> editorialInbox({
    String? status,
    String? role,
    String? type,
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    final response = await editorialInboxWithHttpInfo(
      status: status,
      role: role,
      type: type,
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
        'EditorialInbox',
      ) as EditorialInbox;
    }
    return null;
  }

  /// Places content at one more location (GraphQL addLocation).
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [EditorialLocationAddRequest] editorialLocationAddRequest (required):
  Future<Response> editorialLocationAddWithHttpInfo(
    int objectId,
    EditorialLocationAddRequest editorialLocationAddRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/objects/{objectId}/locations'
        .replaceAll('{objectId}', objectId.toString());

    // ignore: prefer_final_locals
    Object? postBody = editorialLocationAddRequest;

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

  /// Places content at one more location (GraphQL addLocation).
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [EditorialLocationAddRequest] editorialLocationAddRequest (required):
  Future<EditorialContentResult?> editorialLocationAdd(
    int objectId,
    EditorialLocationAddRequest editorialLocationAddRequest,
  ) async {
    final response = await editorialLocationAddWithHttpInfo(
      objectId,
      editorialLocationAddRequest,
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
        'EditorialContentResult',
      ) as EditorialContentResult;
    }
    return null;
  }

  /// Hides a location and what is below it (GraphQL hideContent).
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  Future<Response> editorialLocationHideWithHttpInfo(
    int nodeId,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/locations/{nodeId}/hide'
        .replaceAll('{nodeId}', nodeId.toString());

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];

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

  /// Hides a location and what is below it (GraphQL hideContent).
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  Future<EditorialContentResult?> editorialLocationHide(
    int nodeId,
  ) async {
    final response = await editorialLocationHideWithHttpInfo(
      nodeId,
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
        'EditorialContentResult',
      ) as EditorialContentResult;
    }
    return null;
  }

  /// Moves a location below another (GraphQL moveContent).
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  ///
  /// * [EditorialLocationMoveRequest] editorialLocationMoveRequest (required):
  Future<Response> editorialLocationMoveWithHttpInfo(
    int nodeId,
    EditorialLocationMoveRequest editorialLocationMoveRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/locations/{nodeId}/move'
        .replaceAll('{nodeId}', nodeId.toString());

    // ignore: prefer_final_locals
    Object? postBody = editorialLocationMoveRequest;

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

  /// Moves a location below another (GraphQL moveContent).
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  ///
  /// * [EditorialLocationMoveRequest] editorialLocationMoveRequest (required):
  Future<EditorialContentResult?> editorialLocationMove(
    int nodeId,
    EditorialLocationMoveRequest editorialLocationMoveRequest,
  ) async {
    final response = await editorialLocationMoveWithHttpInfo(
      nodeId,
      editorialLocationMoveRequest,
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
        'EditorialContentResult',
      ) as EditorialContentResult;
    }
    return null;
  }

  /// Removes a location, to the trash by default (GraphQL deleteContent).
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  ///
  /// * [EditorialLocationRemoveRequest] editorialLocationRemoveRequest:
  Future<Response> editorialLocationRemoveWithHttpInfo(
    int nodeId, {
    EditorialLocationRemoveRequest? editorialLocationRemoveRequest,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/locations/{nodeId}'
        .replaceAll('{nodeId}', nodeId.toString());

    // ignore: prefer_final_locals
    Object? postBody = editorialLocationRemoveRequest;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];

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

  /// Removes a location, to the trash by default (GraphQL deleteContent).
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  ///
  /// * [EditorialLocationRemoveRequest] editorialLocationRemoveRequest:
  Future<EditorialContentResult?> editorialLocationRemove(
    int nodeId, {
    EditorialLocationRemoveRequest? editorialLocationRemoveRequest,
  }) async {
    final response = await editorialLocationRemoveWithHttpInfo(
      nodeId,
      editorialLocationRemoveRequest: editorialLocationRemoveRequest,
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
        'EditorialContentResult',
      ) as EditorialContentResult;
    }
    return null;
  }

  /// Reveals a hidden location (GraphQL revealContent).
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  Future<Response> editorialLocationRevealWithHttpInfo(
    int nodeId,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/locations/{nodeId}/reveal'
        .replaceAll('{nodeId}', nodeId.toString());

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];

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

  /// Reveals a hidden location (GraphQL revealContent).
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] nodeId (required):
  Future<EditorialContentResult?> editorialLocationReveal(
    int nodeId,
  ) async {
    final response = await editorialLocationRevealWithHttpInfo(
      nodeId,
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
        'EditorialContentResult',
      ) as EditorialContentResult;
    }
    return null;
  }

  /// Takes the edit lock of an object in a language, or extends one's own; 409 locked while another user holds it.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [EditorialLockAcquireRequest] editorialLockAcquireRequest:
  Future<Response> editorialLockAcquireWithHttpInfo(
    int objectId, {
    EditorialLockAcquireRequest? editorialLockAcquireRequest,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/objects/{objectId}/lock'
        .replaceAll('{objectId}', objectId.toString());

    // ignore: prefer_final_locals
    Object? postBody = editorialLockAcquireRequest;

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

  /// Takes the edit lock of an object in a language, or extends one's own; 409 locked while another user holds it.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [EditorialLockAcquireRequest] editorialLockAcquireRequest:
  Future<EditorialLock?> editorialLockAcquire(
    int objectId, {
    EditorialLockAcquireRequest? editorialLockAcquireRequest,
  }) async {
    final response = await editorialLockAcquireWithHttpInfo(
      objectId,
      editorialLockAcquireRequest: editorialLockAcquireRequest,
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
        'EditorialLock',
      ) as EditorialLock;
    }
    return null;
  }

  /// Breaks the edit lock of another user (content/unlock); the break is audited and its holder told at the next store.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [EditorialLockForceReleaseRequest] editorialLockForceReleaseRequest:
  Future<Response> editorialLockForceReleaseWithHttpInfo(
    int objectId, {
    EditorialLockForceReleaseRequest? editorialLockForceReleaseRequest,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/objects/{objectId}/lock/force-release'
        .replaceAll('{objectId}', objectId.toString());

    // ignore: prefer_final_locals
    Object? postBody = editorialLockForceReleaseRequest;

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

  /// Breaks the edit lock of another user (content/unlock); the break is audited and its holder told at the next store.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [EditorialLockForceReleaseRequest] editorialLockForceReleaseRequest:
  Future<EditorialLock?> editorialLockForceRelease(
    int objectId, {
    EditorialLockForceReleaseRequest? editorialLockForceReleaseRequest,
  }) async {
    final response = await editorialLockForceReleaseWithHttpInfo(
      objectId,
      editorialLockForceReleaseRequest: editorialLockForceReleaseRequest,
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
        'EditorialLock',
      ) as EditorialLock;
    }
    return null;
  }

  /// Who holds an object in a language for editing, since when and until when.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [String] language:
  ///   Default: the object's main language.
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> editorialLockGetWithHttpInfo(
    int objectId, {
    String? language,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/objects/{objectId}/lock'
        .replaceAll('{objectId}', objectId.toString());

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

  /// Who holds an object in a language for editing, since when and until when.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [String] language:
  ///   Default: the object's main language.
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<EditorialLock?> editorialLockGet(
    int objectId, {
    String? language,
    String? ifNoneMatch,
  }) async {
    final response = await editorialLockGetWithHttpInfo(
      objectId,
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
        'EditorialLock',
      ) as EditorialLock;
    }
    return null;
  }

  /// Gives back one's own edit lock of an object in a language.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [EditorialLockForceReleaseRequest] editorialLockForceReleaseRequest:
  Future<Response> editorialLockReleaseWithHttpInfo(
    int objectId, {
    EditorialLockForceReleaseRequest? editorialLockForceReleaseRequest,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/objects/{objectId}/lock/release'
        .replaceAll('{objectId}', objectId.toString());

    // ignore: prefer_final_locals
    Object? postBody = editorialLockForceReleaseRequest;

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

  /// Gives back one's own edit lock of an object in a language.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [EditorialLockForceReleaseRequest] editorialLockForceReleaseRequest:
  Future<EditorialLock?> editorialLockRelease(
    int objectId, {
    EditorialLockForceReleaseRequest? editorialLockForceReleaseRequest,
  }) async {
    final response = await editorialLockReleaseWithHttpInfo(
      objectId,
      editorialLockForceReleaseRequest: editorialLockForceReleaseRequest,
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
        'EditorialLock',
      ) as EditorialLock;
    }
    return null;
  }

  /// The drafts of the requester, newest first (content/draft).
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> editorialMyDraftsWithHttpInfo({
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/my-drafts';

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

  /// The drafts of the requester, newest first (content/draft).
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<EditorialMyDraftPage?> editorialMyDrafts({
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    final response = await editorialMyDraftsWithHttpInfo(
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
        'EditorialMyDraftPage',
      ) as EditorialMyDraftPage;
    }
    return null;
  }

  /// A short-lived token to read a version with preview(token:) (GraphQL createPreviewToken).
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [int] version (required):
  ///
  /// * [EditorialPreviewTokenRequest] editorialPreviewTokenRequest:
  Future<Response> editorialPreviewTokenWithHttpInfo(
    int objectId,
    int version, {
    EditorialPreviewTokenRequest? editorialPreviewTokenRequest,
  }) async {
    // ignore: prefer_const_declarations
    final path =
        r'/editorial/objects/{objectId}/versions/{version}/preview-token'
            .replaceAll('{objectId}', objectId.toString())
            .replaceAll('{version}', version.toString());

    // ignore: prefer_final_locals
    Object? postBody = editorialPreviewTokenRequest;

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

  /// A short-lived token to read a version with preview(token:) (GraphQL createPreviewToken).
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [int] version (required):
  ///
  /// * [EditorialPreviewTokenRequest] editorialPreviewTokenRequest:
  Future<EditorialPreviewToken?> editorialPreviewToken(
    int objectId,
    int version, {
    EditorialPreviewTokenRequest? editorialPreviewTokenRequest,
  }) async {
    final response = await editorialPreviewTokenWithHttpInfo(
      objectId,
      version,
      editorialPreviewTokenRequest: editorialPreviewTokenRequest,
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
        'EditorialPreviewToken',
      ) as EditorialPreviewToken;
    }
    return null;
  }

  /// When an object is to be published and taken down, and whether its class can be scheduled.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> editorialScheduleWithHttpInfo(
    int objectId, {
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/objects/{objectId}/schedule'
        .replaceAll('{objectId}', objectId.toString());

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

  /// When an object is to be published and taken down, and whether its class can be scheduled.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<EditorialSchedule?> editorialSchedule(
    int objectId, {
    String? ifNoneMatch,
  }) async {
    final response = await editorialScheduleWithHttpInfo(
      objectId,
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
        'EditorialSchedule',
      ) as EditorialSchedule;
    }
    return null;
  }

  /// Writes the publish and take-down dates into a draft of the requester, and publishes it to wait for the date when asked.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [int] version (required):
  ///
  /// * [EditorialScheduleSetRequest] editorialScheduleSetRequest:
  Future<Response> editorialScheduleSetWithHttpInfo(
    int objectId,
    int version, {
    EditorialScheduleSetRequest? editorialScheduleSetRequest,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/objects/{objectId}/versions/{version}/schedule'
        .replaceAll('{objectId}', objectId.toString())
        .replaceAll('{version}', version.toString());

    // ignore: prefer_final_locals
    Object? postBody = editorialScheduleSetRequest;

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

  /// Writes the publish and take-down dates into a draft of the requester, and publishes it to wait for the date when asked.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [int] version (required):
  ///
  /// * [EditorialScheduleSetRequest] editorialScheduleSetRequest:
  Future<EditorialScheduleResult?> editorialScheduleSet(
    int objectId,
    int version, {
    EditorialScheduleSetRequest? editorialScheduleSetRequest,
  }) async {
    final response = await editorialScheduleSetWithHttpInfo(
      objectId,
      version,
      editorialScheduleSetRequest: editorialScheduleSetRequest,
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
        'EditorialScheduleResult',
      ) as EditorialScheduleResult;
    }
    return null;
  }

  /// Adds a translation copied from the main language, with these fields (GraphQL translateContent).
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [String] language (required):
  ///
  /// * [EditorialTranslationAddRequest] editorialTranslationAddRequest:
  Future<Response> editorialTranslationAddWithHttpInfo(
    int objectId,
    String language, {
    EditorialTranslationAddRequest? editorialTranslationAddRequest,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/objects/{objectId}/translations/{language}'
        .replaceAll('{objectId}', objectId.toString())
        .replaceAll('{language}', language);

    // ignore: prefer_final_locals
    Object? postBody = editorialTranslationAddRequest;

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

  /// Adds a translation copied from the main language, with these fields (GraphQL translateContent).
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [String] language (required):
  ///
  /// * [EditorialTranslationAddRequest] editorialTranslationAddRequest:
  Future<EditorialContentResult?> editorialTranslationAdd(
    int objectId,
    String language, {
    EditorialTranslationAddRequest? editorialTranslationAddRequest,
  }) async {
    final response = await editorialTranslationAddWithHttpInfo(
      objectId,
      language,
      editorialTranslationAddRequest: editorialTranslationAddRequest,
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
        'EditorialContentResult',
      ) as EditorialContentResult;
    }
    return null;
  }

  /// Removes a translation (content/removetranslation); never the main or the last language.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [String] language (required):
  Future<Response> editorialTranslationRemoveWithHttpInfo(
    int objectId,
    String language,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/objects/{objectId}/translations/{language}'
        .replaceAll('{objectId}', objectId.toString())
        .replaceAll('{language}', language);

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

  /// Removes a translation (content/removetranslation); never the main or the last language.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [String] language (required):
  Future<EditorialContentResult?> editorialTranslationRemove(
    int objectId,
    String language,
  ) async {
    final response = await editorialTranslationRemoveWithHttpInfo(
      objectId,
      language,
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
        'EditorialContentResult',
      ) as EditorialContentResult;
    }
    return null;
  }

  /// One version of an object.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [int] version (required):
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> editorialVersionWithHttpInfo(
    int objectId,
    int version, {
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/objects/{objectId}/versions/{version}'
        .replaceAll('{objectId}', objectId.toString())
        .replaceAll('{version}', version.toString());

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

  /// One version of an object.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [int] version (required):
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<EditorialVersion?> editorialVersion(
    int objectId,
    int version, {
    String? ifNoneMatch,
  }) async {
    final response = await editorialVersionWithHttpInfo(
      objectId,
      version,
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
        'EditorialVersion',
      ) as EditorialVersion;
    }
    return null;
  }

  /// The versions of an object the requester may read, newest first.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [String] status:
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> editorialVersionsWithHttpInfo(
    int objectId, {
    String? status,
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/editorial/objects/{objectId}/versions'
        .replaceAll('{objectId}', objectId.toString());

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (status != null) {
      queryParams.addAll(_queryParams('', 'status', status));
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

  /// The versions of an object the requester may read, newest first.
  ///
  /// Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [String] status:
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<EditorialVersionPage?> editorialVersions(
    int objectId, {
    String? status,
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    final response = await editorialVersionsWithHttpInfo(
      objectId,
      status: status,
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
        'EditorialVersionPage',
      ) as EditorialVersionPage;
    }
    return null;
  }
}
