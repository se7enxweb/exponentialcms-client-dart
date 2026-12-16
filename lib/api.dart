//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

library openapi.api;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:http/http.dart';
import 'package:intl/intl.dart';
import 'package:meta/meta.dart';

part 'api_client.dart';
part 'api_helper.dart';
part 'api_exception.dart';
part 'auth/authentication.dart';
part 'auth/api_key_auth.dart';
part 'auth/oauth.dart';
part 'auth/http_basic_auth.dart';
part 'auth/http_bearer_auth.dart';

part 'api/classes_api.dart';
part 'api/content_api.dart';
part 'api/contract_api.dart';

part 'model/author.dart';
part 'model/binary_file.dart';
part 'model/content.dart';
part 'model/content_base.dart';
part 'model/content_class.dart';
part 'model/content_class_field.dart';
part 'model/content_class_list.dart';
part 'model/content_page.dart';
part 'model/content_reference.dart';
part 'model/country.dart';
part 'model/currency_price.dart';
part 'model/enhanced_link.dart';
part 'model/enum_value.dart';
part 'model/geo_location.dart';
part 'model/image.dart';
part 'model/image_focal_point.dart';
part 'model/image_variation.dart';
part 'model/link.dart';
part 'model/location.dart';
part 'model/matrix.dart';
part 'model/metadata.dart';
part 'model/option.dart';
part 'model/option_group.dart';
part 'model/option_list.dart';
part 'model/page_links.dart';
part 'model/price.dart';
part 'model/problem.dart';
part 'model/range.dart';
part 'model/rating.dart';
part 'model/rich_text.dart';
part 'model/rich_text_link.dart';
part 'model/selection_option.dart';
part 'model/version.dart';
part 'model/version_graphql.dart';
part 'model/version_openapi.dart';

/// An [ApiClient] instance that uses the default values obtained from
/// the OpenAPI specification file.
var defaultApiClient = ApiClient();

const _delimiters = {'csv': ',', 'ssv': ' ', 'tsv': '\t', 'pipes': '|'};
const _dateEpochMarker = 'epoch';
const _deepEquality = DeepCollectionEquality();
final _dateFormatter = DateFormat('yyyy-MM-dd');
final _regList = RegExp(r'^List<(.*)>$');
final _regSet = RegExp(r'^Set<(.*)>$');
final _regMap = RegExp(r'^Map<String,(.*)>$');

bool _isEpochMarker(String? pattern) =>
    pattern == _dateEpochMarker || pattern == '/$_dateEpochMarker/';
