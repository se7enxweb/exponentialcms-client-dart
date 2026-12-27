//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class RichText {
  /// Returns a new [RichText] instance.
  RichText({
    required this.html,
    required this.text,
    required this.xml,
    this.links = const [],
    this.customTags = const [],
  });

  /// Rendered HTML, as the site shows it.
  String? html;

  /// Plain text.
  String? text;

  /// The stored XML.
  String? xml;

  /// Every link of the stored XML, in the order of the document, with the address the site links to (resolved with the reader's rights; at most 500 links are resolved, the others have href null). The same as RichText.links in GraphQL.
  List<RichTextLink> links;

  /// The custom tags of the stored XML as data, in the order of the document. The same as RichText.customTags in GraphQL.
  List<RichTextCustomTag> customTags;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RichText &&
          other.html == html &&
          other.text == text &&
          other.xml == xml &&
          _deepEquality.equals(other.links, links) &&
          _deepEquality.equals(other.customTags, customTags);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (html == null ? 0 : html!.hashCode) +
      (text == null ? 0 : text!.hashCode) +
      (xml == null ? 0 : xml!.hashCode) +
      (links.hashCode) +
      (customTags.hashCode);

  @override
  String toString() =>
      'RichText[html=$html, text=$text, xml=$xml, links=$links, customTags=$customTags]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.html != null) {
      json[r'html'] = this.html;
    } else {
      json[r'html'] = null;
    }
    if (this.text != null) {
      json[r'text'] = this.text;
    } else {
      json[r'text'] = null;
    }
    if (this.xml != null) {
      json[r'xml'] = this.xml;
    } else {
      json[r'xml'] = null;
    }
    json[r'links'] = this.links;
    json[r'customTags'] = this.customTags;
    return json;
  }

  /// Returns a new [RichText] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RichText? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "RichText[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "RichText[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RichText(
        html: mapValueOfType<String>(json, r'html'),
        text: mapValueOfType<String>(json, r'text'),
        xml: mapValueOfType<String>(json, r'xml'),
        links: RichTextLink.listFromJson(json[r'links']),
        customTags: RichTextCustomTag.listFromJson(json[r'customTags']),
      );
    }
    return null;
  }

  static List<RichText> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <RichText>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RichText.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RichText> mapFromJson(dynamic json) {
    final map = <String, RichText>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RichText.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RichText-objects as value to a dart map
  static Map<String, List<RichText>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<RichText>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RichText.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'html',
    'text',
    'xml',
    'links',
    'customTags',
  };
}
