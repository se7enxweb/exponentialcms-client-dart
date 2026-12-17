# exponentialcms_client.model.MediaImage

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**contentId** | **int** |  | 
**attribute** | **String** |  | 
**alternativeText** | **String** |  | 
**original** | [**MediaVariation**](MediaVariation.md) |  | 
**variations** | [**List<MediaVariation>**](MediaVariation.md) |  | [default to const []]
**srcset** | **String** | The variations as an HTML srcset with width descriptors, narrowest first. | 
**focalPoint** | [**MediaFocalPoint**](MediaFocalPoint.md) |  | 
**crop** | [**MediaCrop**](MediaCrop.md) |  | 
**formats** | **List<String>** | Formats negotiated on these addresses (Accept). | [default to const []]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


