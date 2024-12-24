import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_strings_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppStrings
/// returned by `AppStrings.of(context)`.
///
/// Applications need to include `AppStrings.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_strings.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppStrings.localizationsDelegates,
///   supportedLocales: AppStrings.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppStrings.supportedLocales
/// property.
abstract class AppStrings {
  AppStrings(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppStrings of(BuildContext context) {
    return Localizations.of<AppStrings>(context, AppStrings)!;
  }

  static const LocalizationsDelegate<AppStrings> delegate = _AppStringsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ru')
  ];

  /// No description provided for @onboarding1Description.
  ///
  /// In ru, this message translates to:
  /// **'Разрешите приложению использовать геолокацию, чтобы мы могли подсказать вам ближайшие укрытия'**
  String get onboarding1Description;

  /// No description provided for @onboarding2Description.
  ///
  /// In ru, this message translates to:
  /// **'Приложение автоматически покажет вам ближайшие укрытия на карте. Выберите одно из них и постройте маршрут'**
  String get onboarding2Description;

  /// No description provided for @onboarding3Description.
  ///
  /// In ru, this message translates to:
  /// **'Вы можете вручную настроить  какие типы укрытий выводить на экране'**
  String get onboarding3Description;

  /// No description provided for @onboarding4Description.
  ///
  /// In ru, this message translates to:
  /// **'Или построить маршрут от точки до точки, с указанием ближайших укрытий по маршруту'**
  String get onboarding4Description;

  /// No description provided for @onboardingSkip.
  ///
  /// In ru, this message translates to:
  /// **'Пропустить'**
  String get onboardingSkip;

  /// No description provided for @enterPhoneNumberForAuth.
  ///
  /// In ru, this message translates to:
  /// **'Введите номер телефона для авторизации'**
  String get enterPhoneNumberForAuth;

  /// No description provided for @loginConfirmation.
  ///
  /// In ru, this message translates to:
  /// **'Регистрируясь, я соглашаюсь с'**
  String get loginConfirmation;

  /// No description provided for @loginLicenseAgreement.
  ///
  /// In ru, this message translates to:
  /// **'Лицензионным соглашением'**
  String get loginLicenseAgreement;

  /// No description provided for @loginAnd.
  ///
  /// In ru, this message translates to:
  /// **'и'**
  String get loginAnd;

  /// No description provided for @loginPrivacyPolicy.
  ///
  /// In ru, this message translates to:
  /// **'условиями обработки персональных данных'**
  String get loginPrivacyPolicy;

  /// No description provided for @loginYandex.
  ///
  /// In ru, this message translates to:
  /// **'Войти через Яндекс'**
  String get loginYandex;

  /// No description provided for @loginVk.
  ///
  /// In ru, this message translates to:
  /// **'Войти через Вконтакте'**
  String get loginVk;

  /// No description provided for @loginContinue.
  ///
  /// In ru, this message translates to:
  /// **'Продолжить'**
  String get loginContinue;

  /// No description provided for @resendIn.
  ///
  /// In ru, this message translates to:
  /// **'Отправить повторно через'**
  String get resendIn;

  /// No description provided for @resend.
  ///
  /// In ru, this message translates to:
  /// **'Отправить повторно'**
  String get resend;

  /// No description provided for @codeFromSms.
  ///
  /// In ru, this message translates to:
  /// **'Код из СМС'**
  String get codeFromSms;

  /// No description provided for @sentItToNumber.
  ///
  /// In ru, this message translates to:
  /// **'Отправили его на номер'**
  String get sentItToNumber;

  /// No description provided for @requiredField.
  ///
  /// In ru, this message translates to:
  /// **'Поле обязательно для заполнения'**
  String get requiredField;

  /// No description provided for @incorrectPhone.
  ///
  /// In ru, this message translates to:
  /// **'Некорректный номер телефона'**
  String get incorrectPhone;

  /// No description provided for @incorrectCode.
  ///
  /// In ru, this message translates to:
  /// **'Некорректный код'**
  String get incorrectCode;

  /// No description provided for @on.
  ///
  /// In ru, this message translates to:
  /// **'Включено'**
  String get on;

  /// No description provided for @off.
  ///
  /// In ru, this message translates to:
  /// **'Отключено'**
  String get off;

  /// No description provided for @modularShelter.
  ///
  /// In ru, this message translates to:
  /// **'Модульные укрытия'**
  String get modularShelter;

  /// No description provided for @entranceShelter.
  ///
  /// In ru, this message translates to:
  /// **'Подъезды'**
  String get entranceShelter;

  /// No description provided for @basementShelter.
  ///
  /// In ru, this message translates to:
  /// **'Подвалы'**
  String get basementShelter;

  /// No description provided for @bunkerShelter.
  ///
  /// In ru, this message translates to:
  /// **'Блиндажи и переходы'**
  String get bunkerShelter;

  /// No description provided for @mapLoadingMessage1.
  ///
  /// In ru, this message translates to:
  /// **'Обновляю данные'**
  String get mapLoadingMessage1;

  /// No description provided for @mapLoadingMessage2.
  ///
  /// In ru, this message translates to:
  /// **'Наношу укрытия на карту'**
  String get mapLoadingMessage2;

  /// No description provided for @mapLoadingMessage3.
  ///
  /// In ru, this message translates to:
  /// **'Осталось недолго'**
  String get mapLoadingMessage3;

  /// No description provided for @buildRoute.
  ///
  /// In ru, this message translates to:
  /// **'Построить маршрут'**
  String get buildRoute;

  /// No description provided for @goToShelter.
  ///
  /// In ru, this message translates to:
  /// **'Иду в укрытие!'**
  String get goToShelter;

  /// No description provided for @resetRoute.
  ///
  /// In ru, this message translates to:
  /// **'Сбросить маршрут'**
  String get resetRoute;

  /// No description provided for @route.
  ///
  /// In ru, this message translates to:
  /// **'Маршрут'**
  String get route;

  /// No description provided for @from.
  ///
  /// In ru, this message translates to:
  /// **'Откуда'**
  String get from;

  /// No description provided for @to.
  ///
  /// In ru, this message translates to:
  /// **'Куда'**
  String get to;

  /// No description provided for @notificationAboutRocketWarning.
  ///
  /// In ru, this message translates to:
  /// **'Оповещения\nо ракетной\nопасности'**
  String get notificationAboutRocketWarning;

  /// No description provided for @reminderAboutRocketWarning.
  ///
  /// In ru, this message translates to:
  /// **'Памятка\nо действиях\nпри ракетной\nопасности'**
  String get reminderAboutRocketWarning;

  /// No description provided for @writeToSupport.
  ///
  /// In ru, this message translates to:
  /// **'Написать в техподдержку'**
  String get writeToSupport;

  /// No description provided for @licenseAgreement.
  ///
  /// In ru, this message translates to:
  /// **'Лицензионное соглашение'**
  String get licenseAgreement;

  /// No description provided for @termsProcessingPersonalData.
  ///
  /// In ru, this message translates to:
  /// **'Условия обработки персональных данных'**
  String get termsProcessingPersonalData;

  /// No description provided for @yourAccount.
  ///
  /// In ru, this message translates to:
  /// **'Ваш аккаунт'**
  String get yourAccount;

  /// No description provided for @offlineMode.
  ///
  /// In ru, this message translates to:
  /// **'Оффлайн режим'**
  String get offlineMode;

  /// No description provided for @buildRouteNotAvailable.
  ///
  /// In ru, this message translates to:
  /// **'Построение машрутов\nнедоступно'**
  String get buildRouteNotAvailable;

  /// No description provided for @notificationsNotAvailable.
  ///
  /// In ru, this message translates to:
  /// **'Получение оповещений\nнедоступно'**
  String get notificationsNotAvailable;

  /// No description provided for @exit.
  ///
  /// In ru, this message translates to:
  /// **'Выйти'**
  String get exit;

  /// No description provided for @areYouSureToExit.
  ///
  /// In ru, this message translates to:
  /// **'Уверены, что хотите выйти?'**
  String get areYouSureToExit;

  /// No description provided for @yesExit.
  ///
  /// In ru, this message translates to:
  /// **'Да, выйти'**
  String get yesExit;

  /// No description provided for @cancel.
  ///
  /// In ru, this message translates to:
  /// **'Отменить'**
  String get cancel;

  /// No description provided for @hasNewUpdate.
  ///
  /// In ru, this message translates to:
  /// **'Новое обновление'**
  String get hasNewUpdate;

  /// No description provided for @updateRecommendation.
  ///
  /// In ru, this message translates to:
  /// **'Рекомендуем обновить приложение до последней версии, чтобы использовать все его функции'**
  String get updateRecommendation;

  /// No description provided for @updateRequired.
  ///
  /// In ru, this message translates to:
  /// **'Для продолжения использования приложеня, его необходимо обновить до последней версии'**
  String get updateRequired;

  /// No description provided for @toUpdate.
  ///
  /// In ru, this message translates to:
  /// **'К обновлению'**
  String get toUpdate;

  /// No description provided for @updateLater.
  ///
  /// In ru, this message translates to:
  /// **'Обновить позже'**
  String get updateLater;

  /// No description provided for @goToUpdate.
  ///
  /// In ru, this message translates to:
  /// **'Перейти к обновлению'**
  String get goToUpdate;

  /// No description provided for @findedShelters.
  ///
  /// In ru, this message translates to:
  /// **'Найдено укрытий: '**
  String get findedShelters;

  /// No description provided for @noAlertDangerDescription.
  ///
  /// In ru, this message translates to:
  /// **'Опасность на территории Белгородской области не объявлена'**
  String get noAlertDangerDescription;

  /// No description provided for @close.
  ///
  /// In ru, this message translates to:
  /// **'Закрыть'**
  String get close;

  /// No description provided for @somethingWentWrong.
  ///
  /// In ru, this message translates to:
  /// **'Что-то пошло не так!'**
  String get somethingWentWrong;

  /// No description provided for @somethingWentWrongTryAnotherApproach.
  ///
  /// In ru, this message translates to:
  /// **'Что-то пошло не так! Попробуйте иной способ авторизации!'**
  String get somethingWentWrongTryAnotherApproach;

  /// No description provided for @onCar.
  ///
  /// In ru, this message translates to:
  /// **'На машине'**
  String get onCar;

  /// No description provided for @byWalk.
  ///
  /// In ru, this message translates to:
  /// **'Пешком'**
  String get byWalk;

  /// No description provided for @notDefined.
  ///
  /// In ru, this message translates to:
  /// **'Не определен'**
  String get notDefined;

  /// No description provided for @servesBy.
  ///
  /// In ru, this message translates to:
  /// **'Обслуживает: '**
  String get servesBy;

  /// No description provided for @phoneShort.
  ///
  /// In ru, this message translates to:
  /// **'тел.: '**
  String get phoneShort;

  /// No description provided for @version.
  ///
  /// In ru, this message translates to:
  /// **'Версия: '**
  String get version;

  /// No description provided for @serverNotAvailable.
  ///
  /// In ru, this message translates to:
  /// **'Сервер обновлений недоступен, повторите попытку позже.'**
  String get serverNotAvailable;
}

class _AppStringsDelegate extends LocalizationsDelegate<AppStrings> {
  const _AppStringsDelegate();

  @override
  Future<AppStrings> load(Locale locale) {
    return SynchronousFuture<AppStrings>(lookupAppStrings(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppStringsDelegate old) => false;
}

AppStrings lookupAppStrings(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ru': return AppStringsRu();
  }

  throw FlutterError(
    'AppStrings.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
