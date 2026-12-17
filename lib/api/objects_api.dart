//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ObjectsApi {
  ObjectsApi([ApiClient? apiClient])
      : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// The objects related to an object, outgoing and reverse, with the kind of relation (common, embed, link, attribute).
  ///
  /// Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [String] direction:
  ///
  /// * [int] limit:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> objectsRelationsWithHttpInfo(
    int objectId, {
    String? direction,
    int? limit,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/objects/relations/{objectId}'
        .replaceAll('{objectId}', objectId.toString());

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (direction != null) {
      queryParams.addAll(_queryParams('', 'direction', direction));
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

  /// The objects related to an object, outgoing and reverse, with the kind of relation (common, embed, link, attribute).
  ///
  /// Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [String] direction:
  ///
  /// * [int] limit:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<ObjectsRelations?> objectsRelations(
    int objectId, {
    String? direction,
    int? limit,
    String? ifNoneMatch,
  }) async {
    final response = await objectsRelationsWithHttpInfo(
      objectId,
      direction: direction,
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
        'ObjectsRelations',
      ) as ObjectsRelations;
    }
    return null;
  }

  /// Relates objects to the requester's own draft (common relations), as Add related objects of the edit form; the object itself and relations it has already are skipped.
  ///
  /// Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [int] version (required):
  ///
  /// * [ObjectsRelationsAddRequest] objectsRelationsAddRequest (required):
  Future<Response> objectsRelationsAddWithHttpInfo(
    int objectId,
    int version,
    ObjectsRelationsAddRequest objectsRelationsAddRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/objects/relations/{objectId}/drafts/{version}/add'
        .replaceAll('{objectId}', objectId.toString())
        .replaceAll('{version}', version.toString());

    // ignore: prefer_final_locals
    Object? postBody = objectsRelationsAddRequest;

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

  /// Relates objects to the requester's own draft (common relations), as Add related objects of the edit form; the object itself and relations it has already are skipped.
  ///
  /// Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [int] version (required):
  ///
  /// * [ObjectsRelationsAddRequest] objectsRelationsAddRequest (required):
  Future<ObjectsDraftRelations?> objectsRelationsAdd(
    int objectId,
    int version,
    ObjectsRelationsAddRequest objectsRelationsAddRequest,
  ) async {
    final response = await objectsRelationsAddWithHttpInfo(
      objectId,
      version,
      objectsRelationsAddRequest,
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
        'ObjectsDraftRelations',
      ) as ObjectsDraftRelations;
    }
    return null;
  }

  /// Takes common relations off the requester's own draft, as Remove of the edit form's related objects; relations from the fields (embed, link, attribute) stay.
  ///
  /// Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [int] version (required):
  ///
  /// * [ObjectsRelationsRemoveRequest] objectsRelationsRemoveRequest (required):
  Future<Response> objectsRelationsRemoveWithHttpInfo(
    int objectId,
    int version,
    ObjectsRelationsRemoveRequest objectsRelationsRemoveRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/objects/relations/{objectId}/drafts/{version}/remove'
        .replaceAll('{objectId}', objectId.toString())
        .replaceAll('{version}', version.toString());

    // ignore: prefer_final_locals
    Object? postBody = objectsRelationsRemoveRequest;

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

  /// Takes common relations off the requester's own draft, as Remove of the edit form's related objects; relations from the fields (embed, link, attribute) stay.
  ///
  /// Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [int] version (required):
  ///
  /// * [ObjectsRelationsRemoveRequest] objectsRelationsRemoveRequest (required):
  Future<ObjectsDraftRelations?> objectsRelationsRemove(
    int objectId,
    int version,
    ObjectsRelationsRemoveRequest objectsRelationsRemoveRequest,
  ) async {
    final response = await objectsRelationsRemoveWithHttpInfo(
      objectId,
      version,
      objectsRelationsRemoveRequest,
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
        'ObjectsDraftRelations',
      ) as ObjectsDraftRelations;
    }
    return null;
  }

  /// The sections of the installation.
  ///
  /// Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> objectsSectionsWithHttpInfo({
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/objects/sections';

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

  /// The sections of the installation.
  ///
  /// Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<ObjectsSections?> objectsSections({
    String? ifNoneMatch,
  }) async {
    final response = await objectsSectionsWithHttpInfo(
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
        'ObjectsSections',
      ) as ObjectsSections;
    }
    return null;
  }

  /// Gives a section to the object of a node and, by scope, the objects below it, as the page section/assign does.
  ///
  /// Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] sectionId (required):
  ///
  /// * [ObjectsSectionsAssignRequest] objectsSectionsAssignRequest (required):
  Future<Response> objectsSectionsAssignWithHttpInfo(
    int sectionId,
    ObjectsSectionsAssignRequest objectsSectionsAssignRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/objects/sections/{sectionId}/assign'
        .replaceAll('{sectionId}', sectionId.toString());

    // ignore: prefer_final_locals
    Object? postBody = objectsSectionsAssignRequest;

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

  /// Gives a section to the object of a node and, by scope, the objects below it, as the page section/assign does.
  ///
  /// Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] sectionId (required):
  ///
  /// * [ObjectsSectionsAssignRequest] objectsSectionsAssignRequest (required):
  Future<ObjectsSectionAssigned?> objectsSectionsAssign(
    int sectionId,
    ObjectsSectionsAssignRequest objectsSectionsAssignRequest,
  ) async {
    final response = await objectsSectionsAssignWithHttpInfo(
      sectionId,
      objectsSectionsAssignRequest,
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
        'ObjectsSectionAssigned',
      ) as ObjectsSectionAssigned;
    }
    return null;
  }

  /// The object's state in each state group.
  ///
  /// Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> objectsStatesWithHttpInfo(
    int objectId, {
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/objects/states/{objectId}'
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

  /// The object's state in each state group.
  ///
  /// Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<ObjectsStates?> objectsStates(
    int objectId, {
    String? ifNoneMatch,
  }) async {
    final response = await objectsStatesWithHttpInfo(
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
        'ObjectsStates',
      ) as ObjectsStates;
    }
    return null;
  }

  /// Sets states of an object as the page state/assign does: group/state identifiers, one per group, each one the requester may assign.
  ///
  /// Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [ObjectsStatesSetRequest] objectsStatesSetRequest (required):
  Future<Response> objectsStatesSetWithHttpInfo(
    int objectId,
    ObjectsStatesSetRequest objectsStatesSetRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/objects/states/{objectId}'
        .replaceAll('{objectId}', objectId.toString());

    // ignore: prefer_final_locals
    Object? postBody = objectsStatesSetRequest;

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

  /// Sets states of an object as the page state/assign does: group/state identifiers, one per group, each one the requester may assign.
  ///
  /// Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [ObjectsStatesSetRequest] objectsStatesSetRequest (required):
  Future<ObjectsStatesSet?> objectsStatesSet(
    int objectId,
    ObjectsStatesSetRequest objectsStatesSetRequest,
  ) async {
    final response = await objectsStatesSetWithHttpInfo(
      objectId,
      objectsStatesSetRequest,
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
        'ObjectsStatesSet',
      ) as ObjectsStatesSet;
    }
    return null;
  }

  /// The trash, newest first, by words in the name.
  ///
  /// Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] q:
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> objectsTrashWithHttpInfo({
    String? q,
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/objects/trash';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (q != null) {
      queryParams.addAll(_queryParams('', 'q', q));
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

  /// The trash, newest first, by words in the name.
  ///
  /// Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] q:
  ///
  /// * [int] limit:
  ///
  /// * [int] offset:
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<ObjectsTrash?> objectsTrash({
    String? q,
    int? limit,
    int? offset,
    String? ifNoneMatch,
  }) async {
    final response = await objectsTrashWithHttpInfo(
      q: q,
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
        'ObjectsTrash',
      ) as ObjectsTrash;
    }
    return null;
  }

  /// Purges objects of the trash for good, as Remove on the trash page does; an id not in the trash is skipped, never touched.
  ///
  /// Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [ObjectsTrashPurgeRequest] objectsTrashPurgeRequest (required):
  Future<Response> objectsTrashPurgeWithHttpInfo(
    ObjectsTrashPurgeRequest objectsTrashPurgeRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/objects/trash/purge';

    // ignore: prefer_final_locals
    Object? postBody = objectsTrashPurgeRequest;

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

  /// Purges objects of the trash for good, as Remove on the trash page does; an id not in the trash is skipped, never touched.
  ///
  /// Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [ObjectsTrashPurgeRequest] objectsTrashPurgeRequest (required):
  Future<ObjectsPurged?> objectsTrashPurge(
    ObjectsTrashPurgeRequest objectsTrashPurgeRequest,
  ) async {
    final response = await objectsTrashPurgeWithHttpInfo(
      objectsTrashPurgeRequest,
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
        'ObjectsPurged',
      ) as ObjectsPurged;
    }
    return null;
  }

  /// Restores an object of the trash below its original parent, or below parentNodeId, as the page content/restore does.
  ///
  /// Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [ObjectsTrashRestoreRequest] objectsTrashRestoreRequest:
  Future<Response> objectsTrashRestoreWithHttpInfo(
    int objectId, {
    ObjectsTrashRestoreRequest? objectsTrashRestoreRequest,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/objects/trash/{objectId}/restore'
        .replaceAll('{objectId}', objectId.toString());

    // ignore: prefer_final_locals
    Object? postBody = objectsTrashRestoreRequest;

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

  /// Restores an object of the trash below its original parent, or below parentNodeId, as the page content/restore does.
  ///
  /// Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [int] objectId (required):
  ///
  /// * [ObjectsTrashRestoreRequest] objectsTrashRestoreRequest:
  Future<ObjectsRestored?> objectsTrashRestore(
    int objectId, {
    ObjectsTrashRestoreRequest? objectsTrashRestoreRequest,
  }) async {
    final response = await objectsTrashRestoreWithHttpInfo(
      objectId,
      objectsTrashRestoreRequest: objectsTrashRestoreRequest,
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
        'ObjectsRestored',
      ) as ObjectsRestored;
    }
    return null;
  }
}
