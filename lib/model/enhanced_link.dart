//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EnhancedLink {
  /// Returns a new [EnhancedLink] instance.
  EnhancedLink({
    required this.type,
    required this.url,
    required this.label,
    required this.target,
    required this.suffix,
    required this.rel,
    required this.reference,
    required this.content,
  });

  /// internal or external.
  EnhancedLinkTypeEnum? type;

  /// The address: of the content in this siteaccess, or the external one.
  String? url;

  String? label;

  String? target;

  String? suffix;

  String? rel;

  /// The reference as stored: the content id of an internal link (content imported from another installation may keep that installation's id), the address of an external one.
  String? reference;

  ContentReference? content;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EnhancedLink &&
          other.type == type &&
          other.url == url &&
          other.label == label &&
          other.target == target &&
          other.suffix == suffix &&
          other.rel == rel &&
          other.reference == reference &&
          other.content == content;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (type == null ? 0 : type!.hashCode) +
      (url == null ? 0 : url!.hashCode) +
      (label == null ? 0 : label!.hashCode) +
      (target == null ? 0 : target!.hashCode) +
      (suffix == null ? 0 : suffix!.hashCode) +
      (rel == null ? 0 : rel!.hashCode) +
      (reference == null ? 0 : reference!.hashCode) +
      (content == null ? 0 : content!.hashCode);

  @override
  String toString() =>
      'EnhancedLink[type=$type, url=$url, label=$label, target=$target, suffix=$suffix, rel=$rel, reference=$reference, content=$content]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.type != null) {
      json[r'type'] = this.type;
    } else {
      json[r'type'] = null;
    }
    if (this.url != null) {
      json[r'url'] = this.url;
    } else {
      json[r'url'] = null;
    }
    if (this.label != null) {
      json[r'label'] = this.label;
    } else {
      json[r'label'] = null;
    }
    if (this.target != null) {
      json[r'target'] = this.target;
    } else {
      json[r'target'] = null;
    }
    if (this.suffix != null) {
      json[r'suffix'] = this.suffix;
    } else {
      json[r'suffix'] = null;
    }
    if (this.rel != null) {
      json[r'rel'] = this.rel;
    } else {
      json[r'rel'] = null;
    }
    if (this.reference != null) {
      json[r'reference'] = this.reference;
    } else {
      json[r'reference'] = null;
    }
    if (this.content != null) {
      json[r'content'] = this.content;
    } else {
      json[r'content'] = null;
    }
    return json;
  }

  /// Returns a new [EnhancedLink] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EnhancedLink? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EnhancedLink[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EnhancedLink[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EnhancedLink(
        type: EnhancedLinkTypeEnum.fromJson(json[r'type']),
        url: mapValueOfType<String>(json, r'url'),
        label: mapValueOfType<String>(json, r'label'),
        target: mapValueOfType<String>(json, r'target'),
        suffix: mapValueOfType<String>(json, r'suffix'),
        rel: mapValueOfType<String>(json, r'rel'),
        reference: mapValueOfType<String>(json, r'reference'),
        content: ContentReference.fromJson(json[r'content']),
      );
    }
    return null;
  }

  static List<EnhancedLink> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EnhancedLink>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EnhancedLink.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EnhancedLink> mapFromJson(dynamic json) {
    final map = <String, EnhancedLink>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EnhancedLink.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EnhancedLink-objects as value to a dart map
  static Map<String, List<EnhancedLink>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EnhancedLink>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EnhancedLink.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'type',
    'url',
    'label',
    'target',
    'suffix',
    'rel',
    'reference',
    'content',
  };
}

/// internal or external.
class EnhancedLinkTypeEnum {
  /// Instantiate a new enum with the provided [value].
  const EnhancedLinkTypeEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const internal = EnhancedLinkTypeEnum._(r'internal');
  static const external_ = EnhancedLinkTypeEnum._(r'external');

  /// List of all possible values in this [enum][EnhancedLinkTypeEnum].
  static const values = <EnhancedLinkTypeEnum>[
    internal,
    external_,
  ];

  static EnhancedLinkTypeEnum? fromJson(dynamic value) =>
      EnhancedLinkTypeEnumTypeTransformer().decode(value);

  static List<EnhancedLinkTypeEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EnhancedLinkTypeEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EnhancedLinkTypeEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [EnhancedLinkTypeEnum] to String,
/// and [decode] dynamic data back to [EnhancedLinkTypeEnum].
class EnhancedLinkTypeEnumTypeTransformer {
  factory EnhancedLinkTypeEnumTypeTransformer() =>
      _instance ??= const EnhancedLinkTypeEnumTypeTransformer._();

  const EnhancedLinkTypeEnumTypeTransformer._();

  String encode(EnhancedLinkTypeEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a EnhancedLinkTypeEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  EnhancedLinkTypeEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'internal':
          return EnhancedLinkTypeEnum.internal;
        case r'external':
          return EnhancedLinkTypeEnum.external_;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [EnhancedLinkTypeEnumTypeTransformer] instance.
  static EnhancedLinkTypeEnumTypeTransformer? _instance;
}
