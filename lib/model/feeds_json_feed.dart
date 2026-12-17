//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class FeedsJsonFeed {
  /// Returns a new [FeedsJsonFeed] instance.
  FeedsJsonFeed({
    required this.version,
    required this.title,
    required this.homePageUrl,
    required this.feedUrl,
    required this.description,
    this.items = const [],
  });

  FeedsJsonFeedVersionEnum version;

  String title;

  String? homePageUrl;

  String? feedUrl;

  String description;

  List<FeedsItem> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FeedsJsonFeed &&
          other.version == version &&
          other.title == title &&
          other.homePageUrl == homePageUrl &&
          other.feedUrl == feedUrl &&
          other.description == description &&
          _deepEquality.equals(other.items, items);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (version.hashCode) +
      (title.hashCode) +
      (homePageUrl == null ? 0 : homePageUrl!.hashCode) +
      (feedUrl == null ? 0 : feedUrl!.hashCode) +
      (description.hashCode) +
      (items.hashCode);

  @override
  String toString() =>
      'FeedsJsonFeed[version=$version, title=$title, homePageUrl=$homePageUrl, feedUrl=$feedUrl, description=$description, items=$items]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'version'] = this.version;
    json[r'title'] = this.title;
    if (this.homePageUrl != null) {
      json[r'home_page_url'] = this.homePageUrl;
    } else {
      json[r'home_page_url'] = null;
    }
    if (this.feedUrl != null) {
      json[r'feed_url'] = this.feedUrl;
    } else {
      json[r'feed_url'] = null;
    }
    json[r'description'] = this.description;
    json[r'items'] = this.items;
    return json;
  }

  /// Returns a new [FeedsJsonFeed] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static FeedsJsonFeed? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "FeedsJsonFeed[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "FeedsJsonFeed[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return FeedsJsonFeed(
        version: FeedsJsonFeedVersionEnum.fromJson(json[r'version'])!,
        title: mapValueOfType<String>(json, r'title')!,
        homePageUrl: mapValueOfType<String>(json, r'home_page_url'),
        feedUrl: mapValueOfType<String>(json, r'feed_url'),
        description: mapValueOfType<String>(json, r'description')!,
        items: FeedsItem.listFromJson(json[r'items']),
      );
    }
    return null;
  }

  static List<FeedsJsonFeed> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <FeedsJsonFeed>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = FeedsJsonFeed.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, FeedsJsonFeed> mapFromJson(dynamic json) {
    final map = <String, FeedsJsonFeed>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = FeedsJsonFeed.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of FeedsJsonFeed-objects as value to a dart map
  static Map<String, List<FeedsJsonFeed>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<FeedsJsonFeed>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = FeedsJsonFeed.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'version',
    'title',
    'home_page_url',
    'feed_url',
    'description',
    'items',
  };
}

class FeedsJsonFeedVersionEnum {
  /// Instantiate a new enum with the provided [value].
  const FeedsJsonFeedVersionEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const httpsColonSlashSlashJsonfeedPeriodOrgSlashVersionSlash1Period1 =
      FeedsJsonFeedVersionEnum._(r'https://jsonfeed.org/version/1.1');

  /// List of all possible values in this [enum][FeedsJsonFeedVersionEnum].
  static const values = <FeedsJsonFeedVersionEnum>[
    httpsColonSlashSlashJsonfeedPeriodOrgSlashVersionSlash1Period1,
  ];

  static FeedsJsonFeedVersionEnum? fromJson(dynamic value) =>
      FeedsJsonFeedVersionEnumTypeTransformer().decode(value);

  static List<FeedsJsonFeedVersionEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <FeedsJsonFeedVersionEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = FeedsJsonFeedVersionEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [FeedsJsonFeedVersionEnum] to String,
/// and [decode] dynamic data back to [FeedsJsonFeedVersionEnum].
class FeedsJsonFeedVersionEnumTypeTransformer {
  factory FeedsJsonFeedVersionEnumTypeTransformer() =>
      _instance ??= const FeedsJsonFeedVersionEnumTypeTransformer._();

  const FeedsJsonFeedVersionEnumTypeTransformer._();

  String encode(FeedsJsonFeedVersionEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a FeedsJsonFeedVersionEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  FeedsJsonFeedVersionEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'https://jsonfeed.org/version/1.1':
          return FeedsJsonFeedVersionEnum
              .httpsColonSlashSlashJsonfeedPeriodOrgSlashVersionSlash1Period1;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [FeedsJsonFeedVersionEnumTypeTransformer] instance.
  static FeedsJsonFeedVersionEnumTypeTransformer? _instance;
}
