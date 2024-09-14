import 'package:localized_string/localized_string.dart';

class InputValue<V> {
  const InputValue(
    this.input, {
    this.value,
    this.cause,
  });

  final String? input;

  final V? value;

  final LocalizedString? cause;

  bool get isValid => cause == null;

  InputValue<V> copyWith({
    String? input,
    V? Function()? value,
    LocalizedString? Function()? cause,
  }) =>
      InputValue<V>(
        input ?? this.input,
        value: value != null ? value() : this.value,
        cause: cause != null ? cause() : this.cause,
      );
}

typedef InputCallback = String? Function();
