// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'random.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Random extends Random {
  @override
  final String? value;

  factory _$Random([void Function(RandomBuilder)? updates]) =>
      (new RandomBuilder()..update(updates))._build();

  _$Random._({this.value}) : super._();

  @override
  Random rebuild(void Function(RandomBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RandomBuilder toBuilder() => new RandomBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Random && value == other.value;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Random')..add('value', value))
        .toString();
  }
}

class RandomBuilder implements Builder<Random, RandomBuilder> {
  _$Random? _$v;

  String? _value;
  String? get value => _$this._value;
  set value(String? value) => _$this._value = value;

  RandomBuilder() {
    Random._defaults(this);
  }

  RandomBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _value = $v.value;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Random other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$Random;
  }

  @override
  void update(void Function(RandomBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Random build() => _build();

  _$Random _build() {
    final _$result = _$v ?? new _$Random._(value: value);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
