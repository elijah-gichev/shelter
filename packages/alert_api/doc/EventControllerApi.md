# alert_api.api.EventControllerApi

## Load the API package
```dart
import 'package:alert_api/api.dart';
```

All URIs are relative to *https://dsci.ru*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getActiveDangers**](EventControllerApi.md#getactivedangers) | **GET** /service-alert/api/event/v1/danger_status/event/active_dangers | Объявленные угрозы
[**getDangerStatus**](EventControllerApi.md#getdangerstatus) | **GET** /service-alert/api/event/v1/danger_status/event/danger_status | Текущий статус опасности


# **getActiveDangers**
> BuiltList<EventDto> getActiveDangers()

Объявленные угрозы

Объявленные угрозы

### Example
```dart
import 'package:alert_api/api.dart';

final api = AlertApi().getEventControllerApi();

try {
    final response = api.getActiveDangers();
    print(response);
} catch on DioException (e) {
    print('Exception when calling EventControllerApi->getActiveDangers: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BuiltList&lt;EventDto&gt;**](EventDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getDangerStatus**
> EventTypeDto getDangerStatus()

Текущий статус опасности

Текущий статус опасности

### Example
```dart
import 'package:alert_api/api.dart';

final api = AlertApi().getEventControllerApi();

try {
    final response = api.getDangerStatus();
    print(response);
} catch on DioException (e) {
    print('Exception when calling EventControllerApi->getDangerStatus: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**EventTypeDto**](EventTypeDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

