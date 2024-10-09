// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SupplierDto extends SupplierDto {
  @override
  final int? id;
  @override
  final String? name;
  @override
  final String? mobile;
  @override
  final String? email;
  @override
  final String? description;
  @override
  final DateTime? createDate;
  @override
  final DateTime? updateDate;

  factory _$SupplierDto([void Function(SupplierDtoBuilder)? updates]) =>
      (new SupplierDtoBuilder()..update(updates))._build();

  _$SupplierDto._(
      {this.id,
      this.name,
      this.mobile,
      this.email,
      this.description,
      this.createDate,
      this.updateDate})
      : super._();

  @override
  SupplierDto rebuild(void Function(SupplierDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SupplierDtoBuilder toBuilder() => new SupplierDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SupplierDto &&
        id == other.id &&
        name == other.name &&
        mobile == other.mobile &&
        email == other.email &&
        description == other.description &&
        createDate == other.createDate &&
        updateDate == other.updateDate;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, mobile.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, createDate.hashCode);
    _$hash = $jc(_$hash, updateDate.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SupplierDto')
          ..add('id', id)
          ..add('name', name)
          ..add('mobile', mobile)
          ..add('email', email)
          ..add('description', description)
          ..add('createDate', createDate)
          ..add('updateDate', updateDate))
        .toString();
  }
}

class SupplierDtoBuilder implements Builder<SupplierDto, SupplierDtoBuilder> {
  _$SupplierDto? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _mobile;
  String? get mobile => _$this._mobile;
  set mobile(String? mobile) => _$this._mobile = mobile;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  DateTime? _createDate;
  DateTime? get createDate => _$this._createDate;
  set createDate(DateTime? createDate) => _$this._createDate = createDate;

  DateTime? _updateDate;
  DateTime? get updateDate => _$this._updateDate;
  set updateDate(DateTime? updateDate) => _$this._updateDate = updateDate;

  SupplierDtoBuilder() {
    SupplierDto._defaults(this);
  }

  SupplierDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _mobile = $v.mobile;
      _email = $v.email;
      _description = $v.description;
      _createDate = $v.createDate;
      _updateDate = $v.updateDate;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SupplierDto other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$SupplierDto;
  }

  @override
  void update(void Function(SupplierDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SupplierDto build() => _build();

  _$SupplierDto _build() {
    final _$result = _$v ??
        new _$SupplierDto._(
            id: id,
            name: name,
            mobile: mobile,
            email: email,
            description: description,
            createDate: createDate,
            updateDate: updateDate);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
