//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CollaborationApi {
  CollaborationApi([ApiClient? apiClient])
      : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// The requester's collaboration groups, with their item and unread counts.
  ///
  /// Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> collaborationGroupsWithHttpInfo({
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/collaboration/groups';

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

  /// The requester's collaboration groups, with their item and unread counts.
  ///
  /// Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<CollaborationGroups?> collaborationGroups({
    String? ifNoneMatch,
  }) async {
    final response = await collaborationGroupsWithHttpInfo(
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
        'CollaborationGroups',
      ) as CollaborationGroups;
    }
    return null;
  }

  /// Creates a group of the requester, as the collaboration page does.
  ///
  /// Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [CollaborationGroupsCreateRequest] collaborationGroupsCreateRequest (required):
  Future<Response> collaborationGroupsCreateWithHttpInfo(
    CollaborationGroupsCreateRequest collaborationGroupsCreateRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/collaboration/groups';

    // ignore: prefer_final_locals
    Object? postBody = collaborationGroupsCreateRequest;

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

  /// Creates a group of the requester, as the collaboration page does.
  ///
  /// Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [CollaborationGroupsCreateRequest] collaborationGroupsCreateRequest (required):
  Future<CollaborationGroup?> collaborationGroupsCreate(
    CollaborationGroupsCreateRequest collaborationGroupsCreateRequest,
  ) async {
    final response = await collaborationGroupsCreateWithHttpInfo(
      collaborationGroupsCreateRequest,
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
        'CollaborationGroup',
      ) as CollaborationGroup;
    }
    return null;
  }

  /// Deletes a group of the requester and its subgroups; their items go to the main group, never away.
  ///
  /// Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  Future<Response> collaborationGroupsDeleteWithHttpInfo(
    int id,
  ) async {
    // ignore: prefer_const_declarations
    final path =
        r'/collaboration/groups/{id}'.replaceAll('{id}', id.toString());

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

  /// Deletes a group of the requester and its subgroups; their items go to the main group, never away.
  ///
  /// Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  Future<CollaborationGroupDeleted?> collaborationGroupsDelete(
    int id,
  ) async {
    final response = await collaborationGroupsDeleteWithHttpInfo(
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
        'CollaborationGroupDeleted',
      ) as CollaborationGroupDeleted;
    }
    return null;
  }

  /// Renames a group of the requester; never the main group.
  ///
  /// Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  ///
  /// * [CollaborationGroupsRenameRequest] collaborationGroupsRenameRequest (required):
  Future<Response> collaborationGroupsRenameWithHttpInfo(
    int id,
    CollaborationGroupsRenameRequest collaborationGroupsRenameRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path =
        r'/collaboration/groups/{id}'.replaceAll('{id}', id.toString());

    // ignore: prefer_final_locals
    Object? postBody = collaborationGroupsRenameRequest;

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

  /// Renames a group of the requester; never the main group.
  ///
  /// Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  ///
  /// * [CollaborationGroupsRenameRequest] collaborationGroupsRenameRequest (required):
  Future<CollaborationGroup?> collaborationGroupsRename(
    int id,
    CollaborationGroupsRenameRequest collaborationGroupsRenameRequest,
  ) async {
    final response = await collaborationGroupsRenameWithHttpInfo(
      id,
      collaborationGroupsRenameRequest,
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
        'CollaborationGroup',
      ) as CollaborationGroup;
    }
    return null;
  }

  /// One item with its participants and messages (by user id and name only). Reading it does not mark it read.
  ///
  /// Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  ///
  /// * [int] messageLimit:
  ///
  /// * [int] messageOffset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> collaborationItemWithHttpInfo(
    int id, {
    int? messageLimit,
    int? messageOffset,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/collaboration/items/{id}'.replaceAll('{id}', id.toString());

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (messageLimit != null) {
      queryParams.addAll(_queryParams('', 'messageLimit', messageLimit));
    }
    if (messageOffset != null) {
      queryParams.addAll(_queryParams('', 'messageOffset', messageOffset));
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

  /// One item with its participants and messages (by user id and name only). Reading it does not mark it read.
  ///
  /// Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  ///
  /// * [int] messageLimit:
  ///
  /// * [int] messageOffset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<CollaborationItemDetail?> collaborationItem(
    int id, {
    int? messageLimit,
    int? messageOffset,
    String? ifNoneMatch,
  }) async {
    final response = await collaborationItemWithHttpInfo(
      id,
      messageLimit: messageLimit,
      messageOffset: messageOffset,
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
        'CollaborationItemDetail',
      ) as CollaborationItemDetail;
    }
    return null;
  }

  /// The requester's collaboration items by group, state, role, type and read state, newest first.
  ///
  /// Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] groupId:
  ///   0: every group.
  ///
  /// * [String] status:
  ///
  /// * [String] role:
  ///
  /// * [String] type:
  ///   A collaboration type (ezapprove ...).
  ///
  /// * [String] read:
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> collaborationItemsWithHttpInfo({
    int? groupId,
    String? status,
    String? role,
    String? type,
    String? read,
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/collaboration/items';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (groupId != null) {
      queryParams.addAll(_queryParams('', 'groupId', groupId));
    }
    if (status != null) {
      queryParams.addAll(_queryParams('', 'status', status));
    }
    if (role != null) {
      queryParams.addAll(_queryParams('', 'role', role));
    }
    if (type != null) {
      queryParams.addAll(_queryParams('', 'type', type));
    }
    if (read != null) {
      queryParams.addAll(_queryParams('', 'read', read));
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

  /// The requester's collaboration items by group, state, role, type and read state, newest first.
  ///
  /// Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] groupId:
  ///   0: every group.
  ///
  /// * [String] status:
  ///
  /// * [String] role:
  ///
  /// * [String] type:
  ///   A collaboration type (ezapprove ...).
  ///
  /// * [String] read:
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<CollaborationItems?> collaborationItems({
    int? groupId,
    String? status,
    String? role,
    String? type,
    String? read,
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    final response = await collaborationItemsWithHttpInfo(
      groupId: groupId,
      status: status,
      role: role,
      type: type,
      read: read,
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
        'CollaborationItems',
      ) as CollaborationItems;
    }
    return null;
  }

  /// Marks an item and its messages read for the requester, as opening it on the collaboration page does.
  ///
  /// Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  Future<Response> collaborationItemsMarkReadWithHttpInfo(
    int id,
  ) async {
    // ignore: prefer_const_declarations
    final path =
        r'/collaboration/items/{id}/read'.replaceAll('{id}', id.toString());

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

  /// Marks an item and its messages read for the requester, as opening it on the collaboration page does.
  ///
  /// Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  Future<CollaborationItem?> collaborationItemsMarkRead(
    int id,
  ) async {
    final response = await collaborationItemsMarkReadWithHttpInfo(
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
        'CollaborationItem',
      ) as CollaborationItem;
    }
    return null;
  }

  /// Files an item the requester takes part in into one of the requester's groups.
  ///
  /// Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  ///
  /// * [CollaborationItemsMoveRequest] collaborationItemsMoveRequest (required):
  Future<Response> collaborationItemsMoveWithHttpInfo(
    int id,
    CollaborationItemsMoveRequest collaborationItemsMoveRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path =
        r'/collaboration/items/{id}/group'.replaceAll('{id}', id.toString());

    // ignore: prefer_final_locals
    Object? postBody = collaborationItemsMoveRequest;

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

  /// Files an item the requester takes part in into one of the requester's groups.
  ///
  /// Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  ///
  /// * [CollaborationItemsMoveRequest] collaborationItemsMoveRequest (required):
  Future<CollaborationItem?> collaborationItemsMove(
    int id,
    CollaborationItemsMoveRequest collaborationItemsMoveRequest,
  ) async {
    final response = await collaborationItemsMoveWithHttpInfo(
      id,
      collaborationItemsMoveRequest,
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
        'CollaborationItem',
      ) as CollaborationItem;
    }
    return null;
  }

  /// Adds a message to an item, as the comment of the approval page does: only while the item is open or waiting.
  ///
  /// Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  ///
  /// * [CollaborationMessagesAddRequest] collaborationMessagesAddRequest (required):
  Future<Response> collaborationMessagesAddWithHttpInfo(
    int id,
    CollaborationMessagesAddRequest collaborationMessagesAddRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path =
        r'/collaboration/items/{id}/messages'.replaceAll('{id}', id.toString());

    // ignore: prefer_final_locals
    Object? postBody = collaborationMessagesAddRequest;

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

  /// Adds a message to an item, as the comment of the approval page does: only while the item is open or waiting.
  ///
  /// Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] id (required):
  ///
  /// * [CollaborationMessagesAddRequest] collaborationMessagesAddRequest (required):
  Future<CollaborationMessage?> collaborationMessagesAdd(
    int id,
    CollaborationMessagesAddRequest collaborationMessagesAddRequest,
  ) async {
    final response = await collaborationMessagesAddWithHttpInfo(
      id,
      collaborationMessagesAddRequest,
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
        'CollaborationMessage',
      ) as CollaborationMessage;
    }
    return null;
  }
}
