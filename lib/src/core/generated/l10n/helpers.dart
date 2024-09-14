import 'package:belgorod_shelter/src/core/generated/l10n/app_strings.dart';
import 'package:localized_string/localized_string.dart';

LocalizedString localizedString(String Function(AppStrings s) factory) {
  return LocalizedString.fromFactory((context) => factory(AppStrings.of(context)));
}
