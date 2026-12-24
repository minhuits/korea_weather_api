// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'tm_coordinate_item.dart';

class TmCoordinateItemMapper extends ClassMapperBase<TmCoordinateItem> {
  TmCoordinateItemMapper._();

  static TmCoordinateItemMapper? _instance;
  static TmCoordinateItemMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = TmCoordinateItemMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'TmCoordinateItem';

  static String? _$sidoName(TmCoordinateItem v) => v.sidoName;
  static const Field<TmCoordinateItem, String> _f$sidoName = Field(
    'sidoName',
    _$sidoName,
    opt: true,
    hook: AirKoreaNullableStringHook(),
  );
  static String? _$sggName(TmCoordinateItem v) => v.sggName;
  static const Field<TmCoordinateItem, String> _f$sggName = Field(
    'sggName',
    _$sggName,
    opt: true,
    hook: AirKoreaNullableStringHook(),
  );
  static String? _$umdName(TmCoordinateItem v) => v.umdName;
  static const Field<TmCoordinateItem, String> _f$umdName = Field(
    'umdName',
    _$umdName,
    opt: true,
    hook: AirKoreaNullableStringHook(),
  );
  static double? _$tmX(TmCoordinateItem v) => v.tmX;
  static const Field<TmCoordinateItem, double> _f$tmX = Field(
    'tmX',
    _$tmX,
    opt: true,
    hook: AirKoreaNullableDoubleHook(),
  );
  static double? _$tmY(TmCoordinateItem v) => v.tmY;
  static const Field<TmCoordinateItem, double> _f$tmY = Field(
    'tmY',
    _$tmY,
    opt: true,
    hook: AirKoreaNullableDoubleHook(),
  );

  @override
  final MappableFields<TmCoordinateItem> fields = const {
    #sidoName: _f$sidoName,
    #sggName: _f$sggName,
    #umdName: _f$umdName,
    #tmX: _f$tmX,
    #tmY: _f$tmY,
  };

  static TmCoordinateItem _instantiate(DecodingData data) {
    return TmCoordinateItem(
      sidoName: data.dec(_f$sidoName),
      sggName: data.dec(_f$sggName),
      umdName: data.dec(_f$umdName),
      tmX: data.dec(_f$tmX),
      tmY: data.dec(_f$tmY),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static TmCoordinateItem fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<TmCoordinateItem>(map);
  }

  static TmCoordinateItem fromJson(String json) {
    return ensureInitialized().decodeJson<TmCoordinateItem>(json);
  }
}

mixin TmCoordinateItemMappable {
  String toJson() {
    return TmCoordinateItemMapper.ensureInitialized()
        .encodeJson<TmCoordinateItem>(this as TmCoordinateItem);
  }

  Map<String, dynamic> toMap() {
    return TmCoordinateItemMapper.ensureInitialized()
        .encodeMap<TmCoordinateItem>(this as TmCoordinateItem);
  }

  TmCoordinateItemCopyWith<TmCoordinateItem, TmCoordinateItem, TmCoordinateItem>
  get copyWith =>
      _TmCoordinateItemCopyWithImpl<TmCoordinateItem, TmCoordinateItem>(
        this as TmCoordinateItem,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return TmCoordinateItemMapper.ensureInitialized().stringifyValue(
      this as TmCoordinateItem,
    );
  }

  @override
  bool operator ==(Object other) {
    return TmCoordinateItemMapper.ensureInitialized().equalsValue(
      this as TmCoordinateItem,
      other,
    );
  }

  @override
  int get hashCode {
    return TmCoordinateItemMapper.ensureInitialized().hashValue(
      this as TmCoordinateItem,
    );
  }
}

extension TmCoordinateItemValueCopy<$R, $Out>
    on ObjectCopyWith<$R, TmCoordinateItem, $Out> {
  TmCoordinateItemCopyWith<$R, TmCoordinateItem, $Out>
  get $asTmCoordinateItem =>
      $base.as((v, t, t2) => _TmCoordinateItemCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class TmCoordinateItemCopyWith<$R, $In extends TmCoordinateItem, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    String? sidoName,
    String? sggName,
    String? umdName,
    double? tmX,
    double? tmY,
  });
  TmCoordinateItemCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _TmCoordinateItemCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, TmCoordinateItem, $Out>
    implements TmCoordinateItemCopyWith<$R, TmCoordinateItem, $Out> {
  _TmCoordinateItemCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<TmCoordinateItem> $mapper =
      TmCoordinateItemMapper.ensureInitialized();
  @override
  $R call({
    Object? sidoName = $none,
    Object? sggName = $none,
    Object? umdName = $none,
    Object? tmX = $none,
    Object? tmY = $none,
  }) => $apply(
    FieldCopyWithData({
      if (sidoName != $none) #sidoName: sidoName,
      if (sggName != $none) #sggName: sggName,
      if (umdName != $none) #umdName: umdName,
      if (tmX != $none) #tmX: tmX,
      if (tmY != $none) #tmY: tmY,
    }),
  );
  @override
  TmCoordinateItem $make(CopyWithData data) => TmCoordinateItem(
    sidoName: data.get(#sidoName, or: $value.sidoName),
    sggName: data.get(#sggName, or: $value.sggName),
    umdName: data.get(#umdName, or: $value.umdName),
    tmX: data.get(#tmX, or: $value.tmX),
    tmY: data.get(#tmY, or: $value.tmY),
  );

  @override
  TmCoordinateItemCopyWith<$R2, TmCoordinateItem, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _TmCoordinateItemCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

