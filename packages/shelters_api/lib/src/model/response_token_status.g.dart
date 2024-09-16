// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_token_status.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ResponseTokenStatus extends ResponseTokenStatus {
  @override
  final bool? status;

  factory _$ResponseTokenStatus(
          [void Function(ResponseTokenStatusBuilder)? updates]) =>
      (new ResponseTokenStatusBuilder()..update(updates))._build();

  _$ResponseTokenStatus._({this.status}) : super._();

  @override
  ResponseTokenStatus rebuild(
          void Function(ResponseTokenStatusBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ResponseTokenStatusBuilder toBuilder() =>
      new ResponseTokenStatusBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ResponseTokenStatus && status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ResponseTokenStatus')
          ..add('status', status))
        .toString();
  }
}

class ResponseTokenStatusBuilder
    implements Builder<ResponseTokenStatus, ResponseTokenStatusBuilder> {
  _$ResponseTokenStatus? _$v;

  bool? _status;
  bool? get status => _$this._status;
  set status(bool? status) => _$this._status = status;

  ResponseTokenStatusBuilder() {
    ResponseTokenStatus._defaults(this);
  }

  ResponseTokenStatusBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ResponseTokenStatus other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ResponseTokenStatus;
  }

  @override
  void update(void Function(ResponseTokenStatusBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ResponseTokenStatus build() => _build();

  _$ResponseTokenStatus _build() {
    final _$result = _$v ?? new _$ResponseTokenStatus._(status: status);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
