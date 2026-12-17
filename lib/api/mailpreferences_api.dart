//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class MailpreferencesApi {
  MailpreferencesApi([ApiClient? apiClient])
      : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// The person's mail categories with their state and frequency.
  ///
  /// Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] token:
  ///   The token of a link from a mail, for a person who is not signed in.
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<Response> mailpreferencesGetWithHttpInfo({
    String? token,
    String? ifNoneMatch,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/mailpreferences/preferences';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (token != null) {
      queryParams.addAll(_queryParams('', 'token', token));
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

  /// The person's mail categories with their state and frequency.
  ///
  /// Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [String] token:
  ///   The token of a link from a mail, for a person who is not signed in.
  ///
  /// * [String] ifNoneMatch:
  ///   The ETag of an answer the client has: 304 when it is still current.
  Future<MailpreferencesPreferences?> mailpreferencesGet({
    String? token,
    String? ifNoneMatch,
  }) async {
    final response = await mailpreferencesGetWithHttpInfo(
      token: token,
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
        'MailpreferencesPreferences',
      ) as MailpreferencesPreferences;
    }
    return null;
  }

  /// Sends a link to the preferences to an address; the answer is the same for every address.
  ///
  /// Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [MailpreferencesRequestLinkRequest] mailpreferencesRequestLinkRequest (required):
  Future<Response> mailpreferencesRequestLinkWithHttpInfo(
    MailpreferencesRequestLinkRequest mailpreferencesRequestLinkRequest,
  ) async {
    // ignore: prefer_const_declarations
    final path = r'/mailpreferences/link';

    // ignore: prefer_final_locals
    Object? postBody = mailpreferencesRequestLinkRequest;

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

  /// Sends a link to the preferences to an address; the answer is the same for every address.
  ///
  /// Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [MailpreferencesRequestLinkRequest] mailpreferencesRequestLinkRequest (required):
  Future<MailpreferencesLink?> mailpreferencesRequestLink(
    MailpreferencesRequestLinkRequest mailpreferencesRequestLinkRequest,
  ) async {
    final response = await mailpreferencesRequestLinkWithHttpInfo(
      mailpreferencesRequestLinkRequest,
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
        'MailpreferencesLink',
      ) as MailpreferencesLink;
    }
    return null;
  }

  /// Switches categories on or off (double opt-in: pending until confirmed), sets frequencies, or switches all optional mail.
  ///
  /// Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [MailpreferencesSetRequest] mailpreferencesSetRequest:
  Future<Response> mailpreferencesSetWithHttpInfo({
    MailpreferencesSetRequest? mailpreferencesSetRequest,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/mailpreferences/preferences';

    // ignore: prefer_final_locals
    Object? postBody = mailpreferencesSetRequest;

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

  /// Switches categories on or off (double opt-in: pending until confirmed), sets frequencies, or switches all optional mail.
  ///
  /// Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [MailpreferencesSetRequest] mailpreferencesSetRequest:
  Future<MailpreferencesPreferences?> mailpreferencesSet({
    MailpreferencesSetRequest? mailpreferencesSetRequest,
  }) async {
    final response = await mailpreferencesSetWithHttpInfo(
      mailpreferencesSetRequest: mailpreferencesSetRequest,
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
        'MailpreferencesPreferences',
      ) as MailpreferencesPreferences;
    }
    return null;
  }

  /// No optional mail any more: the master switch off and the address on the suppression list.
  ///
  /// Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [MailpreferencesUnsubscribeAllRequest] mailpreferencesUnsubscribeAllRequest:
  Future<Response> mailpreferencesUnsubscribeAllWithHttpInfo({
    MailpreferencesUnsubscribeAllRequest? mailpreferencesUnsubscribeAllRequest,
  }) async {
    // ignore: prefer_const_declarations
    final path = r'/mailpreferences/unsubscribe';

    // ignore: prefer_final_locals
    Object? postBody = mailpreferencesUnsubscribeAllRequest;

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

  /// No optional mail any more: the master switch off and the address on the suppression list.
  ///
  /// Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
  ///
  /// Parameters:
  ///
  /// * [MailpreferencesUnsubscribeAllRequest] mailpreferencesUnsubscribeAllRequest:
  Future<MailpreferencesPreferences?> mailpreferencesUnsubscribeAll({
    MailpreferencesUnsubscribeAllRequest? mailpreferencesUnsubscribeAllRequest,
  }) async {
    final response = await mailpreferencesUnsubscribeAllWithHttpInfo(
      mailpreferencesUnsubscribeAllRequest:
          mailpreferencesUnsubscribeAllRequest,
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
        'MailpreferencesPreferences',
      ) as MailpreferencesPreferences;
    }
    return null;
  }
}
