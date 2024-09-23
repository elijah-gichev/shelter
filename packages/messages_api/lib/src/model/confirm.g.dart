// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'confirm.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Confirm extends Confirm {
  @override
  final String? identifier;
  @override
  final String? secret;

  factory _$Confirm([void Function(ConfirmBuilder)? updates]) =>
      (new ConfirmBuilder()..update(updates))._build();

  _$Confirm._({this.identifier, this.secret}) : super._();

  @override
  Confirm rebuild(void Function(ConfirmBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ConfirmBuilder toBuilder() => new ConfirmBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Confirm &&
        identifier == other.identifier &&
        secret == other.secret;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, identifier.hashCode);
    _$hash = $jc(_$hash, secret.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Confirm')
          ..add('identifier', identifier)
          ..add('secret', secret))
        .toString();
  }
}

class ConfirmBuilder implements Builder<Confirm, ConfirmBuilder> {
  _$Confirm? _$v;

  String? _identifier;
  String? get identifier => _$this._identifier;
  set identifier(String? identifier) => _$this._identifier = identifier;

  String? _secret;
  String? get secret => _$this._secret;
  set secret(String? secret) => _$this._secret = secret;

  ConfirmBuilder() {
    Confirm._defaults(this);
  }

  ConfirmBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _identifier = $v.identifier;
      _secret = $v.secret;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Confirm other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$Confirm;
  }

  @override
  void update(void Function(ConfirmBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Confirm build() => _build();

  _$Confirm _build() {
    final _$result =
        _$v ?? new _$Confirm._(identifier: identifier, secret: secret);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
