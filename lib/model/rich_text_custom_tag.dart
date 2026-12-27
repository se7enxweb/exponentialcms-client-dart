//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class RichTextCustomTag {
  /// Returns a new [RichTextCustomTag] instance.
  RichTextCustomTag({
    required this.name,
    required this.tag,
    required this.library_,
    required this.inline,
    this.attributes = const [],
    this.errors = const [],
    required this.text,
    this.children = const [],
  });

  /// The name as stored (an alias for an old tag id).
  String name;

  /// The tag the name stands for; null for a tag the site does not define.
  String? tag;

  bool library_;

  bool inline;

  List<RichTextCustomTagAttribute> attributes;

  List<String> errors;

  String? text;

  List<RichTextCustomTag> children;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RichTextCustomTag &&
          other.name == name &&
          other.tag == tag &&
          other.library_ == library_ &&
          other.inline == inline &&
          _deepEquality.equals(other.attributes, attributes) &&
          _deepEquality.equals(other.errors, errors) &&
          other.text == text &&
          _deepEquality.equals(other.children, children);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (name.hashCode) +
      (tag == null ? 0 : tag!.hashCode) +
      (library_.hashCode) +
      (inline.hashCode) +
      (attributes.hashCode) +
      (errors.hashCode) +
      (text == null ? 0 : text!.hashCode) +
      (children.hashCode);

  @override
  String toString() =>
      'RichTextCustomTag[name=$name, tag=$tag, library_=$library_, inline=$inline, attributes=$attributes, errors=$errors, text=$text, children=$children]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'name'] = this.name;
    if (this.tag != null) {
      json[r'tag'] = this.tag;
    } else {
      json[r'tag'] = null;
    }
    json[r'library'] = this.library_;
    json[r'inline'] = this.inline;
    json[r'attributes'] = this.attributes;
    json[r'errors'] = this.errors;
    if (this.text != null) {
      json[r'text'] = this.text;
    } else {
      json[r'text'] = null;
    }
    json[r'children'] = this.children;
    return json;
  }

  /// Returns a new [RichTextCustomTag] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RichTextCustomTag? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "RichTextCustomTag[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "RichTextCustomTag[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RichTextCustomTag(
        name: mapValueOfType<String>(json, r'name')!,
        tag: mapValueOfType<String>(json, r'tag'),
        library_: mapValueOfType<bool>(json, r'library')!,
        inline: mapValueOfType<bool>(json, r'inline')!,
        attributes:
            RichTextCustomTagAttribute.listFromJson(json[r'attributes']),
        errors: json[r'errors'] is Iterable
            ? (json[r'errors'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        text: mapValueOfType<String>(json, r'text'),
        children: RichTextCustomTag.listFromJson(json[r'children']),
      );
    }
    return null;
  }

  static List<RichTextCustomTag> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <RichTextCustomTag>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RichTextCustomTag.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RichTextCustomTag> mapFromJson(dynamic json) {
    final map = <String, RichTextCustomTag>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RichTextCustomTag.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RichTextCustomTag-objects as value to a dart map
  static Map<String, List<RichTextCustomTag>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<RichTextCustomTag>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RichTextCustomTag.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'name',
    'tag',
    'library',
    'inline',
    'attributes',
    'errors',
    'text',
    'children',
  };
}
