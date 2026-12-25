//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class OperationProblem {
  /// Returns a new [OperationProblem] instance.
  OperationProblem({
    required this.type,
    required this.title,
    required this.status,
    this.detail,
    required this.code,
    this.requestId,
    this.errors = const [],
    this.currentVersion,
  });

  String type;

  String title;

  int status;

  String? detail;

  OperationProblemCodeEnum code;

  String? requestId;

  /// With code invalid (and some others): what failed, as sentences or as field and message.
  List<OperationProblemErrorsInner> errors;

  /// With code conflict of a publish with expectedVersion: the version published now.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? currentVersion;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OperationProblem &&
          other.type == type &&
          other.title == title &&
          other.status == status &&
          other.detail == detail &&
          other.code == code &&
          other.requestId == requestId &&
          _deepEquality.equals(other.errors, errors) &&
          other.currentVersion == currentVersion;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (type.hashCode) +
      (title.hashCode) +
      (status.hashCode) +
      (detail == null ? 0 : detail!.hashCode) +
      (code.hashCode) +
      (requestId == null ? 0 : requestId!.hashCode) +
      (errors.hashCode) +
      (currentVersion == null ? 0 : currentVersion!.hashCode);

  @override
  String toString() =>
      'OperationProblem[type=$type, title=$title, status=$status, detail=$detail, code=$code, requestId=$requestId, errors=$errors, currentVersion=$currentVersion]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'type'] = this.type;
    json[r'title'] = this.title;
    json[r'status'] = this.status;
    if (this.detail != null) {
      json[r'detail'] = this.detail;
    } else {
      json[r'detail'] = null;
    }
    json[r'code'] = this.code;
    if (this.requestId != null) {
      json[r'requestId'] = this.requestId;
    } else {
      json[r'requestId'] = null;
    }
    json[r'errors'] = this.errors;
    if (this.currentVersion != null) {
      json[r'currentVersion'] = this.currentVersion;
    } else {
      json[r'currentVersion'] = null;
    }
    return json;
  }

  /// Returns a new [OperationProblem] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static OperationProblem? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "OperationProblem[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "OperationProblem[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return OperationProblem(
        type: mapValueOfType<String>(json, r'type')!,
        title: mapValueOfType<String>(json, r'title')!,
        status: mapValueOfType<int>(json, r'status')!,
        detail: mapValueOfType<String>(json, r'detail'),
        code: OperationProblemCodeEnum.fromJson(json[r'code'])!,
        requestId: mapValueOfType<String>(json, r'requestId'),
        errors: OperationProblemErrorsInner.listFromJson(json[r'errors']),
        currentVersion: mapValueOfType<int>(json, r'currentVersion'),
      );
    }
    return null;
  }

  static List<OperationProblem> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <OperationProblem>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = OperationProblem.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, OperationProblem> mapFromJson(dynamic json) {
    final map = <String, OperationProblem>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = OperationProblem.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of OperationProblem-objects as value to a dart map
  static Map<String, List<OperationProblem>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<OperationProblem>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = OperationProblem.listFromJson(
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
    'title',
    'status',
    'code',
  };
}

class OperationProblemCodeEnum {
  /// Instantiate a new enum with the provided [value].
  const OperationProblemCodeEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const alertLimit = OperationProblemCodeEnum._(r'alert_limit');
  static const aliasTaken = OperationProblemCodeEnum._(r'alias_taken');
  static const alreadySubmitted =
      OperationProblemCodeEnum._(r'already_submitted');
  static const badRequest = OperationProblemCodeEnum._(r'bad_request');
  static const basketEmpty = OperationProblemCodeEnum._(r'basket_empty');
  static const basketGone = OperationProblemCodeEnum._(r'basket_gone');
  static const basketTokenInvalid =
      OperationProblemCodeEnum._(r'basket_token_invalid');
  static const basketTokenRequired =
      OperationProblemCodeEnum._(r'basket_token_required');
  static const checkoutRunning =
      OperationProblemCodeEnum._(r'checkout_running');
  static const closed = OperationProblemCodeEnum._(r'closed');
  static const conflict = OperationProblemCodeEnum._(r'conflict');
  static const contractViolation =
      OperationProblemCodeEnum._(r'contract_violation');
  static const disabled = OperationProblemCodeEnum._(r'disabled');
  static const duplicateTitle = OperationProblemCodeEnum._(r'duplicate_title');
  static const empty = OperationProblemCodeEnum._(r'empty');
  static const emptyTitle = OperationProblemCodeEnum._(r'empty_title');
  static const exists = OperationProblemCodeEnum._(r'exists');
  static const forbidden = OperationProblemCodeEnum._(r'forbidden');
  static const formToken = OperationProblemCodeEnum._(r'form_token');
  static const groupNotFound = OperationProblemCodeEnum._(r'group_not_found');
  static const iniEndpoint = OperationProblemCodeEnum._(r'ini_endpoint');
  static const insufficientScope =
      OperationProblemCodeEnum._(r'insufficient_scope');
  static const internal = OperationProblemCodeEnum._(r'internal');
  static const invalid = OperationProblemCodeEnum._(r'invalid');
  static const invalidLanguage =
      OperationProblemCodeEnum._(r'invalid_language');
  static const invalidPlaceholder =
      OperationProblemCodeEnum._(r'invalid_placeholder');
  static const lastLanguage = OperationProblemCodeEnum._(r'last_language');
  static const locked = OperationProblemCodeEnum._(r'locked');
  static const mainGroup = OperationProblemCodeEnum._(r'main_group');
  static const mainLanguage = OperationProblemCodeEnum._(r'main_language');
  static const noCheckout = OperationProblemCodeEnum._(r'no_checkout');
  static const noHandler = OperationProblemCodeEnum._(r'no_handler');
  static const noMessages = OperationProblemCodeEnum._(r'no_messages');
  static const notAChannel = OperationProblemCodeEnum._(r'not_a_channel');
  static const notADraft = OperationProblemCodeEnum._(r'not_a_draft');
  static const notAcceptable = OperationProblemCodeEnum._(r'not_acceptable');
  static const notApiSubmittable =
      OperationProblemCodeEnum._(r'not_api_submittable');
  static const notCancelled = OperationProblemCodeEnum._(r'not_cancelled');
  static const notFound = OperationProblemCodeEnum._(r'not_found');
  static const notStored = OperationProblemCodeEnum._(r'not_stored');
  static const notWritten = OperationProblemCodeEnum._(r'not_written');
  static const originalLocationGone =
      OperationProblemCodeEnum._(r'original_location_gone');
  static const parentNotFound = OperationProblemCodeEnum._(r'parent_not_found');
  static const rateLimited = OperationProblemCodeEnum._(r'rate_limited');
  static const recipientOnly = OperationProblemCodeEnum._(r'recipient_only');
  static const refused = OperationProblemCodeEnum._(r'refused');
  static const requiredChannel =
      OperationProblemCodeEnum._(r'required_channel');
  static const secretNotStored =
      OperationProblemCodeEnum._(r'secret_not_stored');
  static const signInRequired = OperationProblemCodeEnum._(r'sign_in_required');
  static const tooDeep = OperationProblemCodeEnum._(r'too_deep');
  static const tooLong = OperationProblemCodeEnum._(r'too_long');
  static const tooManyGroups = OperationProblemCodeEnum._(r'too_many_groups');
  static const unauthorized = OperationProblemCodeEnum._(r'unauthorized');
  static const unavailable = OperationProblemCodeEnum._(r'unavailable');
  static const unknownField = OperationProblemCodeEnum._(r'unknown_field');
  static const unknownType = OperationProblemCodeEnum._(r'unknown_type');
  static const useContentJob = OperationProblemCodeEnum._(r'use_content_job');
  static const wildcardExists = OperationProblemCodeEnum._(r'wildcard_exists');

  /// List of all possible values in this [enum][OperationProblemCodeEnum].
  static const values = <OperationProblemCodeEnum>[
    alertLimit,
    aliasTaken,
    alreadySubmitted,
    badRequest,
    basketEmpty,
    basketGone,
    basketTokenInvalid,
    basketTokenRequired,
    checkoutRunning,
    closed,
    conflict,
    contractViolation,
    disabled,
    duplicateTitle,
    empty,
    emptyTitle,
    exists,
    forbidden,
    formToken,
    groupNotFound,
    iniEndpoint,
    insufficientScope,
    internal,
    invalid,
    invalidLanguage,
    invalidPlaceholder,
    lastLanguage,
    locked,
    mainGroup,
    mainLanguage,
    noCheckout,
    noHandler,
    noMessages,
    notAChannel,
    notADraft,
    notAcceptable,
    notApiSubmittable,
    notCancelled,
    notFound,
    notStored,
    notWritten,
    originalLocationGone,
    parentNotFound,
    rateLimited,
    recipientOnly,
    refused,
    requiredChannel,
    secretNotStored,
    signInRequired,
    tooDeep,
    tooLong,
    tooManyGroups,
    unauthorized,
    unavailable,
    unknownField,
    unknownType,
    useContentJob,
    wildcardExists,
  ];

  static OperationProblemCodeEnum? fromJson(dynamic value) =>
      OperationProblemCodeEnumTypeTransformer().decode(value);

  static List<OperationProblemCodeEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <OperationProblemCodeEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = OperationProblemCodeEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [OperationProblemCodeEnum] to String,
/// and [decode] dynamic data back to [OperationProblemCodeEnum].
class OperationProblemCodeEnumTypeTransformer {
  factory OperationProblemCodeEnumTypeTransformer() =>
      _instance ??= const OperationProblemCodeEnumTypeTransformer._();

  const OperationProblemCodeEnumTypeTransformer._();

  String encode(OperationProblemCodeEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a OperationProblemCodeEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  OperationProblemCodeEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'alert_limit':
          return OperationProblemCodeEnum.alertLimit;
        case r'alias_taken':
          return OperationProblemCodeEnum.aliasTaken;
        case r'already_submitted':
          return OperationProblemCodeEnum.alreadySubmitted;
        case r'bad_request':
          return OperationProblemCodeEnum.badRequest;
        case r'basket_empty':
          return OperationProblemCodeEnum.basketEmpty;
        case r'basket_gone':
          return OperationProblemCodeEnum.basketGone;
        case r'basket_token_invalid':
          return OperationProblemCodeEnum.basketTokenInvalid;
        case r'basket_token_required':
          return OperationProblemCodeEnum.basketTokenRequired;
        case r'checkout_running':
          return OperationProblemCodeEnum.checkoutRunning;
        case r'closed':
          return OperationProblemCodeEnum.closed;
        case r'conflict':
          return OperationProblemCodeEnum.conflict;
        case r'contract_violation':
          return OperationProblemCodeEnum.contractViolation;
        case r'disabled':
          return OperationProblemCodeEnum.disabled;
        case r'duplicate_title':
          return OperationProblemCodeEnum.duplicateTitle;
        case r'empty':
          return OperationProblemCodeEnum.empty;
        case r'empty_title':
          return OperationProblemCodeEnum.emptyTitle;
        case r'exists':
          return OperationProblemCodeEnum.exists;
        case r'forbidden':
          return OperationProblemCodeEnum.forbidden;
        case r'form_token':
          return OperationProblemCodeEnum.formToken;
        case r'group_not_found':
          return OperationProblemCodeEnum.groupNotFound;
        case r'ini_endpoint':
          return OperationProblemCodeEnum.iniEndpoint;
        case r'insufficient_scope':
          return OperationProblemCodeEnum.insufficientScope;
        case r'internal':
          return OperationProblemCodeEnum.internal;
        case r'invalid':
          return OperationProblemCodeEnum.invalid;
        case r'invalid_language':
          return OperationProblemCodeEnum.invalidLanguage;
        case r'invalid_placeholder':
          return OperationProblemCodeEnum.invalidPlaceholder;
        case r'last_language':
          return OperationProblemCodeEnum.lastLanguage;
        case r'locked':
          return OperationProblemCodeEnum.locked;
        case r'main_group':
          return OperationProblemCodeEnum.mainGroup;
        case r'main_language':
          return OperationProblemCodeEnum.mainLanguage;
        case r'no_checkout':
          return OperationProblemCodeEnum.noCheckout;
        case r'no_handler':
          return OperationProblemCodeEnum.noHandler;
        case r'no_messages':
          return OperationProblemCodeEnum.noMessages;
        case r'not_a_channel':
          return OperationProblemCodeEnum.notAChannel;
        case r'not_a_draft':
          return OperationProblemCodeEnum.notADraft;
        case r'not_acceptable':
          return OperationProblemCodeEnum.notAcceptable;
        case r'not_api_submittable':
          return OperationProblemCodeEnum.notApiSubmittable;
        case r'not_cancelled':
          return OperationProblemCodeEnum.notCancelled;
        case r'not_found':
          return OperationProblemCodeEnum.notFound;
        case r'not_stored':
          return OperationProblemCodeEnum.notStored;
        case r'not_written':
          return OperationProblemCodeEnum.notWritten;
        case r'original_location_gone':
          return OperationProblemCodeEnum.originalLocationGone;
        case r'parent_not_found':
          return OperationProblemCodeEnum.parentNotFound;
        case r'rate_limited':
          return OperationProblemCodeEnum.rateLimited;
        case r'recipient_only':
          return OperationProblemCodeEnum.recipientOnly;
        case r'refused':
          return OperationProblemCodeEnum.refused;
        case r'required_channel':
          return OperationProblemCodeEnum.requiredChannel;
        case r'secret_not_stored':
          return OperationProblemCodeEnum.secretNotStored;
        case r'sign_in_required':
          return OperationProblemCodeEnum.signInRequired;
        case r'too_deep':
          return OperationProblemCodeEnum.tooDeep;
        case r'too_long':
          return OperationProblemCodeEnum.tooLong;
        case r'too_many_groups':
          return OperationProblemCodeEnum.tooManyGroups;
        case r'unauthorized':
          return OperationProblemCodeEnum.unauthorized;
        case r'unavailable':
          return OperationProblemCodeEnum.unavailable;
        case r'unknown_field':
          return OperationProblemCodeEnum.unknownField;
        case r'unknown_type':
          return OperationProblemCodeEnum.unknownType;
        case r'use_content_job':
          return OperationProblemCodeEnum.useContentJob;
        case r'wildcard_exists':
          return OperationProblemCodeEnum.wildcardExists;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [OperationProblemCodeEnumTypeTransformer] instance.
  static OperationProblemCodeEnumTypeTransformer? _instance;
}
