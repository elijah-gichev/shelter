// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'firebase_token.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FirebaseToken extends FirebaseToken {
  @override
  final String? firebaseToken;
  @override
  final bool? pushEnabled;

  factory _$FirebaseToken([void Function(FirebaseTokenBuilder)? updates]) =>
      (new FirebaseTokenBuilder()..update(updates))._build();

  _$FirebaseToken._({this.firebaseToken, this.pushEnabled}) : super._();

  @override
  FirebaseToken rebuild(void Function(FirebaseTokenBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  FirebaseTokenBuilder toBuilder() => new FirebaseTokenBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FirebaseToken &&
        firebaseToken == other.firebaseToken &&
        pushEnabled == other.pushEnabled;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, firebaseToken.hashCode);
    _$hash = $jc(_$hash, pushEnabled.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FirebaseToken')
          ..add('firebaseToken', firebaseToken)
          ..add('pushEnabled', pushEnabled))
        .toString();
  }
}

class FirebaseTokenBuilder
    implements Builder<FirebaseToken, FirebaseTokenBuilder> {
  _$FirebaseToken? _$v;

  String? _firebaseToken;
  String? get firebaseToken => _$this._firebaseToken;
  set firebaseToken(String? firebaseToken) =>
      _$this._firebaseToken = firebaseToken;

  bool? _pushEnabled;
  bool? get pushEnabled => _$this._pushEnabled;
  set pushEnabled(bool? pushEnabled) => _$this._pushEnabled = pushEnabled;

  FirebaseTokenBuilder() {
    FirebaseToken._defaults(this);
  }

  FirebaseTokenBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _firebaseToken = $v.firebaseToken;
      _pushEnabled = $v.pushEnabled;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FirebaseToken other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$FirebaseToken;
  }

  @override
  void update(void Function(FirebaseTokenBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FirebaseToken build() => _build();

  _$FirebaseToken _build() {
    final _$result = _$v ??
        new _$FirebaseToken._(
            firebaseToken: firebaseToken, pushEnabled: pushEnabled);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
