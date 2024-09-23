# messages_api.api.MessageControllerApi

## Load the API package
```dart
import 'package:messages_api/api.dart';
```

All URIs are relative to *http://213.108.4.75:8083*

Method | HTTP request | Description
------------- | ------------- | -------------
[**checkAuth**](MessageControllerApi.md#checkauth) | **GET** /service-message/api/v1/sms/check_auth | Проверка наличия доступа к сервису отправки SMS
[**confirmNotice**](MessageControllerApi.md#confirmnotice) | **POST** /service-message/api/v1/confirm_notice | Подтверждение секретного кода
[**getBalance**](MessageControllerApi.md#getbalance) | **GET** /service-message/api/v1/sms/get_balance | Проверка баланса
[**getRandomDigitalSequence**](MessageControllerApi.md#getrandomdigitalsequence) | **GET** /service-message/api/v1/tools/get_int_random | Генератор случайной последовательности
[**getSmsInterval**](MessageControllerApi.md#getsmsinterval) | **GET** /service-message/api/v1/sms/public/interval | Интервал отправки SMS-сообщений
[**getTariffs**](MessageControllerApi.md#gettariffs) | **GET** /service-message/api/v1/sms/get_tariffs | Тарифы
[**sendEmailSecret**](MessageControllerApi.md#sendemailsecret) | **POST** /service-message/api/v1/mail/send_secret | Отправка email с секретным кодом
[**sendMail**](MessageControllerApi.md#sendmail) | **POST** /service-message/api/v1/mail/send | Отправка email
[**sendSms**](MessageControllerApi.md#sendsms) | **POST** /service-message/api/v1/sms/send | Отправка sms
[**sendSmsSecret**](MessageControllerApi.md#sendsmssecret) | **POST** /service-message/api/v1/sms/send_secret | Отправка sms с секретным кодом
[**smsAeroCallback**](MessageControllerApi.md#smsaerocallback) | **POST** /service-message/api/v1/sms/callback | Адрес callback для получения уведомлений


# **checkAuth**
> String checkAuth()

Проверка наличия доступа к сервису отправки SMS

Проверяет доступность к внешенму сервису отправки SMS

### Example
```dart
import 'package:messages_api/api.dart';

final api = MessagesApi().getMessageControllerApi();

try {
    final response = api.checkAuth();
    print(response);
} catch on DioException (e) {
    print('Exception when calling MessageControllerApi->checkAuth: $e\n');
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

# **confirmNotice**
> String confirmNotice(confirm)

Подтверждение секретного кода

Проверяет одноразовый секретный код, отправленный клиентом

### Example
```dart
import 'package:messages_api/api.dart';

final api = MessagesApi().getMessageControllerApi();
final Confirm confirm = ; // Confirm | 

try {
    final response = api.confirmNotice(confirm);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MessageControllerApi->confirmNotice: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **confirm** | [**Confirm**](Confirm.md)|  | 

### Return type

**String**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getBalance**
> String getBalance()

Проверка баланса

Проверяет баланс средств на счете сервиса отправки SMS

### Example
```dart
import 'package:messages_api/api.dart';

final api = MessagesApi().getMessageControllerApi();

try {
    final response = api.getBalance();
    print(response);
} catch on DioException (e) {
    print('Exception when calling MessageControllerApi->getBalance: $e\n');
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
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getRandomDigitalSequence**
> Random getRandomDigitalSequence(length)

Генератор случайной последовательности

Возвращает случайную последовательность цифр заданной длины

### Example
```dart
import 'package:messages_api/api.dart';

final api = MessagesApi().getMessageControllerApi();
final int length = 56; // int | 

try {
    final response = api.getRandomDigitalSequence(length);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MessageControllerApi->getRandomDigitalSequence: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **length** | **int**|  | 

### Return type

[**Random**](Random.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getSmsInterval**
> BasicValue getSmsInterval()

Интервал отправки SMS-сообщений

Интервал отправки SMS-сообщений

### Example
```dart
import 'package:messages_api/api.dart';

final api = MessagesApi().getMessageControllerApi();

try {
    final response = api.getSmsInterval();
    print(response);
} catch on DioException (e) {
    print('Exception when calling MessageControllerApi->getSmsInterval: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**BasicValue**](BasicValue.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getTariffs**
> String getTariffs()

Тарифы

Тарифы внешнего сервисе отправки SMS

### Example
```dart
import 'package:messages_api/api.dart';

final api = MessagesApi().getMessageControllerApi();

try {
    final response = api.getTariffs();
    print(response);
} catch on DioException (e) {
    print('Exception when calling MessageControllerApi->getTariffs: $e\n');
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
 - **Accept**: */*

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendEmailSecret**
> BasicValue sendEmailSecret(messageSecret, contentType)

Отправка email с секретным кодом

Отправляет секретный email с секретным кодом заданному адресату средствами сервиса

### Example
```dart
import 'package:messages_api/api.dart';

final api = MessagesApi().getMessageControllerApi();
final MessageSecret messageSecret = ; // MessageSecret | 
final String contentType = contentType_example; // String | 

try {
    final response = api.sendEmailSecret(messageSecret, contentType);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MessageControllerApi->sendEmailSecret: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **messageSecret** | [**MessageSecret**](MessageSecret.md)|  | 
 **contentType** | **String**|  | [optional] 

### Return type

[**BasicValue**](BasicValue.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendMail**
> MessageSecret sendMail(message, contentType)

Отправка email

Отправляет email заданному адресату средствами сервиса

### Example
```dart
import 'package:messages_api/api.dart';

final api = MessagesApi().getMessageControllerApi();
final Message message = ; // Message | 
final String contentType = contentType_example; // String | 

try {
    final response = api.sendMail(message, contentType);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MessageControllerApi->sendMail: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **message** | [**Message**](Message.md)|  | 
 **contentType** | **String**|  | [optional] 

### Return type

[**MessageSecret**](MessageSecret.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendSms**
> JsonObject sendSms(message, contentType)

Отправка sms

Отправляет sms заданному адресату средствами сервиса

### Example
```dart
import 'package:messages_api/api.dart';

final api = MessagesApi().getMessageControllerApi();
final Message message = ; // Message | 
final String contentType = contentType_example; // String | 

try {
    final response = api.sendSms(message, contentType);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MessageControllerApi->sendSms: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **message** | [**Message**](Message.md)|  | 
 **contentType** | **String**|  | [optional] 

### Return type

[**JsonObject**](JsonObject.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendSmsSecret**
> JsonObject sendSmsSecret(messageSecret, contentType)

Отправка sms с секретным кодом

Отправляет sms с секртетным кодом заданному адресату средствами сервиса

### Example
```dart
import 'package:messages_api/api.dart';

final api = MessagesApi().getMessageControllerApi();
final MessageSecret messageSecret = ; // MessageSecret | 
final String contentType = contentType_example; // String | 

try {
    final response = api.sendSmsSecret(messageSecret, contentType);
    print(response);
} catch on DioException (e) {
    print('Exception when calling MessageControllerApi->sendSmsSecret: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **messageSecret** | [**MessageSecret**](MessageSecret.md)|  | 
 **contentType** | **String**|  | [optional] 

### Return type

[**JsonObject**](JsonObject.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **smsAeroCallback**
> smsAeroCallback(body)

Адрес callback для получения уведомлений

Ожидает уведомления от внешнего сервиса отправки SMS по этому URL

### Example
```dart
import 'package:messages_api/api.dart';

final api = MessagesApi().getMessageControllerApi();
final String body = body_example; // String | 

try {
    api.smsAeroCallback(body);
} catch on DioException (e) {
    print('Exception when calling MessageControllerApi->smsAeroCallback: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **body** | **String**|  | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

