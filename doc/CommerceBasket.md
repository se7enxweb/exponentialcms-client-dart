# exponentialcms_client.model.CommerceBasket

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**token** | **String** | Only from commerce.basket.create for an anonymous client: send it back in the header X-Exponential-Basket. | 
**currency** | **String** |  | 
**lines** | [**List<CommerceLine>**](CommerceLine.md) |  | [default to const []]
**vat** | [**List<CommerceVatGroup>**](CommerceVatGroup.md) |  | [default to const []]
**totals** | [**CommerceTotals**](CommerceTotals.md) |  | 
**vatKnown** | **bool** | The VAT is known (a dynamic VAT needs the buyer's country). | 
**checkoutOrderId** | **int** | The temporary order of a running checkout. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


