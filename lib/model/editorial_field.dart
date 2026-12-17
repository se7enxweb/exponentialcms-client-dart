//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialField {
  /// Returns a new [EditorialField] instance.
  EditorialField({
    required this.identifier,
    this.value,
    this.format,
  });

  /// The attribute identifier.
  String identifier;

  /// The value in the string format of the datatype.
  String? value;

  /// Rich text only: TEXT or HTML.
  EditorialFieldFormatEnum? format;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialField &&
          other.identifier == identifier &&
          other.value == value &&
          other.format == format;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (identifier.hashCode) +
      (value == null ? 0 : value!.hashCode) +
      (format == null ? 0 : format!.hashCode);

  @override
  String toString() =>
      'EditorialField[identifier=$identifier, value=$value, format=$format]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'identifier'] = this.identifier;
    if (this.value != null) {
      json[r'value'] = this.value;
    } else {
      json[r'value'] = null;
    }
    if (this.format != null) {
      json[r'format'] = this.format;
    } else {
      json[r'format'] = null;
    }
    return json;
  }

  /// Returns a new [EditorialField] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialField? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialField[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialField[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialField(
        identifier: mapValueOfType<String>(json, r'identifier')!,
        value: mapValueOfType<String>(json, r'value'),
        format: EditorialFieldFormatEnum.fromJson(json[r'format']),
      );
    }
    return null;
  }

  static List<EditorialField> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialField>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialField.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialField> mapFromJson(dynamic json) {
    final map = <String, EditorialField>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialField.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialField-objects as value to a dart map
  static Map<String, List<EditorialField>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialField>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialField.listFromJson(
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
  };
}

/// Rich text only: TEXT or HTML.
class EditorialFieldFormatEnum {
  /// Instantiate a new enum with the provided [value].
  const EditorialFieldFormatEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const RAW = EditorialFieldFormatEnum._(r'RAW');
  static const TEXT = EditorialFieldFormatEnum._(r'TEXT');
  static const HTML = EditorialFieldFormatEnum._(r'HTML');

  /// List of all possible values in this [enum][EditorialFieldFormatEnum].
  static const values = <EditorialFieldFormatEnum>[
    RAW,
    TEXT,
    HTML,
  ];

  static EditorialFieldFormatEnum? fromJson(dynamic value) =>
      EditorialFieldFormatEnumTypeTransformer().decode(value);

  static List<EditorialFieldFormatEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialFieldFormatEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialFieldFormatEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [EditorialFieldFormatEnum] to String,
/// and [decode] dynamic data back to [EditorialFieldFormatEnum].
class EditorialFieldFormatEnumTypeTransformer {
  factory EditorialFieldFormatEnumTypeTransformer() =>
      _instance ??= const EditorialFieldFormatEnumTypeTransformer._();

  const EditorialFieldFormatEnumTypeTransformer._();

  String encode(EditorialFieldFormatEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a EditorialFieldFormatEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  EditorialFieldFormatEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'RAW':
          return EditorialFieldFormatEnum.RAW;
        case r'TEXT':
          return EditorialFieldFormatEnum.TEXT;
        case r'HTML':
          return EditorialFieldFormatEnum.HTML;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [EditorialFieldFormatEnumTypeTransformer] instance.
  static EditorialFieldFormatEnumTypeTransformer? _instance;
}
