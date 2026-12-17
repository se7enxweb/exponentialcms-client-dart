//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CommerceCheckout {
  /// Returns a new [CommerceCheckout] instance.
  CommerceCheckout({
    required this.status,
    required this.orderId,
    required this.account,
    this.lines = const [],
    this.orderItems = const [],
    required this.totalIncVat,
    required this.totalExVat,
    required this.currency,
    required this.redirectUrl,
    required this.message,
  });

  /// review: the temporary order waits for confirm; placed: the order is complete; payment: a payment gateway takes over; cancelled: the checkout stopped.
  CommerceCheckoutStatusEnum status;

  int? orderId;

  CommerceAccount? account;

  List<CommerceLine> lines;

  List<CommerceOrderItem> orderItems;

  num? totalIncVat;

  num? totalExVat;

  String currency;

  /// Where the buyer pays, when the gateway gives one.
  String? redirectUrl;

  String message;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CommerceCheckout &&
          other.status == status &&
          other.orderId == orderId &&
          other.account == account &&
          _deepEquality.equals(other.lines, lines) &&
          _deepEquality.equals(other.orderItems, orderItems) &&
          other.totalIncVat == totalIncVat &&
          other.totalExVat == totalExVat &&
          other.currency == currency &&
          other.redirectUrl == redirectUrl &&
          other.message == message;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (status.hashCode) +
      (orderId == null ? 0 : orderId!.hashCode) +
      (account == null ? 0 : account!.hashCode) +
      (lines.hashCode) +
      (orderItems.hashCode) +
      (totalIncVat == null ? 0 : totalIncVat!.hashCode) +
      (totalExVat == null ? 0 : totalExVat!.hashCode) +
      (currency.hashCode) +
      (redirectUrl == null ? 0 : redirectUrl!.hashCode) +
      (message.hashCode);

  @override
  String toString() =>
      'CommerceCheckout[status=$status, orderId=$orderId, account=$account, lines=$lines, orderItems=$orderItems, totalIncVat=$totalIncVat, totalExVat=$totalExVat, currency=$currency, redirectUrl=$redirectUrl, message=$message]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'status'] = this.status;
    if (this.orderId != null) {
      json[r'orderId'] = this.orderId;
    } else {
      json[r'orderId'] = null;
    }
    if (this.account != null) {
      json[r'account'] = this.account;
    } else {
      json[r'account'] = null;
    }
    json[r'lines'] = this.lines;
    json[r'orderItems'] = this.orderItems;
    if (this.totalIncVat != null) {
      json[r'totalIncVat'] = this.totalIncVat;
    } else {
      json[r'totalIncVat'] = null;
    }
    if (this.totalExVat != null) {
      json[r'totalExVat'] = this.totalExVat;
    } else {
      json[r'totalExVat'] = null;
    }
    json[r'currency'] = this.currency;
    if (this.redirectUrl != null) {
      json[r'redirectUrl'] = this.redirectUrl;
    } else {
      json[r'redirectUrl'] = null;
    }
    json[r'message'] = this.message;
    return json;
  }

  /// Returns a new [CommerceCheckout] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CommerceCheckout? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CommerceCheckout[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CommerceCheckout[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CommerceCheckout(
        status: CommerceCheckoutStatusEnum.fromJson(json[r'status'])!,
        orderId: mapValueOfType<int>(json, r'orderId'),
        account: CommerceAccount.fromJson(json[r'account']),
        lines: CommerceLine.listFromJson(json[r'lines']),
        orderItems: CommerceOrderItem.listFromJson(json[r'orderItems']),
        totalIncVat: json[r'totalIncVat'] == null
            ? null
            : num.parse('${json[r'totalIncVat']}'),
        totalExVat: json[r'totalExVat'] == null
            ? null
            : num.parse('${json[r'totalExVat']}'),
        currency: mapValueOfType<String>(json, r'currency')!,
        redirectUrl: mapValueOfType<String>(json, r'redirectUrl'),
        message: mapValueOfType<String>(json, r'message')!,
      );
    }
    return null;
  }

  static List<CommerceCheckout> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CommerceCheckout>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CommerceCheckout.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CommerceCheckout> mapFromJson(dynamic json) {
    final map = <String, CommerceCheckout>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CommerceCheckout.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CommerceCheckout-objects as value to a dart map
  static Map<String, List<CommerceCheckout>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CommerceCheckout>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CommerceCheckout.listFromJson(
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
    'orderId',
    'account',
    'lines',
    'orderItems',
    'totalIncVat',
    'totalExVat',
    'currency',
    'redirectUrl',
    'message',
  };
}

/// review: the temporary order waits for confirm; placed: the order is complete; payment: a payment gateway takes over; cancelled: the checkout stopped.
class CommerceCheckoutStatusEnum {
  /// Instantiate a new enum with the provided [value].
  const CommerceCheckoutStatusEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const review = CommerceCheckoutStatusEnum._(r'review');
  static const placed = CommerceCheckoutStatusEnum._(r'placed');
  static const payment = CommerceCheckoutStatusEnum._(r'payment');
  static const cancelled = CommerceCheckoutStatusEnum._(r'cancelled');

  /// List of all possible values in this [enum][CommerceCheckoutStatusEnum].
  static const values = <CommerceCheckoutStatusEnum>[
    review,
    placed,
    payment,
    cancelled,
  ];

  static CommerceCheckoutStatusEnum? fromJson(dynamic value) =>
      CommerceCheckoutStatusEnumTypeTransformer().decode(value);

  static List<CommerceCheckoutStatusEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CommerceCheckoutStatusEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CommerceCheckoutStatusEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [CommerceCheckoutStatusEnum] to String,
/// and [decode] dynamic data back to [CommerceCheckoutStatusEnum].
class CommerceCheckoutStatusEnumTypeTransformer {
  factory CommerceCheckoutStatusEnumTypeTransformer() =>
      _instance ??= const CommerceCheckoutStatusEnumTypeTransformer._();

  const CommerceCheckoutStatusEnumTypeTransformer._();

  String encode(CommerceCheckoutStatusEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a CommerceCheckoutStatusEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  CommerceCheckoutStatusEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'review':
          return CommerceCheckoutStatusEnum.review;
        case r'placed':
          return CommerceCheckoutStatusEnum.placed;
        case r'payment':
          return CommerceCheckoutStatusEnum.payment;
        case r'cancelled':
          return CommerceCheckoutStatusEnum.cancelled;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [CommerceCheckoutStatusEnumTypeTransformer] instance.
  static CommerceCheckoutStatusEnumTypeTransformer? _instance;
}
