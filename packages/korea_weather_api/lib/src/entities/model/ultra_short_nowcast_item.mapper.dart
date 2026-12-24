// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'ultra_short_nowcast_item.dart';

class UltraShortNowcastItemMapper
    extends ClassMapperBase<UltraShortNowcastItem> {
  UltraShortNowcastItemMapper._();

  static UltraShortNowcastItemMapper? _instance;
  static UltraShortNowcastItemMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = UltraShortNowcastItemMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'UltraShortNowcastItem';

  static DateTime _$baseDateTime(UltraShortNowcastItem v) => v.baseDateTime;
  static const Field<UltraShortNowcastItem, DateTime> _f$baseDateTime = Field(
    'baseDateTime',
    _$baseDateTime,
  );
  static String _$category(UltraShortNowcastItem v) => v.category;
  static const Field<UltraShortNowcastItem, String> _f$category = Field(
    'category',
    _$category,
  );
  static int _$nx(UltraShortNowcastItem v) => v.nx;
  static const Field<UltraShortNowcastItem, int> _f$nx = Field(
    'nx',
    _$nx,
    hook: FlexibleIntHook(),
  );
  static int _$ny(UltraShortNowcastItem v) => v.ny;
  static const Field<UltraShortNowcastItem, int> _f$ny = Field(
    'ny',
    _$ny,
    hook: FlexibleIntHook(),
  );
  static String _$obsrValue(UltraShortNowcastItem v) => v.obsrValue;
  static const Field<UltraShortNowcastItem, String> _f$obsrValue = Field(
    'obsrValue',
    _$obsrValue,
  );

  @override
  final MappableFields<UltraShortNowcastItem> fields = const {
    #baseDateTime: _f$baseDateTime,
    #category: _f$category,
    #nx: _f$nx,
    #ny: _f$ny,
    #obsrValue: _f$obsrValue,
  };

  @override
  final MappingHook hook = const KmaDateTimeHook();
  static UltraShortNowcastItem _instantiate(DecodingData data) {
    return UltraShortNowcastItem(
      baseDateTime: data.dec(_f$baseDateTime),
      category: data.dec(_f$category),
      nx: data.dec(_f$nx),
      ny: data.dec(_f$ny),
      obsrValue: data.dec(_f$obsrValue),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static UltraShortNowcastItem fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<UltraShortNowcastItem>(map);
  }

  static UltraShortNowcastItem fromJson(String json) {
    return ensureInitialized().decodeJson<UltraShortNowcastItem>(json);
  }
}

mixin UltraShortNowcastItemMappable {
  String toJson() {
    return UltraShortNowcastItemMapper.ensureInitialized()
        .encodeJson<UltraShortNowcastItem>(this as UltraShortNowcastItem);
  }

  Map<String, dynamic> toMap() {
    return UltraShortNowcastItemMapper.ensureInitialized()
        .encodeMap<UltraShortNowcastItem>(this as UltraShortNowcastItem);
  }

  UltraShortNowcastItemCopyWith<
    UltraShortNowcastItem,
    UltraShortNowcastItem,
    UltraShortNowcastItem
  >
  get copyWith =>
      _UltraShortNowcastItemCopyWithImpl<
        UltraShortNowcastItem,
        UltraShortNowcastItem
      >(this as UltraShortNowcastItem, $identity, $identity);
  @override
  String toString() {
    return UltraShortNowcastItemMapper.ensureInitialized().stringifyValue(
      this as UltraShortNowcastItem,
    );
  }

  @override
  bool operator ==(Object other) {
    return UltraShortNowcastItemMapper.ensureInitialized().equalsValue(
      this as UltraShortNowcastItem,
      other,
    );
  }

  @override
  int get hashCode {
    return UltraShortNowcastItemMapper.ensureInitialized().hashValue(
      this as UltraShortNowcastItem,
    );
  }
}

extension UltraShortNowcastItemValueCopy<$R, $Out>
    on ObjectCopyWith<$R, UltraShortNowcastItem, $Out> {
  UltraShortNowcastItemCopyWith<$R, UltraShortNowcastItem, $Out>
  get $asUltraShortNowcastItem => $base.as(
    (v, t, t2) => _UltraShortNowcastItemCopyWithImpl<$R, $Out>(v, t, t2),
  );
}

abstract class UltraShortNowcastItemCopyWith<
  $R,
  $In extends UltraShortNowcastItem,
  $Out
>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    DateTime? baseDateTime,
    String? category,
    int? nx,
    int? ny,
    String? obsrValue,
  });
  UltraShortNowcastItemCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _UltraShortNowcastItemCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, UltraShortNowcastItem, $Out>
    implements UltraShortNowcastItemCopyWith<$R, UltraShortNowcastItem, $Out> {
  _UltraShortNowcastItemCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<UltraShortNowcastItem> $mapper =
      UltraShortNowcastItemMapper.ensureInitialized();
  @override
  $R call({
    DateTime? baseDateTime,
    String? category,
    int? nx,
    int? ny,
    String? obsrValue,
  }) => $apply(
    FieldCopyWithData({
      if (baseDateTime != null) #baseDateTime: baseDateTime,
      if (category != null) #category: category,
      if (nx != null) #nx: nx,
      if (ny != null) #ny: ny,
      if (obsrValue != null) #obsrValue: obsrValue,
    }),
  );
  @override
  UltraShortNowcastItem $make(CopyWithData data) => UltraShortNowcastItem(
    baseDateTime: data.get(#baseDateTime, or: $value.baseDateTime),
    category: data.get(#category, or: $value.category),
    nx: data.get(#nx, or: $value.nx),
    ny: data.get(#ny, or: $value.ny),
    obsrValue: data.get(#obsrValue, or: $value.obsrValue),
  );

  @override
  UltraShortNowcastItemCopyWith<$R2, UltraShortNowcastItem, $Out2>
  $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _UltraShortNowcastItemCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

