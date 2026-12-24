// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'forecast_version_item.dart';

class ForecastVersionItemMapper extends ClassMapperBase<ForecastVersionItem> {
  ForecastVersionItemMapper._();

  static ForecastVersionItemMapper? _instance;
  static ForecastVersionItemMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = ForecastVersionItemMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'ForecastVersionItem';

  static String _$filetype(ForecastVersionItem v) => v.filetype;
  static const Field<ForecastVersionItem, String> _f$filetype = Field(
    'filetype',
    _$filetype,
  );
  static String _$version(ForecastVersionItem v) => v.version;
  static const Field<ForecastVersionItem, String> _f$version = Field(
    'version',
    _$version,
  );

  @override
  final MappableFields<ForecastVersionItem> fields = const {
    #filetype: _f$filetype,
    #version: _f$version,
  };

  static ForecastVersionItem _instantiate(DecodingData data) {
    return ForecastVersionItem(
      filetype: data.dec(_f$filetype),
      version: data.dec(_f$version),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static ForecastVersionItem fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<ForecastVersionItem>(map);
  }

  static ForecastVersionItem fromJson(String json) {
    return ensureInitialized().decodeJson<ForecastVersionItem>(json);
  }
}

mixin ForecastVersionItemMappable {
  String toJson() {
    return ForecastVersionItemMapper.ensureInitialized()
        .encodeJson<ForecastVersionItem>(this as ForecastVersionItem);
  }

  Map<String, dynamic> toMap() {
    return ForecastVersionItemMapper.ensureInitialized()
        .encodeMap<ForecastVersionItem>(this as ForecastVersionItem);
  }

  ForecastVersionItemCopyWith<
    ForecastVersionItem,
    ForecastVersionItem,
    ForecastVersionItem
  >
  get copyWith =>
      _ForecastVersionItemCopyWithImpl<
        ForecastVersionItem,
        ForecastVersionItem
      >(this as ForecastVersionItem, $identity, $identity);
  @override
  String toString() {
    return ForecastVersionItemMapper.ensureInitialized().stringifyValue(
      this as ForecastVersionItem,
    );
  }

  @override
  bool operator ==(Object other) {
    return ForecastVersionItemMapper.ensureInitialized().equalsValue(
      this as ForecastVersionItem,
      other,
    );
  }

  @override
  int get hashCode {
    return ForecastVersionItemMapper.ensureInitialized().hashValue(
      this as ForecastVersionItem,
    );
  }
}

extension ForecastVersionItemValueCopy<$R, $Out>
    on ObjectCopyWith<$R, ForecastVersionItem, $Out> {
  ForecastVersionItemCopyWith<$R, ForecastVersionItem, $Out>
  get $asForecastVersionItem => $base.as(
    (v, t, t2) => _ForecastVersionItemCopyWithImpl<$R, $Out>(v, t, t2),
  );
}

abstract class ForecastVersionItemCopyWith<
  $R,
  $In extends ForecastVersionItem,
  $Out
>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({String? filetype, String? version});
  ForecastVersionItemCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _ForecastVersionItemCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, ForecastVersionItem, $Out>
    implements ForecastVersionItemCopyWith<$R, ForecastVersionItem, $Out> {
  _ForecastVersionItemCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<ForecastVersionItem> $mapper =
      ForecastVersionItemMapper.ensureInitialized();
  @override
  $R call({String? filetype, String? version}) => $apply(
    FieldCopyWithData({
      if (filetype != null) #filetype: filetype,
      if (version != null) #version: version,
    }),
  );
  @override
  ForecastVersionItem $make(CopyWithData data) => ForecastVersionItem(
    filetype: data.get(#filetype, or: $value.filetype),
    version: data.get(#version, or: $value.version),
  );

  @override
  ForecastVersionItemCopyWith<$R2, ForecastVersionItem, $Out2>
  $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _ForecastVersionItemCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

