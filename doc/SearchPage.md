# exponentialcms_client.model.SearchPage

## Load the model package
```dart
import 'package:exponentialcms_client/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**requested** | **bool** | A search was asked for (false: the empty page). | 
**engine** | **String** | kernel (the built-in engine) or ezfind. | 
**text** | **String** |  | 
**textShortened** | **bool** |  | 
**failed** | **bool** | The engine could not run the search. | 
**total** | **int** |  | 
**offset** | **int** |  | 
**limit** | **int** | Hits per page. | 
**sort** | **String** | The sort order in effect (name_asc, modified_desc, ...). | 
**sorts** | **List<String>** | The sort orders the engine offers, in the order of the filter bar. | [default to const []]
**hasFilters** | **bool** |  | 
**query** | **String** | This search as view parameters without the page: the suffix of the pager's addresses. | 
**chips** | [**List<SearchPageLink>**](SearchPageLink.md) | The active filters, each linking to the search without it. | [default to const []]
**spellcheck** | [**SearchPageLink**](SearchPageLink.md) |  | 
**subtrees** | **List<int>** | The node ids the search is limited to by the request. | [default to const []]
**classGroups** | [**List<SearchPageClassGroup>**](SearchPageClassGroup.md) | The content type filter as the site's search page offers it ([SiteSearchSuggestSettings] ExcludeClasses, IncludeClasses; classes without hits left out where the engine counts them). | [default to const []]
**hits** | [**List<SearchPageHit>**](SearchPageHit.md) |  | [default to const []]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


