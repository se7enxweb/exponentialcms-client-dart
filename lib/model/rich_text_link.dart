//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class RichTextLink {
  /// Returns a new [RichTextLink] instance.
  RichTextLink({
    required this.urlId,
    required this.url,
    required this.nodeId,
    required this.objectId,
    required this.nodeRemoteId,
    required this.objectRemoteId,
    required this.href,
    required this.anchor,
  });

  /// The url_id of the link: an entry of the table of external addresses.
  int? urlId;

  /// The external address as stored, as data: http, https, mailto, tel or relative; null for any other scheme and for //host. Link with href.
  String? url;

  /// The node the link names (node_id), or the node of the content the reader may read.
  int? nodeId;

  /// The content object the link names (object_id), or the one of the node the reader may read.
  int? objectId;

  /// The remote id of the node (as stored, or of the node the reader may read).
  String? nodeRemoteId;

  /// The remote id of the content object (as stored, or of the content the reader may read).
  String? objectRemoteId;

  /// The address the site links to; null when the reader may not read the content, it does not exist, or the address is unsafe.
  String? href;

  /// The anchor of the link (anchor_name), already added to href after a #.
  String? anchor;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RichTextLink &&
          other.urlId == urlId &&
          other.url == url &&
          other.nodeId == nodeId &&
          other.objectId == objectId &&
          other.nodeRemoteId == nodeRemoteId &&
          other.objectRemoteId == objectRemoteId &&
          other.href == href &&
          other.anchor == anchor;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (urlId == null ? 0 : urlId!.hashCode) +
      (url == null ? 0 : url!.hashCode) +
      (nodeId == null ? 0 : nodeId!.hashCode) +
      (objectId == null ? 0 : objectId!.hashCode) +
      (nodeRemoteId == null ? 0 : nodeRemoteId!.hashCode) +
      (objectRemoteId == null ? 0 : objectRemoteId!.hashCode) +
      (href == null ? 0 : href!.hashCode) +
      (anchor == null ? 0 : anchor!.hashCode);

  @override
  String toString() =>
      'RichTextLink[urlId=$urlId, url=$url, nodeId=$nodeId, objectId=$objectId, nodeRemoteId=$nodeRemoteId, objectRemoteId=$objectRemoteId, href=$href, anchor=$anchor]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.urlId != null) {
      json[r'urlId'] = this.urlId;
    } else {
      json[r'urlId'] = null;
    }
    if (this.url != null) {
      json[r'url'] = this.url;
    } else {
      json[r'url'] = null;
    }
    if (this.nodeId != null) {
      json[r'nodeId'] = this.nodeId;
    } else {
      json[r'nodeId'] = null;
    }
    if (this.objectId != null) {
      json[r'objectId'] = this.objectId;
    } else {
      json[r'objectId'] = null;
    }
    if (this.nodeRemoteId != null) {
      json[r'nodeRemoteId'] = this.nodeRemoteId;
    } else {
      json[r'nodeRemoteId'] = null;
    }
    if (this.objectRemoteId != null) {
      json[r'objectRemoteId'] = this.objectRemoteId;
    } else {
      json[r'objectRemoteId'] = null;
    }
    if (this.href != null) {
      json[r'href'] = this.href;
    } else {
      json[r'href'] = null;
    }
    if (this.anchor != null) {
      json[r'anchor'] = this.anchor;
    } else {
      json[r'anchor'] = null;
    }
    return json;
  }

  /// Returns a new [RichTextLink] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RichTextLink? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "RichTextLink[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "RichTextLink[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RichTextLink(
        urlId: mapValueOfType<int>(json, r'urlId'),
        url: mapValueOfType<String>(json, r'url'),
        nodeId: mapValueOfType<int>(json, r'nodeId'),
        objectId: mapValueOfType<int>(json, r'objectId'),
        nodeRemoteId: mapValueOfType<String>(json, r'nodeRemoteId'),
        objectRemoteId: mapValueOfType<String>(json, r'objectRemoteId'),
        href: mapValueOfType<String>(json, r'href'),
        anchor: mapValueOfType<String>(json, r'anchor'),
      );
    }
    return null;
  }

  static List<RichTextLink> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <RichTextLink>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RichTextLink.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RichTextLink> mapFromJson(dynamic json) {
    final map = <String, RichTextLink>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RichTextLink.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RichTextLink-objects as value to a dart map
  static Map<String, List<RichTextLink>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<RichTextLink>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RichTextLink.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'urlId',
    'url',
    'nodeId',
    'objectId',
    'nodeRemoteId',
    'objectRemoteId',
    'href',
    'anchor',
  };
}
