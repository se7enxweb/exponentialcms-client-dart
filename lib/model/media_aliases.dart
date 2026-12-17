//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class MediaAliases {
  /// Returns a new [MediaAliases] instance.
  MediaAliases({
    required this.generation,
    required this.negotiate,
    this.formats = const [],
    this.aliases = const [],
  });

  MediaAliasesGenerationEnum generation;

  /// WebP/AVIF are answered on the same address by Accept.
  bool negotiate;

  /// The formats the server can write here.
  List<MediaAliasesFormatsEnum> formats;

  List<MediaAlias> aliases;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MediaAliases &&
          other.generation == generation &&
          other.negotiate == negotiate &&
          _deepEquality.equals(other.formats, formats) &&
          _deepEquality.equals(other.aliases, aliases);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (generation.hashCode) +
      (negotiate.hashCode) +
      (formats.hashCode) +
      (aliases.hashCode);

  @override
  String toString() =>
      'MediaAliases[generation=$generation, negotiate=$negotiate, formats=$formats, aliases=$aliases]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'generation'] = this.generation;
    json[r'negotiate'] = this.negotiate;
    json[r'formats'] = this.formats;
    json[r'aliases'] = this.aliases;
    return json;
  }

  /// Returns a new [MediaAliases] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static MediaAliases? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "MediaAliases[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "MediaAliases[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return MediaAliases(
        generation: MediaAliasesGenerationEnum.fromJson(json[r'generation'])!,
        negotiate: mapValueOfType<bool>(json, r'negotiate')!,
        formats: MediaAliasesFormatsEnum.listFromJson(json[r'formats']),
        aliases: MediaAlias.listFromJson(json[r'aliases']),
      );
    }
    return null;
  }

  static List<MediaAliases> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <MediaAliases>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MediaAliases.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, MediaAliases> mapFromJson(dynamic json) {
    final map = <String, MediaAliases>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = MediaAliases.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of MediaAliases-objects as value to a dart map
  static Map<String, List<MediaAliases>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<MediaAliases>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = MediaAliases.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'generation',
    'negotiate',
    'formats',
    'aliases',
  };
}

class MediaAliasesGenerationEnum {
  /// Instantiate a new enum with the provided [value].
  const MediaAliasesGenerationEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const render = MediaAliasesGenerationEnum._(r'render');
  static const onDemand = MediaAliasesGenerationEnum._(r'on-demand');

  /// List of all possible values in this [enum][MediaAliasesGenerationEnum].
  static const values = <MediaAliasesGenerationEnum>[
    render,
    onDemand,
  ];

  static MediaAliasesGenerationEnum? fromJson(dynamic value) =>
      MediaAliasesGenerationEnumTypeTransformer().decode(value);

  static List<MediaAliasesGenerationEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <MediaAliasesGenerationEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MediaAliasesGenerationEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [MediaAliasesGenerationEnum] to String,
/// and [decode] dynamic data back to [MediaAliasesGenerationEnum].
class MediaAliasesGenerationEnumTypeTransformer {
  factory MediaAliasesGenerationEnumTypeTransformer() =>
      _instance ??= const MediaAliasesGenerationEnumTypeTransformer._();

  const MediaAliasesGenerationEnumTypeTransformer._();

  String encode(MediaAliasesGenerationEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a MediaAliasesGenerationEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  MediaAliasesGenerationEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'render':
          return MediaAliasesGenerationEnum.render;
        case r'on-demand':
          return MediaAliasesGenerationEnum.onDemand;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [MediaAliasesGenerationEnumTypeTransformer] instance.
  static MediaAliasesGenerationEnumTypeTransformer? _instance;
}

class MediaAliasesFormatsEnum {
  /// Instantiate a new enum with the provided [value].
  const MediaAliasesFormatsEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const webp = MediaAliasesFormatsEnum._(r'webp');
  static const avif = MediaAliasesFormatsEnum._(r'avif');

  /// List of all possible values in this [enum][MediaAliasesFormatsEnum].
  static const values = <MediaAliasesFormatsEnum>[
    webp,
    avif,
  ];

  static MediaAliasesFormatsEnum? fromJson(dynamic value) =>
      MediaAliasesFormatsEnumTypeTransformer().decode(value);

  static List<MediaAliasesFormatsEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <MediaAliasesFormatsEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MediaAliasesFormatsEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [MediaAliasesFormatsEnum] to String,
/// and [decode] dynamic data back to [MediaAliasesFormatsEnum].
class MediaAliasesFormatsEnumTypeTransformer {
  factory MediaAliasesFormatsEnumTypeTransformer() =>
      _instance ??= const MediaAliasesFormatsEnumTypeTransformer._();

  const MediaAliasesFormatsEnumTypeTransformer._();

  String encode(MediaAliasesFormatsEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a MediaAliasesFormatsEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  MediaAliasesFormatsEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'webp':
          return MediaAliasesFormatsEnum.webp;
        case r'avif':
          return MediaAliasesFormatsEnum.avif;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [MediaAliasesFormatsEnumTypeTransformer] instance.
  static MediaAliasesFormatsEnumTypeTransformer? _instance;
}
