//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

import 'package:exponentialcms_client/api.dart';
import 'package:test/test.dart';


/// tests for CommerceApi
void main() {
  // final instance = CommerceApi();

  group('tests for CommerceApi', () {
    // Puts a product into the basket, with its options, as the shop's add-to-basket does (workflows included).
    //
    // Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CommerceBasket> commerceBasketAdd(CommerceBasketAddRequest commerceBasketAddRequest) async
    test('test commerceBasketAdd', () async {
      // TODO
    });

    // A basket: for an anonymous client a new one with its token (send it back in X-Exponential-Basket); for a signed-in user theirs.
    //
    // Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CommerceBasket> commerceBasketCreate() async
    test('test commerceBasketCreate', () async {
      // TODO
    });

    // The basket with its lines, VAT per rate, shipping and totals.
    //
    // Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CommerceBasket> commerceBasketGet({ String ifNoneMatch }) async
    test('test commerceBasketGet', () async {
      // TODO
    });

    // Removes a line.
    //
    // Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CommerceBasket> commerceBasketRemove(int lineId) async
    test('test commerceBasketRemove', () async {
      // TODO
    });

    // Sets the quantity of a line (0 removes it), or its options (the line is put in again with them).
    //
    // Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CommerceBasket> commerceBasketUpdate(int lineId, { CommerceBasketUpdateRequest commerceBasketUpdateRequest }) async
    test('test commerceBasketUpdate', () async {
      // TODO
    });

    // Drops the temporary order: the basket is the buyer's again.
    //
    // Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CommerceBasket> commerceCheckoutCancel() async
    test('test commerceCheckoutCancel', () async {
      // TODO
    });

    // Runs the shop's checkout of the temporary order: the order completes, or the payment gateway takes over and completes it on its callback.
    //
    // Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CommerceCheckout> commerceCheckoutConfirm() async
    test('test commerceCheckoutConfirm', () async {
      // TODO
    });

    // Makes the temporary order of the basket with the buyer's account and address, and the shop's confirm step (shipping, discounts): nothing is charged.
    //
    // Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CommerceCheckout> commerceCheckoutStart(CommerceCheckoutStartRequest commerceCheckoutStartRequest) async
    test('test commerceCheckoutStart', () async {
      // TODO
    });

    // One of the requester's orders with its lines, extra items and status history.
    //
    // Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CommerceOrderDetail> commerceOrder(int orderId, { String ifNoneMatch }) async
    test('test commerceOrder', () async {
      // TODO
    });

    // The requester's orders, newest first (archived ones too).
    //
    // Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CommerceOrders> commerceOrders({ int limit, int offset, String ifNoneMatch }) async
    test('test commerceOrders', () async {
      // TODO
    });

    // One product with its price, fields and the options a buyer chooses.
    //
    // Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CommerceProductDetail> commerceProduct(int nodeId, { String currency, String ifNoneMatch }) async
    test('test commerceProduct', () async {
      // TODO
    });

    // Products below a node (all products by default), by name or newest first, or by words in name, number and description.
    //
    // Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CommerceProducts> commerceProducts({ int parentNodeId, String q, String sort, String currency, int limit, int offset, String ifNoneMatch }) async
    test('test commerceProducts', () async {
      // TODO
    });

    // Puts a product on the wish list (once).
    //
    // Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CommerceWishlist> commerceWishlistAdd(CommerceWishlistAddRequest commerceWishlistAddRequest) async
    test('test commerceWishlistAdd', () async {
      // TODO
    });

    // The requester's wish list with the products' prices now.
    //
    // Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CommerceWishlist> commerceWishlistGet({ String ifNoneMatch }) async
    test('test commerceWishlistGet', () async {
      // TODO
    });

    // Takes an item off the wish list.
    //
    // Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<CommerceWishlist> commerceWishlistRemove(int itemId) async
    test('test commerceWishlistRemove', () async {
      // TODO
    });

  });
}
