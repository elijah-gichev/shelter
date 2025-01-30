// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parameters_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ParametersDto extends ParametersDto {
  @override
  final bool? authProvider;
  @override
  final String? softUpdateVer;
  @override
  final String? forceUpdateVer;
  @override
  final BuiltSet<ResourceDto>? resources;

  factory _$ParametersDto([void Function(ParametersDtoBuilder)? updates]) =>
      (new ParametersDtoBuilder()..update(updates))._build();

  _$ParametersDto._(
      {this.authProvider,
      this.softUpdateVer,
      this.forceUpdateVer,
      this.resources})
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
        authProvider == other.authProvider &&
        softUpdateVer == other.softUpdateVer &&
        forceUpdateVer == other.forceUpdateVer &&
        resources == other.resources;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, authProvider.hashCode);
    _$hash = $jc(_$hash, softUpdateVer.hashCode);
    _$hash = $jc(_$hash, forceUpdateVer.hashCode);
    _$hash = $jc(_$hash, resources.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ParametersDto')
          ..add('authProvider', authProvider)
          ..add('softUpdateVer', softUpdateVer)
          ..add('forceUpdateVer', forceUpdateVer)
          ..add('resources', resources))
        .toString();
  }
}

class ParametersDtoBuilder
    implements Builder<ParametersDto, ParametersDtoBuilder> {
  _$ParametersDto? _$v;

  bool? _authProvider;
  bool? get authProvider => _$this._authProvider;
  set authProvider(bool? authProvider) => _$this._authProvider = authProvider;

  String? _softUpdateVer;
  String? get softUpdateVer => _$this._softUpdateVer;
  set softUpdateVer(String? softUpdateVer) =>
      _$this._softUpdateVer = softUpdateVer;

  String? _forceUpdateVer;
  String? get forceUpdateVer => _$this._forceUpdateVer;
  set forceUpdateVer(String? forceUpdateVer) =>
      _$this._forceUpdateVer = forceUpdateVer;

  SetBuilder<ResourceDto>? _resources;
  SetBuilder<ResourceDto> get resources =>
      _$this._resources ??= new SetBuilder<ResourceDto>();
  set resources(SetBuilder<ResourceDto>? resources) =>
      _$this._resources = resources;

  ParametersDtoBuilder() {
    ParametersDto._defaults(this);
  }

  ParametersDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _authProvider = $v.authProvider;
      _softUpdateVer = $v.softUpdateVer;
      _forceUpdateVer = $v.forceUpdateVer;
      _resources = $v.resources?.toBuilder();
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
    _$ParametersDto _$result;
    try {
      _$result = _$v ??
          new _$ParametersDto._(
              authProvider: authProvider,
              softUpdateVer: softUpdateVer,
              forceUpdateVer: forceUpdateVer,
              resources: _resources?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'resources';
        _resources?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'ParametersDto', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
