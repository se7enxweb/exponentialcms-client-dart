//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class MailpreferencesCategory {
  /// Returns a new [MailpreferencesCategory] instance.
  MailpreferencesCategory({
    required this.identifier,
    required this.name,
    required this.description,
    required this.essential,
    required this.state,
    required this.frequency,
    this.frequencies = const [],
    required this.doubleOptIn,
  });

  String identifier;

  String name;

  String description;

  /// Always on (security, orders ...).
  bool essential;

  /// pending: a double opt-in waits for its confirmation mail.
  MailpreferencesCategoryStateEnum state;

  String frequency;

  List<MailpreferencesCategoryFrequenciesEnum> frequencies;

  bool doubleOptIn;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MailpreferencesCategory &&
          other.identifier == identifier &&
          other.name == name &&
          other.description == description &&
          other.essential == essential &&
          other.state == state &&
          other.frequency == frequency &&
          _deepEquality.equals(other.frequencies, frequencies) &&
          other.doubleOptIn == doubleOptIn;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (identifier.hashCode) +
      (name.hashCode) +
      (description.hashCode) +
      (essential.hashCode) +
      (state.hashCode) +
      (frequency.hashCode) +
      (frequencies.hashCode) +
      (doubleOptIn.hashCode);

  @override
  String toString() =>
      'MailpreferencesCategory[identifier=$identifier, name=$name, description=$description, essential=$essential, state=$state, frequency=$frequency, frequencies=$frequencies, doubleOptIn=$doubleOptIn]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'identifier'] = this.identifier;
    json[r'name'] = this.name;
    json[r'description'] = this.description;
    json[r'essential'] = this.essential;
    json[r'state'] = this.state;
    json[r'frequency'] = this.frequency;
    json[r'frequencies'] = this.frequencies;
    json[r'doubleOptIn'] = this.doubleOptIn;
    return json;
  }

  /// Returns a new [MailpreferencesCategory] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static MailpreferencesCategory? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "MailpreferencesCategory[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "MailpreferencesCategory[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return MailpreferencesCategory(
        identifier: mapValueOfType<String>(json, r'identifier')!,
        name: mapValueOfType<String>(json, r'name')!,
        description: mapValueOfType<String>(json, r'description')!,
        essential: mapValueOfType<bool>(json, r'essential')!,
        state: MailpreferencesCategoryStateEnum.fromJson(json[r'state'])!,
        frequency: mapValueOfType<String>(json, r'frequency')!,
        frequencies: MailpreferencesCategoryFrequenciesEnum.listFromJson(
            json[r'frequencies']),
        doubleOptIn: mapValueOfType<bool>(json, r'doubleOptIn')!,
      );
    }
    return null;
  }

  static List<MailpreferencesCategory> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <MailpreferencesCategory>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MailpreferencesCategory.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, MailpreferencesCategory> mapFromJson(dynamic json) {
    final map = <String, MailpreferencesCategory>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = MailpreferencesCategory.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of MailpreferencesCategory-objects as value to a dart map
  static Map<String, List<MailpreferencesCategory>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<MailpreferencesCategory>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = MailpreferencesCategory.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'identifier',
    'name',
    'description',
    'essential',
    'state',
    'frequency',
    'frequencies',
    'doubleOptIn',
  };
}

/// pending: a double opt-in waits for its confirmation mail.
class MailpreferencesCategoryStateEnum {
  /// Instantiate a new enum with the provided [value].
  const MailpreferencesCategoryStateEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const on_ = MailpreferencesCategoryStateEnum._(r'on');
  static const off = MailpreferencesCategoryStateEnum._(r'off');
  static const pending = MailpreferencesCategoryStateEnum._(r'pending');

  /// List of all possible values in this [enum][MailpreferencesCategoryStateEnum].
  static const values = <MailpreferencesCategoryStateEnum>[
    on_,
    off,
    pending,
  ];

  static MailpreferencesCategoryStateEnum? fromJson(dynamic value) =>
      MailpreferencesCategoryStateEnumTypeTransformer().decode(value);

  static List<MailpreferencesCategoryStateEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <MailpreferencesCategoryStateEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MailpreferencesCategoryStateEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [MailpreferencesCategoryStateEnum] to String,
/// and [decode] dynamic data back to [MailpreferencesCategoryStateEnum].
class MailpreferencesCategoryStateEnumTypeTransformer {
  factory MailpreferencesCategoryStateEnumTypeTransformer() =>
      _instance ??= const MailpreferencesCategoryStateEnumTypeTransformer._();

  const MailpreferencesCategoryStateEnumTypeTransformer._();

  String encode(MailpreferencesCategoryStateEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a MailpreferencesCategoryStateEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  MailpreferencesCategoryStateEnum? decode(dynamic data,
      {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'on':
          return MailpreferencesCategoryStateEnum.on_;
        case r'off':
          return MailpreferencesCategoryStateEnum.off;
        case r'pending':
          return MailpreferencesCategoryStateEnum.pending;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [MailpreferencesCategoryStateEnumTypeTransformer] instance.
  static MailpreferencesCategoryStateEnumTypeTransformer? _instance;
}

class MailpreferencesCategoryFrequenciesEnum {
  /// Instantiate a new enum with the provided [value].
  const MailpreferencesCategoryFrequenciesEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const immediate =
      MailpreferencesCategoryFrequenciesEnum._(r'immediate');
  static const daily = MailpreferencesCategoryFrequenciesEnum._(r'daily');
  static const weekly = MailpreferencesCategoryFrequenciesEnum._(r'weekly');

  /// List of all possible values in this [enum][MailpreferencesCategoryFrequenciesEnum].
  static const values = <MailpreferencesCategoryFrequenciesEnum>[
    immediate,
    daily,
    weekly,
  ];

  static MailpreferencesCategoryFrequenciesEnum? fromJson(dynamic value) =>
      MailpreferencesCategoryFrequenciesEnumTypeTransformer().decode(value);

  static List<MailpreferencesCategoryFrequenciesEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <MailpreferencesCategoryFrequenciesEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MailpreferencesCategoryFrequenciesEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [MailpreferencesCategoryFrequenciesEnum] to String,
/// and [decode] dynamic data back to [MailpreferencesCategoryFrequenciesEnum].
class MailpreferencesCategoryFrequenciesEnumTypeTransformer {
  factory MailpreferencesCategoryFrequenciesEnumTypeTransformer() =>
      _instance ??=
          const MailpreferencesCategoryFrequenciesEnumTypeTransformer._();

  const MailpreferencesCategoryFrequenciesEnumTypeTransformer._();

  String encode(MailpreferencesCategoryFrequenciesEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a MailpreferencesCategoryFrequenciesEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  MailpreferencesCategoryFrequenciesEnum? decode(dynamic data,
      {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'immediate':
          return MailpreferencesCategoryFrequenciesEnum.immediate;
        case r'daily':
          return MailpreferencesCategoryFrequenciesEnum.daily;
        case r'weekly':
          return MailpreferencesCategoryFrequenciesEnum.weekly;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [MailpreferencesCategoryFrequenciesEnumTypeTransformer] instance.
  static MailpreferencesCategoryFrequenciesEnumTypeTransformer? _instance;
}
