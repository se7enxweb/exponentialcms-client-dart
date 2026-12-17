//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

import 'package:exponentialcms_client/api.dart';
import 'package:test/test.dart';


/// tests for CommunityApi
void main() {
  // final instance = CommunityApi();

  group('tests for CommunityApi', () {
    // Comments on a node, as the requester (anonymous when the anonymous role may).
    //
    // Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CommunityEntry> communityCommentsAdd(CommunityCommentsAddRequest communityCommentsAddRequest) async
    test('test communityCommentsAdd', () async {
      // TODO
    });

    // The comments below a node, oldest or newest first.
    //
    // Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CommunityEntries> communityCommentsList(int nodeId, { String order, int limit, int offset, String ifNoneMatch }) async
    test('test communityCommentsList', () async {
      // TODO
    });

    // Hides or reveals a comment or a review (moderation).
    //
    // Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CommunityEntry> communityCommentsModerate(int nodeId, CommunityCommentsModerateRequest communityCommentsModerateRequest) async
    test('test communityCommentsModerate', () async {
      // TODO
    });

    // The votes of a poll per choice; vote with forms.submit.
    //
    // Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CommunityPollResults> communityPollsResults(int nodeId, { String ifNoneMatch }) async
    test('test communityPollsResults', () async {
      // TODO
    });

    // Reviews a product: the fields of the review class, rating 1 to 5.
    //
    // Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CommunityEntry> communityReviewsAdd(CommunityReviewsAddRequest communityReviewsAddRequest) async
    test('test communityReviewsAdd', () async {
      // TODO
    });

    // The reviews of a product, newest first, with the average and the stars.
    //
    // Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CommunityReviews> communityReviewsList(int nodeId, { int limit, String ifNoneMatch }) async
    test('test communityReviewsList', () async {
      // TODO
    });

  });
}
