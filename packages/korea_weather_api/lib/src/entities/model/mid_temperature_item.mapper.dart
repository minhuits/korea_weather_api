// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'mid_temperature_item.dart';

class MidTemperatureItemMapper extends ClassMapperBase<MidTemperatureItem> {
  MidTemperatureItemMapper._();

  static MidTemperatureItemMapper? _instance;
  static MidTemperatureItemMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = MidTemperatureItemMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'MidTemperatureItem';

  static String _$regionId(MidTemperatureItem v) => v.regionId;
  static const Field<MidTemperatureItem, String> _f$regionId = Field(
    'regionId',
    _$regionId,
    key: r'regId',
  );
  static int? _$taMin3(MidTemperatureItem v) => v.taMin3;
  static const Field<MidTemperatureItem, int> _f$taMin3 = Field(
    'taMin3',
    _$taMin3,
    opt: true,
    hook: FlexibleNullableIntHook(),
  );
  static int? _$taMax3(MidTemperatureItem v) => v.taMax3;
  static const Field<MidTemperatureItem, int> _f$taMax3 = Field(
    'taMax3',
    _$taMax3,
    opt: true,
    hook: FlexibleNullableIntHook(),
  );
  static int? _$taMin4(MidTemperatureItem v) => v.taMin4;
  static const Field<MidTemperatureItem, int> _f$taMin4 = Field(
    'taMin4',
    _$taMin4,
    opt: true,
    hook: FlexibleNullableIntHook(),
  );
  static int? _$taMax4(MidTemperatureItem v) => v.taMax4;
  static const Field<MidTemperatureItem, int> _f$taMax4 = Field(
    'taMax4',
    _$taMax4,
    opt: true,
    hook: FlexibleNullableIntHook(),
  );
  static int? _$taMin5(MidTemperatureItem v) => v.taMin5;
  static const Field<MidTemperatureItem, int> _f$taMin5 = Field(
    'taMin5',
    _$taMin5,
    opt: true,
    hook: FlexibleNullableIntHook(),
  );
  static int? _$taMax5(MidTemperatureItem v) => v.taMax5;
  static const Field<MidTemperatureItem, int> _f$taMax5 = Field(
    'taMax5',
    _$taMax5,
    opt: true,
    hook: FlexibleNullableIntHook(),
  );
  static int? _$taMin6(MidTemperatureItem v) => v.taMin6;
  static const Field<MidTemperatureItem, int> _f$taMin6 = Field(
    'taMin6',
    _$taMin6,
    opt: true,
    hook: FlexibleNullableIntHook(),
  );
  static int? _$taMax6(MidTemperatureItem v) => v.taMax6;
  static const Field<MidTemperatureItem, int> _f$taMax6 = Field(
    'taMax6',
    _$taMax6,
    opt: true,
    hook: FlexibleNullableIntHook(),
  );
  static int? _$taMin7(MidTemperatureItem v) => v.taMin7;
  static const Field<MidTemperatureItem, int> _f$taMin7 = Field(
    'taMin7',
    _$taMin7,
    opt: true,
    hook: FlexibleNullableIntHook(),
  );
  static int? _$taMax7(MidTemperatureItem v) => v.taMax7;
  static const Field<MidTemperatureItem, int> _f$taMax7 = Field(
    'taMax7',
    _$taMax7,
    opt: true,
    hook: FlexibleNullableIntHook(),
  );
  static int? _$taMin8(MidTemperatureItem v) => v.taMin8;
  static const Field<MidTemperatureItem, int> _f$taMin8 = Field(
    'taMin8',
    _$taMin8,
    opt: true,
    hook: FlexibleNullableIntHook(),
  );
  static int? _$taMax8(MidTemperatureItem v) => v.taMax8;
  static const Field<MidTemperatureItem, int> _f$taMax8 = Field(
    'taMax8',
    _$taMax8,
    opt: true,
    hook: FlexibleNullableIntHook(),
  );
  static int? _$taMin9(MidTemperatureItem v) => v.taMin9;
  static const Field<MidTemperatureItem, int> _f$taMin9 = Field(
    'taMin9',
    _$taMin9,
    opt: true,
    hook: FlexibleNullableIntHook(),
  );
  static int? _$taMax9(MidTemperatureItem v) => v.taMax9;
  static const Field<MidTemperatureItem, int> _f$taMax9 = Field(
    'taMax9',
    _$taMax9,
    opt: true,
    hook: FlexibleNullableIntHook(),
  );
  static int? _$taMin10(MidTemperatureItem v) => v.taMin10;
  static const Field<MidTemperatureItem, int> _f$taMin10 = Field(
    'taMin10',
    _$taMin10,
    opt: true,
    hook: FlexibleNullableIntHook(),
  );
  static int? _$taMax10(MidTemperatureItem v) => v.taMax10;
  static const Field<MidTemperatureItem, int> _f$taMax10 = Field(
    'taMax10',
    _$taMax10,
    opt: true,
    hook: FlexibleNullableIntHook(),
  );

  @override
  final MappableFields<MidTemperatureItem> fields = const {
    #regionId: _f$regionId,
    #taMin3: _f$taMin3,
    #taMax3: _f$taMax3,
    #taMin4: _f$taMin4,
    #taMax4: _f$taMax4,
    #taMin5: _f$taMin5,
    #taMax5: _f$taMax5,
    #taMin6: _f$taMin6,
    #taMax6: _f$taMax6,
    #taMin7: _f$taMin7,
    #taMax7: _f$taMax7,
    #taMin8: _f$taMin8,
    #taMax8: _f$taMax8,
    #taMin9: _f$taMin9,
    #taMax9: _f$taMax9,
    #taMin10: _f$taMin10,
    #taMax10: _f$taMax10,
  };

  static MidTemperatureItem _instantiate(DecodingData data) {
    return MidTemperatureItem(
      regionId: data.dec(_f$regionId),
      taMin3: data.dec(_f$taMin3),
      taMax3: data.dec(_f$taMax3),
      taMin4: data.dec(_f$taMin4),
      taMax4: data.dec(_f$taMax4),
      taMin5: data.dec(_f$taMin5),
      taMax5: data.dec(_f$taMax5),
      taMin6: data.dec(_f$taMin6),
      taMax6: data.dec(_f$taMax6),
      taMin7: data.dec(_f$taMin7),
      taMax7: data.dec(_f$taMax7),
      taMin8: data.dec(_f$taMin8),
      taMax8: data.dec(_f$taMax8),
      taMin9: data.dec(_f$taMin9),
      taMax9: data.dec(_f$taMax9),
      taMin10: data.dec(_f$taMin10),
      taMax10: data.dec(_f$taMax10),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static MidTemperatureItem fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<MidTemperatureItem>(map);
  }

  static MidTemperatureItem fromJson(String json) {
    return ensureInitialized().decodeJson<MidTemperatureItem>(json);
  }
}

mixin MidTemperatureItemMappable {
  String toJson() {
    return MidTemperatureItemMapper.ensureInitialized()
        .encodeJson<MidTemperatureItem>(this as MidTemperatureItem);
  }

  Map<String, dynamic> toMap() {
    return MidTemperatureItemMapper.ensureInitialized()
        .encodeMap<MidTemperatureItem>(this as MidTemperatureItem);
  }

  MidTemperatureItemCopyWith<
    MidTemperatureItem,
    MidTemperatureItem,
    MidTemperatureItem
  >
  get copyWith =>
      _MidTemperatureItemCopyWithImpl<MidTemperatureItem, MidTemperatureItem>(
        this as MidTemperatureItem,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return MidTemperatureItemMapper.ensureInitialized().stringifyValue(
      this as MidTemperatureItem,
    );
  }

  @override
  bool operator ==(Object other) {
    return MidTemperatureItemMapper.ensureInitialized().equalsValue(
      this as MidTemperatureItem,
      other,
    );
  }

  @override
  int get hashCode {
    return MidTemperatureItemMapper.ensureInitialized().hashValue(
      this as MidTemperatureItem,
    );
  }
}

extension MidTemperatureItemValueCopy<$R, $Out>
    on ObjectCopyWith<$R, MidTemperatureItem, $Out> {
  MidTemperatureItemCopyWith<$R, MidTemperatureItem, $Out>
  get $asMidTemperatureItem => $base.as(
    (v, t, t2) => _MidTemperatureItemCopyWithImpl<$R, $Out>(v, t, t2),
  );
}

abstract class MidTemperatureItemCopyWith<
  $R,
  $In extends MidTemperatureItem,
  $Out
>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    String? regionId,
    int? taMin3,
    int? taMax3,
    int? taMin4,
    int? taMax4,
    int? taMin5,
    int? taMax5,
    int? taMin6,
    int? taMax6,
    int? taMin7,
    int? taMax7,
    int? taMin8,
    int? taMax8,
    int? taMin9,
    int? taMax9,
    int? taMin10,
    int? taMax10,
  });
  MidTemperatureItemCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _MidTemperatureItemCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, MidTemperatureItem, $Out>
    implements MidTemperatureItemCopyWith<$R, MidTemperatureItem, $Out> {
  _MidTemperatureItemCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<MidTemperatureItem> $mapper =
      MidTemperatureItemMapper.ensureInitialized();
  @override
  $R call({
    String? regionId,
    Object? taMin3 = $none,
    Object? taMax3 = $none,
    Object? taMin4 = $none,
    Object? taMax4 = $none,
    Object? taMin5 = $none,
    Object? taMax5 = $none,
    Object? taMin6 = $none,
    Object? taMax6 = $none,
    Object? taMin7 = $none,
    Object? taMax7 = $none,
    Object? taMin8 = $none,
    Object? taMax8 = $none,
    Object? taMin9 = $none,
    Object? taMax9 = $none,
    Object? taMin10 = $none,
    Object? taMax10 = $none,
  }) => $apply(
    FieldCopyWithData({
      if (regionId != null) #regionId: regionId,
      if (taMin3 != $none) #taMin3: taMin3,
      if (taMax3 != $none) #taMax3: taMax3,
      if (taMin4 != $none) #taMin4: taMin4,
      if (taMax4 != $none) #taMax4: taMax4,
      if (taMin5 != $none) #taMin5: taMin5,
      if (taMax5 != $none) #taMax5: taMax5,
      if (taMin6 != $none) #taMin6: taMin6,
      if (taMax6 != $none) #taMax6: taMax6,
      if (taMin7 != $none) #taMin7: taMin7,
      if (taMax7 != $none) #taMax7: taMax7,
      if (taMin8 != $none) #taMin8: taMin8,
      if (taMax8 != $none) #taMax8: taMax8,
      if (taMin9 != $none) #taMin9: taMin9,
      if (taMax9 != $none) #taMax9: taMax9,
      if (taMin10 != $none) #taMin10: taMin10,
      if (taMax10 != $none) #taMax10: taMax10,
    }),
  );
  @override
  MidTemperatureItem $make(CopyWithData data) => MidTemperatureItem(
    regionId: data.get(#regionId, or: $value.regionId),
    taMin3: data.get(#taMin3, or: $value.taMin3),
    taMax3: data.get(#taMax3, or: $value.taMax3),
    taMin4: data.get(#taMin4, or: $value.taMin4),
    taMax4: data.get(#taMax4, or: $value.taMax4),
    taMin5: data.get(#taMin5, or: $value.taMin5),
    taMax5: data.get(#taMax5, or: $value.taMax5),
    taMin6: data.get(#taMin6, or: $value.taMin6),
    taMax6: data.get(#taMax6, or: $value.taMax6),
    taMin7: data.get(#taMin7, or: $value.taMin7),
    taMax7: data.get(#taMax7, or: $value.taMax7),
    taMin8: data.get(#taMin8, or: $value.taMin8),
    taMax8: data.get(#taMax8, or: $value.taMax8),
    taMin9: data.get(#taMin9, or: $value.taMin9),
    taMax9: data.get(#taMax9, or: $value.taMax9),
    taMin10: data.get(#taMin10, or: $value.taMin10),
    taMax10: data.get(#taMax10, or: $value.taMax10),
  );

  @override
  MidTemperatureItemCopyWith<$R2, MidTemperatureItem, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _MidTemperatureItemCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

