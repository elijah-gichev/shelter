// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'poi_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PoiDto extends PoiDto {
  @override
  final int? id;
  @override
  final String? externalId;
  @override
  final String? address;
  @override
  final String? description;
  @override
  final num? lat;
  @override
  final num? lon;
  @override
  final DateTime? createDate;
  @override
  final DateTime? updateDate;
  @override
  final PoiTypeDto? poiType;
  @override
  final SupplierDto? supplier;
  @override
  final bool? active;

  factory _$PoiDto([void Function(PoiDtoBuilder)? updates]) =>
      (new PoiDtoBuilder()..update(updates))._build();

  _$PoiDto._(
      {this.id,
      this.externalId,
      this.address,
      this.description,
      this.lat,
      this.lon,
      this.createDate,
      this.updateDate,
      this.poiType,
      this.supplier,
      this.active})
      : super._();

  @override
  PoiDto rebuild(void Function(PoiDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PoiDtoBuilder toBuilder() => new PoiDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PoiDto &&
        id == other.id &&
        externalId == other.externalId &&
        address == other.address &&
        description == other.description &&
        lat == other.lat &&
        lon == other.lon &&
        createDate == other.createDate &&
        updateDate == other.updateDate &&
        poiType == other.poiType &&
        supplier == other.supplier &&
        active == other.active;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, externalId.hashCode);
    _$hash = $jc(_$hash, address.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, lat.hashCode);
    _$hash = $jc(_$hash, lon.hashCode);
    _$hash = $jc(_$hash, createDate.hashCode);
    _$hash = $jc(_$hash, updateDate.hashCode);
    _$hash = $jc(_$hash, poiType.hashCode);
    _$hash = $jc(_$hash, supplier.hashCode);
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PoiDto')
          ..add('id', id)
          ..add('externalId', externalId)
          ..add('address', address)
          ..add('description', description)
          ..add('lat', lat)
          ..add('lon', lon)
          ..add('createDate', createDate)
          ..add('updateDate', updateDate)
          ..add('poiType', poiType)
          ..add('supplier', supplier)
          ..add('active', active))
        .toString();
  }
}

class PoiDtoBuilder implements Builder<PoiDto, PoiDtoBuilder> {
  _$PoiDto? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _externalId;
  String? get externalId => _$this._externalId;
  set externalId(String? externalId) => _$this._externalId = externalId;

  String? _address;
  String? get address => _$this._address;
  set address(String? address) => _$this._address = address;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  num? _lat;
  num? get lat => _$this._lat;
  set lat(num? lat) => _$this._lat = lat;

  num? _lon;
  num? get lon => _$this._lon;
  set lon(num? lon) => _$this._lon = lon;

  DateTime? _createDate;
  DateTime? get createDate => _$this._createDate;
  set createDate(DateTime? createDate) => _$this._createDate = createDate;

  DateTime? _updateDate;
  DateTime? get updateDate => _$this._updateDate;
  set updateDate(DateTime? updateDate) => _$this._updateDate = updateDate;

  PoiTypeDtoBuilder? _poiType;
  PoiTypeDtoBuilder get poiType => _$this._poiType ??= new PoiTypeDtoBuilder();
  set poiType(PoiTypeDtoBuilder? poiType) => _$this._poiType = poiType;

  SupplierDtoBuilder? _supplier;
  SupplierDtoBuilder get supplier =>
      _$this._supplier ??= new SupplierDtoBuilder();
  set supplier(SupplierDtoBuilder? supplier) => _$this._supplier = supplier;

  bool? _active;
  bool? get active => _$this._active;
  set active(bool? active) => _$this._active = active;

  PoiDtoBuilder() {
    PoiDto._defaults(this);
  }

  PoiDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _externalId = $v.externalId;
      _address = $v.address;
      _description = $v.description;
      _lat = $v.lat;
      _lon = $v.lon;
      _createDate = $v.createDate;
      _updateDate = $v.updateDate;
      _poiType = $v.poiType?.toBuilder();
      _supplier = $v.supplier?.toBuilder();
      _active = $v.active;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PoiDto other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$PoiDto;
  }

  @override
  void update(void Function(PoiDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PoiDto build() => _build();

  _$PoiDto _build() {
    _$PoiDto _$result;
    try {
      _$result = _$v ??
          new _$PoiDto._(
              id: id,
              externalId: externalId,
              address: address,
              description: description,
              lat: lat,
              lon: lon,
              createDate: createDate,
              updateDate: updateDate,
              poiType: _poiType?.build(),
              supplier: _supplier?.build(),
              active: active);
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'poiType';
        _poiType?.build();
        _$failedField = 'supplier';
        _supplier?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'PoiDto', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
