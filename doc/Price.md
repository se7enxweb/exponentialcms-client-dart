# exponentialcms_client.model.Price

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**price** | **num** |  | 
**incVat** | **num** |  | 
**exVat** | **num** |  | 
**vatPercent** | **num** |  | 
**hasDiscount** | **bool** | Whether a discount of the reader applies (eZDiscount rules). | 
**discountPercent** | **num** | The reader's discount in percent; 0 without one. | 
**discountIncVat** | **num** | The price with VAT after the reader's discount. | 
**discountExVat** | **num** | The price without VAT after the reader's discount. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


