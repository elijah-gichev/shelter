# auth_api.api.AuthControllerApi

## Load the API package
```dart
import 'package:auth_api/api.dart';
```

All URIs are relative to *https://dsci.ru*

Method | HTTP request | Description
------------- | ------------- | -------------
[**configurePush**](AuthControllerApi.md#configurepush) | **POST** /api/auth/v1/token/configure_push | Настройка push-уведомлений пользователя
[**getFirebaseTokens**](AuthControllerApi.md#getfirebasetokens) | **GET** /api/auth/v1/token/get_firebase_tokens | Активные токены Firebase
[**getLicence**](AuthControllerApi.md#getlicence) | **GET** /api/auth/v1/public/license | Лицензионное соглашение
[**getParameters**](AuthControllerApi.md#getparameters) | **GET** /api/auth/v1/public/parameters | Настроечные параметры приложения
[**getPrivacy**](AuthControllerApi.md#getprivacy) | **GET** /api/auth/v1/public/privacy | Политика конфиденциальности
[**getSafety**](AuthControllerApi.md#getsafety) | **GET** /api/auth/v1/public/safety | Памятка при ракетной опасности
[**getVkLoginUrl**](AuthControllerApi.md#getvkloginurl) | **GET** /api/auth/v1/provider/vk/public/login | Логин через VK API
[**getYandexLoginUrl**](AuthControllerApi.md#getyandexloginurl) | **GET** /api/auth/v1/provider/yandex/public/login | Логин через YANDEX CLOUD API
[**logout**](AuthControllerApi.md#logout) | **GET** /api/auth/v1/token/logout | Выход
[**mobileConfirm**](AuthControllerApi.md#mobileconfirm) | **GET** /api/auth/v1/provider/mobile/public/confirm | Подтверждение номера мобильного телефона
[**mobileLogin**](AuthControllerApi.md#mobilelogin) | **GET** /api/auth/v1/provider/mobile/public/login | Логин с помощью мобильного телефона
[**processVkCallback**](AuthControllerApi.md#processvkcallback) | **GET** /api/auth/v1/provider/vk/public/callback | Callback VK API
[**processYandexCallback**](AuthControllerApi.md#processyandexcallback) | **GET** /api/auth/v1/provider/yandex/public/callback | Callback YANDEX CLOUD API
[**validateToken**](AuthControllerApi.md#validatetoken) | **GET** /api/auth/v1/token/validate | Валидация токена сервиса


# **configurePush**
> FirebaseToken configurePush(authorization, firebaseToken)

Настройка push-уведомлений пользователя

Передача токена firebase и разрешения на доставку уведомлений

### Example
```dart
import 'package:auth_api/api.dart';

final api = AuthApi().getAuthControllerApi();
final String authorization = authorization_example; // String | 
final FirebaseToken firebaseToken = ; // FirebaseToken | 

try {
    final response = api.configurePush(authorization, firebaseToken);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthControllerApi->configurePush: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **authorization** | **String**|  | 
 **firebaseToken** | [**FirebaseToken**](FirebaseToken.md)|  | 

### Return type

[**FirebaseToken**](FirebaseToken.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getFirebaseTokens**
> ResponseJwtArrayDto getFirebaseTokens()

Активные токены Firebase

Активные токены Firebase

### Example
```dart
import 'package:auth_api/api.dart';

final api = AuthApi().getAuthControllerApi();

try {
    final response = api.getFirebaseTokens();
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthControllerApi->getFirebaseTokens: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ResponseJwtArrayDto**](ResponseJwtArrayDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getLicence**
> getLicence()

Лицензионное соглашение

Лицензионное соглашение

### Example
```dart
import 'package:auth_api/api.dart';

final api = AuthApi().getAuthControllerApi();

try {
    api.getLicence();
} catch on DioException (e) {
    print('Exception when calling AuthControllerApi->getLicence: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: file

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getParameters**
> ParametersDto getParameters()

Настроечные параметры приложения

Настроечные параметры приложения

### Example
```dart
import 'package:auth_api/api.dart';

final api = AuthApi().getAuthControllerApi();

try {
    final response = api.getParameters();
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthControllerApi->getParameters: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ParametersDto**](ParametersDto.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getPrivacy**
> getPrivacy()

Политика конфиденциальности

Политика конфиденциальности

### Example
```dart
import 'package:auth_api/api.dart';

final api = AuthApi().getAuthControllerApi();

try {
    api.getPrivacy();
} catch on DioException (e) {
    print('Exception when calling AuthControllerApi->getPrivacy: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: file

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getSafety**
> getSafety()

Памятка при ракетной опасности

Памятка при ракетной опасности

### Example
```dart
import 'package:auth_api/api.dart';

final api = AuthApi().getAuthControllerApi();

try {
    api.getSafety();
} catch on DioException (e) {
    print('Exception when calling AuthControllerApi->getSafety: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: file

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
> JsonObject logout(authorization)

Выход

Выход

### Example
```dart
import 'package:auth_api/api.dart';

final api = AuthApi().getAuthControllerApi();
final String authorization = authorization_example; // String | 

try {
    final response = api.logout(authorization);
    print(response);
} catch on DioException (e) {
    print('Exception when calling AuthControllerApi->logout: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **authorization** | **String**|  | 

### Return type

[**JsonObject**](JsonObject.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, */*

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

