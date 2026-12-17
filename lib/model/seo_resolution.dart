//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class SeoResolution {
  /// Returns a new [SeoResolution] instance.
  SeoResolution({
    required this.path,
    required this.kind,
    required this.status,
    required this.location,
    required this.nodeId,
    required this.contentId,
    required this.classIdentifier,
    required this.canonical,
    this.kernelError,
  });

  /// The address asked for, normalized.
  String path;

  SeoResolutionKindEnum kind;

  /// The HTTP status the site answers: 200, 301, 302, 303, 307, 308, 403 or 404.
  int status;

  /// redirect: the target, an address of the site (leading slash) or a full URL.
  String? location;

  int? nodeId;

  int? contentId;

  String? classIdentifier;

  /// content: the main address of the location (leading slash).
  String? canonical;

  /// The kernel error the site shows for the address (eZError kernel numbers): 1 access denied (forbidden), 3 not available (no such location), 20 module not found (nothing at the address); null for every other answer.
  int? kernelError;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SeoResolution &&
          other.path == path &&
          other.kind == kind &&
          other.status == status &&
          other.location == location &&
          other.nodeId == nodeId &&
          other.contentId == contentId &&
          other.classIdentifier == classIdentifier &&
          other.canonical == canonical &&
          other.kernelError == kernelError;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (path.hashCode) +
      (kind.hashCode) +
      (status.hashCode) +
      (location == null ? 0 : location!.hashCode) +
      (nodeId == null ? 0 : nodeId!.hashCode) +
      (contentId == null ? 0 : contentId!.hashCode) +
      (classIdentifier == null ? 0 : classIdentifier!.hashCode) +
      (canonical == null ? 0 : canonical!.hashCode) +
      (kernelError == null ? 0 : kernelError!.hashCode);

  @override
  String toString() =>
      'SeoResolution[path=$path, kind=$kind, status=$status, location=$location, nodeId=$nodeId, contentId=$contentId, classIdentifier=$classIdentifier, canonical=$canonical, kernelError=$kernelError]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'path'] = this.path;
    json[r'kind'] = this.kind;
    json[r'status'] = this.status;
    if (this.location != null) {
      json[r'location'] = this.location;
    } else {
      json[r'location'] = null;
    }
    if (this.nodeId != null) {
      json[r'nodeId'] = this.nodeId;
    } else {
      json[r'nodeId'] = null;
    }
    if (this.contentId != null) {
      json[r'contentId'] = this.contentId;
    } else {
      json[r'contentId'] = null;
    }
    if (this.classIdentifier != null) {
      json[r'classIdentifier'] = this.classIdentifier;
    } else {
      json[r'classIdentifier'] = null;
    }
    if (this.canonical != null) {
      json[r'canonical'] = this.canonical;
    } else {
      json[r'canonical'] = null;
    }
    if (this.kernelError != null) {
      json[r'kernelError'] = this.kernelError;
    } else {
      json[r'kernelError'] = null;
    }
    return json;
  }

  /// Returns a new [SeoResolution] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SeoResolution? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "SeoResolution[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "SeoResolution[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SeoResolution(
        path: mapValueOfType<String>(json, r'path')!,
        kind: SeoResolutionKindEnum.fromJson(json[r'kind'])!,
        status: mapValueOfType<int>(json, r'status')!,
        location: mapValueOfType<String>(json, r'location'),
        nodeId: mapValueOfType<int>(json, r'nodeId'),
        contentId: mapValueOfType<int>(json, r'contentId'),
        classIdentifier: mapValueOfType<String>(json, r'classIdentifier'),
        canonical: mapValueOfType<String>(json, r'canonical'),
        kernelError: mapValueOfType<int>(json, r'kernelError'),
      );
    }
    return null;
  }

  static List<SeoResolution> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <SeoResolution>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SeoResolution.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SeoResolution> mapFromJson(dynamic json) {
    final map = <String, SeoResolution>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SeoResolution.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SeoResolution-objects as value to a dart map
  static Map<String, List<SeoResolution>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<SeoResolution>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SeoResolution.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'path',
    'kind',
    'status',
    'location',
    'nodeId',
    'contentId',
    'classIdentifier',
    'canonical',
  };
}

class SeoResolutionKindEnum {
  /// Instantiate a new enum with the provided [value].
  const SeoResolutionKindEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const content = SeoResolutionKindEnum._(r'content');
  static const redirect = SeoResolutionKindEnum._(r'redirect');
  static const module = SeoResolutionKindEnum._(r'module');
  static const forbidden = SeoResolutionKindEnum._(r'forbidden');
  static const notFound = SeoResolutionKindEnum._(r'notFound');

  /// List of all possible values in this [enum][SeoResolutionKindEnum].
  static const values = <SeoResolutionKindEnum>[
    content,
    redirect,
    module,
    forbidden,
    notFound,
  ];

  static SeoResolutionKindEnum? fromJson(dynamic value) =>
      SeoResolutionKindEnumTypeTransformer().decode(value);

  static List<SeoResolutionKindEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <SeoResolutionKindEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SeoResolutionKindEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [SeoResolutionKindEnum] to String,
/// and [decode] dynamic data back to [SeoResolutionKindEnum].
class SeoResolutionKindEnumTypeTransformer {
  factory SeoResolutionKindEnumTypeTransformer() =>
      _instance ??= const SeoResolutionKindEnumTypeTransformer._();

  const SeoResolutionKindEnumTypeTransformer._();

  String encode(SeoResolutionKindEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a SeoResolutionKindEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  SeoResolutionKindEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'content':
          return SeoResolutionKindEnum.content;
        case r'redirect':
          return SeoResolutionKindEnum.redirect;
        case r'module':
          return SeoResolutionKindEnum.module;
        case r'forbidden':
          return SeoResolutionKindEnum.forbidden;
        case r'notFound':
          return SeoResolutionKindEnum.notFound;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [SeoResolutionKindEnumTypeTransformer] instance.
  static SeoResolutionKindEnumTypeTransformer? _instance;
}
