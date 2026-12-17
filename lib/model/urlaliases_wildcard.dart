//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class UrlaliasesWildcard {
  /// Returns a new [UrlaliasesWildcard] instance.
  UrlaliasesWildcard({
    required this.id,
    required this.source_,
    required this.destination,
    required this.kind,
    required this.temporary,
  });

  int id;

  /// * is any text.
  String source_;

  /// {n} is the text of the n-th *.
  String destination;

  UrlaliasesWildcardKindEnum kind;

  /// A redirect with 302 instead of 301.
  bool temporary;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UrlaliasesWildcard &&
          other.id == id &&
          other.source_ == source_ &&
          other.destination == destination &&
          other.kind == kind &&
          other.temporary == temporary;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (source_.hashCode) +
      (destination.hashCode) +
      (kind.hashCode) +
      (temporary.hashCode);

  @override
  String toString() =>
      'UrlaliasesWildcard[id=$id, source_=$source_, destination=$destination, kind=$kind, temporary=$temporary]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'source'] = this.source_;
    json[r'destination'] = this.destination;
    json[r'kind'] = this.kind;
    json[r'temporary'] = this.temporary;
    return json;
  }

  /// Returns a new [UrlaliasesWildcard] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static UrlaliasesWildcard? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "UrlaliasesWildcard[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "UrlaliasesWildcard[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return UrlaliasesWildcard(
        id: mapValueOfType<int>(json, r'id')!,
        source_: mapValueOfType<String>(json, r'source')!,
        destination: mapValueOfType<String>(json, r'destination')!,
        kind: UrlaliasesWildcardKindEnum.fromJson(json[r'kind'])!,
        temporary: mapValueOfType<bool>(json, r'temporary')!,
      );
    }
    return null;
  }

  static List<UrlaliasesWildcard> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <UrlaliasesWildcard>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UrlaliasesWildcard.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, UrlaliasesWildcard> mapFromJson(dynamic json) {
    final map = <String, UrlaliasesWildcard>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = UrlaliasesWildcard.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of UrlaliasesWildcard-objects as value to a dart map
  static Map<String, List<UrlaliasesWildcard>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<UrlaliasesWildcard>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = UrlaliasesWildcard.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'source',
    'destination',
    'kind',
    'temporary',
  };
}

class UrlaliasesWildcardKindEnum {
  /// Instantiate a new enum with the provided [value].
  const UrlaliasesWildcardKindEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const redirect = UrlaliasesWildcardKindEnum._(r'redirect');
  static const direct = UrlaliasesWildcardKindEnum._(r'direct');

  /// List of all possible values in this [enum][UrlaliasesWildcardKindEnum].
  static const values = <UrlaliasesWildcardKindEnum>[
    redirect,
    direct,
  ];

  static UrlaliasesWildcardKindEnum? fromJson(dynamic value) =>
      UrlaliasesWildcardKindEnumTypeTransformer().decode(value);

  static List<UrlaliasesWildcardKindEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <UrlaliasesWildcardKindEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UrlaliasesWildcardKindEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [UrlaliasesWildcardKindEnum] to String,
/// and [decode] dynamic data back to [UrlaliasesWildcardKindEnum].
class UrlaliasesWildcardKindEnumTypeTransformer {
  factory UrlaliasesWildcardKindEnumTypeTransformer() =>
      _instance ??= const UrlaliasesWildcardKindEnumTypeTransformer._();

  const UrlaliasesWildcardKindEnumTypeTransformer._();

  String encode(UrlaliasesWildcardKindEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a UrlaliasesWildcardKindEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  UrlaliasesWildcardKindEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'redirect':
          return UrlaliasesWildcardKindEnum.redirect;
        case r'direct':
          return UrlaliasesWildcardKindEnum.direct;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [UrlaliasesWildcardKindEnumTypeTransformer] instance.
  static UrlaliasesWildcardKindEnumTypeTransformer? _instance;
}
