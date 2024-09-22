# auth_api.api.AuthControllerApi

## Load the API package
```dart
import 'package:auth_api/api.dart';
```

All URIs are relative to *https://dsci.ru*

Method | HTTP request | Description
------------- | ------------- | -------------
[**exchangeProviderToken**](AuthControllerApi.md#exchangeprovidertoken) | **GET** /api/auth/v1/provider/yandex/exchange_access_token | Обмен авторизационного токена YANDEX CLOUD - на токен сервиса
[**getLoginUrl**](AuthControllerApi.md#getloginurl) | **GET** /api/auth/v1/provider/yandex/login | Логин через YANDEX CLOUD API
[**mobileConfirm**](AuthControllerApi.md#mobileconfirm) | **GET** /api/auth/v1/provider/mobile/confirm | Подтверждение номера мобильного телефона
[**mobileLogin**](AuthControllerApi.md#mobilelogin) | **GET** /api/auth/v1/provider/mobile/login | Логин с помощью мобильного телефона
[**processVkCallback**](AuthControllerApi.md#processvkcallback) | **GET** /api/auth/v1/provider/vk/callback | Callback VK API
[**processYandexCallback**](AuthControllerApi.md#processyandexcallback) | **GET** /api/auth/v1/provider/yandex/callback | Callback YANDEX CLOUD API
[**validateToken**](AuthControllerApi.md#validatetoken) | **GET** /api/auth/v1/token/validate | Валидация токена сервиса
[**vkLogin**](AuthControllerApi.md#vklogin) | **GET** /api/auth/v1/provider/vk/login | Логин через VK API


# **exchangeProviderToken**
> ResponseJwt exchangeProviderToken(authToken)

Обмен авторизационного токена YANDEX CLOUD - на токен сервиса

Возвращает токен сервиса

### Example
```dart
import 'package:auth_api/api.dart';

final api = AuthApi().getAuthControllerApi();
final String authToken = authToken_example; // String | 

try {
    final response = api.exchangeProviderToken(authToken);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthControllerApi->exchangeProviderToken: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **authToken** | **String**|  | 

### Return type

[**ResponseJwt**](ResponseJwt.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getLoginUrl**
> ResponseUrl getLoginUrl()

Логин через YANDEX CLOUD API

Возвращает URL для логина через YANDEX CLOUD API

### Example
```dart
import 'package:auth_api/api.dart';

final api = AuthApi().getAuthControllerApi();

try {
    final response = api.getLoginUrl();
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthControllerApi->getLoginUrl: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ResponseUrl**](ResponseUrl.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mobileConfirm**
> ResponseJwt mobileConfirm(mobile, secret)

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

[**ResponseJwt**](ResponseJwt.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mobileLogin**
> ResponseUrl mobileLogin(mobile)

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

[**ResponseUrl**](ResponseUrl.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **processVkCallback**
> ResponseJwt processVkCallback(code, cid)

Callback VK API

Ожидает на этом эндпоинте код подтерждения VK API, в ответ возвращает токен доступа

### Example
```dart
import 'package:auth_api/api.dart';

final api = AuthApi().getAuthControllerApi();
final String code = code_example; // String | 
final String cid = cid_example; // String | 

try {
    final response = api.processVkCallback(code, cid);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthControllerApi->processVkCallback: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **code** | **String**|  | 
 **cid** | **String**|  | 

### Return type

[**ResponseJwt**](ResponseJwt.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **processYandexCallback**
> ResponseJwt processYandexCallback(code, cid)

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

[**ResponseJwt**](ResponseJwt.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **validateToken**
> ResponseTokenStatus validateToken(token)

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

[**ResponseTokenStatus**](ResponseTokenStatus.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **vkLogin**
> ResponseUrl vkLogin()

Логин через VK API

Возвращает URL для логина через VK API

### Example
```dart
import 'package:auth_api/api.dart';

final api = AuthApi().getAuthControllerApi();

try {
    final response = api.vkLogin();
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthControllerApi->vkLogin: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ResponseUrl**](ResponseUrl.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

