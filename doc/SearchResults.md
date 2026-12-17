# exponentialcms_client.model.SearchResults

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**query** | **String** |  | 
**total** | **int** |  | 
**offset** | **int** |  | 
**limit** | **int** |  | 
**engine** | **String** | kernel (the built-in engine) or solr (ezfind). | 
**hits** | [**List<SearchHit>**](SearchHit.md) |  | [default to const []]
**facets** | [**List<SearchFacet>**](SearchFacet.md) |  | [default to const []]
**facetsExact** | **bool** | false when the kernel engine counted only the first FacetScanLimit hits. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


