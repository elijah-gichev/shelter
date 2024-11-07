// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parameters_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ParametersDto extends ParametersDto {
  @override
  final String? supportBotUrl;
  @override
  final String? softUpdateVer;
  @override
  final String? forceUpdateVer;
  @override
  final String? licenseUrl;

  factory _$ParametersDto([void Function(ParametersDtoBuilder)? updates]) =>
      (new ParametersDtoBuilder()..update(updates))._build();

  _$ParametersDto._(
      {this.supportBotUrl,
      this.softUpdateVer,
      this.forceUpdateVer,
      this.licenseUrl})
      : super._();

  @override
  ParametersDto rebuild(void Function(ParametersDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ParametersDtoBuilder toBuilder() => new ParametersDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ParametersDto &&
        supportBotUrl == other.supportBotUrl &&
        softUpdateVer == other.softUpdateVer &&
        forceUpdateVer == other.forceUpdateVer &&
        licenseUrl == other.licenseUrl;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, supportBotUrl.hashCode);
    _$hash = $jc(_$hash, softUpdateVer.hashCode);
    _$hash = $jc(_$hash, forceUpdateVer.hashCode);
    _$hash = $jc(_$hash, licenseUrl.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ParametersDto')
          ..add('supportBotUrl', supportBotUrl)
          ..add('softUpdateVer', softUpdateVer)
          ..add('forceUpdateVer', forceUpdateVer)
          ..add('licenseUrl', licenseUrl))
        .toString();
  }
}

class ParametersDtoBuilder
    implements Builder<ParametersDto, ParametersDtoBuilder> {
  _$ParametersDto? _$v;

  String? _supportBotUrl;
  String? get supportBotUrl => _$this._supportBotUrl;
  set supportBotUrl(String? supportBotUrl) =>
      _$this._supportBotUrl = supportBotUrl;

  String? _softUpdateVer;
  String? get softUpdateVer => _$this._softUpdateVer;
  set softUpdateVer(String? softUpdateVer) =>
      _$this._softUpdateVer = softUpdateVer;

  String? _forceUpdateVer;
  String? get forceUpdateVer => _$this._forceUpdateVer;
  set forceUpdateVer(String? forceUpdateVer) =>
      _$this._forceUpdateVer = forceUpdateVer;

  String? _licenseUrl;
  String? get licenseUrl => _$this._licenseUrl;
  set licenseUrl(String? licenseUrl) => _$this._licenseUrl = licenseUrl;

  ParametersDtoBuilder() {
    ParametersDto._defaults(this);
  }

  ParametersDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _supportBotUrl = $v.supportBotUrl;
      _softUpdateVer = $v.softUpdateVer;
      _forceUpdateVer = $v.forceUpdateVer;
      _licenseUrl = $v.licenseUrl;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ParametersDto other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ParametersDto;
  }

  @override
  void update(void Function(ParametersDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ParametersDto build() => _build();

  _$ParametersDto _build() {
    final _$result = _$v ??
        new _$ParametersDto._(
            supportBotUrl: supportBotUrl,
            softUpdateVer: softUpdateVer,
            forceUpdateVer: forceUpdateVer,
            licenseUrl: licenseUrl);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
