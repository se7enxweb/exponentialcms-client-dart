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


/// tests for BookmarksApi
void main() {
  // final instance = BookmarksApi();

  group('tests for BookmarksApi', () {
    // Bookmarks a node the user may read, optionally in one of their folders.
    //
    // Optional: part of the feature set bookmarks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<BookmarksBookmark> bookmarksAdd(BookmarksAddRequest bookmarksAddRequest) async
    test('test bookmarksAdd', () async {
      // TODO
    });

    // The user's bookmark folders.
    //
    // Optional: part of the feature set bookmarks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<BookmarksFolders> bookmarksFolders({ String ifNoneMatch }) async
    test('test bookmarksFolders', () async {
      // TODO
    });

    // The user's bookmarks: all of them, or those of one folder (0: the top level).
    //
    // Optional: part of the feature set bookmarks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<BookmarksBookmarks> bookmarksList({ int folderId, int limit, int offset, String ifNoneMatch }) async
    test('test bookmarksList', () async {
      // TODO
    });

    // Removes one of the user's bookmarks.
    //
    // Optional: part of the feature set bookmarks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<BookmarksBookmarks> bookmarksRemove(int id) async
    test('test bookmarksRemove', () async {
      // TODO
    });

  });
}
