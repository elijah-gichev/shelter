# auth_api.api.AuthControllerApi

## Load the API package
```dart
import 'package:auth_api/api.dart';
```

All URIs are relative to *https://dsci.ru*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getForceUpdateVersion**](AuthControllerApi.md#getforceupdateversion) | **GET** /api/auth/v1/public/parameters/force_update | Версия мобильного приложения force update
[**getSoftUpdateVersion**](AuthControllerApi.md#getsoftupdateversion) | **GET** /api/auth/v1/public/parameters/soft_update | Версия мобильного приложения soft update
[**getSupportBot**](AuthControllerApi.md#getsupportbot) | **GET** /api/auth/v1/public/parameters/support_bot | Ссылка на бот поддержки
[**getVkLoginUrl**](AuthControllerApi.md#getvkloginurl) | **GET** /api/auth/v1/provider/vk/public/login | Логин через VK API
[**getYandexLoginUrl**](AuthControllerApi.md#getyandexloginurl) | **GET** /api/auth/v1/provider/yandex/public/login | Логин через YANDEX CLOUD API
[**logout**](AuthControllerApi.md#logout) | **GET** /api/auth/v1/token/logout | Выход
[**mobileConfirm**](AuthControllerApi.md#mobileconfirm) | **GET** /api/auth/v1/provider/mobile/public/confirm | Подтверждение номера мобильного телефона
[**mobileLogin**](AuthControllerApi.md#mobilelogin) | **GET** /api/auth/v1/provider/mobile/public/login | Логин с помощью мобильного телефона
[**processVkCallback**](AuthControllerApi.md#processvkcallback) | **GET** /api/auth/v1/provider/vk/public/callback | Callback VK API
[**processYandexCallback**](AuthControllerApi.md#processyandexcallback) | **GET** /api/auth/v1/provider/yandex/public/callback | Callback YANDEX CLOUD API
[**validateToken**](AuthControllerApi.md#validatetoken) | **GET** /api/auth/v1/token/validate | Валидация токена сервиса


# **getForceUpdateVersion**
> ResponseUrlDto getForceUpdateVersion()

Версия мобильного приложения force update

Версия мобильного приложения force update

### Example
```dart
import 'package:auth_api/api.dart';

final api = AuthApi().getAuthControllerApi();

try {
    final response = api.getForceUpdateVersion();
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthControllerApi->getForceUpdateVersion: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ResponseUrlDto**](ResponseUrlDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getSoftUpdateVersion**
> ResponseUrlDto getSoftUpdateVersion()

Версия мобильного приложения soft update

Версия мобильного приложения soft update

### Example
```dart
import 'package:auth_api/api.dart';

final api = AuthApi().getAuthControllerApi();

try {
    final response = api.getSoftUpdateVersion();
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthControllerApi->getSoftUpdateVersion: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ResponseUrlDto**](ResponseUrlDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getSupportBot**
> ResponseUrlDto getSupportBot()

Ссылка на бот поддержки

Ссылка на бот поддержки

### Example
```dart
import 'package:auth_api/api.dart';

final api = AuthApi().getAuthControllerApi();

try {
    final response = api.getSupportBot();
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthControllerApi->getSupportBot: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ResponseUrlDto**](ResponseUrlDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getVkLoginUrl**
> ResponseUrlDto getVkLoginUrl()

Логин через VK API

Возвращает URL для логина через VK API

### Example
```dart
import 'package:auth_api/api.dart';

final api = AuthApi().getAuthControllerApi();

try {
    final response = api.getVkLoginUrl();
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthControllerApi->getVkLoginUrl: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ResponseUrlDto**](ResponseUrlDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getYandexLoginUrl**
> ResponseUrlDto getYandexLoginUrl()

Логин через YANDEX CLOUD API

Возвращает URL для логина через YANDEX CLOUD API

### Example
```dart
import 'package:auth_api/api.dart';

final api = AuthApi().getAuthControllerApi();

try {
    final response = api.getYandexLoginUrl();
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthControllerApi->getYandexLoginUrl: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ResponseUrlDto**](ResponseUrlDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **logout**
> ResponseTokenStatusDto logout(token)

Выход

Выход

### Example
```dart
import 'package:auth_api/api.dart';

final api = AuthApi().getAuthControllerApi();
final String token = token_example; // String | 

try {
    final response = api.logout(token);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthControllerApi->logout: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **token** | **String**|  | 

### Return type

[**ResponseTokenStatusDto**](ResponseTokenStatusDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mobileConfirm**
> ResponseJwtDto mobileConfirm(mobile, secret)

Подтверждение номера мобильного телефона

Подтверждение номера мобильного телефона

### Example
```dart
import 'package:auth_api/api.dart';

final api = AuthApi().getAuthControllerApi();
final String mobile = mobile_example; // String | 
final String secret = secret_example; // String | 

try {
    final response = api.mobileConfirm(mobile, secret);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthControllerApi->mobileConfirm: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **mobile** | **String**|  | 
 **secret** | **String**|  | 

### Return type

[**ResponseJwtDto**](ResponseJwtDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mobileLogin**
> ResponseUrlDto mobileLogin(mobile)

Логин с помощью мобильного телефона

Логин с помощью мобильного телефона

### Example
```dart
import 'package:auth_api/api.dart';

final api = AuthApi().getAuthControllerApi();
final String mobile = mobile_example; // String | 

try {
    final response = api.mobileLogin(mobile);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthControllerApi->mobileLogin: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **mobile** | **String**|  | 

### Return type

[**ResponseUrlDto**](ResponseUrlDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **processVkCallback**
> ResponseJwtDto processVkCallback(payload)

Callback VK API

Ожидает на этом эндпоинте код подтерждения VK API, в ответ возвращает токен доступа

### Example
```dart
import 'package:auth_api/api.dart';

final api = AuthApi().getAuthControllerApi();
final String payload = payload_example; // String | 

try {
    final response = api.processVkCallback(payload);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthControllerApi->processVkCallback: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **payload** | **String**|  | 

### Return type

[**ResponseJwtDto**](ResponseJwtDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **processYandexCallback**
> ResponseJwtDto processYandexCallback(code, cid)

Callback YANDEX CLOUD API

Ожидает на этом эндпоинте код подтерждения YANDEX CLOUD API, в ответ возвращает токен доступа

### Example
```dart
import 'package:auth_api/api.dart';

final api = AuthApi().getAuthControllerApi();
final String code = code_example; // String | 
final String cid = cid_example; // String | 

try {
    final response = api.processYandexCallback(code, cid);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthControllerApi->processYandexCallback: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **code** | **String**|  | 
 **cid** | **String**|  | 

### Return type

[**ResponseJwtDto**](ResponseJwtDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **validateToken**
> ResponseTokenStatusDto validateToken(token)

Валидация токена сервиса

Валидация токена сервиса

### Example
```dart
import 'package:auth_api/api.dart';

final api = AuthApi().getAuthControllerApi();
final String token = token_example; // String | 

try {
    final response = api.validateToken(token);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthControllerApi->validateToken: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **token** | **String**|  | 

### Return type

[**ResponseTokenStatusDto**](ResponseTokenStatusDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

