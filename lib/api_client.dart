//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of 'api.dart';

class ApiClient {
  ApiClient({
    this.basePath = 'http://localhost',
    this.authentication,
  });

  final String basePath;
  final Authentication? authentication;

  var _client = Client();
  final _defaultHeaderMap = <String, String>{};

  /// Returns the current HTTP [Client] instance to use in this class.
  ///
  /// The return value is guaranteed to never be null.
  Client get client => _client;

  /// Requests to use a new HTTP [Client] in this class.
  set client(Client newClient) {
    _client = newClient;
  }

  Map<String, String> get defaultHeaderMap => _defaultHeaderMap;

  void addDefaultHeader(String key, String value) {
    _defaultHeaderMap[key] = value;
  }

  // We don't use a Map<String, String> for queryParams.
  // If collectionFormat is 'multi', a key might appear multiple times.
  Future<Response> invokeAPI(
    String path,
    String method,
    List<QueryParam> queryParams,
    Object? body,
    Map<String, String> headerParams,
    Map<String, String> formParams,
    String? contentType,
  ) async {
    await authentication?.applyToParams(queryParams, headerParams);

    headerParams.addAll(_defaultHeaderMap);
    if (contentType != null) {
      headerParams['Content-Type'] = contentType;
    }

    final urlEncodedQueryParams = queryParams.map((param) => '$param');
    final queryString = urlEncodedQueryParams.isNotEmpty
        ? '?${urlEncodedQueryParams.join('&')}'
        : '';
    final uri = Uri.parse('$basePath$path$queryString');

    try {
      // Special case for uploading a single file which isn't a 'multipart/form-data'.
      if (body is MultipartFile &&
          (contentType == null ||
              !contentType.toLowerCase().startsWith('multipart/form-data'))) {
        final request = StreamedRequest(method, uri);
        request.headers.addAll(headerParams);
        request.contentLength = body.length;
        body.finalize().listen(
              request.sink.add,
              onDone: request.sink.close,
              // ignore: avoid_types_on_closure_parameters
              onError: (Object error, StackTrace trace) => request.sink.close(),
              cancelOnError: true,
            );
        final response = await _client.send(request);
        return Response.fromStream(response);
      }

      if (body is MultipartRequest) {
        final request = MultipartRequest(method, uri);
        request.fields.addAll(body.fields);
        request.files.addAll(body.files);
        request.headers.addAll(body.headers);
        request.headers.addAll(headerParams);
        final response = await _client.send(request);
        return Response.fromStream(response);
      }

      final msgBody = contentType == 'application/x-www-form-urlencoded'
          ? formParams
          : await serializeAsync(body);
      final nullableHeaderParams = headerParams.isEmpty ? null : headerParams;

      switch (method) {
        case 'POST':
          return await _client.post(
            uri,
            headers: nullableHeaderParams,
            body: msgBody,
          );
        case 'PUT':
          return await _client.put(
            uri,
            headers: nullableHeaderParams,
            body: msgBody,
          );
        case 'DELETE':
          return await _client.delete(
            uri,
            headers: nullableHeaderParams,
            body: msgBody,
          );
        case 'PATCH':
          return await _client.patch(
            uri,
            headers: nullableHeaderParams,
            body: msgBody,
          );
        case 'HEAD':
          return await _client.head(
            uri,
            headers: nullableHeaderParams,
          );
        case 'GET':
          return await _client.get(
            uri,
            headers: nullableHeaderParams,
          );
      }
    } on SocketException catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'Socket operation failed: $method $path',
        error,
        trace,
      );
    } on TlsException catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'TLS/SSL communication failed: $method $path',
        error,
        trace,
      );
    } on IOException catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'I/O operation failed: $method $path',
        error,
        trace,
      );
    } on ClientException catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'HTTP connection failed: $method $path',
        error,
        trace,
      );
    } on Exception catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'Exception occurred: $method $path',
        error,
        trace,
      );
    }

    throw ApiException(
      HttpStatus.badRequest,
      'Invalid HTTP operation: $method $path',
    );
  }

  Future<dynamic> deserializeAsync(
    String value,
    String targetType, {
    bool growable = false,
  }) async =>
      // ignore: deprecated_member_use_from_same_package
      deserialize(value, targetType, growable: growable);

  @Deprecated(
      'Scheduled for removal in OpenAPI Generator 6.x. Use deserializeAsync() instead.')
  dynamic deserialize(
    String value,
    String targetType, {
    bool growable = false,
  }) {
    // Remove all spaces. Necessary for regular expressions as well.
    targetType =
        targetType.replaceAll(' ', ''); // ignore: parameter_assignments

    // If the expected target type is String, nothing to do...
    return targetType == 'String'
        ? value
        : fromJson(json.decode(value), targetType, growable: growable);
  }

  // ignore: deprecated_member_use_from_same_package
  Future<String> serializeAsync(Object? value) async => serialize(value);

  @Deprecated(
      'Scheduled for removal in OpenAPI Generator 6.x. Use serializeAsync() instead.')
  String serialize(Object? value) => value == null ? '' : json.encode(value);

  /// Returns a native instance of an OpenAPI class matching the [specified type][targetType].
  static dynamic fromJson(
    dynamic value,
    String targetType, {
    bool growable = false,
  }) {
    try {
      switch (targetType) {
        case 'String':
          return value is String ? value : value.toString();
        case 'int':
          return value is int ? value : int.parse('$value');
        case 'double':
          return value is double ? value : double.parse('$value');
        case 'bool':
          if (value is bool) {
            return value;
          }
          final valueString = '$value'.toLowerCase();
          return valueString == 'true' || valueString == '1';
        case 'DateTime':
          return value is DateTime ? value : DateTime.tryParse(value);
        case 'AccessCapabilities':
          return AccessCapabilities.fromJson(value);
        case 'AccessChecks':
          return AccessChecks.fromJson(value);
        case 'AccessNode':
          return AccessNode.fromJson(value);
        case 'AccessResult':
          return AccessResult.fromJson(value);
        case 'AccountApiKey':
          return AccountApiKey.fromJson(value);
        case 'AccountApiKeys':
          return AccountApiKeys.fromJson(value);
        case 'AccountApiKeysCreateRequest':
          return AccountApiKeysCreateRequest.fromJson(value);
        case 'AccountAvatar':
          return AccountAvatar.fromJson(value);
        case 'AccountAvatarSetRequest':
          return AccountAvatarSetRequest.fromJson(value);
        case 'AccountDeletion':
          return AccountDeletion.fromJson(value);
        case 'AccountEmailChange':
          return AccountEmailChange.fromJson(value);
        case 'AccountEmailChangeRequest':
          return AccountEmailChangeRequest.fromJson(value);
        case 'AccountExport':
          return AccountExport.fromJson(value);
        case 'AccountExportRow':
          return AccountExportRow.fromJson(value);
        case 'AccountGdprDeletionRequestRequest':
          return AccountGdprDeletionRequestRequest.fromJson(value);
        case 'AccountGroup':
          return AccountGroup.fromJson(value);
        case 'AccountMe':
          return AccountMe.fromJson(value);
        case 'AccountNewApiKey':
          return AccountNewApiKey.fromJson(value);
        case 'AccountPasswordChangeRequest':
          return AccountPasswordChangeRequest.fromJson(value);
        case 'AccountPasswordChanged':
          return AccountPasswordChanged.fromJson(value);
        case 'AccountPreference':
          return AccountPreference.fromJson(value);
        case 'AccountPreferences':
          return AccountPreferences.fromJson(value);
        case 'AccountPreferencesSetRequest':
          return AccountPreferencesSetRequest.fromJson(value);
        case 'AccountProfile':
          return AccountProfile.fromJson(value);
        case 'AccountProfileField':
          return AccountProfileField.fromJson(value);
        case 'AccountProfileUpdateRequest':
          return AccountProfileUpdateRequest.fromJson(value);
        case 'AccountProfileUpdateRequestFieldsInner':
          return AccountProfileUpdateRequestFieldsInner.fromJson(value);
        case 'AccountRevokedApiKey':
          return AccountRevokedApiKey.fromJson(value);
        case 'AccountRevokedSessions':
          return AccountRevokedSessions.fromJson(value);
        case 'AccountSession':
          return AccountSession.fromJson(value);
        case 'AccountSessions':
          return AccountSessions.fromJson(value);
        case 'AnalyticsClassCount':
          return AnalyticsClassCount.fromJson(value);
        case 'AnalyticsDay':
          return AnalyticsDay.fromJson(value);
        case 'AnalyticsPopular':
          return AnalyticsPopular.fromJson(value);
        case 'AnalyticsPublishing':
          return AnalyticsPublishing.fromJson(value);
        case 'AnalyticsViewCount':
          return AnalyticsViewCount.fromJson(value);
        case 'AuditChain':
          return AuditChain.fromJson(value);
        case 'AuditChains':
          return AuditChains.fromJson(value);
        case 'AuditEvent':
          return AuditEvent.fromJson(value);
        case 'AuditEvents':
          return AuditEvents.fromJson(value);
        case 'Author':
          return Author.fromJson(value);
        case 'BinaryFile':
          return BinaryFile.fromJson(value);
        case 'BookmarksAddRequest':
          return BookmarksAddRequest.fromJson(value);
        case 'BookmarksBookmark':
          return BookmarksBookmark.fromJson(value);
        case 'BookmarksBookmarks':
          return BookmarksBookmarks.fromJson(value);
        case 'BookmarksFolder':
          return BookmarksFolder.fromJson(value);
        case 'BookmarksFolders':
          return BookmarksFolders.fromJson(value);
        case 'BulkContentJob':
          return BulkContentJob.fromJson(value);
        case 'BulkContentJobDownload':
          return BulkContentJobDownload.fromJson(value);
        case 'BulkContentJobLock':
          return BulkContentJobLock.fromJson(value);
        case 'BulkContentJobPage':
          return BulkContentJobPage.fromJson(value);
        case 'BulkContentJobPlan':
          return BulkContentJobPlan.fromJson(value);
        case 'BulkContentJobProgress':
          return BulkContentJobProgress.fromJson(value);
        case 'BulkContentJobStart':
          return BulkContentJobStart.fromJson(value);
        case 'BulkContentJobType':
          return BulkContentJobType.fromJson(value);
        case 'BulkContentJobTypes':
          return BulkContentJobTypes.fromJson(value);
        case 'BulkContentJobsStartRequest':
          return BulkContentJobsStartRequest.fromJson(value);
        case 'CacheHttp':
          return CacheHttp.fromJson(value);
        case 'CachePurge':
          return CachePurge.fromJson(value);
        case 'CachePurgeRequest':
          return CachePurgeRequest.fromJson(value);
        case 'CacheResponses':
          return CacheResponses.fromJson(value);
        case 'CacheStatus':
          return CacheStatus.fromJson(value);
        case 'CollaborationGroup':
          return CollaborationGroup.fromJson(value);
        case 'CollaborationGroupDeleted':
          return CollaborationGroupDeleted.fromJson(value);
        case 'CollaborationGroups':
          return CollaborationGroups.fromJson(value);
        case 'CollaborationGroupsCreateRequest':
          return CollaborationGroupsCreateRequest.fromJson(value);
        case 'CollaborationGroupsRenameRequest':
          return CollaborationGroupsRenameRequest.fromJson(value);
        case 'CollaborationItem':
          return CollaborationItem.fromJson(value);
        case 'CollaborationItemDetail':
          return CollaborationItemDetail.fromJson(value);
        case 'CollaborationItems':
          return CollaborationItems.fromJson(value);
        case 'CollaborationItemsMoveRequest':
          return CollaborationItemsMoveRequest.fromJson(value);
        case 'CollaborationMessage':
          return CollaborationMessage.fromJson(value);
        case 'CollaborationMessagesAddRequest':
          return CollaborationMessagesAddRequest.fromJson(value);
        case 'CollaborationParticipant':
          return CollaborationParticipant.fromJson(value);
        case 'CommerceAccount':
          return CommerceAccount.fromJson(value);
        case 'CommerceBasket':
          return CommerceBasket.fromJson(value);
        case 'CommerceBasketAddRequest':
          return CommerceBasketAddRequest.fromJson(value);
        case 'CommerceBasketUpdateRequest':
          return CommerceBasketUpdateRequest.fromJson(value);
        case 'CommerceCheckout':
          return CommerceCheckout.fromJson(value);
        case 'CommerceCheckoutStartRequest':
          return CommerceCheckoutStartRequest.fromJson(value);
        case 'CommerceChoice':
          return CommerceChoice.fromJson(value);
        case 'CommerceLine':
          return CommerceLine.fromJson(value);
        case 'CommerceLineOption':
          return CommerceLineOption.fromJson(value);
        case 'CommerceMoney':
          return CommerceMoney.fromJson(value);
        case 'CommerceOption':
          return CommerceOption.fromJson(value);
        case 'CommerceOptionGroup':
          return CommerceOptionGroup.fromJson(value);
        case 'CommerceOrder':
          return CommerceOrder.fromJson(value);
        case 'CommerceOrderDetail':
          return CommerceOrderDetail.fromJson(value);
        case 'CommerceOrderItem':
          return CommerceOrderItem.fromJson(value);
        case 'CommerceOrders':
          return CommerceOrders.fromJson(value);
        case 'CommercePrice':
          return CommercePrice.fromJson(value);
        case 'CommerceProduct':
          return CommerceProduct.fromJson(value);
        case 'CommerceProductDetail':
          return CommerceProductDetail.fromJson(value);
        case 'CommerceProducts':
          return CommerceProducts.fromJson(value);
        case 'CommerceStatusChange':
          return CommerceStatusChange.fromJson(value);
        case 'CommerceTotals':
          return CommerceTotals.fromJson(value);
        case 'CommerceVatGroup':
          return CommerceVatGroup.fromJson(value);
        case 'CommerceWishlist':
          return CommerceWishlist.fromJson(value);
        case 'CommerceWishlistAddRequest':
          return CommerceWishlistAddRequest.fromJson(value);
        case 'CommerceWishlistItem':
          return CommerceWishlistItem.fromJson(value);
        case 'CommunityChoice':
          return CommunityChoice.fromJson(value);
        case 'CommunityCommentsAddRequest':
          return CommunityCommentsAddRequest.fromJson(value);
        case 'CommunityCommentsModerateRequest':
          return CommunityCommentsModerateRequest.fromJson(value);
        case 'CommunityEntries':
          return CommunityEntries.fromJson(value);
        case 'CommunityEntry':
          return CommunityEntry.fromJson(value);
        case 'CommunityPollResults':
          return CommunityPollResults.fromJson(value);
        case 'CommunityReviews':
          return CommunityReviews.fromJson(value);
        case 'CommunityReviewsAddRequest':
          return CommunityReviewsAddRequest.fromJson(value);
        case 'CommunityStars':
          return CommunityStars.fromJson(value);
        case 'Content':
          return Content.fromJson(value);
        case 'ContentBase':
          return ContentBase.fromJson(value);
        case 'ContentClass':
          return ContentClass.fromJson(value);
        case 'ContentClassField':
          return ContentClassField.fromJson(value);
        case 'ContentClassList':
          return ContentClassList.fromJson(value);
        case 'ContentPage':
          return ContentPage.fromJson(value);
        case 'ContentReference':
          return ContentReference.fromJson(value);
        case 'ContentclassesAttribute':
          return ContentclassesAttribute.fromJson(value);
        case 'ContentclassesClass':
          return ContentclassesClass.fromJson(value);
        case 'ContentclassesDatatype':
          return ContentclassesDatatype.fromJson(value);
        case 'ContentclassesDatatypes':
          return ContentclassesDatatypes.fromJson(value);
        case 'ContentclassesDraft':
          return ContentclassesDraft.fromJson(value);
        case 'ContentclassesGroup':
          return ContentclassesGroup.fromJson(value);
        case 'ContentclassesGroupRef':
          return ContentclassesGroupRef.fromJson(value);
        case 'ContentclassesGroups':
          return ContentclassesGroups.fromJson(value);
        case 'ContentclassesList':
          return ContentclassesList.fromJson(value);
        case 'ContentclassesSummary':
          return ContentclassesSummary.fromJson(value);
        case 'Country':
          return Country.fromJson(value);
        case 'CurrencyPrice':
          return CurrencyPrice.fromJson(value);
        case 'EditorialApprovalApproveRequest':
          return EditorialApprovalApproveRequest.fromJson(value);
        case 'EditorialApprovalCommentRequest':
          return EditorialApprovalCommentRequest.fromJson(value);
        case 'EditorialApprovalRejectRequest':
          return EditorialApprovalRejectRequest.fromJson(value);
        case 'EditorialCapabilities':
          return EditorialCapabilities.fromJson(value);
        case 'EditorialContentCreateRequest':
          return EditorialContentCreateRequest.fromJson(value);
        case 'EditorialContentResult':
          return EditorialContentResult.fromJson(value);
        case 'EditorialDiff':
          return EditorialDiff.fromJson(value);
        case 'EditorialDiffField':
          return EditorialDiffField.fromJson(value);
        case 'EditorialDraftsCreateRequest':
          return EditorialDraftsCreateRequest.fromJson(value);
        case 'EditorialDraftsPublishRequest':
          return EditorialDraftsPublishRequest.fromJson(value);
        case 'EditorialDraftsUpdateRequest':
          return EditorialDraftsUpdateRequest.fromJson(value);
        case 'EditorialEditing':
          return EditorialEditing.fromJson(value);
        case 'EditorialEditingItem':
          return EditorialEditingItem.fromJson(value);
        case 'EditorialField':
          return EditorialField.fromJson(value);
        case 'EditorialForm':
          return EditorialForm.fromJson(value);
        case 'EditorialFormCategories':
          return EditorialFormCategories.fromJson(value);
        case 'EditorialFormCategoriesNamesInner':
          return EditorialFormCategoriesNamesInner.fromJson(value);
        case 'EditorialFormField':
          return EditorialFormField.fromJson(value);
        case 'EditorialFormFieldAccount':
          return EditorialFormFieldAccount.fromJson(value);
        case 'EditorialFormFieldSettings':
          return EditorialFormFieldSettings.fromJson(value);
        case 'EditorialFormPage':
          return EditorialFormPage.fromJson(value);
        case 'EditorialFormPageBlocksInner':
          return EditorialFormPageBlocksInner.fromJson(value);
        case 'EditorialInbox':
          return EditorialInbox.fromJson(value);
        case 'EditorialInboxItem':
          return EditorialInboxItem.fromJson(value);
        case 'EditorialLocationAddRequest':
          return EditorialLocationAddRequest.fromJson(value);
        case 'EditorialLocationMoveRequest':
          return EditorialLocationMoveRequest.fromJson(value);
        case 'EditorialLocationRemoveRequest':
          return EditorialLocationRemoveRequest.fromJson(value);
        case 'EditorialLock':
          return EditorialLock.fromJson(value);
        case 'EditorialLockAcquireRequest':
          return EditorialLockAcquireRequest.fromJson(value);
        case 'EditorialLockForceReleaseRequest':
          return EditorialLockForceReleaseRequest.fromJson(value);
        case 'EditorialMyDraft':
          return EditorialMyDraft.fromJson(value);
        case 'EditorialMyDraftPage':
          return EditorialMyDraftPage.fromJson(value);
        case 'EditorialPreviewToken':
          return EditorialPreviewToken.fromJson(value);
        case 'EditorialPreviewTokenRequest':
          return EditorialPreviewTokenRequest.fromJson(value);
        case 'EditorialSchedule':
          return EditorialSchedule.fromJson(value);
        case 'EditorialSchedulePublish':
          return EditorialSchedulePublish.fromJson(value);
        case 'EditorialScheduleResult':
          return EditorialScheduleResult.fromJson(value);
        case 'EditorialScheduleSetRequest':
          return EditorialScheduleSetRequest.fromJson(value);
        case 'EditorialScheduleTakeDown':
          return EditorialScheduleTakeDown.fromJson(value);
        case 'EditorialTranslationAddRequest':
          return EditorialTranslationAddRequest.fromJson(value);
        case 'EditorialVersion':
          return EditorialVersion.fromJson(value);
        case 'EditorialVersionPage':
          return EditorialVersionPage.fromJson(value);
        case 'EnhancedLink':
          return EnhancedLink.fromJson(value);
        case 'EnumValue':
          return EnumValue.fromJson(value);
        case 'EventsEvent':
          return EventsEvent.fromJson(value);
        case 'EventsFeed':
          return EventsFeed.fromJson(value);
        case 'EventsKind':
          return EventsKind.fromJson(value);
        case 'EventsKinds':
          return EventsKinds.fromJson(value);
        case 'ExportPdfDownload':
          return ExportPdfDownload.fromJson(value);
        case 'ExportPdfJob':
          return ExportPdfJob.fromJson(value);
        case 'ExportPdfPlan':
          return ExportPdfPlan.fromJson(value);
        case 'ExportPdfRequest':
          return ExportPdfRequest.fromJson(value);
        case 'ExportPdfStart':
          return ExportPdfStart.fromJson(value);
        case 'FeedsAuthor':
          return FeedsAuthor.fromJson(value);
        case 'FeedsFeed':
          return FeedsFeed.fromJson(value);
        case 'FeedsFeeds':
          return FeedsFeeds.fromJson(value);
        case 'FeedsItem':
          return FeedsItem.fromJson(value);
        case 'FeedsJsonFeed':
          return FeedsJsonFeed.fromJson(value);
        case 'FormsChoice':
          return FormsChoice.fromJson(value);
        case 'FormsDefinition':
          return FormsDefinition.fromJson(value);
        case 'FormsField':
          return FormsField.fromJson(value);
        case 'FormsSubmission':
          return FormsSubmission.fromJson(value);
        case 'FormsSubmissions':
          return FormsSubmissions.fromJson(value);
        case 'FormsSubmitRequest':
          return FormsSubmitRequest.fromJson(value);
        case 'FormsSubmitted':
          return FormsSubmitted.fromJson(value);
        case 'FormsValue':
          return FormsValue.fromJson(value);
        case 'GeoLocation':
          return GeoLocation.fromJson(value);
        case 'HealthCheck':
          return HealthCheck.fromJson(value);
        case 'HealthExtension':
          return HealthExtension.fromJson(value);
        case 'HealthLive':
          return HealthLive.fromJson(value);
        case 'HealthReady':
          return HealthReady.fromJson(value);
        case 'HealthStatus':
          return HealthStatus.fromJson(value);
        case 'HealthStatusApi':
          return HealthStatusApi.fromJson(value);
        case 'HealthStatusHashes':
          return HealthStatusHashes.fromJson(value);
        case 'HealthStatusQueue':
          return HealthStatusQueue.fromJson(value);
        case 'HealthStatusSearch':
          return HealthStatusSearch.fromJson(value);
        case 'HealthWebhook':
          return HealthWebhook.fromJson(value);
        case 'I18nCoverage':
          return I18nCoverage.fromJson(value);
        case 'I18nCoverageEntry':
          return I18nCoverageEntry.fromJson(value);
        case 'I18nLanguage':
          return I18nLanguage.fromJson(value);
        case 'I18nLanguages':
          return I18nLanguages.fromJson(value);
        case 'I18nStatus':
          return I18nStatus.fromJson(value);
        case 'I18nTranslation':
          return I18nTranslation.fromJson(value);
        case 'Image':
          return Image.fromJson(value);
        case 'ImageFocalPoint':
          return ImageFocalPoint.fromJson(value);
        case 'ImageVariation':
          return ImageVariation.fromJson(value);
        case 'Link':
          return Link.fromJson(value);
        case 'LinksDetail':
          return LinksDetail.fromJson(value);
        case 'LinksLink':
          return LinksLink.fromJson(value);
        case 'LinksList':
          return LinksList.fromJson(value);
        case 'LinksSetValidRequest':
          return LinksSetValidRequest.fromJson(value);
        case 'LinksUsage':
          return LinksUsage.fromJson(value);
        case 'Location':
          return Location.fromJson(value);
        case 'MailpreferencesCategory':
          return MailpreferencesCategory.fromJson(value);
        case 'MailpreferencesLink':
          return MailpreferencesLink.fromJson(value);
        case 'MailpreferencesPreferences':
          return MailpreferencesPreferences.fromJson(value);
        case 'MailpreferencesRequestLinkRequest':
          return MailpreferencesRequestLinkRequest.fromJson(value);
        case 'MailpreferencesSetRequest':
          return MailpreferencesSetRequest.fromJson(value);
        case 'MailpreferencesUnsubscribeAllRequest':
          return MailpreferencesUnsubscribeAllRequest.fromJson(value);
        case 'Matrix':
          return Matrix.fromJson(value);
        case 'MediaAlias':
          return MediaAlias.fromJson(value);
        case 'MediaAliases':
          return MediaAliases.fromJson(value);
        case 'MediaCrop':
          return MediaCrop.fromJson(value);
        case 'MediaExifEntry':
          return MediaExifEntry.fromJson(value);
        case 'MediaFocalPoint':
          return MediaFocalPoint.fromJson(value);
        case 'MediaFocalPointResult':
          return MediaFocalPointResult.fromJson(value);
        case 'MediaFocalPointSetRequest':
          return MediaFocalPointSetRequest.fromJson(value);
        case 'MediaImage':
          return MediaImage.fromJson(value);
        case 'MediaMetadata':
          return MediaMetadata.fromJson(value);
        case 'MediaUpload':
          return MediaUpload.fromJson(value);
        case 'MediaUploadCommitRequest':
          return MediaUploadCommitRequest.fromJson(value);
        case 'MediaUploadSignRequest':
          return MediaUploadSignRequest.fromJson(value);
        case 'MediaUploadSigned':
          return MediaUploadSigned.fromJson(value);
        case 'MediaVariation':
          return MediaVariation.fromJson(value);
        case 'Metadata':
          return Metadata.fromJson(value);
        case 'Migration':
          return Migration.fromJson(value);
        case 'MigrationRun':
          return MigrationRun.fromJson(value);
        case 'MigrationRunEntry':
          return MigrationRunEntry.fromJson(value);
        case 'MigrationStatus':
          return MigrationStatus.fromJson(value);
        case 'NavigationBreadcrumb':
          return NavigationBreadcrumb.fromJson(value);
        case 'NavigationCrumb':
          return NavigationCrumb.fromJson(value);
        case 'NavigationMenu':
          return NavigationMenu.fromJson(value);
        case 'NavigationMenuItem':
          return NavigationMenuItem.fromJson(value);
        case 'NotificationsChanged':
          return NotificationsChanged.fromJson(value);
        case 'NotificationsChannelPreference':
          return NotificationsChannelPreference.fromJson(value);
        case 'NotificationsCount':
          return NotificationsCount.fromJson(value);
        case 'NotificationsMarkAllReadRequest':
          return NotificationsMarkAllReadRequest.fromJson(value);
        case 'NotificationsMarkReadRequest':
          return NotificationsMarkReadRequest.fromJson(value);
        case 'NotificationsNotification':
          return NotificationsNotification.fromJson(value);
        case 'NotificationsPage':
          return NotificationsPage.fromJson(value);
        case 'NotificationsPreferences':
          return NotificationsPreferences.fromJson(value);
        case 'NotificationsPreferencesSetRequest':
          return NotificationsPreferencesSetRequest.fromJson(value);
        case 'NotificationsType':
          return NotificationsType.fromJson(value);
        case 'NotificationsTypePreference':
          return NotificationsTypePreference.fromJson(value);
        case 'NotificationsTypes':
          return NotificationsTypes.fromJson(value);
        case 'ObjectsDraftRelations':
          return ObjectsDraftRelations.fromJson(value);
        case 'ObjectsPurged':
          return ObjectsPurged.fromJson(value);
        case 'ObjectsRelation':
          return ObjectsRelation.fromJson(value);
        case 'ObjectsRelations':
          return ObjectsRelations.fromJson(value);
        case 'ObjectsRelationsAddRequest':
          return ObjectsRelationsAddRequest.fromJson(value);
        case 'ObjectsRelationsRemoveRequest':
          return ObjectsRelationsRemoveRequest.fromJson(value);
        case 'ObjectsRestored':
          return ObjectsRestored.fromJson(value);
        case 'ObjectsSection':
          return ObjectsSection.fromJson(value);
        case 'ObjectsSectionAssigned':
          return ObjectsSectionAssigned.fromJson(value);
        case 'ObjectsSections':
          return ObjectsSections.fromJson(value);
        case 'ObjectsSectionsAssignRequest':
          return ObjectsSectionsAssignRequest.fromJson(value);
        case 'ObjectsState':
          return ObjectsState.fromJson(value);
        case 'ObjectsStates':
          return ObjectsStates.fromJson(value);
        case 'ObjectsStatesSet':
          return ObjectsStatesSet.fromJson(value);
        case 'ObjectsStatesSetRequest':
          return ObjectsStatesSetRequest.fromJson(value);
        case 'ObjectsTrash':
          return ObjectsTrash.fromJson(value);
        case 'ObjectsTrashItem':
          return ObjectsTrashItem.fromJson(value);
        case 'ObjectsTrashPurgeRequest':
          return ObjectsTrashPurgeRequest.fromJson(value);
        case 'ObjectsTrashRestoreRequest':
          return ObjectsTrashRestoreRequest.fromJson(value);
        case 'OperationProblem':
          return OperationProblem.fromJson(value);
        case 'OperationProblemErrorsInner':
          return OperationProblemErrorsInner.fromJson(value);
        case 'OperationProblemErrorsInnerOneOf':
          return OperationProblemErrorsInnerOneOf.fromJson(value);
        case 'OperationsDetail':
          return OperationsDetail.fromJson(value);
        case 'OperationsList':
          return OperationsList.fromJson(value);
        case 'OperationsOperation':
          return OperationsOperation.fromJson(value);
        case 'OperationsSet':
          return OperationsSet.fromJson(value);
        case 'Option':
          return Option.fromJson(value);
        case 'OptionGroup':
          return OptionGroup.fromJson(value);
        case 'OptionList':
          return OptionList.fromJson(value);
        case 'PageLinks':
          return PageLinks.fromJson(value);
        case 'Price':
          return Price.fromJson(value);
        case 'Problem':
          return Problem.fromJson(value);
        case 'Range':
          return Range.fromJson(value);
        case 'Rating':
          return Rating.fromJson(value);
        case 'RichText':
          return RichText.fromJson(value);
        case 'RichTextCustomTag':
          return RichTextCustomTag.fromJson(value);
        case 'RichTextCustomTagAttribute':
          return RichTextCustomTagAttribute.fromJson(value);
        case 'RichTextLink':
          return RichTextLink.fromJson(value);
        case 'RolesAssignment':
          return RolesAssignment.fromJson(value);
        case 'RolesAssignments':
          return RolesAssignments.fromJson(value);
        case 'RolesDetail':
          return RolesDetail.fromJson(value);
        case 'RolesLimitation':
          return RolesLimitation.fromJson(value);
        case 'RolesList':
          return RolesList.fromJson(value);
        case 'RolesPolicy':
          return RolesPolicy.fromJson(value);
        case 'RolesRole':
          return RolesRole.fromJson(value);
        case 'SearchFacet':
          return SearchFacet.fromJson(value);
        case 'SearchFacetValue':
          return SearchFacetValue.fromJson(value);
        case 'SearchHit':
          return SearchHit.fromJson(value);
        case 'SearchPage':
          return SearchPage.fromJson(value);
        case 'SearchPageClass':
          return SearchPageClass.fromJson(value);
        case 'SearchPageClassGroup':
          return SearchPageClassGroup.fromJson(value);
        case 'SearchPageHit':
          return SearchPageHit.fromJson(value);
        case 'SearchPageLink':
          return SearchPageLink.fromJson(value);
        case 'SearchResults':
          return SearchResults.fromJson(value);
        case 'SearchSaved':
          return SearchSaved.fromJson(value);
        case 'SearchSavedAlert':
          return SearchSavedAlert.fromJson(value);
        case 'SearchSavedAlertSetRequest':
          return SearchSavedAlertSetRequest.fromJson(value);
        case 'SearchSavedCreateRequest':
          return SearchSavedCreateRequest.fromJson(value);
        case 'SearchSavedList':
          return SearchSavedList.fromJson(value);
        case 'SearchSavedRemoved':
          return SearchSavedRemoved.fromJson(value);
        case 'SearchSimilar':
          return SearchSimilar.fromJson(value);
        case 'SearchSpelling':
          return SearchSpelling.fromJson(value);
        case 'SearchSuggestion':
          return SearchSuggestion.fromJson(value);
        case 'SearchSuggestions':
          return SearchSuggestions.fromJson(value);
        case 'SearchTopPhrase':
          return SearchTopPhrase.fromJson(value);
        case 'SearchTopPhrases':
          return SearchTopPhrases.fromJson(value);
        case 'SelectionOption':
          return SelectionOption.fromJson(value);
        case 'SeoAlternate':
          return SeoAlternate.fromJson(value);
        case 'SeoAlternates':
          return SeoAlternates.fromJson(value);
        case 'SeoRedirect':
          return SeoRedirect.fromJson(value);
        case 'SeoRedirects':
          return SeoRedirects.fromJson(value);
        case 'SeoResolution':
          return SeoResolution.fromJson(value);
        case 'SeoSitemap':
          return SeoSitemap.fromJson(value);
        case 'SeoSitemapEntry':
          return SeoSitemapEntry.fromJson(value);
        case 'SitesConfig':
          return SitesConfig.fromJson(value);
        case 'SitesSetting':
          return SitesSetting.fromJson(value);
        case 'SitesSite':
          return SitesSite.fromJson(value);
        case 'SitesSites':
          return SitesSites.fromJson(value);
        case 'Tag':
          return Tag.fromJson(value);
        case 'UrlaliasesAdded':
          return UrlaliasesAdded.fromJson(value);
        case 'UrlaliasesAlias':
          return UrlaliasesAlias.fromJson(value);
        case 'UrlaliasesName':
          return UrlaliasesName.fromJson(value);
        case 'UrlaliasesNode':
          return UrlaliasesNode.fromJson(value);
        case 'UrlaliasesNodeAddRequest':
          return UrlaliasesNodeAddRequest.fromJson(value);
        case 'UrlaliasesRemoved':
          return UrlaliasesRemoved.fromJson(value);
        case 'UrlaliasesWildcard':
          return UrlaliasesWildcard.fromJson(value);
        case 'UrlaliasesWildcards':
          return UrlaliasesWildcards.fromJson(value);
        case 'UrlaliasesWildcardsAddRequest':
          return UrlaliasesWildcardsAddRequest.fromJson(value);
        case 'UsersField':
          return UsersField.fromJson(value);
        case 'UsersGroup':
          return UsersGroup.fromJson(value);
        case 'UsersGroupRef':
          return UsersGroupRef.fromJson(value);
        case 'UsersGroupRole':
          return UsersGroupRole.fromJson(value);
        case 'UsersGroups':
          return UsersGroups.fromJson(value);
        case 'UsersLimitation':
          return UsersLimitation.fromJson(value);
        case 'UsersList':
          return UsersList.fromJson(value);
        case 'UsersRoleAssignment':
          return UsersRoleAssignment.fromJson(value);
        case 'UsersSummary':
          return UsersSummary.fromJson(value);
        case 'UsersUser':
          return UsersUser.fromJson(value);
        case 'Version':
          return Version.fromJson(value);
        case 'VersionGraphql':
          return VersionGraphql.fromJson(value);
        case 'VersionOpenapi':
          return VersionOpenapi.fromJson(value);
        case 'ViewNode':
          return ViewNode.fromJson(value);
        case 'ViewOverride':
          return ViewOverride.fromJson(value);
        case 'ViewResolution':
          return ViewResolution.fromJson(value);
        case 'ViewTemplate':
          return ViewTemplate.fromJson(value);
        case 'WebhooksCreateRequest':
          return WebhooksCreateRequest.fromJson(value);
        case 'WebhooksDeleted':
          return WebhooksDeleted.fromJson(value);
        case 'WebhooksDeliveries':
          return WebhooksDeliveries.fromJson(value);
        case 'WebhooksDelivery':
          return WebhooksDelivery.fromJson(value);
        case 'WebhooksEndpoint':
          return WebhooksEndpoint.fromJson(value);
        case 'WebhooksEndpoints':
          return WebhooksEndpoints.fromJson(value);
        case 'WebhooksEventKind':
          return WebhooksEventKind.fromJson(value);
        case 'WebhooksEventKinds':
          return WebhooksEventKinds.fromJson(value);
        case 'WebhooksReplay':
          return WebhooksReplay.fromJson(value);
        case 'WebhooksReplayRequest':
          return WebhooksReplayRequest.fromJson(value);
        case 'WebhooksReplayed':
          return WebhooksReplayed.fromJson(value);
        case 'WebhooksSaved':
          return WebhooksSaved.fromJson(value);
        case 'WebhooksSecret':
          return WebhooksSecret.fromJson(value);
        case 'WebhooksSecretRotateRequest':
          return WebhooksSecretRotateRequest.fromJson(value);
        case 'WebhooksTestResult':
          return WebhooksTestResult.fromJson(value);
        case 'WebhooksUpdateRequest':
          return WebhooksUpdateRequest.fromJson(value);
        case 'WorkflowsCancelled':
          return WorkflowsCancelled.fromJson(value);
        case 'WorkflowsDetail':
          return WorkflowsDetail.fromJson(value);
        case 'WorkflowsEvent':
          return WorkflowsEvent.fromJson(value);
        case 'WorkflowsGroup':
          return WorkflowsGroup.fromJson(value);
        case 'WorkflowsList':
          return WorkflowsList.fromJson(value);
        case 'WorkflowsProcess':
          return WorkflowsProcess.fromJson(value);
        case 'WorkflowsProcesses':
          return WorkflowsProcesses.fromJson(value);
        case 'WorkflowsStatus':
          return WorkflowsStatus.fromJson(value);
        case 'WorkflowsStep':
          return WorkflowsStep.fromJson(value);
        case 'WorkflowsSummary':
          return WorkflowsSummary.fromJson(value);
        case 'WorkflowsTrigger':
          return WorkflowsTrigger.fromJson(value);
        case 'WorkflowsTriggers':
          return WorkflowsTriggers.fromJson(value);
        case 'WorkflowsWorkflow':
          return WorkflowsWorkflow.fromJson(value);
        default:
          dynamic match;
          if (value is List &&
              (match = _regList.firstMatch(targetType)?.group(1)) != null) {
            return value
                .map<dynamic>((dynamic v) => fromJson(
                      v,
                      match,
                      growable: growable,
                    ))
                .toList(growable: growable);
          }
          if (value is Set &&
              (match = _regSet.firstMatch(targetType)?.group(1)) != null) {
            return value
                .map<dynamic>((dynamic v) => fromJson(
                      v,
                      match,
                      growable: growable,
                    ))
                .toSet();
          }
          if (value is Map &&
              (match = _regMap.firstMatch(targetType)?.group(1)) != null) {
            return Map<String, dynamic>.fromIterables(
              value.keys.cast<String>(),
              value.values.map<dynamic>((dynamic v) => fromJson(
                    v,
                    match,
                    growable: growable,
                  )),
            );
          }
      }
    } on Exception catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.internalServerError,
        'Exception during deserialization.',
        error,
        trace,
      );
    }
    throw ApiException(
      HttpStatus.internalServerError,
      'Could not find a suitable class for deserialization',
    );
  }
}

/// Primarily intended for use in an isolate.
class DeserializationMessage {
  const DeserializationMessage({
    required this.json,
    required this.targetType,
    this.growable = false,
  });

  /// The JSON value to deserialize.
  final String json;

  /// Target type to deserialize to.
  final String targetType;

  /// Whether to make deserialized lists or maps growable.
  final bool growable;
}

/// Primarily intended for use in an isolate.
Future<dynamic> decodeAsync(DeserializationMessage message) async {
  // Remove all spaces. Necessary for regular expressions as well.
  final targetType = message.targetType.replaceAll(' ', '');

  // If the expected target type is String, nothing to do...
  return targetType == 'String' ? message.json : json.decode(message.json);
}

/// Primarily intended for use in an isolate.
Future<dynamic> deserializeAsync(DeserializationMessage message) async {
  // Remove all spaces. Necessary for regular expressions as well.
  final targetType = message.targetType.replaceAll(' ', '');

  // If the expected target type is String, nothing to do...
  return targetType == 'String'
      ? message.json
      : ApiClient.fromJson(
          json.decode(message.json),
          targetType,
          growable: message.growable,
        );
}

/// Primarily intended for use in an isolate.
Future<String> serializeAsync(Object? value) async =>
    value == null ? '' : json.encode(value);
