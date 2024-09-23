# shelters_api.api.PoiControllerApi

## Load the API package
```dart
import 'package:shelters_api/api.dart';
```

All URIs are relative to *http://213.108.4.75:8081*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getAllPoi**](PoiControllerApi.md#getallpoi) | **GET** /service-poi/api/v1/poi/all | Возвращает все POI
[**getAllPoiAfterDate**](PoiControllerApi.md#getallpoiafterdate) | **POST** /service-poi/api/v1/poi/all_after_date | Возвращает все новые POI заданных типов, измененных после даты
[**getAllPoiByType**](PoiControllerApi.md#getallpoibytype) | **POST** /service-poi/api/v1/poi/all_by_types | Возвращает все POI заданных типов
[**getAllPoiByTypesNearby**](PoiControllerApi.md#getallpoibytypesnearby) | **POST** /service-poi/api/v1/poi/all_by_types_nearby | Возвращает все POI заданных типов, расположенные рядом с заданным местоположением
[**getAllPoiTypes**](PoiControllerApi.md#getallpoitypes) | **GET** /service-poi/api/v1/poi/types | Возвращает типы POI
[**getAllSuppliers**](PoiControllerApi.md#getallsuppliers) | **GET** /service-poi/api/v1/supplier/all | Возвращает обслуживающие организации
[**getLastEvent**](PoiControllerApi.md#getlastevent) | **GET** /service-poi/api/v1/event/last | Возвращает последнее событие
[**getPoisNearBy**](PoiControllerApi.md#getpoisnearby) | **POST** /service-poi/api/v1/poi/all_nearby | Возвращает все POI рядом с заданной точкой


# **getAllPoi**
> String getAllPoi()

Возвращает все POI

Возвращает все POI

### Example
```dart
import 'package:shelters_api/api.dart';

final api = SheltersApi().getPoiControllerApi();

try {
    final response = api.getAllPoi();
    print(response);
} catch on DioException (e) {
    print('Exception when calling PoiControllerApi->getAllPoi: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

**String**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAllPoiAfterDate**
> String getAllPoiAfterDate(poiRequestDto, contentType)

Возвращает все новые POI заданных типов, измененных после даты

Возвращает все новые POI заданных типов, измененных после даты

### Example
```dart
import 'package:shelters_api/api.dart';

final api = SheltersApi().getPoiControllerApi();
final PoiRequestDto poiRequestDto = ; // PoiRequestDto | 
final String contentType = contentType_example; // String | 

try {
    final response = api.getAllPoiAfterDate(poiRequestDto, contentType);
    print(response);
} catch on DioException (e) {
    print('Exception when calling PoiControllerApi->getAllPoiAfterDate: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **poiRequestDto** | [**PoiRequestDto**](PoiRequestDto.md)|  | 
 **contentType** | **String**|  | [optional] 

### Return type

**String**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAllPoiByType**
> String getAllPoiByType(poiTypeDto, contentType)

Возвращает все POI заданных типов

Возвращает все POI типов, переданных в запросе

### Example
```dart
import 'package:shelters_api/api.dart';

final api = SheltersApi().getPoiControllerApi();
final BuiltList<PoiTypeDto> poiTypeDto = ; // BuiltList<PoiTypeDto> | 
final String contentType = contentType_example; // String | 

try {
    final response = api.getAllPoiByType(poiTypeDto, contentType);
    print(response);
} catch on DioException (e) {
    print('Exception when calling PoiControllerApi->getAllPoiByType: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **poiTypeDto** | [**BuiltList&lt;PoiTypeDto&gt;**](PoiTypeDto.md)|  | 
 **contentType** | **String**|  | [optional] 

### Return type

**String**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAllPoiByTypesNearby**
> String getAllPoiByTypesNearby(poiTypesGeoPointDto, contentType)

Возвращает все POI заданных типов, расположенные рядом с заданным местоположением

Возвращает все POI заданных типов, расположенные рядом с заданным местоположением

### Example
```dart
import 'package:shelters_api/api.dart';

final api = SheltersApi().getPoiControllerApi();
final PoiTypesGeoPointDto poiTypesGeoPointDto = ; // PoiTypesGeoPointDto | 
final String contentType = contentType_example; // String | 

try {
    final response = api.getAllPoiByTypesNearby(poiTypesGeoPointDto, contentType);
    print(response);
} catch on DioException (e) {
    print('Exception when calling PoiControllerApi->getAllPoiByTypesNearby: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **poiTypesGeoPointDto** | [**PoiTypesGeoPointDto**](PoiTypesGeoPointDto.md)|  | 
 **contentType** | **String**|  | [optional] 

### Return type

**String**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAllPoiTypes**
> String getAllPoiTypes()

Возвращает типы POI

Возвращает типы POI

### Example
```dart
import 'package:shelters_api/api.dart';

final api = SheltersApi().getPoiControllerApi();

try {
    final response = api.getAllPoiTypes();
    print(response);
} catch on DioException (e) {
    print('Exception when calling PoiControllerApi->getAllPoiTypes: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

**String**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getAllSuppliers**
> String getAllSuppliers()

Возвращает обслуживающие организации

Возвращает организации ответственные за обслудивание

### Example
```dart
import 'package:shelters_api/api.dart';

final api = SheltersApi().getPoiControllerApi();

try {
    final response = api.getAllSuppliers();
    print(response);
} catch on DioException (e) {
    print('Exception when calling PoiControllerApi->getAllSuppliers: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

**String**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getLastEvent**
> String getLastEvent()

Возвращает последнее событие

Возвращает последнее событие

### Example
```dart
import 'package:shelters_api/api.dart';

final api = SheltersApi().getPoiControllerApi();

try {
    final response = api.getLastEvent();
    print(response);
} catch on DioException (e) {
    print('Exception when calling PoiControllerApi->getLastEvent: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

**String**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getPoisNearBy**
> String getPoisNearBy(geoPoint, contentType)

Возвращает все POI рядом с заданной точкой

Возвращает все POI рядом с заданной точкой

### Example
```dart
import 'package:shelters_api/api.dart';

final api = SheltersApi().getPoiControllerApi();
final GeoPoint geoPoint = ; // GeoPoint | 
final String contentType = contentType_example; // String | 

try {
    final response = api.getPoisNearBy(geoPoint, contentType);
    print(response);
} catch on DioException (e) {
    print('Exception when calling PoiControllerApi->getPoisNearBy: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **geoPoint** | [**GeoPoint**](GeoPoint.md)|  | 
 **contentType** | **String**|  | [optional] 

### Return type

**String**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

