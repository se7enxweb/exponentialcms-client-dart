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


/// tests for MediaApi
void main() {
  // final instance = MediaApi();

  group('tests for MediaApi', () {
    // The image aliases of the site: sizes, filters and the formats it negotiates.
    //
    // Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<MediaAliases> mediaAliases({ String ifNoneMatch }) async
    test('test mediaAliases', () async {
      // TODO
    });

    // Sets (or removes, with null) the focal point and the crop rectangle of an image field in a draft of the requester.
    //
    // Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<MediaFocalPointResult> mediaFocalPointSet(int contentId, String attribute, MediaFocalPointSetRequest mediaFocalPointSetRequest) async
    test('test mediaFocalPointSet', () async {
      // TODO
    });

    // An image field: its variations, a srcset, the focal point and crop, the alternative text.
    //
    // Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<MediaImage> mediaImage(int contentId, String attribute, { String language, List<String> aliases, String ifNoneMatch }) async
    test('test mediaImage', () async {
      // TODO
    });

    // An image or file field: name, type, size, dimensions, PDF pages and EXIF without position.
    //
    // Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<MediaMetadata> mediaMetadata(int contentId, String attribute, { String language, String ifNoneMatch }) async
    test('test mediaMetadata', () async {
      // TODO
    });

    // Writes a received and checked upload into its field of the draft (the draft is not published).
    //
    // Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<MediaUpload> mediaUploadCommit(String uploadId, { MediaUploadCommitRequest mediaUploadCommitRequest }) async
    test('test mediaUploadCommit', () async {
      // TODO
    });

    // A short-lived signed address to send one file to, for a file field of a draft of the requester.
    //
    // Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<MediaUploadSigned> mediaUploadSign(MediaUploadSignRequest mediaUploadSignRequest) async
    test('test mediaUploadSign', () async {
      // TODO
    });

    // An upload of the requester: received, refused with the reason, committed.
    //
    // Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<MediaUpload> mediaUploadStatus(String uploadId, { String ifNoneMatch }) async
    test('test mediaUploadStatus', () async {
      // TODO
    });

  });
}
