//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class HealthStatus {
  /// Returns a new [HealthStatus] instance.
  HealthStatus({
    required this.status,
    required this.kernel,
    required this.php,
    required this.siteaccess,
    required this.api,
    required this.hashes,
    this.extensions = const [],
    required this.queue,
    this.webhooks = const [],
    required this.search,
    this.checks = const [],
  });

  HealthStatusStatusEnum status;

  String kernel;

  String php;

  String siteaccess;

  HealthStatusApi api;

  HealthStatusHashes hashes;

  List<HealthExtension> extensions;

  HealthStatusQueue queue;

  List<HealthWebhook> webhooks;

  HealthStatusSearch search;

  List<HealthCheck> checks;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HealthStatus &&
          other.status == status &&
          other.kernel == kernel &&
          other.php == php &&
          other.siteaccess == siteaccess &&
          other.api == api &&
          other.hashes == hashes &&
          _deepEquality.equals(other.extensions, extensions) &&
          other.queue == queue &&
          _deepEquality.equals(other.webhooks, webhooks) &&
          other.search == search &&
          _deepEquality.equals(other.checks, checks);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (status.hashCode) +
      (kernel.hashCode) +
      (php.hashCode) +
      (siteaccess.hashCode) +
      (api.hashCode) +
      (hashes.hashCode) +
      (extensions.hashCode) +
      (queue.hashCode) +
      (webhooks.hashCode) +
      (search.hashCode) +
      (checks.hashCode);

  @override
  String toString() =>
      'HealthStatus[status=$status, kernel=$kernel, php=$php, siteaccess=$siteaccess, api=$api, hashes=$hashes, extensions=$extensions, queue=$queue, webhooks=$webhooks, search=$search, checks=$checks]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'status'] = this.status;
    json[r'kernel'] = this.kernel;
    json[r'php'] = this.php;
    json[r'siteaccess'] = this.siteaccess;
    json[r'api'] = this.api;
    json[r'hashes'] = this.hashes;
    json[r'extensions'] = this.extensions;
    json[r'queue'] = this.queue;
    json[r'webhooks'] = this.webhooks;
    json[r'search'] = this.search;
    json[r'checks'] = this.checks;
    return json;
  }

  /// Returns a new [HealthStatus] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static HealthStatus? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "HealthStatus[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "HealthStatus[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return HealthStatus(
        status: HealthStatusStatusEnum.fromJson(json[r'status'])!,
        kernel: mapValueOfType<String>(json, r'kernel')!,
        php: mapValueOfType<String>(json, r'php')!,
        siteaccess: mapValueOfType<String>(json, r'siteaccess')!,
        api: HealthStatusApi.fromJson(json[r'api'])!,
        hashes: HealthStatusHashes.fromJson(json[r'hashes'])!,
        extensions: HealthExtension.listFromJson(json[r'extensions']),
        queue: HealthStatusQueue.fromJson(json[r'queue'])!,
        webhooks: HealthWebhook.listFromJson(json[r'webhooks']),
        search: HealthStatusSearch.fromJson(json[r'search'])!,
        checks: HealthCheck.listFromJson(json[r'checks']),
      );
    }
    return null;
  }

  static List<HealthStatus> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <HealthStatus>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = HealthStatus.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, HealthStatus> mapFromJson(dynamic json) {
    final map = <String, HealthStatus>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = HealthStatus.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of HealthStatus-objects as value to a dart map
  static Map<String, List<HealthStatus>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<HealthStatus>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = HealthStatus.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'status',
    'kernel',
    'php',
    'siteaccess',
    'api',
    'hashes',
    'extensions',
    'queue',
    'webhooks',
    'search',
    'checks',
  };
}

class HealthStatusStatusEnum {
  /// Instantiate a new enum with the provided [value].
  const HealthStatusStatusEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const ok = HealthStatusStatusEnum._(r'ok');
  static const down = HealthStatusStatusEnum._(r'down');

  /// List of all possible values in this [enum][HealthStatusStatusEnum].
  static const values = <HealthStatusStatusEnum>[
    ok,
    down,
  ];

  static HealthStatusStatusEnum? fromJson(dynamic value) =>
      HealthStatusStatusEnumTypeTransformer().decode(value);

  static List<HealthStatusStatusEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <HealthStatusStatusEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = HealthStatusStatusEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [HealthStatusStatusEnum] to String,
/// and [decode] dynamic data back to [HealthStatusStatusEnum].
class HealthStatusStatusEnumTypeTransformer {
  factory HealthStatusStatusEnumTypeTransformer() =>
      _instance ??= const HealthStatusStatusEnumTypeTransformer._();

  const HealthStatusStatusEnumTypeTransformer._();

  String encode(HealthStatusStatusEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a HealthStatusStatusEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  HealthStatusStatusEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'ok':
          return HealthStatusStatusEnum.ok;
        case r'down':
          return HealthStatusStatusEnum.down;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [HealthStatusStatusEnumTypeTransformer] instance.
  static HealthStatusStatusEnumTypeTransformer? _instance;
}
