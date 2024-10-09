// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exception.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Exception extends Exception {
  @override
  final String? message;

  factory _$Exception([void Function(ExceptionBuilder)? updates]) =>
      (new ExceptionBuilder()..update(updates))._build();

  _$Exception._({this.message}) : super._();

  @override
  Exception rebuild(void Function(ExceptionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ExceptionBuilder toBuilder() => new ExceptionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Exception && message == other.message;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Exception')..add('message', message))
        .toString();
  }
}

class ExceptionBuilder implements Builder<Exception, ExceptionBuilder> {
  _$Exception? _$v;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  ExceptionBuilder() {
    Exception._defaults(this);
  }

  ExceptionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _message = $v.message;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Exception other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$Exception;
  }

  @override
  void update(void Function(ExceptionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Exception build() => _build();

  _$Exception _build() {
    final _$result = _$v ?? new _$Exception._(message: message);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
