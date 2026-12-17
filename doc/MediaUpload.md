# exponentialcms_client.model.MediaUpload

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**uploadId** | **String** |  | 
**state** | **String** |  | 
**contentId** | **int** |  | 
**version** | **int** |  | 
**attribute** | **String** |  | 
**language** | **String** |  | 
**name** | **String** | The file name, without a path. | 
**type** | **String** | The MIME type the client named. | 
**size** | **int** | The most bytes the upload was signed for. | 
**bytes** | **int** | The bytes received; null before. | 
**sha256** | **String** |  | 
**reason** | **String** | Why the file was refused (UploadCheckList[], MaxUploadSize). | 
**expires** | **String** |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


