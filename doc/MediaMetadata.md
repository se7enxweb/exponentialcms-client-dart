# exponentialcms_client.model.MediaMetadata

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**contentId** | **int** |  | 
**attribute** | **String** |  | 
**datatype** | **String** |  | 
**fileName** | **String** |  | 
**mimeType** | **String** |  | 
**size** | **int** | Bytes. | 
**width** | **int** |  | 
**height** | **int** |  | 
**pageCount** | **int** | Pages of a PDF; null otherwise or when unknown. | 
**exif** | [**List<MediaExifEntry>**](MediaExifEntry.md) | A fixed subset of EXIF (camera, exposure, date); never a position or serial number. | [default to const []]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


