//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialFormField {
  /// Returns a new [EditorialFormField] instance.
  EditorialFormField({
    required this.id,
    required this.classAttributeId,
    required this.identifier,
    required this.name,
    required this.description,
    required this.datatype,
    required this.category,
    required this.required_,
    required this.informationCollector,
    required this.canTranslate,
    required this.groupedInput,
    required this.hidden,
    required this.dataText,
    required this.dataInt,
    required this.dataFloat,
    required this.account,
    required this.settings,
    required this.state,
  });

  int id;

  int classAttributeId;

  String identifier;

  /// The class attribute's name in the site's locale.
  String name;

  String description;

  String datatype;

  /// The class attribute's category (empty: the default one).
  String category;

  bool required_;

  bool informationCollector;

  bool canTranslate;

  /// The datatype's edit template has several inputs (a fieldset with a legend).
  bool groupedInput;

  /// graphql.ini hides the field: no value is answered, and a client leaves the form to the PHP design.
  bool hidden;

  String? dataText;

  int? dataInt;

  num? dataFloat;

  EditorialFormFieldAccount account;

  EditorialFormFieldSettings settings;

  /// What the datatype's edit template reads beyond the stored columns (expApiFormFieldState); null: the datatype answers none.
  Object? state;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialFormField &&
          other.id == id &&
          other.classAttributeId == classAttributeId &&
          other.identifier == identifier &&
          other.name == name &&
          other.description == description &&
          other.datatype == datatype &&
          other.category == category &&
          other.required_ == required_ &&
          other.informationCollector == informationCollector &&
          other.canTranslate == canTranslate &&
          other.groupedInput == groupedInput &&
          other.hidden == hidden &&
          other.dataText == dataText &&
          other.dataInt == dataInt &&
          other.dataFloat == dataFloat &&
          other.account == account &&
          other.settings == settings &&
          other.state == state;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (classAttributeId.hashCode) +
      (identifier.hashCode) +
      (name.hashCode) +
      (description.hashCode) +
      (datatype.hashCode) +
      (category.hashCode) +
      (required_.hashCode) +
      (informationCollector.hashCode) +
      (canTranslate.hashCode) +
      (groupedInput.hashCode) +
      (hidden.hashCode) +
      (dataText == null ? 0 : dataText!.hashCode) +
      (dataInt == null ? 0 : dataInt!.hashCode) +
      (dataFloat == null ? 0 : dataFloat!.hashCode) +
      (account.hashCode) +
      (settings.hashCode) +
      (state == null ? 0 : state!.hashCode);

  @override
  String toString() =>
      'EditorialFormField[id=$id, classAttributeId=$classAttributeId, identifier=$identifier, name=$name, description=$description, datatype=$datatype, category=$category, required_=$required_, informationCollector=$informationCollector, canTranslate=$canTranslate, groupedInput=$groupedInput, hidden=$hidden, dataText=$dataText, dataInt=$dataInt, dataFloat=$dataFloat, account=$account, settings=$settings, state=$state]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'classAttributeId'] = this.classAttributeId;
    json[r'identifier'] = this.identifier;
    json[r'name'] = this.name;
    json[r'description'] = this.description;
    json[r'datatype'] = this.datatype;
    json[r'category'] = this.category;
    json[r'required'] = this.required_;
    json[r'informationCollector'] = this.informationCollector;
    json[r'canTranslate'] = this.canTranslate;
    json[r'groupedInput'] = this.groupedInput;
    json[r'hidden'] = this.hidden;
    if (this.dataText != null) {
      json[r'dataText'] = this.dataText;
    } else {
      json[r'dataText'] = null;
    }
    if (this.dataInt != null) {
      json[r'dataInt'] = this.dataInt;
    } else {
      json[r'dataInt'] = null;
    }
    if (this.dataFloat != null) {
      json[r'dataFloat'] = this.dataFloat;
    } else {
      json[r'dataFloat'] = null;
    }
    json[r'account'] = this.account;
    json[r'settings'] = this.settings;
    if (this.state != null) {
      json[r'state'] = this.state;
    } else {
      json[r'state'] = null;
    }
    return json;
  }

  /// Returns a new [EditorialFormField] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialFormField? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialFormField[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialFormField[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialFormField(
        id: mapValueOfType<int>(json, r'id')!,
        classAttributeId: mapValueOfType<int>(json, r'classAttributeId')!,
        identifier: mapValueOfType<String>(json, r'identifier')!,
        name: mapValueOfType<String>(json, r'name')!,
        description: mapValueOfType<String>(json, r'description')!,
        datatype: mapValueOfType<String>(json, r'datatype')!,
        category: mapValueOfType<String>(json, r'category')!,
        required_: mapValueOfType<bool>(json, r'required')!,
        informationCollector:
            mapValueOfType<bool>(json, r'informationCollector')!,
        canTranslate: mapValueOfType<bool>(json, r'canTranslate')!,
        groupedInput: mapValueOfType<bool>(json, r'groupedInput')!,
        hidden: mapValueOfType<bool>(json, r'hidden')!,
        dataText: mapValueOfType<String>(json, r'dataText'),
        dataInt: mapValueOfType<int>(json, r'dataInt'),
        dataFloat: json[r'dataFloat'] == null
            ? null
            : num.parse('${json[r'dataFloat']}'),
        account: EditorialFormFieldAccount.fromJson(json[r'account'])!,
        settings: EditorialFormFieldSettings.fromJson(json[r'settings'])!,
        state: mapValueOfType<Object>(json, r'state'),
      );
    }
    return null;
  }

  static List<EditorialFormField> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialFormField>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialFormField.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialFormField> mapFromJson(dynamic json) {
    final map = <String, EditorialFormField>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialFormField.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialFormField-objects as value to a dart map
  static Map<String, List<EditorialFormField>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialFormField>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialFormField.listFromJson(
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
    'classAttributeId',
    'identifier',
    'name',
    'description',
    'datatype',
    'category',
    'required',
    'informationCollector',
    'canTranslate',
    'groupedInput',
    'hidden',
    'dataText',
    'dataInt',
    'dataFloat',
    'account',
    'settings',
    'state',
  };
}
