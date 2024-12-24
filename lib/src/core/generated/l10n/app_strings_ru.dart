import 'app_strings.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppStringsRu extends AppStrings {
  AppStringsRu([String locale = 'ru']) : super(locale);

  @override
  String get onboarding1Description => 'Разрешите приложению использовать геолокацию, чтобы мы могли подсказать вам ближайшие укрытия';

  @override
  String get onboarding2Description => 'Приложение автоматически покажет вам ближайшие укрытия на карте. Выберите одно из них и постройте маршрут';

  @override
  String get onboarding3Description => 'Вы можете вручную настроить  какие типы укрытий выводить на экране';

  @override
  String get onboarding4Description => 'Или построить маршрут от точки до точки, с указанием ближайших укрытий по маршруту';

  @override
  String get onboardingSkip => 'Пропустить';

  @override
  String get enterPhoneNumberForAuth => 'Введите номер телефона для авторизации';

  @override
  String get loginConfirmation => 'Регистрируясь, я соглашаюсь с';

  @override
  String get loginLicenseAgreement => 'Лицензионным соглашением';

  @override
  String get loginAnd => 'и';

  @override
  String get loginPrivacyPolicy => 'условиями обработки персональных данных';

  @override
  String get loginYandex => 'Войти через Яндекс';

  @override
  String get loginVk => 'Войти через Вконтакте';

  @override
  String get loginContinue => 'Продолжить';

  @override
  String get resendIn => 'Отправить повторно через';

  @override
  String get resend => 'Отправить повторно';

  @override
  String get codeFromSms => 'Код из СМС';

  @override
  String get sentItToNumber => 'Отправили его на номер';

  @override
  String get requiredField => 'Поле обязательно для заполнения';

  @override
  String get incorrectPhone => 'Некорректный номер телефона';

  @override
  String get incorrectCode => 'Некорректный код';

  @override
  String get on => 'Включено';

  @override
  String get off => 'Отключено';

  @override
  String get modularShelter => 'Модульные укрытия';

  @override
  String get entranceShelter => 'Подъезды';

  @override
  String get basementShelter => 'Подвалы';

  @override
  String get bunkerShelter => 'Блиндажи и переходы';

  @override
  String get mapLoadingMessage1 => 'Обновляю данные';

  @override
  String get mapLoadingMessage2 => 'Наношу укрытия на карту';

  @override
  String get mapLoadingMessage3 => 'Осталось недолго';

  @override
  String get buildRoute => 'Построить маршрут';

  @override
  String get goToShelter => 'Иду в укрытие!';

  @override
  String get resetRoute => 'Сбросить маршрут';

  @override
  String get route => 'Маршрут';

  @override
  String get from => 'Откуда';

  @override
  String get to => 'Куда';

  @override
  String get notificationAboutRocketWarning => 'Оповещения\nо ракетной\nопасности';

  @override
  String get reminderAboutRocketWarning => 'Памятка\nо действиях\nпри ракетной\nопасности';

  @override
  String get writeToSupport => 'Написать в техподдержку';

  @override
  String get licenseAgreement => 'Лицензионное соглашение';

  @override
  String get termsProcessingPersonalData => 'Условия обработки персональных данных';

  @override
  String get yourAccount => 'Ваш аккаунт';

  @override
  String get offlineMode => 'Оффлайн режим';

  @override
  String get buildRouteNotAvailable => 'Построение машрутов\nнедоступно';

  @override
  String get notificationsNotAvailable => 'Получение оповещений\nнедоступно';

  @override
  String get exit => 'Выйти';

  @override
  String get areYouSureToExit => 'Уверены, что хотите выйти?';

  @override
  String get yesExit => 'Да, выйти';

  @override
  String get cancel => 'Отменить';

  @override
  String get hasNewUpdate => 'Новое обновление';

  @override
  String get updateRecommendation => 'Рекомендуем обновить приложение до последней версии, чтобы использовать все его функции';

  @override
  String get updateRequired => 'Для продолжения использования приложеня, его необходимо обновить до последней версии';

  @override
  String get toUpdate => 'К обновлению';

  @override
  String get updateLater => 'Обновить позже';

  @override
  String get goToUpdate => 'Перейти к обновлению';

  @override
  String get findedShelters => 'Найдено укрытий: ';

  @override
  String get noAlertDangerDescription => 'Опасность на территории Белгородской области не объявлена';

  @override
  String get close => 'Закрыть';

  @override
  String get somethingWentWrong => 'Что-то пошло не так!';

  @override
  String get somethingWentWrongTryAnotherApproach => 'Что-то пошло не так! Попробуйте иной способ авторизации!';

  @override
  String get onCar => 'На машине';

  @override
  String get byWalk => 'Пешком';

  @override
  String get notDefined => 'Не определен';

  @override
  String get servesBy => 'Обслуживает: ';

  @override
  String get phoneShort => 'тел.: ';

  @override
  String get version => 'Версия: ';

  @override
  String get serverNotAvailable => 'Сервер обновлений недоступен, повторите попытку позже.';
}
