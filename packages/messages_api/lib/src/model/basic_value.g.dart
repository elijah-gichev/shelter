// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basic_value.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BasicValue extends BasicValue {
  @override
  final String? value;

  factory _$BasicValue([void Function(BasicValueBuilder)? updates]) =>
      (new BasicValueBuilder()..update(updates))._build();

  _$BasicValue._({this.value}) : super._();

  @override
  BasicValue rebuild(void Function(BasicValueBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BasicValueBuilder toBuilder() => new BasicValueBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BasicValue && value == other.value;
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
    return (newBuiltValueToStringHelper(r'BasicValue')..add('value', value))
        .toString();
  }
}

class BasicValueBuilder implements Builder<BasicValue, BasicValueBuilder> {
  _$BasicValue? _$v;

  String? _value;
  String? get value => _$this._value;
  set value(String? value) => _$this._value = value;

  BasicValueBuilder() {
    BasicValue._defaults(this);
  }

  BasicValueBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _value = $v.value;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BasicValue other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$BasicValue;
  }

  @override
  void update(void Function(BasicValueBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BasicValue build() => _build();

  _$BasicValue _build() {
    final _$result = _$v ?? new _$BasicValue._(value: value);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
