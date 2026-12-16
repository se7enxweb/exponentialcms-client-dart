# exponentialcms_client.model.RichTextLink

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**urlId** | **int** | The url_id of the link: an entry of the table of external addresses. | 
**url** | **String** | The external address as stored, as data: http, https, mailto, tel or relative; null for any other scheme and for //host. Link with href. | 
**nodeId** | **int** | The node the link names (node_id), or the node of the content the reader may read. | 
**objectId** | **int** | The content object the link names (object_id), or the one of the node the reader may read. | 
**nodeRemoteId** | **String** | The remote id of the node (as stored, or of the node the reader may read). | 
**objectRemoteId** | **String** | The remote id of the content object (as stored, or of the content the reader may read). | 
**href** | **String** | The address the site links to; null when the reader may not read the content, it does not exist, or the address is unsafe. | 
**anchor** | **String** | The anchor of the link (anchor_name), already added to href after a #. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


