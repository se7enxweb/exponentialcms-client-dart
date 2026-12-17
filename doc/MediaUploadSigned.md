# exponentialcms_client.model.MediaUploadSigned

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**upload** | [**MediaUpload**](MediaUpload.md) |  | 
**url** | **String** | Send the file as the body of a PUT to this address, without a key, before upload.expires. | 
**method** | **String** |  | 
**headers** | **Map<String, String>** | The headers to send with the file. | [default to const {}]
**maxBytes** | **int** | The most bytes the address takes. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


