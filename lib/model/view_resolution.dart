//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ViewResolution {
  /// Returns a new [ViewResolution] instance.
  ViewResolution({
    required this.path,
    required this.kind,
    required this.status,
    required this.location,
    required this.siteaccess,
    required this.node,
    required this.viewMode,
    required this.overrideRule,
    required this.template,
    required this.viewParameters,
    this.kernelError,
  });

  /// The address asked for, normalized, without its view parameters; for nodeId the address of the location.
  String path;

  ViewResolutionKindEnum kind;

  /// The HTTP status the site answers: 200, 301, 302, 303, 307, 308, 403 or 404.
  int status;

  /// redirect: the target, an address of the site (leading slash, with the view parameters) or a full URL.
  String? location;

  /// The siteaccess the answer was made in (its aliases, override.ini and designs).
  String siteaccess;

  ViewNode? node;

  String viewMode;

  ViewOverride? overrideRule;

  ViewTemplate? template;

  /// The view parameters of the address, /(offset)/10 as {\"offset\":10}.
  Object viewParameters;

  /// The kernel error the site shows for the address (eZError kernel numbers), so a front end can draw the same error page: 1 access denied (forbidden), 3 not available (no such location), 20 module not found (nothing at the address; the site names the first part of the address). Null for content, redirects, modules, and the notFound answers the site does not show as one of these (a hidden location, a class the contract does not show).
  int? kernelError;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ViewResolution &&
          other.path == path &&
          other.kind == kind &&
          other.status == status &&
          other.location == location &&
          other.siteaccess == siteaccess &&
          other.node == node &&
          other.viewMode == viewMode &&
          other.overrideRule == overrideRule &&
          other.template == template &&
          other.viewParameters == viewParameters &&
          other.kernelError == kernelError;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (path.hashCode) +
      (kind.hashCode) +
      (status.hashCode) +
      (location == null ? 0 : location!.hashCode) +
      (siteaccess.hashCode) +
      (node == null ? 0 : node!.hashCode) +
      (viewMode.hashCode) +
      (overrideRule == null ? 0 : overrideRule!.hashCode) +
      (template == null ? 0 : template!.hashCode) +
      (viewParameters.hashCode) +
      (kernelError == null ? 0 : kernelError!.hashCode);

  @override
  String toString() =>
      'ViewResolution[path=$path, kind=$kind, status=$status, location=$location, siteaccess=$siteaccess, node=$node, viewMode=$viewMode, overrideRule=$overrideRule, template=$template, viewParameters=$viewParameters, kernelError=$kernelError]';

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
    json[r'siteaccess'] = this.siteaccess;
    if (this.node != null) {
      json[r'node'] = this.node;
    } else {
      json[r'node'] = null;
    }
    json[r'viewMode'] = this.viewMode;
    if (this.overrideRule != null) {
      json[r'override'] = this.overrideRule;
    } else {
      json[r'override'] = null;
    }
    if (this.template != null) {
      json[r'template'] = this.template;
    } else {
      json[r'template'] = null;
    }
    json[r'viewParameters'] = this.viewParameters;
    if (this.kernelError != null) {
      json[r'kernelError'] = this.kernelError;
    } else {
      json[r'kernelError'] = null;
    }
    return json;
  }

  /// Returns a new [ViewResolution] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ViewResolution? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ViewResolution[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ViewResolution[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ViewResolution(
        path: mapValueOfType<String>(json, r'path')!,
        kind: ViewResolutionKindEnum.fromJson(json[r'kind'])!,
        status: mapValueOfType<int>(json, r'status')!,
        location: mapValueOfType<String>(json, r'location'),
        siteaccess: mapValueOfType<String>(json, r'siteaccess')!,
        node: ViewNode.fromJson(json[r'node']),
        viewMode: mapValueOfType<String>(json, r'viewMode')!,
        overrideRule: ViewOverride.fromJson(json[r'override']),
        template: ViewTemplate.fromJson(json[r'template']),
        viewParameters: mapValueOfType<Object>(json, r'viewParameters')!,
        kernelError: mapValueOfType<int>(json, r'kernelError'),
      );
    }
    return null;
  }

  static List<ViewResolution> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ViewResolution>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ViewResolution.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ViewResolution> mapFromJson(dynamic json) {
    final map = <String, ViewResolution>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ViewResolution.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ViewResolution-objects as value to a dart map
  static Map<String, List<ViewResolution>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ViewResolution>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ViewResolution.listFromJson(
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
    'siteaccess',
    'node',
    'viewMode',
    'override',
    'template',
    'viewParameters',
  };
}

class ViewResolutionKindEnum {
  /// Instantiate a new enum with the provided [value].
  const ViewResolutionKindEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const content = ViewResolutionKindEnum._(r'content');
  static const redirect = ViewResolutionKindEnum._(r'redirect');
  static const module = ViewResolutionKindEnum._(r'module');
  static const forbidden = ViewResolutionKindEnum._(r'forbidden');
  static const notFound = ViewResolutionKindEnum._(r'notFound');

  /// List of all possible values in this [enum][ViewResolutionKindEnum].
  static const values = <ViewResolutionKindEnum>[
    content,
    redirect,
    module,
    forbidden,
    notFound,
  ];

  static ViewResolutionKindEnum? fromJson(dynamic value) =>
      ViewResolutionKindEnumTypeTransformer().decode(value);

  static List<ViewResolutionKindEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ViewResolutionKindEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ViewResolutionKindEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ViewResolutionKindEnum] to String,
/// and [decode] dynamic data back to [ViewResolutionKindEnum].
class ViewResolutionKindEnumTypeTransformer {
  factory ViewResolutionKindEnumTypeTransformer() =>
      _instance ??= const ViewResolutionKindEnumTypeTransformer._();

  const ViewResolutionKindEnumTypeTransformer._();

  String encode(ViewResolutionKindEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a ViewResolutionKindEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ViewResolutionKindEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'content':
          return ViewResolutionKindEnum.content;
        case r'redirect':
          return ViewResolutionKindEnum.redirect;
        case r'module':
          return ViewResolutionKindEnum.module;
        case r'forbidden':
          return ViewResolutionKindEnum.forbidden;
        case r'notFound':
          return ViewResolutionKindEnum.notFound;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ViewResolutionKindEnumTypeTransformer] instance.
  static ViewResolutionKindEnumTypeTransformer? _instance;
}
