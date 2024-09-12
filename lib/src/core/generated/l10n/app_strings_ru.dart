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
}
