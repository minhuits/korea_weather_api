// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'ultra_short_forecast_item.dart';

class UltraShortForecastItemMapper
    extends ClassMapperBase<UltraShortForecastItem> {
  UltraShortForecastItemMapper._();

  static UltraShortForecastItemMapper? _instance;
  static UltraShortForecastItemMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = UltraShortForecastItemMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'UltraShortForecastItem';

  static DateTime _$baseDateTime(UltraShortForecastItem v) => v.baseDateTime;
  static const Field<UltraShortForecastItem, DateTime> _f$baseDateTime = Field(
    'baseDateTime',
    _$baseDateTime,
  );
  static DateTime _$forecastDateTime(UltraShortForecastItem v) =>
      v.forecastDateTime;
  static const Field<UltraShortForecastItem, DateTime> _f$forecastDateTime =
      Field('forecastDateTime', _$forecastDateTime);
  static String _$category(UltraShortForecastItem v) => v.category;
  static const Field<UltraShortForecastItem, String> _f$category = Field(
    'category',
    _$category,
  );
  static String _$fcstValue(UltraShortForecastItem v) => v.fcstValue;
  static const Field<UltraShortForecastItem, String> _f$fcstValue = Field(
    'fcstValue',
    _$fcstValue,
  );
  static int _$nx(UltraShortForecastItem v) => v.nx;
  static const Field<UltraShortForecastItem, int> _f$nx = Field(
    'nx',
    _$nx,
    hook: FlexibleIntHook(),
  );
  static int _$ny(UltraShortForecastItem v) => v.ny;
  static const Field<UltraShortForecastItem, int> _f$ny = Field(
    'ny',
    _$ny,
    hook: FlexibleIntHook(),
  );

  @override
  final MappableFields<UltraShortForecastItem> fields = const {
    #baseDateTime: _f$baseDateTime,
    #forecastDateTime: _f$forecastDateTime,
    #category: _f$category,
    #fcstValue: _f$fcstValue,
    #nx: _f$nx,
    #ny: _f$ny,
  };

  @override
  final MappingHook hook = const KmaDateTimeHook();
  static UltraShortForecastItem _instantiate(DecodingData data) {
    return UltraShortForecastItem(
      baseDateTime: data.dec(_f$baseDateTime),
      forecastDateTime: data.dec(_f$forecastDateTime),
      category: data.dec(_f$category),
      fcstValue: data.dec(_f$fcstValue),
      nx: data.dec(_f$nx),
      ny: data.dec(_f$ny),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static UltraShortForecastItem fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<UltraShortForecastItem>(map);
  }

  static UltraShortForecastItem fromJson(String json) {
    return ensureInitialized().decodeJson<UltraShortForecastItem>(json);
  }
}

mixin UltraShortForecastItemMappable {
  String toJson() {
    return UltraShortForecastItemMapper.ensureInitialized()
        .encodeJson<UltraShortForecastItem>(this as UltraShortForecastItem);
  }

  Map<String, dynamic> toMap() {
    return UltraShortForecastItemMapper.ensureInitialized()
        .encodeMap<UltraShortForecastItem>(this as UltraShortForecastItem);
  }

  UltraShortForecastItemCopyWith<
    UltraShortForecastItem,
    UltraShortForecastItem,
    UltraShortForecastItem
  >
  get copyWith =>
      _UltraShortForecastItemCopyWithImpl<
        UltraShortForecastItem,
        UltraShortForecastItem
      >(this as UltraShortForecastItem, $identity, $identity);
  @override
  String toString() {
    return UltraShortForecastItemMapper.ensureInitialized().stringifyValue(
      this as UltraShortForecastItem,
    );
  }

  @override
  bool operator ==(Object other) {
    return UltraShortForecastItemMapper.ensureInitialized().equalsValue(
      this as UltraShortForecastItem,
      other,
    );
  }

  @override
  int get hashCode {
    return UltraShortForecastItemMapper.ensureInitialized().hashValue(
      this as UltraShortForecastItem,
    );
  }
}

extension UltraShortForecastItemValueCopy<$R, $Out>
    on ObjectCopyWith<$R, UltraShortForecastItem, $Out> {
  UltraShortForecastItemCopyWith<$R, UltraShortForecastItem, $Out>
  get $asUltraShortForecastItem => $base.as(
    (v, t, t2) => _UltraShortForecastItemCopyWithImpl<$R, $Out>(v, t, t2),
  );
}

abstract class UltraShortForecastItemCopyWith<
  $R,
  $In extends UltraShortForecastItem,
  $Out
>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    DateTime? baseDateTime,
    DateTime? forecastDateTime,
    String? category,
    String? fcstValue,
    int? nx,
    int? ny,
  });
  UltraShortForecastItemCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _UltraShortForecastItemCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, UltraShortForecastItem, $Out>
    implements
        UltraShortForecastItemCopyWith<$R, UltraShortForecastItem, $Out> {
  _UltraShortForecastItemCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<UltraShortForecastItem> $mapper =
      UltraShortForecastItemMapper.ensureInitialized();
  @override
  $R call({
    DateTime? baseDateTime,
    DateTime? forecastDateTime,
    String? category,
    String? fcstValue,
    int? nx,
    int? ny,
  }) => $apply(
    FieldCopyWithData({
      if (baseDateTime != null) #baseDateTime: baseDateTime,
      if (forecastDateTime != null) #forecastDateTime: forecastDateTime,
      if (category != null) #category: category,
      if (fcstValue != null) #fcstValue: fcstValue,
      if (nx != null) #nx: nx,
      if (ny != null) #ny: ny,
    }),
  );
  @override
  UltraShortForecastItem $make(CopyWithData data) => UltraShortForecastItem(
    baseDateTime: data.get(#baseDateTime, or: $value.baseDateTime),
    forecastDateTime: data.get(#forecastDateTime, or: $value.forecastDateTime),
    category: data.get(#category, or: $value.category),
    fcstValue: data.get(#fcstValue, or: $value.fcstValue),
    nx: data.get(#nx, or: $value.nx),
    ny: data.get(#ny, or: $value.ny),
  );

  @override
  UltraShortForecastItemCopyWith<$R2, UltraShortForecastItem, $Out2>
  $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _UltraShortForecastItemCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

